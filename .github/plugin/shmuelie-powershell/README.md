# shmuelie-powershell

PowerShell engineering: safe cmdlets, interactive PSReadLine profiles,
PowerShell Gallery releases, and Microsoft DSC v3 resources.

**Version:** 1.3.0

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
`<disabledPackageSources>` inheritance, dot-sourced `param()` clobbering and
`AllScope` global avoidance, and preview-then-apply verification.

### powershell-profile

PowerShell profile engineering: profile architecture, PSReadLine configuration,
prompt customization, argument completers, PSReadLine predictors (and gating
expensive ones), versioned side-by-side module deployment, and terminal-mode
recovery after a crashed TUI. Covers profile global scoping (`AllScope`
collision hazards, dot-sourced `param()` clobbering, and loaded-profile AST
guard tests), completion caching, shell/shim launch boundaries,
managed-configuration link ownership, shared snapshot caching, terminal status
reporting, and `Get-InstalledPSResource -Path` for custom module directories.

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

## Bundled LSP server (`dsc-language-server`)

This plugin bundles Language Server Protocol (LSP) configuration for
[`@libredsc/dsc-language-server`](https://github.com/LibreDsc/dsc-vscode-completion/tree/main/server)
so supported harnesses automatically provide DSC v3 configuration diagnostics,
schema checks, and hover/expression intelligence:

- **GitHub Copilot CLI:** configured via `com.github.copilot/lsp.json` (and
  wired in the root aggregate `plugin.json`). Verify with `copilot lsp list` or
  `/lsp test dsc`.
- **Claude Code:** configured via `.lsp.json` (auto-discovered at the plugin
  root). Note that Claude Code assigns one LSP server per file extension when
  multiple plugins claim `.yaml`, `.yml`, or `.json`.
- **Extension mapping:** both harnesses match only the final file extension, so
  the manifests map `.yaml`, `.yml`, and `.json`. `dsc-language-server`
  self-filters to DSC configuration documents (`*.dsc.yaml`, `*.dsc.yml`,
  `*.dsc.json`, `*.dsc.config.*`, or files declaring a DSC configuration
  `$schema`) and remains silent on ordinary YAML/JSON files.

### Prerequisites

Install Node.js 22+, ensure `dsc` is on `PATH`, and install the language server
globally:

```text
npm install -g @libredsc/dsc-language-server
dsc-language-server --version
```

If `dsc-language-server` is not installed on `PATH`, all plugin skills still
load normally; only the `dsc` LSP server remains unavailable until installed.

## Changelog

Each skill has its own `CHANGELOG.md`; marketplace-wide history is in the
[repository changelog](../../../CHANGELOG.md).
