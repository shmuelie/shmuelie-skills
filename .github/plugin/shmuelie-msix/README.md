# shmuelie-msix

MSIX packaging lifecycle, servicing tasks, visual icon assets, and loose-file
or remote deployment scripts.

**Version:** 1.0.3

## Install

```text
copilot plugin marketplace add shmuelie/shmuelie-skills
copilot plugin install shmuelie-msix@shmuelie-skills
```

Update or remove:

```text
copilot plugin update shmuelie-msix
copilot plugin uninstall shmuelie-msix
```

## Skills

### msix-servicing

MSIX install/update deployment tasks and full-trust `ServicingComplete`
registration, with activation boundaries, idempotent migrations, foreground
recovery, and qualified loose-registration verification.

### icon-assets

Application and package icon creation: MSIX visual asset sets (sizes,
targetsize/altform-unplated/altform-lightunplated naming, loose-layout
`CopyToOutputDirectory` rules, and 96×96 toast logos), the 7 Partner Center
Store listing artwork sizes, NuGet `PackageIcon` wiring, web favicons, Fluent
and Material design guidelines, and SVG-to-PNG/ICO generation approaches.

### deploy-scripts

`Deploy.ps1` patterns: MSBuild auto-detection via `vswhere`, architecture
detection, clean AppX staging and loose-file layout assembly, Release Native AOT
`.msix` extraction + `Add-AppxPackage -Register`, upstream
`Microsoft.Windows.SDK.BuildTools.MSIX` compiled tasks, `LocalCache` state
preservation when swapping installs, `WinAppDeployCmd` remote deployment, and
ADB for Android.

## Changelog

Each skill has its own `CHANGELOG.md`; marketplace-wide history is in the
[repository changelog](../../../CHANGELOG.md).
