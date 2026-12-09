# Changelog — powershell-scripting

Notable changes to the **powershell-scripting** skill. Repository-wide and
marketplace history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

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
