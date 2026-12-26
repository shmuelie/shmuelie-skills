# Changelog — winui3-native-aot

Notable changes to the **winui3-native-aot** skill. Repository-wide and
marketplace history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-25

### Added
- Documented rooting full transitive assembly graphs and type-forwarded
  cryptography types for reflection-heavy third-party SDKs (such as
  `Microsoft.DevTunnels` / SSH transport stacks), Release Native AOT end-to-end
  transport verification, and preventing silent infinite retry loops /
  false-positive active UI states on deterministic AOT exceptions (#128).

## 2026-12-21

### Added
- Documented the `ComboBox.ItemsSource = string[]` runtime Native AOT crash
  (`0xc000027b` / `E_INVALIDARG`) and `<ComboBoxItem>` fix (#78).
- Documented full Native AOT binary/PDB source-path stripping (`Deterministic`,
  `PathMap`, `ContinuousIntegrationBuild`, `/PDBALTPATH:%_PDB%`) with leak
  verification, adjacent native sidecar DLL bundling (`msalruntime.dll`),
  `Vecc.YamlDotNet.Analyzers.StaticGenerator`, `windows-11-arm` native ARM64
  linking, and cross-reference to `winui3-community-toolkit` (#78, #81).

## 2026-12-16

### Added
- Initial skill: WinUI 3 Native AOT analyzer guardrails, self-contained
  WinAppSDK requirement, CsWinRT `partial` discipline, zero-reflection
  replacements (`System.Text.Json`, rule-based validation, explicit `IMessenger`,
  `Host.CreateEmptyApplicationBuilder`), `DisplayArea.FindAll()` workaround,
  Windows Community Toolkit AOT compatibility matrix, `vcvarsall` + `vswhere`
  linking, `.appxsym` PDB parity, and runtime `HasCLR=False` / zero-CoreCLR
  verification (#71).
