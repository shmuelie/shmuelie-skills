# Changelog — docfx-sites

Notable changes to the **docfx-sites** skill. Repository-wide and marketplace
history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

### Added
- Documented DocFX `modern` template social media link previews (Open Graph and
  Twitter/X Cards), canonical URLs, `1200×630` raster preview image staging,
  `layout/_master.tmpl` duplicate `<title>` and duplicate
  `<meta name="description">` gotchas with `conceptual.extension.js`
  normalization, dual `.ico` + `.svg` favicons, zero-tracker progressive
  enhancement Web Share API (`public/share.js`), and least-privilege PR-isolated
  Pages CI (`assets/**` path triggers) (#111).

## 2026-12-21

### Added
- Initial skill consolidating DocFX site authoring guidance: pinned
  `.config/dotnet-tools.json` manifests, strict `--warningsAsErrors` builds,
  Jekyll-to-DocFX migration gotchas (H1 headings, TOC navigation, heading
  anchor slugs, `_site/` exclusions), surfacing root `CHANGELOG.md`/`PRIVACY.md`
  with `../` TOC links, section sidebars, `modern` template SVG navbar logo +
  `docs/template/public/main.css` `32×32` `#logo` sizing and output verification
  (moved from `icon-assets`), `.NET` API `metadata` extraction
  (`EnablePublicApiTracking: false`), and 2-job GitHub Pages CI/CD (#94).
