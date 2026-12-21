[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent
$ignoredDirPattern = '[/\\](?:_site|obj|bin|node_modules|TestResults)(?:[/\\]|$)'
$pluginBaseDir = Join-Path $repoRoot '.github' 'plugin'

function Resolve-RepoSubPath {
    param(
        [Parameter(Mandatory)][string]$BasePath,
        [Parameter(Mandatory)][string]$RelativePath
    )

    $segments = @($RelativePath -split '[/\\]' | Where-Object { $_ -ne '' })
    $result = $BasePath
    foreach ($segment in $segments) {
        $result = Join-Path $result $segment
    }
    $result
}

foreach ($json in Get-ChildItem $repoRoot -Recurse -Filter '*.json' -File | Where-Object { $_.FullName -notmatch $ignoredDirPattern }) {
    Get-Content $json.FullName -Raw | ConvertFrom-Json | Out-Null
}

$marketplace = Get-Content (Join-Path $pluginBaseDir 'marketplace.json') -Raw | ConvertFrom-Json
foreach ($entry in $marketplace.plugins) {
    $pluginRoot = if ($entry.source -eq '.') { $repoRoot } else { Resolve-RepoSubPath -BasePath $repoRoot -RelativePath $entry.source }
    $pluginRootFull = [System.IO.Path]::GetFullPath($pluginRoot).TrimEnd([System.IO.Path]::DirectorySeparatorChar, [System.IO.Path]::AltDirectorySeparatorChar)
    $manifest = Get-Content (Join-Path $pluginRoot 'plugin.json') -Raw | ConvertFrom-Json
    if ($manifest.name -ne $entry.name) {
        throw "Marketplace name '$($entry.name)' does not match manifest '$($manifest.name)'."
    }
    if ($manifest.version -ne $entry.version) {
        throw "Version mismatch for $($entry.name): marketplace $($entry.version), manifest $($manifest.version)."
    }
    foreach ($skillsPath in $manifest.skills) {
        $resolvedSkillsPath = Resolve-RepoSubPath -BasePath $pluginRoot -RelativePath $skillsPath
        $resolvedSkillsFull = [System.IO.Path]::GetFullPath($resolvedSkillsPath).TrimEnd([System.IO.Path]::DirectorySeparatorChar, [System.IO.Path]::AltDirectorySeparatorChar)
        if ($entry.source -ne '.') {
            $prefix = $pluginRootFull + [System.IO.Path]::DirectorySeparatorChar
            if ($resolvedSkillsFull -ne $pluginRootFull -and -not $resolvedSkillsFull.StartsWith($prefix, [System.StringComparison]::OrdinalIgnoreCase)) {
                throw "Focused plugin '$($entry.name)' skills path '$skillsPath' must stay inside '$($entry.source)'."
            }
        }
        if (-not (Test-Path $resolvedSkillsPath)) {
            throw "Missing skills path '$skillsPath' for $($entry.name)."
        }
    }
    if ($entry.source -ne '.') {
        $readmePath = Join-Path $pluginRoot 'README.md'
        $readme = Get-Content $readmePath -Raw
        if ($readme -notmatch '\*\*Version:\*\*\s+([0-9]+\.[0-9]+\.[0-9]+)') {
            throw "Missing README version for $($entry.name)."
        }
        if ($Matches[1] -ne $manifest.version) {
            throw "README version mismatch for $($entry.name): README $($Matches[1]), manifest $($manifest.version)."
        }
    }
}

foreach ($skill in Get-ChildItem $repoRoot -Recurse -Filter 'SKILL.md' -File | Where-Object { $_.FullName -notmatch $ignoredDirPattern }) {
    $content = Get-Content $skill.FullName -Raw
    if ($content -notmatch '\A---\r?\n(?s:.*?)\r?\n---\r?\n') {
        throw "Missing YAML frontmatter: $($skill.FullName)"
    }
    if ($content -notmatch '(?m)^name:\s*([a-z0-9-]+)\s*$') {
        throw "Invalid or missing skill name: $($skill.FullName)"
    }
    if ($Matches[1] -cne $skill.Directory.Name) {
        throw "Skill frontmatter name '$($Matches[1])' does not match directory '$($skill.Directory.Name)': $($skill.FullName)"
    }
    if ($content -notmatch '(?m)^description:\s*.+$') {
        throw "Missing skill description: $($skill.FullName)"
    }
    $skillChangelog = Join-Path $skill.DirectoryName 'CHANGELOG.md'
    if (-not (Test-Path $skillChangelog)) {
        throw "Each skill must have its own CHANGELOG.md: missing $skillChangelog"
    }
}

foreach ($prompt in Get-ChildItem $repoRoot -Recurse -Filter '*.prompt.md' -File | Where-Object { $_.FullName -notmatch $ignoredDirPattern }) {
    $content = Get-Content $prompt.FullName -Raw
    if ($content -notmatch '\A---\r?\n(?s:.*?)\r?\n---\r?\n') {
        throw "Missing YAML frontmatter in prompt template: $($prompt.FullName)"
    }
    if ($content -notmatch '(?m)^description:\s*.+$') {
        throw "Missing description in prompt template: $($prompt.FullName)"
    }
}

foreach ($script in Get-ChildItem $repoRoot -Recurse -Filter '*.ps1' -File | Where-Object { $_.FullName -notmatch $ignoredDirPattern }) {
    $bytes = [System.IO.File]::ReadAllBytes($script.FullName)
    $hasUtf8Bom = ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF)
    if (-not $hasUtf8Bom) {
        foreach ($byte in $bytes) {
            if ($byte -gt 0x7F) {
                throw "PowerShell script contains non-ASCII bytes without a UTF-8 BOM (breaks Windows PowerShell 5.1): $($script.FullName)"
            }
        }
    }
    $text = [System.Text.Encoding]::UTF8.GetString($bytes)
    $tokens = $null
    $parseErrors = $null
    [void][System.Management.Automation.Language.Parser]::ParseInput($text, [ref]$tokens, [ref]$parseErrors)
    if ($parseErrors.Count -gt 0) {
        throw "PowerShell syntax error in $($script.FullName): $($parseErrors[0].Message)"
    }
}

