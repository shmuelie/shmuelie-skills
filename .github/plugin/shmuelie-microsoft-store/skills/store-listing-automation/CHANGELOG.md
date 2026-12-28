# Changelog — store-listing-automation

Notable changes to the **store-listing-automation** skill. Repository-wide and
marketplace history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-27

### Added
- Explicitly highlighted Windows PowerShell 5.1 mojibake rendering (`â€”`) in
  regenerated screenshot/asset scripts (`New-StoreScreenshots.ps1`) when
  non-ASCII UTF-8 literals lack a UTF-8 BOM, and requiring visual PNG
  inspection after regeneration (#147).

## 2026-12-25

### Added
- Documented end-user Store copy rules prohibiting internal engineering,
  compilation, framework, and packaging jargon (such as Native AOT / NAOT,
  WinUI, Windows App SDK, MSIX, self-contained, and CI/refactor details) across
  all shopper-facing listing fields, captions, trailers, and shared release
  notes, with user-outcome translation examples, explicit exemptions for
  `notesForCertification`, `minimumHardware`/`recommendedHardware`, and
  developer-tool product domains, plus hard-error validation (with per-app
  domain allowlist) and `-SelfTest` coverage in `Test-StoreListing.ps1` (#136).

## 2026-12-23

### Changed
- Standardized `store/` and `scripts/` directory layout and canonical
  multi-locale `store/listing.json` + Draft 2020-12 `store/listing.schema.json`
  contract (`product`, `properties`, `notesForCertification`, `listings.<locale>`
  with `keywords`, API `applicationCategory`, hardware arrays, and
  convention-based release notes without hardcoded `releaseNotesPath`) (#125).
- Fixed the 7 Partner Center artwork table to use exact Partner Center
  Submission API `imageType` enums (`Icon`, `StoreLogo9x16`, `StoreLogoSquare`,
  `PromotionalArt16x9`, `SquareIcon358X358`, `BackgroundImage1000X800`,
  `PromotionalArtwork414X180`), canonical dimension-suffixed kebab filenames,
  upper-two-thirds safe-zone + bottom-third fade visual design rules (titled
  poster/box/414×180 cards vs. strictly text-free 1920×1080 hero and 1000×800
  background), and `New-StoreAssets.ps1 -Scope All|Store|Msix` rendering
  guidance (preferring zero-dependency `System.Drawing` with PS 7 -> PS 5.1
  delegation, allowing deterministic SVG rasterization for complex SVGs, and
  avoiding duplicate `.scale-100.png` MakePri collisions) (#125).
- Clarified clean-UI screenshot rules (authentic app/terminal chrome with no
  synthetic marketing headers or pill badges) and full Partner Center trailer
  encoding parameters (`avc1` High L4.1, closed GOP 15, 2 B-frames, CABAC,
  AAC-LC 48 kHz 384 kbps, `+faststart`, `-use_editlist 0`, distinct 1920×1080
  thumbnails, `WEBVTT`, and `PromotionalArt16x9` prerequisite) (#125).

### Added
- Documented `scripts/New-StoreReleaseNotes.ps1` Keep a Changelog
  multi-paragraph parsing (`<!-- internal -->` exclusion, `-IncludeDetails`,
  empty-section suppression, `-AsError`, `-SelfTest`, shared verbatim with
  GitHub Releases) (#125).
- Documented the complete offline `scripts/Test-StoreListing.ps1` validation
  contract (21-total-keyword-word limit, no HTML/URLs in descriptions, no
  leading bullets, binary PNG/ICO/MP4 Fast Start atom + optional `ffprobe`
  checks, path-traversal guard, full `Package.appxmanifest` and MSIX icon
  parity, privacy-policy parity, and `-SelfTest`) (#125).
- Added direct Partner Center Submission API automation guidance
  (`scripts/Ci/Submit-MicrosoftStore.mjs` + `node:test` suite): Entra ID
  `client_credentials` auth with secret/SAS redaction, release-intent gating,
  version-regression & idempotent pending-submission checks, clone-and-merge
  preserving Pricing v2 and forcing `targetPublishMode=Manual`, single-PUT vs.
  4 MB chunked Azure Blob SAS uploads with `429/5xx` retry, and `/commit` +
  `/status` polling (#125).

## 2026-12-21

### Added
- Initial skill: source-controlled `store/listing.json` + JSON Schema CI
  validation, 7 Partner Center artwork sizes, 10-screenshot and H.264/AAC-LC
  Fast Start trailer pipelines with WebVTT captions, deterministic
  `*_store-listing.zip` submission bundles, canonical cross-PowerShell SHA-256
  delta-only diffing (`PendingUpload`/`Uploaded`/`PendingDelete`), and
  Windows PowerShell 5.1 ASCII/encoding guardrails (#83).
