# shmuelie-powershell

PowerShell engineering: safe cmdlets, interactive PSReadLine profiles,
PowerShell Gallery releases, and Microsoft DSC v3 resources.

**Version:** 1.1.1

## Install

```text
copilot plugin marketplace add shmuelie/shmuelie-skills
copilot plugin install shmuelie-powershell@shmuelie-skills
```

Update or remove:

```text
copilot plugin update shmuelie-powershell
copilot plugin uninstall shmuelie-powershell
```

## Skills

### powershell-scripting

Idiomatic PowerShell for destructive and bulk scripts: `SupportsShouldProcess` +
`ConfirmImpact`, native `-WhatIf`/`-Confirm` instead of custom `-Execute` or
typed-`yes` gates, per-operation `$PSCmdlet.ShouldProcess`, anti-patterns to
replace, parameter-prefix compatibility checks when evolving parameter
surfaces, Windows PowerShell 5.1 Windows-1252 ASCII parsing, multiline `\s+`
regex backtracking avoidance, deterministic Pester CI sharding, `NuGet.Config`
`<disabledPackageSources>` inheritance, and preview-then-apply verification.

### powershell-profile

PowerShell profile engineering: profile architecture, PSReadLine configuration,
prompt customization, argument completers, PSReadLine predictors (and gating
expensive ones), versioned side-by-side module deployment, and terminal-mode
recovery after a crashed TUI. Covers completion caching, shell/shim launch
boundaries, managed-configuration link ownership, shared snapshot caching,
terminal status reporting, and `Get-InstalledPSResource -Path` for custom
module directories.

### powershell-gallery-publishing

Publish PowerShell modules to the PowerShell Gallery from a tag-triggered GitHub
Actions workflow: `<Module>-vX.Y.Z` release tags with a tag-vs-manifest version
check, glob-scoped API keys behind a named environment, cutting a release, the
"no tag workflows when more than three tags are pushed at once" gotcha, and
first-come module-name reservation.

### dsc-v3-resources

Microsoft DSC v3 command-based and PowerShell-adapted resources: Native AOT
fast-path `dsc` subcommands, user-context `%APPDATA%`/MSIX redirection,
composable resource granularity, `JsonSchemaExporter` Draft 2020-12
`schema.command`, atomic `Mutex`-guarded writes, MSIX root
`*.dsc.resource.json` auto-discovery (`Microsoft.Windows.Appx/Discover`),
offline `Corvus.Text.Json.Validator` schema conformance, PowerShell adapter
pretest gotchas (`implementsPretest: false`, `Set()` pretest guard, camelCase
properties), YAML leading-`[` expression trap, build-time `.psm1` assembly,
`resourceDiscovery: DuringDeployment` + `Microsoft.DSC/Include` discovery
bottleneck profiling and mitigations, and DSC v3.3.0 settings/ACL, CLI
invocation, PowerShell 5.1/7 interop, Task Scheduler SID canonicalization, and
AppInstaller bootstrap gotchas.

## Changelog

Each skill has its own `CHANGELOG.md`; marketplace-wide history is in the
[repository changelog](../../../CHANGELOG.md).