if (Test-Path (Join-Path $repoRoot 'skills')) {
    throw 'Root skills/ is not allowed; every skill must belong to a focused plugin.'
}

$focusedSkills = Get-ChildItem $pluginBaseDir -Directory |
    ForEach-Object {
        $skillsDir = Join-Path $_.FullName 'skills'
        if (Test-Path $skillsDir) {
            Get-ChildItem $skillsDir -Directory | Where-Object { Test-Path (Join-Path $_.FullName 'SKILL.md') }
        }
    }
$duplicates = $focusedSkills | Group-Object Name | Where-Object Count -gt 1
if ($duplicates) {
    throw "Skills must have one focused owner. Duplicates: $($duplicates.Name -join ', ')"
}

# Reverse check 1: every plugin directory on disk must have a marketplace entry.
$marketplaceNames = @($marketplace.plugins.name)
Get-ChildItem $pluginBaseDir -Directory |
    Where-Object { Test-Path (Join-Path $_.FullName 'plugin.json') } |
    ForEach-Object {
        $diskManifest = Get-Content (Join-Path $_.FullName 'plugin.json') -Raw | ConvertFrom-Json
        if ($diskManifest.name -notin $marketplaceNames) {
            throw "Plugin directory '$($_.Name)' has a plugin.json but no marketplace entry."
        }
    }

