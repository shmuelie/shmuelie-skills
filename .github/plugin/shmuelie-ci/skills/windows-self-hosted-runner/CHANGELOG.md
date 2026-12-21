# Changelog - windows-self-hosted-runner

Notable changes to the **windows-self-hosted-runner** skill. Repository-wide and
marketplace history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-21

### Added
- Documented hybrid Linux/Windows CI offloading (running DocFX and
  `-p:EnableWindowsTargeting=true` metadata/doc tests on Linux runners while
  keeping Native AOT/MSIX/Windows-runtime jobs on Windows) and GitHub-hosted
  `windows-2025` (`VC.Tools.ARM64`) / `windows-11-arm` split patterns (#87).

### Changed
- Added cross-reference to the new `docfx-sites` skill for DocFX site setup and
  GitHub Pages workflows (#94).

## 2026-09-11

### Added
- Initial skill for bootstrapping a Windows self-hosted GitHub Actions runner on
  a clean released VM image, selecting workload-compatible SDK and native tools,
  discovering and validating the actual service identity, handling
  service-account SDK permission failures, separating lifecycle readiness
  stages, protecting short-lived registration credentials, and performing
  created-resource-only rollback.
