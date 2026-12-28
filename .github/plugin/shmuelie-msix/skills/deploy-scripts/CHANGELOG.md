# Changelog — deploy-scripts

Notable changes to the **deploy-scripts** skill. Repository-wide and
marketplace history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-27

### Added
- Release Native AOT local loose-registration pattern (build verified `.msix`,
  extract to `%LOCALAPPDATA%\Programs\<AppName>` outside `bin/`/`obj/`, and
  register with `Add-AppxPackage -Register`) and preference for upstream
  `Microsoft.Windows.SDK.BuildTools.MSIX.dll` compiled tasks
  (`WinAppSdkGenerateAppxSymbolPackage`, `WinAppSdkMakeAppxBundle`) over raw
  `MakeAppx.exe` `<Exec>` wrappers (#144).

## 2026-12-16

### Added
- MSIX staging-directory cleanup before `makeappx` to prevent stale payload
  contamination and `LocalCache` backup/restore guidance when swapping between
  loose-registered dev installs and packaged installs (#75).

## 2026-03-21

### Added
- Initial skill: `Deploy.ps1` patterns — MSBuild auto-detection via `vswhere`,
  architecture detection, AppX loose-file layout assembly,
  `Add-AppxPackage -Register`, `WinAppDeployCmd` remote deployment, and ADB for
  Android.
