# Changelog — icon-assets

Notable changes to the **icon-assets** skill. Repository-wide and marketplace
history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-23

### Changed
- Aligned the 7 Partner Center Store listing artwork table with
  `store-listing-automation`: exact Partner Center Submission API `imageType`
  enums, canonical dimension-suffixed kebab filenames, upper-two-thirds
  safe-zone + bottom-third fade layout rules (titled poster/box/414×180 cards
  vs. text-free 1920×1080 hero and 1000×800 background), rendering backend
  guidance, and unsuffixed base `scale-100` MakePri collision avoidance (#125).

## 2026-12-21

### Added
- Documented the 7 Partner Center Store listing artwork sizes generated from
  master SVGs (`300×300`, `1080×1080`, `1440×2160`, text-free `1920×1080`,
  `358×358`, `1000×800`, `414×180`) with cross-reference to
  `store-listing-automation`, plus DocFX `_appLogoPath` SVG + `#logo` CSS
  sizing guidance (#82, #83).

### Changed
- Moved DocFX `modern` template navbar logo sizing guidance to the dedicated
  `docfx-sites` skill (in `shmuelie-authoring`) and kept a cross-reference here
  (#94).

## 2026-12-16

### Added
- Required `CopyToOutputDirectory="PreserveNewest"` for `Assets\*.png` and
  `Assets\*.ico` so loose MSIX registrations, `AppWindow.SetIcon`, tray icons,
  and toast `SetAppLogoOverride` resolve files on disk beyond `resources.pri`,
  full Windows 11 targetsize matrix (`_altform-unplated` and
  `_altform-lightunplated`), and 96×96 `AppLogo.png` for toast notifications (#74).

## 2026-05-10

### Added
- Initial skill: application and NuGet package icon creation — MSIX visual asset
  sets (sizes, targetsize/altform-unplated naming), NuGet `PackageIcon` wiring,
  web favicons, platform-appropriate design guidelines, and SVG-to-PNG/ICO
  generation approaches.
