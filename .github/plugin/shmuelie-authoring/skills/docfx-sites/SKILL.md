---
name: docfx-sites
description: "DocFX documentation sites for GitHub Pages: pinned .config/dotnet-tools.json manifests, Jekyll-to-DocFX migration, modern template SVG navbar logo + 32x32 CSS sizing, surfacing root CHANGELOG.md/PRIVACY.md, section sidebar TOCs, .NET API reference metadata, --warningsAsErrors validation, and 2-job GitHub Pages CI/CD. Use when creating, migrating, styling, or troubleshooting a DocFX documentation site."
---

When creating, migrating from Jekyll, styling, or deploying a
[DocFX](https://dotnet.github.io/docfx/) documentation site (especially with
the `modern` template on GitHub Pages), apply this domain knowledge.

# DocFX Documentation Sites — Domain Knowledge

## 1. Local Tool Pinning & Strict Builds

Pin DocFX in a repository-local `.NET` tool manifest (`.config/dotnet-tools.json`)
so local builds and CI run the exact same version without global installs:

```json
{
  "version": 1,
  "isRoot": true,
  "tools": {
    "docfx": {
      "version": "2.82.0",
      "commands": ["docfx"],
      "rollForward": false
    }
  }
}
```

Local workflow:
```powershell
dotnet tool restore
dotnet docfx docs/docfx.json --warningsAsErrors
dotnet docfx docs/docfx.json --serve
```

- Always build with **`--warningsAsErrors`** in both local checks and CI so
  broken cross-references, invalid TOC links, and bad heading anchors fail
  immediately.
- Add both `docs/_site/` and `_site/` to `.gitignore`.
- In repository validation scripts that recursively parse `*.json`, `*.md`, or
  `*.html` files, exclude `_site/` (e.g., `^_site(?:[/\\]|$)`) so running a
  local DocFX build never causes spurious validation failures.

## 2. `docs/docfx.json`, Navigation & Surfacing Root Files

```json
{
  "$schema": "https://raw.githubusercontent.com/dotnet/docfx/main/schemas/docfx.schema.json",
  "build": {
    "content": [
      {
        "files": ["**/*.md", "**/toc.yml"],
        "exclude": ["_site/**"]
      },
      {
        "src": "..",
        "files": ["CHANGELOG.md"]
      }
    ],
    "resource": [
      {
        "src": "../assets",
        "files": ["icon.svg"],
        "dest": "images"
      }
    ],
    "output": "_site",
    "template": ["default", "modern", "template"],
    "globalMetadata": {
      "_appName": "Example Project",
      "_appTitle": "Example Project",
      "_appLogoPath": "images/icon.svg",
      "_appFaviconPath": "images/icon.svg",
      "_appFooter": "Example Project — MIT License",
      "_enableSearch": true,
      "_enableNewTab": true,
      "_disableContribution": false,
      "_gitContribute": {
        "repo": "https://github.com/owner/repo",
        "branch": "main"
      },
      "_gitUrlPattern": "github"
    }
  }
}
```

### CRITICAL Gotcha: `toc.yml` Paths for Root-Level Files (`src: ".."`)
When `docfx.json` pulls a root repository file (such as `CHANGELOG.md` or
`PRIVACY.md`) with `"src": ".."`, reference it in `docs/toc.yml` using the
relative parent path **`../CHANGELOG.md`**, not `CHANGELOG.md`:

```yaml
- name: Home
  href: index.md
- name: Guides
  href: guides/
- name: Changelog
  href: ../CHANGELOG.md
- name: GitHub
  href: https://github.com/owner/repo
```

Using `href: CHANGELOG.md` fails `--warningsAsErrors` with
`InvalidFileLink: Invalid file link:(~/CHANGELOG.md)` and
`Unable to find file "CHANGELOG.md" for Href referenced by TOC file "toc.yml"`.

### Section Sidebars (`docs/<section>/toc.yml`)
For multi-module or multi-plugin repositories, split large single-page catalogs
into a folder (`docs/<section>/index.md`, `docs/<section>/toc.yml`, and
`docs/<section>/<item>.md`) and reference `href: <section>/` from root
`docs/toc.yml`. Enforce in your repository validation script that every
catalog item has a matching Markdown page and `toc.yml` entry.

## 3. `modern` Template Navbar Logo & Favicon Sizing

### Problem
In DocFX's `modern` template, pointing `_appLogoPath` at a high-resolution
raster PNG (for example, `256×256`) without CSS sizing causes the navbar logo
to render oversized or stretched, breaking header alignment.

### Fix
1. **Prefer a vector SVG for `_appLogoPath`** (for example, `images/icon.svg`
   staged from `assets/icon.svg` via `resource` in `docfx.json`) so the navbar
   icon stays crisp at every DPI and theme. (Use `images/icon.svg` or a
   multi-size `images/favicon.ico` for `_appFaviconPath`; see `icon-assets` for
   SVG/ICO authoring.)
