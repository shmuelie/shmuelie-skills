# Changelog — powershell-profile

Notable changes to the **powershell-profile** skill. Repository-wide and
marketplace history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-28

### Added
- Documented `AllScope` global variable collisions (`Constant,AllScope` /
  `ReadOnly,AllScope` breaking local shadowing and mutable `AllScope` silent
  clobbering), the non-`AllScope` `-Scope Global -Option Constant`/`ReadOnly`
  pattern, dot-sourced top-level `param(...)` caller-variable clobbering, and a
  loaded-profile + PowerShell AST guard test to catch collisions missed under
  `-NoProfile` (#155, #160).

### Changed
- Reconciled the `ForEach-Object -Parallel` `AllScope` note to discourage
  `Constant,AllScope` in favor of `-Scope Global -Option Constant` (#155, #160).

## 2026-12-09

### Added
- Documented that `Microsoft.PowerShell.PSResourceGet`'s
  `Get-InstalledPSResource` (`Get-PSResource`) ignores `$env:PSModulePath`
  (including `powershell.config.json` entries), contrasting `Get-Module
  -ListAvailable` with explicit `Get-InstalledPSResource -Path <dir>` (#62).

## 2026-09-11

### Added
- Validated Windows Terminal directory reporting and origin-scoped popup
  suppression before shared cache/status reads or writes, with control-safe
  payload fixtures and lifetime-qualified owner identities.
- Lifetime-qualified shared cache identities, lock-scoped read/compare/write,
  and atomic snapshot publication guidance, with a disposable lab covering
  restart, PID reuse, concurrent writers, timeout, abandonment, and cleanup.
- Ownership-preserving configuration guidance covering link/relative-target
  inspection, isolated writer probes, non-overwriting backups, explicit drift
  review, and broken-link recovery without discarding unresolved settings.
- Launch-boundary guidance distinguishing shell command resolution, native
  process creation, command shims, launcher/child exit behavior, and isolated
  toolchain environments.

### Fixed
- Replaced per-startup CLI version probes for completion-cache validation with
  application discovery, executable/cache timestamps, and a configurable maximum
  age. Added missing-tool, generator-failure, source-identity, and safe-cache
  guidance plus explicit cache-hit and cache-miss expectations.

## 2026-08-03

### Added
- Initial skill: PowerShell profile architecture, PSReadLine configuration, prompt
  customization, argument completers and PSReadLine predictors, versioned
  side-by-side module deployment, and terminal-mode recovery.

### Changed
- Generalized to public tooling: removed internal build-environment,
  orchestration-CLI, and private cmdlet references in favor of portable examples.
