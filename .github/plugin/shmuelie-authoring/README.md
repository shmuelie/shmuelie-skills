# shmuelie-authoring

Technical authoring: rigorous RFC-style specifications, evidence-based
readability analysis, offline project proposals, capability-aware artwork, and
DocFX documentation sites for GitHub Pages.

**Version:** 1.4.0

## Install

```text
copilot plugin marketplace add shmuelie/shmuelie-skills
copilot plugin install shmuelie-authoring@shmuelie-skills
```

Update or remove:

```text
copilot plugin update shmuelie-authoring
copilot plugin uninstall shmuelie-authoring
```

## Skills

### docfx-sites

DocFX documentation sites for GitHub Pages: pinned `.config/dotnet-tools.json`
manifests, strict `--warningsAsErrors` builds, Jekyll-to-DocFX migration
gotchas (H1 headings, TOC navigation, heading anchor slugs, `_site/`
exclusions), surfacing root `CHANGELOG.md`/`PRIVACY.md` with `../` TOC paths,
section sidebars, `modern` template SVG navbar logo + `32×32` `#logo` CSS
sizing, zero-JS app screenshots staged from `store/screenshots/` or
`assets/screenshots/` (with `.app-screenshot`/`.screenshot-grid` and
`[data-bs-theme]` light/dark pair rules), Open Graph/Twitter Card social previews,
canonical URLs, title deduplication, dual `.ico` + `.svg` favicons, progressive
Web Share controls, `.NET` API `metadata` extraction (`EnablePublicApiTracking: false`), npm /
TypeScript API docs via `typedoc` + `typedoc-plugin-markdown` + legacy TypeDoc
HTML migration, and least-privilege GitHub Pages CI/CD.

### ietf-rfc-authoring

Produce documents that read like an RFC: the recognizable section structure, BCP
14 (RFC 2119) keyword conventions (MUST/SHOULD/MAY), ABNF grammar notation, and
text/HTML rendering with kramdown-rfc (Markdown → RFC XML v3) and xml2rfc. This
is about style and format for internal or personal specifications, not IETF
submission.

### writing-level-analysis

Measure the readability of text you provide or identify locally: Flesch-Kincaid
grade level plus corroborating indices (Flesch Reading Ease, Gunning Fog,
Coleman-Liau, ARI). It reports per-source results, recomputes combined metrics
from the full cleaned corpus, states the library used, and never assumes access
to private mail or organization systems.
Corpus preparation preserves authored punctuation and records exclusions,
record separators, scorer versions and sample-size limits.

### project-header-artwork

Provider-neutral project banners with an approved minimal brief, inspected
image bytes and dimensions, preserved raster sources, safe project links, and
explicit Generated, PromptOnly, Blocked, or Unchanged outcomes.

### project-proposal

Offline proposal packages with compact or split specifications, explicit fact
classification, non-overwriting preview/scaffolding, configurable field counts,
local link validation, and cross-document refinement.

## Example requests
```text
Turn this protocol design into an RFC-style specification.
Review these requirements for correct MUST, SHOULD, and MAY usage.
Add ABNF for this message format.
Measure the reading grade of these Markdown files.
Compare the readability of these two document revisions.
```

## Optional tooling

- `kramdown-rfc` and `xml2rfc` for rendered RFC-style output.
- A readability library such as Python `textstat`.

## Changelog

Each skill has its own `CHANGELOG.md`; marketplace-wide history is in the
[repository changelog](../../../CHANGELOG.md).
