# Changelog — msix-store-submission

Notable changes to the **msix-store-submission** skill. Repository-wide and
marketplace history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-21

### Added
- Documented `GenerateAppInstallerFile=false` / `GenerateTestArtifacts=false`,
  3-way tag/csproj/manifest version validation, `<= 1,500`-char Store release
  notes (`store/release-notes/vX.Y.Z.txt`), `.msixupload` + `SHA256SUMS.txt` +
  `actions/attest-build-provenance`, full Native AOT `/PDBALTPATH:%_PDB%`
  source-path leak verification, WACK (`AppCertKit`) + clean-VM validation,
  GitHub Actions `retention-days` storage trap, pre-public compliance checklist
  (Privacy Policy URL, `SECURITY.md`, capability justifications, non-prod
  gating, OAuth/history audit), Store vs. `winget-pkgs` signing matrix, and
  cross-reference to `store-listing-automation` (#82, #83).

## 2026-12-16

### Added
- Unsigned MSIX publisher rule (never append the unsigned OID), `uint16`
  date-versioning (`Year.MMdd.HHmm.0`) with anchored case-sensitive manifest
  substitution, RID-gated `SelfContained` + .NET 9/10 restore nuance, Native
  AOT `.appxsym` publish-PDB parity, `ContinuousIntegrationBuild=true`,
  `THIRD-PARTY-NOTICES.txt` bundling, and hardened CI workflow permissions and
  concurrency (#74).

## 2026-07-20

### Added
- Installer parity section (file-type associations, App Paths, context menus, PATH
  via execution aliases when migrating from Inno Setup/MSI) and a VM testing
  section (signing, `-AllowUnsigned`, Developer Mode).

## 2026-05-10

### Added
- Initial skill: Microsoft Store submission for any MSIX app — Partner Center
  identity alignment, signing configuration, self-contained packaging with
  framework-dependency stripping, 4-part versioning, solution platform locking,
  and a CI/CD workflow.
