# Changelog — msix-store-submission

Notable changes to the **msix-store-submission** skill. Repository-wide and
marketplace history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-25

### Added
- Clarified that Store release notes (`store/release-notes/vX.Y.Z.txt`) and
  Store listing copy must stay end-user-focused and exclude build, packaging,
  and implementation internals (such as Native AOT / NAOT, manifest tweaks,
  `.appxsym` PDBs, and CI changes) via `<!-- internal -->` in `CHANGELOG.md`,
  keeping technical details in `notesForCertification` (#136).
- Documented Partner Center app name availability rules (no generic phrase
  blocklist, case-insensitive whitespace-normalized `Application`-scope
  matching across draft/hidden/secondary/add-on reservations), the ~20-minute
  temporary hold after failed app creation attempts, and the App Installer
  Store protocol URI (`ms-windows-store://pdp/?ProductId=9NBLGGH4NNS1`) (#130).

## 2026-12-23

### Added
- Documented `uap17:UpdateWhileInUse=defer`, `uap10:TrustLevel="mediumIL"`,
  `uap10:RuntimeBehavior="packagedClassicApp"`, `AppListEntry="none"` for CLI
  apps, Native AOT console `Exe` MSIX packaging (`IncludePublishItemsOutputGroup`
  + tool-only `Microsoft.WindowsAppSDK.Base` + `DefaultItemExcludes`),
  `.msixupload` entry-count verification (`1` `.msixbundle` + `2` `.appxsym`),
  paginated prior-release baseline + `IS_LATEST_STABLE` detection, Store
  `winget install --id <StoreProductId> --source msstore` documentation, and
  cross-reference to direct Partner Center Submission API automation in
  `store-listing-automation` (#125).

### Changed
- Updated `PhonePublisherId` guidance to require the real Partner Center
  publisher GUID matching `CN=<PublisherGuid>` instead of an all-zeros
  placeholder, and documented avoiding duplicate `.scale-100.png` MakePri
  icon candidates (#125).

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
