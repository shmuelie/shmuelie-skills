# Changelog — docfx-sites

Notable changes to the **docfx-sites** skill. Repository-wide and marketplace
history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-28

### Added
- Documented npm / TypeScript package documentation sites in `STYLE.md`,
  `SKILL.md`, and starter templates (`typedoc.json.template`,
  `generate-api-toc.mjs.template`, `main.js.template`, `pages.yml.template`):
  ephemeral `typedoc` + `typedoc-plugin-markdown` API generation into
  gitignored `docs/api/` with a zero-dependency `toc.yml` generator, Markdig /
  `--warningsAsErrors` gotchas (`readme: "none"`, `sanitizeComments`,
  `useCodeBlocks`), migration from legacy committed TypeDoc HTML, npm
  `box-seam` navbar/footer links, tarball hygiene (`pack --dry-run`), and dual
  Node + .NET GitHub Pages CI with post-build verification (#157).
- Documented the zero-JS app screenshot standard in `STYLE.md`, `SKILL.md`, and
  starter templates (`public/main.css`, `pages.yml.template`): staging
  canonical screenshots directly from `store/screenshots/` (or
  `assets/screenshots/`) to `images/screenshots` without duplicating binaries,
  `<figure class="app-screenshot">` and `.screenshot-grid` pure-`modern` CSS
  with `[data-bs-theme]` light/dark pair switching, intrinsic dimensions and
  `store/listing.json`-aligned alt text, `store/screenshots/**` CI path
  triggers, and post-build verification checks (#156).

## 2026-12-27

### Added
- Documented embedding the official Microsoft Store `<ms-store-badge>` web
  component on DocFX landing/installation pages and preserving legacy Jekyll
  Privacy Policy URLs (e.g., `/privacy/` redirect stub) so live Store listings
  never 404 (#147).

## 2026-12-23

### Added
- Added companion [`STYLE.md`](STYLE.md) shared DocFX site style guide and
  copy-ready starter files under `templates/` (`docfx.json.template`,
  `robots.txt.template`, `pages.yml.template`, and `template/` overlay files
  including `conceptual.extension.js`, `ManagedReference.extension.js`,
  `layout/_master.tmpl`, `public/main.css`, `public/main.js.template`, and
  `public/share.js`) standardizing pure `modern` CSS, the full icon asset set
  (`logo.svg`, `favicon.svg`, `favicon.ico`, `apple-touch-icon.png`,
  `social-preview.svg`/`.png`), `_layout: landing` homepages, `docs/guides/`
  section overviews, `public/main.js` `iconLinks`, `_appFooter`, `.page-actions`
  Web Share bar, `sourceurl`/`docurl` `/#L1` cleanup, `og:image:type`,
  `sitemap` + `robots.txt`, and post-build HTML/asset verification in
  `pages.yml` (#120).
- Documented DocFX `modern` template social media link previews (Open Graph and
  Twitter/X Cards), canonical URLs, `1200×630` raster preview image staging,
  `layout/_master.tmpl` duplicate `<title>` and duplicate
  `<meta name="description">` gotchas with `conceptual.extension.js`
  normalization, dual `.ico` + `.svg` favicons, zero-tracker progressive
  enhancement Web Share API (`public/share.js`), and least-privilege PR-isolated
  Pages CI (`assets/**` path triggers) (#111, #115).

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
