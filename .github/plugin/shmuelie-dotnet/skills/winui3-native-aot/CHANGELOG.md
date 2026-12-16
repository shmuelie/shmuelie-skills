# Changelog — winui3-native-aot

Notable changes to the **winui3-native-aot** skill. Repository-wide and
marketplace history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-16

### Added
- Initial skill: WinUI 3 Native AOT analyzer guardrails, self-contained
  WinAppSDK requirement, CsWinRT `partial` discipline, zero-reflection
  replacements (`System.Text.Json`, rule-based validation, explicit `IMessenger`,
  `Host.CreateEmptyApplicationBuilder`), `DisplayArea.FindAll()` workaround,
  Windows Community Toolkit AOT compatibility matrix, `vcvarsall` + `vswhere`
  linking, `.appxsym` PDB parity, and runtime `HasCLR=False` / zero-CoreCLR
  verification (#71).
