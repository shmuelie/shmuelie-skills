# Changelog — dsc-v3-resources

Notable changes to the **dsc-v3-resources** skill. Repository-wide and
marketplace history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-25

### Added
- Documented the bundled `@libredsc/dsc-language-server` LSP server
  prerequisite and capabilities for authoring DSC v3 configuration documents
  (#123).
- Documented DSC v3.3.0 discovery, manifest, and `C:\ProgramData\dsc\dsc.settings.json`
  gotchas (`DSC_RESOURCE_PATH` hiding built-ins, individual `*.dsc.resource.json`
  files vs. bundles, top-level `resourcePath` + fresh `DirectorySecurity` ACL
  remediation for the `0x500C0006` write-mask check, and CLI-transport default
  without `"jsonrpc"`), reliable `dsc.exe` CLI invocation (`--file -`,
  `--required-version`, Windows PowerShell 5.1 `--parameters-file` workaround,
  and stripping PowerShell 7 `PSModulePath` entries before spawning Windows
  PowerShell 5.1), Task Scheduler principal SID canonicalization, class-based
  DSC `DscResourcesToExport` manifest detection, and WinGet/AppInstaller
  `0x80073D02` dependency filtering + safe `WindowsApps` alias probing (#127).

## 2026-12-21

### Added
- Documented the DSC v3 `resourceDiscovery: DuringDeployment` +
  `Microsoft.DSC/Include` discovery performance cliff (>75% apply time, double
  `beforeState`/`afterState` child passes), trace-log profiling buckets, and
  mitigations (narrow `DuringDeployment` scoping, batching homogeneous items
  into multi-item resources, separating discovery latency from execution
  failures) (#95).
- Initial skill: Native AOT command-based DSC v3 resource architecture
  (fast-path `dsc` subcommand, user-context execution, composable resource
  granularity), source-generated JSON + `JsonSchemaExporter` Draft 2020-12
  `schema.command`, atomic `Mutex`-guarded config writes, MSIX root
  `*.dsc.resource.json` auto-discovery (`Microsoft.Windows.Appx/Discover`),
  offline `Corvus.Text.Json.Validator` schema conformance, PowerShell adapter
  pretest gotchas (`implementsPretest: false`, `Set()` pretest guard,
  camelCase properties), YAML leading-`[` expression trap, and build-time
  `.psm1` assembly for class-based PowerShell DSC modules (#84).
