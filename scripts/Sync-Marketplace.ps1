[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent
$canonicalPath = Join-Path $repoRoot '.github' 'plugin' 'marketplace.json'
$claudeDir = Join-Path $repoRoot '.claude-plugin'
$claudeMarketplacePath = Join-Path $claudeDir 'marketplace.json'
$utf8NoBom = [System.Text.UTF8Encoding]::new($false)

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

function Format-RelativePluginSource {
    param([Parameter(Mandatory)][string]$Source)

    $normalized = $Source.Replace('\', '/').TrimEnd('/')
    if ($normalized.StartsWith('./')) {
        return $normalized
    }
    return "./$normalized"
}

$canonical = Get-Content $canonicalPath -Raw | ConvertFrom-Json

$owner = [ordered]@{
    name = $canonical.owner.name
}
if ($canonical.owner.PSObject.Properties['email'] -and $canonical.owner.email) {
    $owner['email'] = $canonical.owner.email
}

$metadata = [ordered]@{}
if ($canonical.PSObject.Properties['metadata'] -and $canonical.metadata) {
    if ($canonical.metadata.PSObject.Properties['description'] -and $canonical.metadata.description) {
        $metadata['description'] = $canonical.metadata.description
    }
    if ($canonical.metadata.PSObject.Properties['version'] -and $canonical.metadata.version) {
        $metadata['version'] = $canonical.metadata.version
    }
}

$plugins = @()
foreach ($entry in $canonical.plugins) {
    $trimmedSource = $entry.source.Replace('\', '/').TrimEnd('/')
    if ($trimmedSource -eq '.' -or $trimmedSource -eq './') {
        continue
    }

    $pluginRoot = Resolve-RepoSubPath -BasePath $repoRoot -RelativePath $entry.source
    $manifestPath = Join-Path $pluginRoot 'plugin.json'
    if (-not (Test-Path $manifestPath)) {
        throw "Missing focused plugin manifest at '$manifestPath' for '$($entry.name)'."
    }
    $manifest = Get-Content $manifestPath -Raw | ConvertFrom-Json

    $pluginEntry = [ordered]@{
        name        = $entry.name
        description = $entry.description
        version     = $entry.version
        source      = Format-RelativePluginSource -Source $entry.source
    }

    if ($manifest.PSObject.Properties['author'] -and $manifest.author) {
        $author = [ordered]@{}
        if ($manifest.author.PSObject.Properties['name'] -and $manifest.author.name) {
            $author['name'] = $manifest.author.name
        }
        if ($manifest.author.PSObject.Properties['email'] -and $manifest.author.email) {
            $author['email'] = $manifest.author.email
        }
        if ($manifest.author.PSObject.Properties['url'] -and $manifest.author.url) {
            $author['url'] = $manifest.author.url
        }
        if ($author.Count -gt 0) {
            $pluginEntry['author'] = $author
        }
    }

    if ($manifest.PSObject.Properties['homepage'] -and $manifest.homepage) {
        $pluginEntry['homepage'] = $manifest.homepage
    }
    if ($manifest.PSObject.Properties['repository'] -and $manifest.repository) {
        $pluginEntry['repository'] = $manifest.repository
    }
    if ($manifest.PSObject.Properties['license'] -and $manifest.license) {
        $pluginEntry['license'] = $manifest.license
    }
    if ($manifest.PSObject.Properties['keywords'] -and $manifest.keywords) {
        $pluginEntry['keywords'] = @($manifest.keywords)
    }

    $plugins += $pluginEntry
}

$output = [ordered]@{
    name     = $canonical.name
    owner    = $owner
    metadata = $metadata
    plugins  = $plugins
}

if (-not (Test-Path $claudeDir)) {
    New-Item -ItemType Directory -Path $claudeDir -Force | Out-Null
}

$json = ($output | ConvertTo-Json -Depth 10) -replace "`r`n", "`n"
[System.IO.File]::WriteAllText($claudeMarketplacePath, "$json`n", $utf8NoBom)
Write-Host "Synchronized $($plugins.Count) focused plugins to .claude-plugin/marketplace.json."