2. **Register a custom template overlay after `default` and `modern`** in
   `docfx.json`:
   ```json
   "template": ["default", "modern", "template"]
   ```
3. **Constrain `#logo` in `docs/template/public/main.css`**:
   ```css
   #logo {
     width: 32px;
     height: 32px;
     margin-right: 0.5rem;
     flex-shrink: 0;
   }
   ```
4. **Verify generated output** after `dotnet docfx docs/docfx.json --warningsAsErrors`:
   - Confirm `docs/_site/public/main.css` and `docs/_site/images/icon.svg` are
     emitted.
   - Confirm `docs/_site/index.html` references `public/main.css` and renders
     `<img id="logo" ... src="images/icon.svg">`.

## 4. Migrating from Jekyll (`docs/_config.yml`)

When replacing GitHub Pages Jekyll (`actions/jekyll-build-pages`) with DocFX:
1. **Add an explicit `# H1` heading to `docs/index.md`**: Jekyll themes such as
   Cayman display frontmatter `title` in a header banner; DocFX's `modern`
   template renders only the Markdown body, so an `index.md` without `# ...`
   starts directly with body text.
2. **Remove manual inline top navigation bars** (`**[Home](index.md) · ...**`)
   from `docs/*.md`; `docs/toc.yml` now supplies top navigation automatically.
3. **Audit heading anchor slugs**: DocFX strips punctuation such as dots when
   generating heading IDs (for example, `## Shmuelie.Git` becomes
   `#shmueliegit`, while hyphens in `## my-plugin` stay `#my-plugin`). Update
   anchor links in `docs/` and `README.md` and verify with `--warningsAsErrors`.
4. **Remove `docs/_config.yml`** and update repository validation scripts to
   require `docs/docfx.json`, `docs/toc.yml`, and `.config/dotnet-tools.json`
   instead.

## 5. `.NET` API Reference Generation (`metadata`)

When generating C# API reference docs alongside conceptual guides, add a
`metadata` block to `docs/docfx.json`:

```json
"metadata": [
  {
    "src": [{ "src": "../src", "files": ["MyLib/MyLib.csproj"] }],
    "dest": "api",
    "properties": {
      "Configuration": "Release",
      "EnablePublicApiTracking": "false"
    },
    "namespaceLayout": "nested",
    "memberLayout": "samePage",
    "categoryLayout": "flattened",
    "allowCompilationErrors": false
  }
]
```

- Set **`"EnablePublicApiTracking": "false"`** when projects use
  `Microsoft.CodeAnalysis.PublicApiAnalyzers` so analyzer tracking does not
  interfere with DocFX metadata extraction.
- Keep `"allowCompilationErrors": false` so broken XML docs or build errors
  fail CI rather than silently omitting types.

## 6. Two-Job GitHub Pages CI/CD Workflow (`.github/workflows/pages.yml`)

Split PR validation (`build`) from Pages publication (`deploy`):

```yaml
name: Deploy documentation

on:
  push:
    branches: [main]
    paths:
      - 'docs/**'
      - 'assets/icon.svg'
      - 'CHANGELOG.md'
      - '.config/dotnet-tools.json'
      - '.github/workflows/pages.yml'
  pull_request:
    types: [opened, synchronize, reopened, ready_for_review]
    paths:
      - 'docs/**'
      - 'assets/icon.svg'
      - 'CHANGELOG.md'
      - '.config/dotnet-tools.json'
      - '.github/workflows/pages.yml'
  workflow_dispatch:

permissions:
  contents: read
  pages: write
  id-token: write

concurrency:
  group: pages-${{ github.ref }}
  cancel-in-progress: true

jobs:
  build:
    if: github.event_name != 'pull_request' || github.event.pull_request.draft == false
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v5
      - uses: actions/setup-dotnet@v5
        with:
          dotnet-version: 10.0.x
      - uses: actions/cache@v4
        with:
          path: ~/.nuget/packages
          key: ${{ runner.os }}-docfx-${{ hashFiles('.config/dotnet-tools.json') }}
          restore-keys: |
            ${{ runner.os }}-docfx-
      - run: dotnet tool restore
      - run: dotnet docfx docs/docfx.json --warningsAsErrors
      - if: github.event_name != 'pull_request'
        uses: actions/configure-pages@v5
        with:
          enablement: true
      - if: github.event_name != 'pull_request'
        uses: actions/upload-pages-artifact@v3
        with:
          path: docs/_site

  deploy:
    if: github.event_name != 'pull_request'
    needs: build
    environment:
      name: github-pages
      url: ${{ steps.deployment.outputs.page_url }}
    runs-on: ubuntu-latest
    steps:
      - id: deployment
        uses: actions/deploy-pages@v4
```

- For Windows-heavy repositories using self-hosted runners, offload DocFX builds
  and pure doc checks (`-p:EnableWindowsTargeting=true -p:RuntimeIdentifier=`)
  to Linux runners (`ubuntu-latest` or self-hosted Linux) — see
  `windows-self-hosted-runner`.