# Reverse check 2: the aggregate plugin's skills must equal the union of the
# focused plugins' skills directories, so adding/removing a focused plugin can
# never leave the aggregate out of sync.
$aggregateEntry = @($marketplace.plugins | Where-Object { $_.source -eq '.' })
if ($aggregateEntry.Count -ne 1) {
    throw "Expected exactly one aggregate plugin (source '.') in the marketplace; found $($aggregateEntry.Count)."
}
$aggregateManifest = Get-Content (Join-Path $repoRoot 'plugin.json') -Raw | ConvertFrom-Json
$aggregateSkillPaths = @($aggregateManifest.skills | ForEach-Object { $_.TrimEnd('/').Replace('\', '/') })
$focusedSkillPaths = @(
    $marketplace.plugins |
        Where-Object { $_.source -ne '.' } |
        ForEach-Object { "$($_.source)/skills".Replace('\', '/') }
)
$missingFromAggregate = @($focusedSkillPaths | Where-Object { $_ -notin $aggregateSkillPaths })
$extraInAggregate = @($aggregateSkillPaths | Where-Object { $_ -notin $focusedSkillPaths })
if ($missingFromAggregate -or $extraInAggregate) {
    throw ("Aggregate plugin skills must equal the union of focused plugin skills. " +
        "Missing: $($missingFromAggregate -join ', '); Unexpected: $($extraInAggregate -join ', ').")
}

$docsRoot = Join-Path $repoRoot 'docs'
$docsSitePattern = '^_site(?:[/\\]|$)'
foreach ($docFile in @('index.md', 'installation.md', 'contributing.md', 'docfx.json', 'toc.yml')) {
    if (-not (Test-Path (Join-Path $docsRoot $docFile))) {
        throw "Missing documentation site file: docs/$docFile"
    }
}

foreach ($legacyDocFile in @('_config.yml', 'plugins.md')) {
    if (Test-Path (Join-Path $docsRoot $legacyDocFile)) {
        throw "Legacy documentation file should be removed: docs/$legacyDocFile"
    }
}

$dotnetToolsPath = Join-Path $repoRoot '.config' 'dotnet-tools.json'
if (-not (Test-Path $dotnetToolsPath)) {
    throw 'Missing .config/dotnet-tools.json tool manifest for DocFX.'
}
$dotnetTools = Get-Content $dotnetToolsPath -Raw | ConvertFrom-Json
if (-not $dotnetTools.tools.docfx) {
    throw '.config/dotnet-tools.json must pin the docfx tool.'
}

$pluginsDocsRoot = Join-Path $docsRoot 'plugins'
foreach ($pluginDocFile in @('index.md', 'toc.yml')) {
    if (-not (Test-Path (Join-Path $pluginsDocsRoot $pluginDocFile))) {
        throw "Missing plugin documentation file: docs/plugins/$pluginDocFile"
    }
}
$pluginsTocContent = Get-Content (Join-Path $pluginsDocsRoot 'toc.yml') -Raw
foreach ($entry in $marketplace.plugins | Where-Object { $_.source -ne '.' }) {
    $pluginPage = Join-Path $pluginsDocsRoot "$($entry.name).md"
    if (-not (Test-Path $pluginPage)) {
        throw "Missing plugin documentation page: docs/plugins/$($entry.name).md"
    }
    if ($pluginsTocContent -notmatch "(?m)href:\s*$([regex]::Escape($entry.name))\.md\s*$") {
        throw "Plugin documentation page docs/plugins/$($entry.name).md is missing from docs/plugins/toc.yml."
    }
}

$docHtmlFiles = Get-ChildItem $docsRoot -Recurse -Filter '*.html' -File -ErrorAction SilentlyContinue |
    Where-Object { [System.IO.Path]::GetRelativePath($docsRoot, $_.FullName) -notmatch $docsSitePattern }
if ($docHtmlFiles) {
    throw 'Documentation must be authored in Markdown; remove HTML files from docs/.'
}

$markdownFiles = @()
$markdownFiles += Get-Item (Join-Path $repoRoot 'README.md')
$markdownFiles += Get-ChildItem $pluginBaseDir -Recurse -Filter 'README.md' -File | Where-Object { $_.FullName -notmatch $ignoredDirPattern }
$markdownFiles += Get-ChildItem $pluginBaseDir -Recurse -Filter 'CHANGELOG.md' -File | Where-Object { $_.FullName -notmatch $ignoredDirPattern }
$markdownFiles += Get-ChildItem $docsRoot -Recurse -Filter '*.md' -File |
    Where-Object { [System.IO.Path]::GetRelativePath($docsRoot, $_.FullName) -notmatch $docsSitePattern }
foreach ($markdown in $markdownFiles) {
    $content = Get-Content $markdown.FullName -Raw
    foreach ($match in [regex]::Matches($content, '\[[^\]]*\]\(([^)]+)\)')) {
        $target = $match.Groups[1].Value.Trim()
        if ($target -match '^(?:https?:|mailto:|#)') { continue }
        $localPath = ($target -split '#', 2)[0]
        if ($localPath -and -not (Test-Path (Resolve-RepoSubPath -BasePath $markdown.DirectoryName -RelativePath $localPath))) {
            throw "Broken local link in $($markdown.FullName): $target"
        }
    }
}

# Every changelog (repository, per-skill) must carry an [Unreleased] section, so
# content changes land there instead of forcing a version bump between releases.
$changelogs = @()
$changelogs += Get-Item (Join-Path $repoRoot 'CHANGELOG.md')
$changelogs += Get-ChildItem $pluginBaseDir -Recurse -Filter 'CHANGELOG.md' -File | Where-Object { $_.FullName -notmatch $ignoredDirPattern }
foreach ($changelog in $changelogs) {
    if ((Get-Content $changelog.FullName -Raw) -notmatch '(?m)^##\s*\[Unreleased\]') {
        throw "Changelog is missing an [Unreleased] section: $($changelog.FullName)"
    }
}

