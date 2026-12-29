# Changelog — powershell-scripting

Notable changes to the **powershell-scripting** skill. Repository-wide and
marketplace history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-28

### Added
- Documented dot-sourced top-level `param(...)` caller-variable clobbering and
  avoiding `AllScope` on shared globals, cross-referencing `powershell-profile`
  for the loaded-profile + AST collision guard test (#155, #160).

## 2026-12-21

### Added
- Documented the Windows PowerShell 5.1 UTF-8 no-BOM / Windows-1252 ASCII
  parsing trap, catastrophic multiline `\s+` regex backtracking and linear
  line-scanning fix, deterministic Pester `Describe`-block CI sharding with
  parallel module builds, and `NuGet.Config` `<disabledPackageSources>`
  inheritance gotcha (#86).

## 2026-12-09

### Added
- Parameter-prefix compatibility guidance when adding optional parameters,
  covering cross-parameter-set prefix collisions, non-conflicting names vs.
  explicit compatibility `[Alias(...)]`, scoping intentional short forms vs.
  incidental truncations, and a before/after binder probe verified on
  PowerShell 7.7.1 and Windows PowerShell 5.1.26735.1000 (#61).

## 2026-08-02

### Added
- Initial skill: idiomatic PowerShell for destructive and bulk scripts —
  `SupportsShouldProcess` + `ConfirmImpact`, native `-WhatIf`/`-Confirm` instead of
  custom `-Execute`/typed-`yes` gates, per-operation `$PSCmdlet.ShouldProcess`,
  anti-patterns to replace, and preview-then-apply verification.
