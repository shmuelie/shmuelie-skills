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
$agentPluginsSchema = 'https://agent-plugins.org/schemas/1.0.0/plugin.schema.json'
$allowedAgentPluginKeys = @(
    '$schema', 'name', 'version', 'description', 'author',
    'homepage', 'repository', 'license', 'keywords', 'extensions'
)
$syncHint = "Run 'pwsh -NoProfile -File ./scripts/Sync-Marketplace.ps1' to regenerate .claude-plugin/marketplace.json."

function Normalize-RepoRelativePath {
    param([Parameter(Mandatory)][string]$PathValue)

    $normalized = $PathValue.Replace('\', '/').TrimEnd('/')
    while ($normalized.StartsWith('./')) {
        $normalized = $normalized.Substring(2)
    }
    if ($normalized -eq '') { '.' } else { $normalized }
}

function Test-AgentPluginName {
    param([Parameter(Mandatory)][string]$Name)

    if ($Name.Length -lt 1 -or $Name.Length -gt 64) { return $false }
    if ($Name -cnotmatch '^[a-z0-9](?:[a-z0-9.-]*[a-z0-9])?$') { return $false }
    if ($Name.Contains('--') -or $Name.Contains('..')) { return $false }
    return $true
}

function Get-OptionalProperty {
    param(
        [Parameter(Mandatory)][object]$Object,
        [Parameter(Mandatory)][string]$PropertyName
    )

    if ($null -ne $Object -and $Object.PSObject.Properties[$PropertyName]) {
        return $Object.PSObject.Properties[$PropertyName].Value
    }
    return $null
}

function Assert-ObjectFieldParity {
    param(
        [AllowNull()][object]$Expected,
        [AllowNull()][object]$Actual,
        [Parameter(Mandatory)][string]$FieldLabel,
        [Parameter(Mandatory)][string[]]$Keys
    )

    foreach ($key in $Keys) {
        $expVal = Get-OptionalProperty -Object $Expected -PropertyName $key
        $actVal = Get-OptionalProperty -Object $Actual -PropertyName $key
        if ($expVal -cne $actVal) {
            throw "Parity mismatch in .claude-plugin/marketplace.json for $FieldLabel.$key (expected '$expVal', got '$actVal'). $syncHint"
        }
    }
}

$allowedCopilotLspServerKeys = @(
    'command', 'bash', 'powershell', 'args', 'env', 'cwd',
    'fileExtensions', 'rootUri', 'initializationOptions'
)
$allowedClaudeLspServerKeys = @(
    'command', 'args', 'extensionToLanguage', 'transport', 'env',
    'initializationOptions', 'settings', 'workspaceFolder',
    'startupTimeout', 'shutdownTimeout', 'restartOnCrash', 'maxRestarts'
)

function Assert-ExtensionMapValid {
    param(
        [Parameter(Mandatory)][object]$Map,
        [Parameter(Mandatory)][string]$FieldName,
        [Parameter(Mandatory)][string]$SourcePath
    )

    $props = @($Map.PSObject.Properties)
    if ($props.Count -lt 1) {
        throw "LSP manifest '$SourcePath' must declare at least one entry in '$FieldName'."
    }
    foreach ($p in $props) {
        if ($p.Name -cnotmatch '^\.[A-Za-z0-9._-]+$') {
            throw "Invalid file extension key '$($p.Name)' in '$FieldName' of '$SourcePath'."
        }
        if (-not ($p.Value -is [string]) -or [string]::IsNullOrWhiteSpace($p.Value)) {
            throw "Invalid language ID for extension '$($p.Name)' in '$FieldName' of '$SourcePath'."
        }
    }
}

function Assert-CopilotLspManifestValid {
    param([Parameter(Mandatory)][string]$ManifestPath)

    $doc = Get-Content $ManifestPath -Raw | ConvertFrom-Json
    foreach ($prop in $doc.PSObject.Properties) {
        if ($prop.Name -notin @('$schema', 'lspServers')) {
            throw "Copilot LSP manifest '$ManifestPath' contains unexpected top-level field '$($prop.Name)'."
        }
    }
    $servers = Get-OptionalProperty -Object $doc -PropertyName 'lspServers'
    if ($null -eq $servers) {
        throw "Copilot LSP manifest '$ManifestPath' is missing required top-level 'lspServers' object."
    }
    $serverProps = @($servers.PSObject.Properties)
    if ($serverProps.Count -lt 1) {
        throw "Copilot LSP manifest '$ManifestPath' must define at least one server under 'lspServers'."
    }
    foreach ($sp in $serverProps) {
        if ($sp.Name -cnotmatch '^[A-Za-z0-9_-]+$') {
            throw "Invalid LSP server name '$($sp.Name)' in '$ManifestPath'."
        }
        $cfg = $sp.Value
        foreach ($kp in $cfg.PSObject.Properties) {
            if ($kp.Name -notin $allowedCopilotLspServerKeys) {
                throw "Copilot LSP server '$($sp.Name)' in '$ManifestPath' contains disallowed field '$($kp.Name)'."
            }
        }
        $cmd = Get-OptionalProperty -Object $cfg -PropertyName 'command'
        $bash = Get-OptionalProperty -Object $cfg -PropertyName 'bash'
        $ps = Get-OptionalProperty -Object $cfg -PropertyName 'powershell'
        if ([string]::IsNullOrWhiteSpace($cmd) -and [string]::IsNullOrWhiteSpace($bash) -and [string]::IsNullOrWhiteSpace($ps)) {
            throw "Copilot LSP server '$($sp.Name)' in '$ManifestPath' must specify 'command', 'bash', or 'powershell'."
        }
        $argsProp = $cfg.PSObject.Properties['args']
        if ($null -ne $argsProp -and $null -ne $argsProp.Value) {
            $argsVal = $argsProp.Value
            if (-not ($argsVal -is [System.Array])) {
                throw "Copilot LSP server '$($sp.Name)' in '$ManifestPath' must specify 'args' as an array."
            }
            foreach ($a in $argsVal) {
                if (-not ($a -is [string])) {
                    throw "Copilot LSP server '$($sp.Name)' in '$ManifestPath' has non-string entry in 'args'."
                }
            }
        }
        $extMap = Get-OptionalProperty -Object $cfg -PropertyName 'fileExtensions'
        if ($null -eq $extMap) {
            throw "Copilot LSP server '$($sp.Name)' in '$ManifestPath' is missing required 'fileExtensions'."
        }
        Assert-ExtensionMapValid -Map $extMap -FieldName "lspServers.$($sp.Name).fileExtensions" -SourcePath $ManifestPath
    }
    return $servers
}

function Assert-ClaudeLspManifestValid {
    param([Parameter(Mandatory)][string]$ManifestPath)

    $doc = Get-Content $ManifestPath -Raw | ConvertFrom-Json
    $serverProps = @($doc.PSObject.Properties)
    if ($serverProps.Count -lt 1) {
        throw "Claude Code LSP manifest '$ManifestPath' must define at least one server."
    }
    foreach ($sp in $serverProps) {
        if ($sp.Name -cnotmatch '^[A-Za-z0-9_-]+$') {
            throw "Invalid LSP server name '$($sp.Name)' in '$ManifestPath'."
        }
        $cfg = $sp.Value
        foreach ($kp in $cfg.PSObject.Properties) {
            if ($kp.Name -notin $allowedClaudeLspServerKeys) {
                throw "Claude Code LSP server '$($sp.Name)' in '$ManifestPath' contains disallowed field '$($kp.Name)'."
            }
        }
        $cmd = Get-OptionalProperty -Object $cfg -PropertyName 'command'
        if (-not ($cmd -is [string]) -or [string]::IsNullOrWhiteSpace($cmd)) {
            throw "Claude Code LSP server '$($sp.Name)' in '$ManifestPath' must specify a non-empty 'command'."
        }
        $argsProp = $cfg.PSObject.Properties['args']
        if ($null -ne $argsProp -and $null -ne $argsProp.Value) {
            $argsVal = $argsProp.Value
            if (-not ($argsVal -is [System.Array])) {
                throw "Claude Code LSP server '$($sp.Name)' in '$ManifestPath' must specify 'args' as an array."
            }
            foreach ($a in $argsVal) {
                if (-not ($a -is [string])) {
                    throw "Claude Code LSP server '$($sp.Name)' in '$ManifestPath' has non-string entry in 'args'."
                }
            }
        }
        $extMap = Get-OptionalProperty -Object $cfg -PropertyName 'extensionToLanguage'
        if ($null -eq $extMap) {
            throw "Claude Code LSP server '$($sp.Name)' in '$ManifestPath' is missing required 'extensionToLanguage'."
        }
        Assert-ExtensionMapValid -Map $extMap -FieldName "$($sp.Name).extensionToLanguage" -SourcePath $ManifestPath
    }
    return $doc
}

function Assert-LspManifestParity {
    param(
        [Parameter(Mandatory)][object]$CopilotServers,
        [Parameter(Mandatory)][object]$ClaudeServers,
        [Parameter(Mandatory)][string]$PluginName
    )

    $copilotNames = @($CopilotServers.PSObject.Properties.Name | Sort-Object)
    $claudeNames = @($ClaudeServers.PSObject.Properties.Name | Sort-Object)
    if (($copilotNames -join "`0") -cne ($claudeNames -join "`0")) {
        throw "LSP server names differ between com.github.copilot/lsp.json and .lsp.json for '$PluginName'."
    }
    foreach ($name in $copilotNames) {
        $cp = $CopilotServers.$name
        $cl = $ClaudeServers.$name
        $cpCmd = Get-OptionalProperty -Object $cp -PropertyName 'command'
        if ($cpCmd -and $cpCmd -cne $cl.command) {
            throw "LSP command mismatch for server '$name' in '$PluginName' (Copilot: '$cpCmd', Claude: '$($cl.command)')."
        }
        $cpArgs = @((Get-OptionalProperty -Object $cp -PropertyName 'args') | Where-Object { $null -ne $_ })
        $clArgs = @((Get-OptionalProperty -Object $cl -PropertyName 'args') | Where-Object { $null -ne $_ })
        if (($cpArgs -join "`0") -cne ($clArgs -join "`0")) {
            throw "LSP args mismatch for server '$name' in '$PluginName'."
        }
        $cpExts = @($cp.fileExtensions.PSObject.Properties | Sort-Object Name | ForEach-Object { "$($_.Name)=$($_.Value)" })
        $clExts = @($cl.extensionToLanguage.PSObject.Properties | Sort-Object Name | ForEach-Object { "$($_.Name)=$($_.Value)" })
        if (($cpExts -join "`0") -cne ($clExts -join "`0")) {
            throw "LSP file extension mappings differ between com.github.copilot/lsp.json and .lsp.json for server '$name' in '$PluginName'."
        }
    }
}

$focusedManifestByName = @{}

foreach ($entry in $marketplace.plugins) {
    $isAggregate = (Normalize-RepoRelativePath -PathValue $entry.source) -eq '.'
    $pluginRoot = if ($isAggregate) { $repoRoot } else { Resolve-RepoSubPath -BasePath $repoRoot -RelativePath $entry.source }
    $pluginRootFull = [System.IO.Path]::GetFullPath($pluginRoot).TrimEnd([System.IO.Path]::DirectorySeparatorChar, [System.IO.Path]::AltDirectorySeparatorChar)
    $manifest = Get-Content (Join-Path $pluginRoot 'plugin.json') -Raw | ConvertFrom-Json
    if ($manifest.name -cne $entry.name) {
        throw "Marketplace name '$($entry.name)' does not match manifest '$($manifest.name)'."
    }
    if ($manifest.version -cne $entry.version) {
        throw "Version mismatch for $($entry.name): marketplace $($entry.version), manifest $($manifest.version)."
    }

    if ($isAggregate) {
        $rootSchema = Get-OptionalProperty -Object $manifest -PropertyName '$schema'
        if ($rootSchema -and $rootSchema -match 'agent-plugins\.org') {
            throw "Root aggregate plugin.json must remain in legacy Copilot format without an Agent Plugins `$schema (found '$rootSchema')."
        }
        foreach ($skillsPath in $manifest.skills) {
            $resolvedSkillsPath = Resolve-RepoSubPath -BasePath $pluginRoot -RelativePath $skillsPath
            if (-not (Test-Path $resolvedSkillsPath)) {
                throw "Missing skills path '$skillsPath' for $($entry.name)."
            }
        }
        $aggregateLsp = Get-OptionalProperty -Object $manifest -PropertyName 'lspServers'
        if ($null -ne $aggregateLsp) {
            if ($aggregateLsp -is [string]) {
                $resolvedAggregateLsp = Resolve-RepoSubPath -BasePath $pluginRoot -RelativePath $aggregateLsp
                if (-not (Test-Path $resolvedAggregateLsp -PathType Leaf)) {
                    throw "Missing aggregate lspServers file '$aggregateLsp' for $($entry.name)."
                }
                [void](Assert-CopilotLspManifestValid -ManifestPath $resolvedAggregateLsp)
            } elseif (-not ($aggregateLsp -is [pscustomobject])) {
                throw "Aggregate plugin '$($entry.name)' lspServers must be a file path string or inline object."
            }
        }
    } else {
        $focusedManifestByName[$entry.name] = $manifest
        $schemaValue = Get-OptionalProperty -Object $manifest -PropertyName '$schema'
        if ($schemaValue -cne $agentPluginsSchema) {
            throw "Focused plugin '$($entry.name)' must declare `$schema '$agentPluginsSchema' (found '$schemaValue')."
        }
        foreach ($prop in $manifest.PSObject.Properties) {
            if ($prop.Name -notin $allowedAgentPluginKeys) {
                throw "Focused plugin '$($entry.name)' contains disallowed Agent Plugins 1.0 top-level field '$($prop.Name)'."
            }
        }
        if (-not (Test-AgentPluginName -Name $manifest.name)) {
            throw "Focused plugin name '$($manifest.name)' violates Agent Plugins 1.0 naming rules."
        }

        $skillsDir = Join-Path $pluginRoot 'skills'
        if (-not (Test-Path $skillsDir -PathType Container)) {
            throw "Focused plugin '$($entry.name)' is missing required 'skills/' directory."
        }
        $discoveredSkills = @(
            Get-ChildItem $skillsDir -Directory |
                Where-Object { Test-Path (Join-Path $_.FullName 'SKILL.md') -PathType Leaf }
        )
        if ($discoveredSkills.Count -lt 1) {
            throw "Focused plugin '$($entry.name)' must contain at least one <skill>/SKILL.md under 'skills/'."
        }

        $readmePath = Join-Path $pluginRoot 'README.md'
        $readme = Get-Content $readmePath -Raw
        if ($readme -notmatch '\*\*Version:\*\*\s+([0-9]+\.[0-9]+\.[0-9]+)') {
            throw "Missing README version for $($entry.name)."
        }
        if ($Matches[1] -cne $manifest.version) {
            throw "README version mismatch for $($entry.name): README $($Matches[1]), manifest $($manifest.version)."
        }

        $copilotLspPath = Join-Path $pluginRoot 'com.github.copilot' 'lsp.json'
        $claudeLspPath = Join-Path $pluginRoot '.lsp.json'
        $copilotServers = $null
        $claudeServers = $null
        if (Test-Path $copilotLspPath -PathType Leaf) {
            $copilotServers = Assert-CopilotLspManifestValid -ManifestPath $copilotLspPath
        }
        if (Test-Path $claudeLspPath -PathType Leaf) {
            $claudeServers = Assert-ClaudeLspManifestValid -ManifestPath $claudeLspPath
        }
        if ($null -ne $copilotServers -and $null -ne $claudeServers) {
            Assert-LspManifestParity -CopilotServers $copilotServers -ClaudeServers $claudeServers -PluginName $entry.name
        }
    }
}

foreach ($skill in Get-ChildItem $repoRoot -Recurse -Filter 'SKILL.md' -File | Where-Object { $_.FullName -notmatch $ignoredDirPattern }) {
    $content = Get-Content $skill.FullName -Raw
    if ($content -notmatch '\A---\r?\n(?s:(.*?))\r?\n---\r?\n') {
        throw "Missing YAML frontmatter: $($skill.FullName)"
    }
    $frontmatter = $Matches[1]
    if ($frontmatter -notmatch '(?m)^name:\s*(.+?)\s*$') {
        throw "Invalid or missing skill name: $($skill.FullName)"
    }
    $skillName = $Matches[1].Trim().Trim('"', "'")
    if ($skillName.Length -lt 1 -or $skillName.Length -gt 64 -or $skillName -cnotmatch '^[a-z0-9]+(?:-[a-z0-9]+)*$') {
        throw "Skill frontmatter name '$skillName' violates Agent Skills naming rules (1-64 chars, lowercase kebab-case): $($skill.FullName)"
    }
    if ($skillName -cne $skill.Directory.Name) {
        throw "Skill frontmatter name '$skillName' does not match directory '$($skill.Directory.Name)': $($skill.FullName)"
    }
    if ($frontmatter -notmatch '(?m)^description:\s*(.+?)\s*$') {
        throw "Missing skill description: $($skill.FullName)"
    }
    $skillDescription = $Matches[1].Trim().Trim('"', "'")
    if ($skillDescription.Length -lt 1 -or $skillDescription.Length -gt 1024) {
        throw "Skill frontmatter description must be 1-1024 characters (got $($skillDescription.Length)): $($skill.FullName)"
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
$aggregateEntry = @($marketplace.plugins | Where-Object { (Normalize-RepoRelativePath -PathValue $_.source) -eq '.' })
if ($aggregateEntry.Count -ne 1) {
    throw "Expected exactly one aggregate plugin (source '.') in the marketplace; found $($aggregateEntry.Count)."
}
$aggregateManifest = Get-Content (Join-Path $repoRoot 'plugin.json') -Raw | ConvertFrom-Json
$aggregateSkillPaths = @($aggregateManifest.skills | ForEach-Object { Normalize-RepoRelativePath -PathValue $_ })
$focusedCanonicalEntries = @($marketplace.plugins | Where-Object { (Normalize-RepoRelativePath -PathValue $_.source) -ne '.' })
$focusedSkillPaths = @(
    $focusedCanonicalEntries |
        ForEach-Object { "$(Normalize-RepoRelativePath -PathValue $_.source)/skills" }
)
$missingFromAggregate = @($focusedSkillPaths | Where-Object { $_ -notin $aggregateSkillPaths })
$extraInAggregate = @($aggregateSkillPaths | Where-Object { $_ -notin $focusedSkillPaths })
if ($missingFromAggregate -or $extraInAggregate) {
    throw ("Aggregate plugin skills must equal the union of focused plugin skills. " +
        "Missing: $($missingFromAggregate -join ', '); Unexpected: $($extraInAggregate -join ', ').")
}

# Cross-harness catalog checks (.claude-plugin/marketplace.json).
$strayClaudePluginManifests = @(
    Get-ChildItem $pluginBaseDir -Recurse -Filter 'plugin.json' -File |
        Where-Object { $_.Directory.Name -ceq '.claude-plugin' }
)
if ($strayClaudePluginManifests.Count -gt 0) {
    $paths = ($strayClaudePluginManifests | ForEach-Object { $_.FullName }) -join ', '
    throw "Per-plugin .claude-plugin/plugin.json files are disallowed (Claude reads entries from .claude-plugin/marketplace.json): $paths"
}

$claudeMarketplacePath = Join-Path $repoRoot '.claude-plugin' 'marketplace.json'
if (-not (Test-Path $claudeMarketplacePath -PathType Leaf)) {
    throw "Missing cross-harness catalog '.claude-plugin/marketplace.json'. $syncHint"
}
$claudeMarketplace = Get-Content $claudeMarketplacePath -Raw | ConvertFrom-Json

if ($claudeMarketplace.name -cne $marketplace.name) {
    throw "Parity mismatch in .claude-plugin/marketplace.json for name (expected '$($marketplace.name)', got '$($claudeMarketplace.name)'). $syncHint"
}
Assert-ObjectFieldParity -Expected $marketplace.owner -Actual $claudeMarketplace.owner -FieldLabel 'owner' -Keys @('name', 'email')
Assert-ObjectFieldParity -Expected $marketplace.metadata -Actual $claudeMarketplace.metadata -FieldLabel 'metadata' -Keys @('description', 'version')

$claudePlugins = @($claudeMarketplace.plugins)
$claudeByName = @{}
foreach ($cEntry in $claudePlugins) {
    if ([string]::IsNullOrWhiteSpace($cEntry.source)) {
        throw "Empty source for '$($cEntry.name)' in .claude-plugin/marketplace.json. $syncHint"
    }
    if ($cEntry.source.Contains('\')) {
        throw "Backslash in .claude-plugin/marketplace.json source '$($cEntry.source)' for '$($cEntry.name)'. $syncHint"
    }
    if ($cEntry.source -match '(^|/)\.\.(/|$)') {
        throw "Parent traversal in .claude-plugin/marketplace.json source '$($cEntry.source)' for '$($cEntry.name)'. $syncHint"
    }
    if ((Normalize-RepoRelativePath -PathValue $cEntry.source) -eq '.' -or $cEntry.name -ceq $aggregateEntry[0].name) {
        throw "Root aggregate plugin '$($cEntry.name)' must not appear in .claude-plugin/marketplace.json. $syncHint"
    }
    if (-not $cEntry.source.StartsWith('./')) {
        throw "Source '$($cEntry.source)' for '$($cEntry.name)' in .claude-plugin/marketplace.json must start with './'. $syncHint"
    }
    $resolvedClaudeSource = Resolve-RepoSubPath -BasePath $repoRoot -RelativePath $cEntry.source
    if (-not (Test-Path $resolvedClaudeSource -PathType Container)) {
        throw "Source directory '$($cEntry.source)' for '$($cEntry.name)' in .claude-plugin/marketplace.json does not exist."
    }
    if ($claudeByName.ContainsKey($cEntry.name)) {
        throw "Duplicate plugin '$($cEntry.name)' in .claude-plugin/marketplace.json. $syncHint"
    }
    $claudeByName[$cEntry.name] = $cEntry
}

if ($claudePlugins.Count -ne $focusedCanonicalEntries.Count) {
    throw "Plugin count mismatch in .claude-plugin/marketplace.json (expected $($focusedCanonicalEntries.Count), got $($claudePlugins.Count)). $syncHint"
}

foreach ($fEntry in $focusedCanonicalEntries) {
    if (-not $claudeByName.ContainsKey($fEntry.name)) {
        throw "Focused plugin '$($fEntry.name)' is missing from .claude-plugin/marketplace.json. $syncHint"
    }
    $cEntry = $claudeByName[$fEntry.name]
    $expectedSource = "./$(Normalize-RepoRelativePath -PathValue $fEntry.source)"
    if ($cEntry.source -cne $expectedSource) {
        throw "Source mismatch for '$($fEntry.name)' in .claude-plugin/marketplace.json (expected '$expectedSource', got '$($cEntry.source)'). $syncHint"
    }
    if ($cEntry.version -cne $fEntry.version) {
        throw "Version mismatch for '$($fEntry.name)' in .claude-plugin/marketplace.json (expected '$($fEntry.version)', got '$($cEntry.version)'). $syncHint"
    }
    if ($cEntry.description -cne $fEntry.description) {
        throw "Description mismatch for '$($fEntry.name)' in .claude-plugin/marketplace.json. $syncHint"
    }

    $fManifest = $focusedManifestByName[$fEntry.name]
    Assert-ObjectFieldParity -Expected (Get-OptionalProperty -Object $fManifest -PropertyName 'author') `
        -Actual (Get-OptionalProperty -Object $cEntry -PropertyName 'author') `
        -FieldLabel "plugins[$($fEntry.name)].author" -Keys @('name', 'email', 'url')

    foreach ($scalarField in @('homepage', 'repository', 'license')) {
        $expScalar = Get-OptionalProperty -Object $fManifest -PropertyName $scalarField
        $actScalar = Get-OptionalProperty -Object $cEntry -PropertyName $scalarField
        if ($expScalar -cne $actScalar) {
            throw "Field '$scalarField' mismatch for '$($fEntry.name)' in .claude-plugin/marketplace.json (expected '$expScalar', got '$actScalar'). $syncHint"
        }
    }

    $expKeywords = @((Get-OptionalProperty -Object $fManifest -PropertyName 'keywords') | Where-Object { $null -ne $_ })
    $actKeywords = @((Get-OptionalProperty -Object $cEntry -PropertyName 'keywords') | Where-Object { $null -ne $_ })
    if (($expKeywords -join "`0") -cne ($actKeywords -join "`0")) {
        throw "Keywords mismatch for '$($fEntry.name)' in .claude-plugin/marketplace.json. $syncHint"
    }
}

$docsRoot = Join-Path $repoRoot 'docs'
$docsSitePattern = '^_site(?:[/\\]|$)'
foreach ($docFile in @('index.md', 'installation.md', 'contributing.md', 'docfx.json', 'toc.yml', 'robots.txt', 'template/public/main.js')) {
    if (-not (Test-Path (Join-Path $docsRoot $docFile))) {
        throw "Missing documentation site file: docs/$docFile"
    }
}

$assetsRoot = Join-Path $repoRoot 'assets'
foreach ($assetFile in @('logo.svg', 'favicon.svg', 'favicon.ico', 'apple-touch-icon.png', 'social-preview.svg', 'social-preview.png')) {
    if (-not (Test-Path (Join-Path $assetsRoot $assetFile))) {
        throw "Missing documentation brand asset: assets/$assetFile"
    }
}
if (Test-Path (Join-Path $assetsRoot 'icon.svg')) {
    throw 'Legacy brand asset should be removed: assets/icon.svg (replaced by assets/logo.svg and assets/favicon.svg)'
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

