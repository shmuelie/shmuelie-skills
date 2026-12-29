# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/),
and this project adheres to [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [3.7.0] - 2026-12-28

The aggregate release advances `shmuelie-skills` to `3.7.0`, including
`shmuelie-devenv` `2.3.0` (expanded `windows-usermode-sshd` guidance with
`SYSTEM` `sshd` disablement, Store MSIX `pwsh.exe` caveat, and runnable
end-to-end verification) and `shmuelie-powershell` `1.3.0` (`AllScope` global
collision hazards, dot-sourced `param()` clobbering, and loaded-profile AST
guard tests across `powershell-profile` and `powershell-scripting`). Catalog
metadata remains `3.1.0` because the set of fourteen focused plugins did not
change. The catalog contains 55 skills across fourteen focused plugins.

### Added
- **shmuelie-powershell:** extended `powershell-profile` and
  `powershell-scripting` with `AllScope` global collision hazards
  (`Constant,AllScope` / `ReadOnly,AllScope` breaking local shadowing vs.
  `-Scope Global -Option Constant`/`ReadOnly`), dot-sourced top-level
  `param(...)` caller-variable clobbering, and a loaded-profile + PowerShell
  AST guard test closing the `-NoProfile` test blind spot (#155, #160).

### Changed
- **shmuelie-devenv:** expanded `windows-usermode-sshd` with `SYSTEM` `sshd`
  service disablement, Store MSIX `WindowsApps\pwsh.exe` alias caveat and
  non-MSIX fallback, Linux `/usr/local/bin/devtunnel` non-interactive `PATH`
  guidance, and runnable end-to-end verification checks (loopback listener,
  key auth, password rejection, SFTP, and PowerShell 7 shell/remoting) (#154, #159).

## [3.6.0] - 2026-12-28

The aggregate release advances `shmuelie-skills` to `3.6.0`, including
`shmuelie-authoring` `1.4.0` (zero-JS app screenshots and npm / TypeScript
package TypeDoc Markdown standards in `docfx-sites`). Catalog metadata remains
`3.1.0` because the set of fourteen focused plugins did not change. The catalog
contains 55 skills across fourteen focused plugins.

### Added
- **shmuelie-authoring:** extended `docfx-sites` (`SKILL.md`, `STYLE.md`,
  `templates/typedoc.json.template`, `templates/generate-api-toc.mjs.template`,
  `templates/template/public/main.js.template`, and
  `templates/pages.yml.template`) for npm / TypeScript package sites: ephemeral
  `typedoc` + `typedoc-plugin-markdown` API docs + zero-dependency `toc.yml`
  generator, legacy TypeDoc HTML migration, npm `box-seam` navbar/footer links,
  npm tarball hygiene (`pack --dry-run`), and dual Node + .NET Pages CI (#157).
- **shmuelie-authoring:** updated `docfx-sites` (`SKILL.md`, `STYLE.md`,
  `templates/template/public/main.css`, and `templates/pages.yml.template`)
  with a zero-JS app screenshots standard: single-source staging from
  `store/screenshots/` (or `assets/screenshots/`) to `images/screenshots`,
  pure-`modern` `.app-screenshot`/`.screenshot-grid` and `[data-bs-theme]`
  light/dark pair CSS, intrinsic dimensions and `store/listing.json`-aligned
  alt text, and `store/screenshots/**` Pages CI triggers and post-build
  verification (#156).

## [3.5.0] - 2026-12-27

The aggregate release advances `shmuelie-skills` to `3.5.0`, including
`shmuelie-ci` `1.2.0` (new `linux-self-hosted-runner` and
`oidc-trusted-publishing` skills), `shmuelie-devenv` `2.2.0` (new
`mcp-http-oauth` skill and `shell-wsl` updates), `shmuelie-systems`
`1.1.0` (`qualcomm-aic` and `homelab-infra` updates), `shmuelie-msix`
`1.1.0`, `shmuelie-winui` `1.1.1`, `shmuelie-typescript` `1.1.2`,
`shmuelie-github` `1.0.2`, `shmuelie-authoring` `1.3.1`, and
`shmuelie-microsoft-store` `1.2.1`. Catalog metadata remains `3.1.0`
because the set of fourteen focused plugins did not change. The catalog now
contains 55 skills across fourteen focused plugins.
### Added
- **shmuelie-ci:** added `linux-self-hosted-runner` skill covering multi-slot
  unprivileged Proxmox LXC Linux runners, `fromJSON(vars.USE_SELF_HOSTED_LINUX ...)`
  dynamic workflow routing, and PAT-less GitHub App reactive budget failover
  (#138).
- **shmuelie-ci:** added `oidc-trusted-publishing` skill covering GitHub Actions
  OIDC Trusted Publishing for npm (`setup-node` `registry-url` gotcha, post-Sep
  2026 `npm stage publish` default), VS Code Marketplace (`@vscode/vsce` 4+
  `--oidc`), Open VSX, and Visual Studio VSIX (`VsixPublisher.exe -oidc` and
  `VsixPub0023`) (#139).

- **shmuelie-devenv:** added `mcp-http-oauth` skill covering Streamable HTTP
  MCP OAuth 2.1 discovery (`RFC 9728`, `RFC 8414`, bounded `RFC 7591` DCR),
  read/write scope separation, anti-escalation refresh tokens, draft-by-default
  and `dryRun` mutating tools, and upstream HTTP error surfacing (#140).
- **shmuelie-devenv:** expanded `shell-wsl` with `tmux 3.8a` `terminal-features`
  (`progressbar` OSC `9;4` / `hyperlinks` OSC 8 + detach/reattach +
  `pane_pb_progress`), Bash/ShellCheck traps (`if ! func`, `SC2337`, `SC1003`),
  `~/.local` Python shadowing -> `uv tool` migration, `pipx --force` cleanup,
  and APT `/etc/apt/keyrings/*.gpg` refresh (#142).

- **shmuelie-systems:** expanded `qualcomm-aic` with hybrid Rust `libQAic.so`
  FFI single-process ownership, multi-slot scheduling and activation DDR
  headroom/OOM recovery, Whisper multi-QPC deactivation & Ogg Opus
  single-request/depth-2 pipelining, SDXL `_bindings_meta` timestep rank
  derivation, and Ubuntu 22.04 fail-closed maintenance helpers (#141).
- **shmuelie-systems:** expanded `homelab-infra` with Proxmox ZFS ARC sizing,
  HP `hp-wmi-sensors` / `hp-bioscfg` thermal notes, `proxmoxve_custom` +
  PBS-only `proxmox_sensors` pairing, Lovelace resource conflict avoidance,
  HAOS-to-LXC migration (`ha backups new --app`), and Immich/Audiobookshelf
  media library patterns (#143).

- **shmuelie-msix & shmuelie-winui:** expanded `deploy-scripts` and
  `winui3-msix` with upstream `Microsoft.Windows.SDK.BuildTools.MSIX.dll`
  compiled tasks (`WinAppSdkGenerateAppxSymbolPackage`,
  `WinAppSdkMakeAppxBundle`), Windows App SDK `DeploymentManagerAutoInitializer`
  `[ModuleInitializer]` avoidance on unpackaged/CLI subcommands, and durable
  Release Native AOT `.msix` extraction for local loose registration (#144).

- **shmuelie-typescript:** documented Node 22+/23+ `require(esm)`
  `ERR_REQUIRE_ASYNC_MODULE` with `gulp-cli` top-level `await`,
  `CI=true pnpm install --frozen-lockfile`, and preferring `package.json`
  `"files"` allowlists over `.npmignore` in `typescript-cli` (#145).
- **shmuelie-github:** documented matrix status-check ruleset aggregator jobs,
  server-side stacked PR updates (`gh pr edit --base` + `gh pr update-branch`),
  and `--body-file -` for bulleted Markdown in `github-pull-requests` (#146).
- **shmuelie-authoring & shmuelie-microsoft-store:** documented Microsoft Store
  `<ms-store-badge>` web components and legacy Jekyll privacy URL redirect
  preservation in `docfx-sites`, plus Windows PowerShell 5.1 screenshot
  mojibake inspection in `store-listing-automation` (#147).

## [3.4.0] - 2026-12-25

The aggregate release advances `shmuelie-skills` to `3.4.0`, including
`shmuelie-devenv` `2.1.0` (new `windows-usermode-sshd` skill),
`shmuelie-powershell` `1.2.0` (`@libredsc/dsc-language-server` LSP support and
DSC v3.3.0 guidance), `shmuelie-microsoft-store` `1.2.0` (end-user Store copy
rules and Partner Center app name availability guidance), `shmuelie-winui`
`1.1.0` (Native AOT SDK rooting and retry-loop guidance), and `shmuelie-dotnet`
`2.0.2`. Other focused plugin versions and catalog metadata (`3.1.0`) are
unchanged because the set of plugins did not change. The catalog contains 52
skills across fourteen focused plugins.

### Added
- **shmuelie-microsoft-store:** added end-user Store copy rules to
  `store-listing-automation` and `msix-store-submission` prohibiting internal
  implementation jargon (such as Native AOT / NAOT, frameworks, and packaging
  internals) in shopper-facing listing fields, captions, trailers, and shared
  release notes (`<!-- internal -->` filtering), while exempting
  `notesForCertification`, hardware requirements, and developer-tool product
  domains, backed by hard-error validation with a per-app domain allowlist in
  `Test-StoreListing.ps1` (#136).
- **shmuelie-powershell & Marketplace:** added `@libredsc/dsc-language-server`
  LSP configuration (`com.github.copilot/lsp.json` for Copilot CLI, `.lsp.json`
  for Claude Code, and `lspServers` in the root aggregate `plugin.json`) while
  preserving Agent Plugins 1.0 closed-schema compliance, added LSP manifest and
  cross-harness parity checks to `scripts/Test-Marketplace.ps1`, and documented
  prerequisites and harness behavior in `shmuelie-powershell/README.md`,
  `docs/plugins/shmuelie-powershell.md`, and `dsc-v3-resources` (#123).
- **shmuelie-devenv:** added `windows-usermode-sshd` skill documenting
  elevation-free, loopback-only user-mode Windows OpenSSH (`sshd.exe`) over
  Microsoft Dev Tunnels with `dtssh`, covering Entra-joined S4U avoidance,
  hardened per-user `sshd_config`, headless `AtLogOn` Task Scheduler autostart
  via `conhost.exe --headless`, environment hygiene, and `dtssh` `ProxyCommand`
  client configuration (#129).
- **shmuelie-winui & shmuelie-dotnet:** documented Native AOT transitive SDK
  assembly and type-forwarded cryptography rooting (e.g., `Microsoft.DevTunnels`
  transport/SSH stacks and `ECDiffieHellmanCng`), Release AOT end-to-end
  transport verification, and preventing silent infinite retry loops and
  false-positive active UI states on deterministic AOT exceptions in
  `winui3-native-aot` and `csharp-interop` (#128).
- **shmuelie-microsoft-store:** documented Partner Center app name availability
  rules (`Application`-scope normalized matching across draft, hidden,
  secondary, and add-on reservations), the ~20-minute failed-create reservation
  hold, and the App Installer Store protocol URI in `msix-store-submission`
  (#130).
- **shmuelie-powershell:** documented Microsoft DSC v3.3.0 discovery,
  `dsc.settings.json` ACL/schema, CLI invocation (`--file -`,
  `--required-version`), PowerShell 5.1/7 interop, Task Scheduler SID
  canonicalization, `DscResourcesToExport` detection, and WinGet/AppInstaller
  `0x80073D02` bootstrap gotchas in `dsc-v3-resources` (#127).

## [3.3.0] - 2026-12-23

The aggregate release advances `shmuelie-skills` to `3.3.0`, including
`shmuelie-microsoft-store` `1.1.0` and `shmuelie-msix` `1.0.3`. Other focused
plugin versions and catalog metadata (`3.1.0`) are unchanged because the set of
plugins did not change. The catalog contains 51 skills across fourteen focused
plugins.

### Changed
- **shmuelie-microsoft-store & shmuelie-msix:** standardized Microsoft Store
  submission and listing automation (`store-listing-automation`,
  `msix-store-submission`, and aligned `icon-assets`) around a canonical
  multi-locale `store/listing.json` + Draft 2020-12 schema, exact Partner
  Center Submission API `imageType` enums and dimension-suffixed kebab artwork
  filenames, upper-two-thirds safe-zone visual design rules (titled
  poster/box/414×180 cards vs. strictly text-free 1920×1080 hero and 1000×800
  background), clean-UI screenshots, full H.264/AAC-LC Fast Start trailer specs,
  Keep a Changelog release-note generation, complete offline binary/manifest
  validation, true delta `submission-api.json` bundles, direct Partner Center
  Submission API automation (`Submit-MicrosoftStore.mjs` with release-intent
  gating, Pricing v2 preservation, `targetPublishMode=Manual`, and chunked SAS
  uploads), and Native AOT CLI/manifest best practices (`PhonePublisherId`,
  `uap17:UpdateWhileInUse=defer`, `IncludePublishItemsOutputGroup`, MakePri
  `scale-100` collision avoidance) (#125).
- **Documentation site:** aligned the repository DocFX site with the shared
  `docfx-sites` style guide — split `assets/icon.svg` into `assets/logo.svg`
  and simplified `assets/favicon.svg`, added `assets/apple-touch-icon.png` and
  the committed `assets/social-preview.svg` master (refreshed to multi-harness
  Agent Plugins 1.0 copy and 51 reusable skills), switched `docs/index.md` to
  `_layout: landing`, moved GitHub navigation to `docs/template/public/main.js`
  `iconLinks`, standardized `_appFooter`, added `og:image:type`, triple icon
  links, `rootDescriptions`/`sourceurl` normalization, `sitemap`, and
  `docs/robots.txt`, and added post-build HTML/asset verification to
  `.github/workflows/pages.yml` and `scripts/Test-Marketplace.ps1` (#122, #124).

## [3.2.0] - 2026-12-23

The aggregate release advances `shmuelie-skills` to `3.2.0` and catalog
metadata to `3.1.0` for cross-harness Agent Plugins 1.0 support
(`.claude-plugin/marketplace.json`). Focused plugin releases include
`shmuelie-authoring` `1.3.0`, `shmuelie-ci` `1.1.0`, `shmuelie-copilot`
`1.6.0`, `shmuelie-dotnet` `2.0.1`, `shmuelie-github` `1.0.1`, plus patch
releases (`+0.0.1`) across the remaining nine focused plugins for their Agent
Plugins 1.0 manifest upgrades (`shmuelie-devenv` `2.0.1`,
`shmuelie-powershell` `1.1.1`, `shmuelie-winui` `1.0.1`, `shmuelie-msix`
`1.0.2`, `shmuelie-microsoft-store` `1.0.1`, `shmuelie-data` `1.0.1`,
`shmuelie-nuget` `1.1.1`, `shmuelie-systems` `1.0.1`, and `shmuelie-typescript`
`1.1.1`). The catalog contains 51 skills across fourteen focused plugins.

### Added
- **shmuelie-authoring:** added companion shared style guide (`STYLE.md`) and
  copy-ready starter templates under `docfx-sites` standardizing `docs/template/`
  overlays, pure `modern` CSS, the `logo.svg`/`favicon.svg`/`favicon.ico`/
  `apple-touch-icon.png`/`social-preview.svg` asset set, `_layout: landing`
  homepages, `docs/guides/` overviews, `public/main.js` `iconLinks`, footer
  format, `.page-actions` Web Share bar, `ManagedReference.extension.js`,
  `sitemap` + `robots.txt`, and post-build HTML verification in `pages.yml`
  (#120).
- **Marketplace:** added cross-harness `.claude-plugin/marketplace.json`
  catalog and `scripts/Sync-Marketplace.ps1` generator covering all 14 focused
  plugins for Claude (Claude Code CLI and Cowork/desktop), OpenAI Codex, and
  Agent Skills installers (`npx skills`), plus expanded `scripts/Test-Marketplace.ps1`
  parity, Agent Plugins 1.0 schema, and `SKILL.md` frontmatter validation (#116, #119).
- **shmuelie-ci:** new `azure-pipelines-private-github` skill covering Azure
  Pipelines backed by Managed DevOps Pools for private and personal GitHub
  repositories (`$0` Visual Studio Azure credit billing, Entra ID and personal
  MSA provisioning workarounds, PAT-less GitHub App Manifest + zero-dependency
  RS256 token minting with offline tests, Windows MDP agent gotchas, and
  `app_id: 9426` branch-protection cutover) (#117, #118).
- **shmuelie-authoring:** expanded `docfx-sites` with `modern` template social
  media link-preview metadata (Open Graph and Twitter/X Cards), canonical URLs,
  `conceptual.extension.js` + `layout/_master.tmpl` title/description
  deduplication, `1200×630` raster preview image and dual `.ico` + `.svg`
  favicon staging, zero-tracker Web Share API controls, and least-privilege
  PR-isolated GitHub Pages CI (`assets/**` triggers) (#111, #115).

### Changed
- **Marketplace & skills:** upgraded all 14 focused `plugin.json` manifests to
  portable Agent Plugins 1.0 (`$schema`, `homepage`, `repository`, legacy
  `skills`/`readme` fields removed) while retaining the legacy root aggregate
  `plugin.json`, documented multi-harness authoring in `plugin-authoring`,
  generalized interactive prompting in `prepare-issue`, and added portable
  `AGENTS.md` alongside `.github/copilot-instructions.md` in
  `dotnet-project-init` (#116, #119).
- **shmuelie-copilot:** clarified in `plugin-authoring` that `.github/skills/`
  symlinks are optional for multi-plugin marketplaces, documenting the Windows
  `core.symlinks` / Developer Mode tradeoff and the symlink-free
  `copilot plugin marketplace add .` local workflow (#107, #114).

## [3.1.0] - 2026-12-21

The aggregate release includes `shmuelie-authoring` 1.2.0, `shmuelie-powershell`
1.1.0, `shmuelie-msix` 1.0.1, and `shmuelie-ci` 1.0.1. Other focused plugin
versions and catalog metadata (3.0.0) are unchanged because the set of plugins
did not change. The catalog contains 50 skills across fourteen focused plugins.

### Added
- **shmuelie-authoring:** new `docfx-sites` skill consolidating DocFX
  documentation-site guidance — pinned `.config/dotnet-tools.json`, strict
  `--warningsAsErrors` builds, Jekyll migration gotchas, root
  `CHANGELOG.md`/`PRIVACY.md` `../` TOC links, section sidebars, `modern`
  template SVG navbar logo + `32×32` `main.css` `#logo` sizing and output
  verification, `.NET` API `metadata` (`EnablePublicApiTracking: false`), and
  2-job GitHub Pages CI/CD (#94, #98).
- **shmuelie-powershell:** documented the DSC v3
  `resourceDiscovery: DuringDeployment` + `Microsoft.DSC/Include` discovery
  performance bottleneck (>75% apply time, double `beforeState`/`afterState`
  child passes), trace-log profiling buckets, and mitigations in
  `dsc-v3-resources` (#95, #98).

### Changed
- **shmuelie-msix & shmuelie-ci:** relocated the DocFX navbar logo note from
  `icon-assets` to `docfx-sites` with cross-references from `icon-assets` and
  `windows-self-hosted-runner` (#94, #98).

## [3.0.0] - 2026-12-21

Major catalog reorganization splitting `shmuelie-dotnet` (2.0.0) and
`shmuelie-devenv` (2.0.0) into six new single-domain focused plugins
(`shmuelie-winui` 1.0.0, `shmuelie-msix` 1.0.0, `shmuelie-microsoft-store`
1.0.0, `shmuelie-data` 1.0.0, `shmuelie-powershell` 1.0.0, and `shmuelie-ci`
1.0.0), plus the DocFX documentation-site migration. Catalog metadata advances
to 3.0.0 and aggregate `shmuelie-skills` advances to 3.0.0. Other focused
plugin versions are unchanged. The catalog contains 49 skills across fourteen
focused plugins.

### Changed
- **Breaking (focused-plugin consumers):** Split `shmuelie-dotnet` (16 → 6
  skills) and `shmuelie-devenv` (10 → 3 skills) into six new single-domain
  focused plugins — **14 focused plugins** total across all **49 skills** (the
  aggregate `shmuelie-skills` plugin retains every skill) (#91, #96):
  - **`shmuelie-winui`** (5 skills): `winui3-msix`, `winui3-community-toolkit`,
    `winui3-native-aot`, `winui3-tray-shell`, `windows-desktop-auth`
  - **`shmuelie-msix`** (3 skills): `msix-servicing`, `icon-assets`,
    `deploy-scripts`
  - **`shmuelie-microsoft-store`** (2 skills): `msix-store-submission`,
    `store-listing-automation`
  - **`shmuelie-data`** (1 skill): `linqpad-duckdb`
  - **`shmuelie-powershell`** (4 skills): `powershell-scripting`,
    `powershell-profile`, `powershell-gallery-publishing`, `dsc-v3-resources`
  - **`shmuelie-ci`** (2 skills): `azure-pipelines-powershell`,
    `windows-self-hosted-runner`
  - *Migration:* Focused-plugin users who previously installed
    `shmuelie-dotnet@shmuelie-skills` or `shmuelie-devenv@shmuelie-skills`
    should install the matching new plugins (e.g.,
    `copilot plugin install shmuelie-winui@shmuelie-skills`,
    `copilot plugin install shmuelie-msix@shmuelie-skills`,
    `copilot plugin install shmuelie-microsoft-store@shmuelie-skills`,
    `copilot plugin install shmuelie-data@shmuelie-skills`,
    `copilot plugin install shmuelie-powershell@shmuelie-skills`,
    `copilot plugin install shmuelie-ci@shmuelie-skills`).
- Migrated the GitHub Pages documentation site under `docs/` from Jekyll to
  DocFX (`modern` template, pinned at `2.82.0` in `.config/dotnet-tools.json`),
  with a Fluent SVG navbar logo/favicon (`assets/icon.svg`), per-plugin
  documentation pages under `docs/plugins/` (`toc.yml` sidebar), root
  `CHANGELOG.md` included in the site navigation, PR `--warningsAsErrors`
  validation in `.github/workflows/pages.yml`, and updated
  `scripts/Test-Marketplace.ps1` checks (#92, #93).

## [2.12.0] - 2026-12-21

The aggregate release includes `shmuelie-dotnet` 1.6.0, `shmuelie-devenv`
1.7.0, `shmuelie-nuget` 1.1.0, and `shmuelie-copilot` 1.5.0. Other focused
plugin versions and catalog metadata (2.1.0) are unchanged because the set of
plugins did not change. The catalog contains 49 skills across eight focused
plugins.

### Added
- **shmuelie-dotnet:** new `winui3-community-toolkit` skill covering verified
  `nuget.org` `CommunityToolkit.WinUI.*` `8.2.x` packages vs. Labs warnings,
  Native AOT reflection-removal migrations, concrete control/helper recipes and
  cleanup rules, and `CommunityToolkit.Mvvm` `8.4+` `partial`
  `[ObservableProperty]` patterns (#81, #89).
- **shmuelie-dotnet:** new `store-listing-automation` skill covering
  source-controlled `store/listing.json` + JSON Schema CI validation, 7 Partner
  Center artwork sizes, 10-screenshot and H.264/AAC-LC Fast Start trailer
  pipelines with WebVTT captions, deterministic `*_store-listing.zip`
  submission bundles, cross-PowerShell SHA-256 delta-only diffing, and Windows
  PowerShell 5.1 ASCII/encoding guardrails (#83, #89).
- **shmuelie-devenv:** new `dsc-v3-resources` skill covering Native AOT
  command-based DSC v3 resources, `JsonSchemaExporter` Draft 2020-12
  `schema.command`, MSIX root manifest auto-discovery, `Corvus.Text.Json.Validator`
  schema conformance, PowerShell adapter pretest gotchas, YAML leading-`[`
  expression traps, and build-time `.psm1` assembly (#84, #89).
- **shmuelie-dotnet:** updated `winui3-native-aot` (`ComboBox.ItemsSource = string[]`
  runtime AOT crash, `/PDBALTPATH:%_PDB%` symbol/binary path stripping, sidecar
  native DLLs, AOT YAML, `windows-11-arm`), `winui3-msix` (`ScrollViewer`
  overflow, TitleBar UIA accessibility, `PasswordBox` token inputs, dynamic
  `IAppInfoProvider` version, conditional `NavigationView` fallback,
  `uap17:UpdateWhileInUse="defer"`, PFN/integrity peer verification),
  `winui3-tray-shell` (indeterminate `AppNotificationProgressBar` XML,
  windowless tray menus, dual-subsystem `Exe` + `WinExe` launchers, async
  shutdown deadlock avoidance, Win32 AOT tray host), `msix-store-submission`
  (`GenerateAppInstallerFile`/`GenerateTestArtifacts`, 3-way version parity,
  1,500-char release notes, `.msixupload` + provenance, WACK/clean-VM checks,
  Actions `retention-days`, pre-public compliance checklist, Store vs.
  `winget-pkgs` signing matrix), and `icon-assets` (7 Partner Center art sizes
  and DocFX SVG logo sizing) (#78, #79, #80, #82, #89).
- **shmuelie-devenv:** updated `powershell-scripting` (Windows PowerShell 5.1
  Windows-1252 ASCII parsing, multiline `\s+` regex backtracking, Pester CI
  sharding, `NuGet.Config` `<disabledPackageSources>` inheritance) and
  `windows-self-hosted-runner` (hybrid Linux/Windows CI offloading and
  GitHub-hosted `windows-2025` / `windows-11-arm` splits) (#86, #87, #89).
- **shmuelie-nuget:** updated `nuget-release` (Trusted Publishing `Prefix.*`
  glob patterns, push-only scopes, 7-day private-repo activation window,
  `ENABLE_NUGET_PUBLISH` rollout gating) and `nuget-package-authoring`
  (`DotnetTool` `IncludeSymbols=false`, real `PublishAot=true` consumer smoke
  tests, `Corvus.Text.Json.Validator` vs. `JsonSchema.Net` 9.x licensing, xUnit
  v3 + `Microsoft.Testing.Platform`) (#85, #89).
- **shmuelie-copilot:** updated `plugin-authoring` and
  `copilot-session-management` with Copilot CLI `1.0.128+` `joinSession()`
  extensions, `session.rpc.ui.snapshot()`, structured progress events, default
  `no-result` passive observation, and updated `--ui-server` scoping (#88, #89).

## [2.11.0] - 2026-12-16

The aggregate release includes `shmuelie-dotnet` 1.5.0 and `shmuelie-devenv`
1.6.0. Other focused plugin versions and catalog metadata (2.1.0) are unchanged
because the set of plugins did not change. The catalog contains 46 skills
across eight focused plugins.

### Added
- **shmuelie-dotnet:** new `winui3-native-aot` skill covering Native AOT
  analyzer guardrails, self-contained WinAppSDK requirements, CsWinRT `partial`
  discipline, zero-reflection replacements, `DisplayArea.FindAll()` workaround,
  Windows Community Toolkit AOT compatibility, x64/arm64 linking, `.appxsym`
  PDB parity, and runtime verification (#71, #76).
- **shmuelie-dotnet:** new `winui3-tray-shell` skill covering
  `H.NotifyIcon.WinUI` `PopupMenu` `Command`-only handling, tray restore,
  `--minimized` startup, single-instance activation, `windows.startupTask`, and
  toast notifications with background error surfacing (#72, #76).
- **shmuelie-dotnet:** new `windows-desktop-auth` skill covering MSAL + WAM
  HWND anchoring in `WinExe` apps, silent-token `IsSignedIn` guardrails, DPAPI
  token cache vs MSIX virtualization, device-code and WebView2 fallbacks, and
  windowed Windows Hello (`UserConsentVerifier`) (#73, #76).
- **shmuelie-dotnet:** documented `[GeneratedComInterface]` 3-slot
  `IInspectable` vtable padding in `csharp-interop`, unsigned-publisher /
  `uint16` date-versioning / RID-gated self-contained / AOT `.appxsym` rules in
  `msix-store-submission`, and loose-layout `CopyToOutputDirectory` + Windows
  11 unplated targetsize + toast logo rules in `icon-assets` (#74, #76).
- **shmuelie-devenv:** documented MSIX staging-directory cleanup and
  `LocalCache` backup/restore guidance in `deploy-scripts` (#75, #76).

### Changed
- **shmuelie-dotnet:** modernized `winui3-msix` to C# 13/14 `partial`
  `[ObservableProperty]` with compiled `{x:Bind}` and active `MVVMTK0045`
  enforcement, WinUI-free `*.ViewModels` test architecture, reactive TTL-cached
  MVVM lifecycles, XAML/windowing gotchas, and `CommunityToolkit.WinUI` `8.2.x`
  patterns (#70, #76).

## [2.10.0] - 2026-12-09

The aggregate release includes `shmuelie-copilot` 1.4.0, `shmuelie-devenv`
1.5.0, and `shmuelie-typescript` 1.1.0. Other focused plugin versions and
catalog metadata (2.1.0) are unchanged because the set of plugins did not
change. The catalog contains 43 skills across eight focused plugins.

### Added
- **shmuelie-copilot:** documented `SKILL_CHAR_BUDGET` prompt-budget triage and
  `copilot config dynamicRetrieval.skills on` remediation in
  `copilot-session-management` (#64, #68).
- **shmuelie-typescript:** documented Windows MSIX App Execution Alias
  (`IO_REPARSE_TAG_APPEXECLINK`) `fs.existsSync`/`fs.statSync` `EACCES` handling
  with a dead-symlink-safe `readlinkSync` + `lstatSync` + `accessSync` probe
  and `win32`-scoped `PATH` trimming in `typescript-cli` (#63, #67).
- **shmuelie-devenv:** documented `Get-InstalledPSResource` ignoring
  `$env:PSModulePath` and requiring `-Path` for custom module directories in
  `powershell-profile` (#62, #66).
- **shmuelie-devenv:** added PowerShell parameter-prefix compatibility guidance
  to `powershell-scripting`, covering cross-set collisions, explicit
  compatibility aliases, and a before/after binder probe verified on PowerShell
  7.7.1 and Windows PowerShell 5.1 (#61, #65).

## [2.9.0] - 2026-10-09

The aggregate release includes `shmuelie-copilot` 1.3.0 and `shmuelie-dotnet`
1.4.0. Other focused plugin versions and catalog metadata (2.1.0) are
unchanged because the set of plugins did not change. The catalog contains
43 skills across eight focused plugins.

### Added
- **shmuelie-dotnet:** new `shared-dotnet-api` skill for a typed core shared by
  PowerShell cmdlets and a CLI, with a runnable synthetic read/mutation fixture
  and cross-host binding, safety, output, cancellation, and error tests (#56).
- **shmuelie-copilot:** new `scripted-batch-execution` skill for batching
  predictable, lengthy shell work into a temporary script while preserving
  progress, failures, bounded diagnostics, and cleanup (#54).

### Changed
- **shmuelie-copilot:** documented version-qualified passive UI-server
  observation, resume hazards, pending-request gaps, authorization checks,
  connection cleanup, and a synthetic pending-form test (#53).
- **shmuelie-dotnet:** synthetic `.mc` AdditionalFiles guidance for Roslyn
  generators, including MC parsing, language/include selection, source
  diagnostics, 32-bit exception HResults, and generator-driver tests (#52).

## [2.8.0] - 2026-09-20

The aggregate release introduces `shmuelie-github` 1.0.0 and `shmuelie-nuget`
1.0.0, and includes `shmuelie-dotnet` 1.3.1. Catalog metadata advances to 2.1.0
for the two new focused plugins. Other focused plugin versions are unchanged.
The catalog now contains 41 skills across eight focused plugins.

### Added
- `shmuelie-nuget` with four library/package/CI/release skills, a pinned canonical
  example, credential-free release decision tests, and copyable tag-publishing
  templates (#48, #50).
- `shmuelie-github` focused plugin with five skills for issue triage, design
  preparation, PRs, label/milestone administration, and GitHub releases (#47, #49).
  Includes explicit approval boundaries and credential-free scenario walkthroughs.

### Changed
- Keep general .NET setup in `dotnet-project-init`; move detailed library
  packaging and release guidance into the new focused plugin.

## [2.7.0] - 2026-09-11

The aggregate release includes `shmuelie-devenv` 1.4.0 and `shmuelie-dotnet`
1.3.0. Other focused plugin versions and catalog metadata are unchanged.

### Added
- **shmuelie-dotnet:** new `linqpad-duckdb` skill with pinned synthetic
  Parquet/Delta examples, logical/physical schema mapping, optional Azure
  credential chains, and scan-cost guidance.
- **shmuelie-devenv:** new `threat-model-files` skill covering read-only `.tm7`
  serialization, nested properties, diagram-scoped references, STRIDE/triage
  summaries, and explicitly synthetic parsing fixtures.

## [2.6.0] - 2026-09-11

The aggregate release includes `shmuelie-dotnet` 1.2.0. Other focused plugin
versions and catalog metadata are unchanged.

### Added
- **shmuelie-dotnet:** new `openapi-client-generation` skill with pinned
  generation inputs, specification enrichment, fake-transport endpoint tests
  and runtime-qualified trimming/AOT guidance.
- **shmuelie-dotnet:** new `event-contracts` skill for typed diagnostic dimensions,
  missing values, activity/retry relationships, partial results, and decoded
  event inspection, with a synthetic EventSource contract example.

## [2.5.0] - 2026-09-11

The aggregate release includes `shmuelie-authoring` 1.1.0. Other focused
plugin versions and catalog metadata are unchanged.

### Added
- **shmuelie-authoring:** new `project-proposal` workflow for classified,
  non-overwriting offline proposal packages with compact/split layouts,
  configurable field counting, and local structural/link validation.
- **shmuelie-authoring:** new `project-header-artwork` guidance for approved
  visual briefs, inspected banner output, preserved sources, safe links, and
  explicit generation, prompt-only, blocked, and unchanged states.

### Fixed
- **shmuelie-authoring:** preserved authored punctuation in readability corpora,
  with explicit separators, scorer context, sample sizes and a synthetic
  demonstration of preprocessing-driven grade changes.

## [2.4.0] - 2026-09-11

The aggregate release includes `shmuelie-devenv` 1.3.0 and `shmuelie-dotnet`
1.1.0. Other focused plugin versions and catalog metadata are unchanged.

### Added
- **shmuelie-devenv:** new `windows-self-hosted-runner` skill for clean-image
  bootstrap, service identity, compatible toolchains, scoped SDK installs,
  short-lived credentials, readiness evidence, and resource-owned recovery.
- **shmuelie-dotnet:** new `msix-servicing` skill covering deployment hooks,
  registered full-trust servicing, activation boundaries, idempotent migrations,
  and qualified update-task verification with foreground recovery.
- **shmuelie-devenv:** new `azure-pipelines-powershell` skill covering evaluation
  phases, safe value binding, explicit publication gates, project-owned package
  versions, and small no-network transformation examples.
- **shmuelie-dotnet:** added scoped MSIX packaging and bundling diagnostics for
  build-engine selection, RID/restore scope, trimming/AOT properties, native
  tool discovery, duplicate bundle payloads, and older-platform extensions.

## [2.3.0] - 2026-09-11

The aggregate release includes `shmuelie-devenv` 1.2.0. Other focused plugin
versions and catalog metadata are unchanged.

### Added
- **shmuelie-devenv:** added control-safe filesystem directory reporting and
  origin-scoped popup exclusion from shared status/cache access without stale
  parent-state restoration.
- **shmuelie-devenv:** added lifetime-qualified cache identity and atomic
  snapshot guidance with a disposable, coordinated multi-process lab and
  explicit failure, abandonment, and delivery-acknowledgment boundaries.
- **shmuelie-devenv:** added ownership-preserving configuration maintenance
  guidance with relative-link inspection, isolated writer probes, preserved
  backups, explicit drift-conflict review, and broken-link recovery.
- **shmuelie-devenv:** documented executable, shell-shim, launcher, and child
  environment boundaries, including fresh toolchain shells and scoped tmux
  environment forwarding.

### Fixed
- **shmuelie-devenv:** replaced per-startup completion-cache version probes with
  no-spawn application discovery and metadata-based freshness checks, including
  cache age limits, missing tools, and safe regeneration.

## [2.2.0] - 2026-09-10

The aggregate release includes `shmuelie-copilot` 1.2.0 and
`shmuelie-devenv` 1.1.0. Other focused plugin versions are unchanged.

### Added
- **shmuelie-copilot:** expanded session-repair guidance with request/result
  pairing, session-relative ordering, cross-reference integrity, and fictional
  fixtures for truncated or inconsistent history.
- **shmuelie-copilot:** added bounded, notification-aware delegated-work
  supervision to playbook guidance, including milestone expectations and safe
  responses to blockers, drift, and unavailable live progress.
- **shmuelie-devenv:** new `powershell-gallery-publishing` skill — tag-triggered
  GitHub Actions publishing to the PowerShell Gallery (`<Module>-vX.Y.Z` tags with a
  tag-vs-manifest version check, glob-scoped API keys behind a named environment),
  cutting a release, the "GitHub fires no tag workflows when more than three tags are
  pushed at once" gotcha, and first-come module-name reservation.

### Fixed
- Updated the documentation catalog to include `powershell-gallery-publishing`,
  with six devenv skills and 23 skills overall.
- **shmuelie-copilot:** distinguished chronological session reports from derived
  final-state PR descriptions, with a synthetic example preserving delivered
  behavior, relevant evidence, risks, limitations, and future work.
- **shmuelie-copilot:** aligned the scan-learnings prompt with release-based
  versioning, preserving existing versions during content scans and requiring
  per-skill and repository `[Unreleased]` notes, owning-plugin README updates,
  and marketplace validation.

## [2.1.0] - 2026-08-09

### Added
- copilot-session-management: Windows desktop notification diagnostics (native
  toast AUMID `GitHub.Copilot.CLI`, focus-gated firing, unregistered-AUMID silent
  drop, missing-toast checklist).
- plugin-authoring: Hooks (lifecycle plugins) section — plugin loader drops
  `plugin.json` `hooks`; `copilot-hooks.json` loads only via Agency `--plugin-dir`
  or in-repo `.github/hooks/`; Copilot CLI has no completion event.

## [2.0.0] - 2026-08-05

First public release and multi-plugin restructure. The aggregate
`shmuelie-skills` plugin moves to 2.0.0 (the notification plugin was removed)
and the six focused plugins debut at 1.0.0.

### Added
- New `shmuelie-copilot`, `shmuelie-devenv`, `shmuelie-authoring`,
  `shmuelie-dotnet`, `shmuelie-systems`, and `shmuelie-typescript` focused plugins.
- Copilot session reporting, usage analysis, playbook, session-management, and
  plugin-authoring skills; PowerShell profile, local MCP server, RFC-authoring,
  and writing-level skills.
- Per-skill `CHANGELOG.md` in every skill directory, seeded from repository
  history and required by marketplace validation.
- A Markdown documentation site under `docs/` with a Jekyll build, plus a
  marketplace validation script that also verifies every on-disk plugin has a
  marketplace entry and that the aggregate plugin's skills equal the union of the
  focused plugins' skills.

### Changed
- Restructured into a multi-plugin marketplace: every skill now lives in a
  self-contained focused plugin, and the aggregate plugin loads only focused
  skill directories (no root `skills/`).
- Removed all references to private orchestration tooling; plugin authoring and
  session management use native Copilot CLI marketplace commands, and
  writing-level analysis operates only on user-provided or local text.
- Each focused plugin README documents its own skills and features in full; the
  root README is a concise index.
- Documentation authored in Markdown; the Pages workflow builds with Jekyll.

### Removed
- Removed the notification plugin, whose plugin-level hook injection depended on
  tooling unavailable to public Copilot CLI users.
- Removed personal-infrastructure host names from `copilot-instructions.md` and
  the historical changelog provenance notes.

## [1.12.0] - 2026-08-02

### Added
- New **powershell-scripting** skill: idiomatic PowerShell for destructive/bulk scripts —
  `SupportsShouldProcess` + `ConfirmImpact`, native `-WhatIf`/`-Confirm` instead of custom
  `-Execute`/typed-`yes` gates, per-operation `$PSCmdlet.ShouldProcess`, anti-patterns to
  replace, and preview-then-apply verification
- csharp-interop: CsWin32 `[GeneratedComInterface]` support (v0.3.298+), `CsWin32RunAsBuildTask`,
  in-memory generation (write helper against expected API and let the compiler confirm),
  COM server/class-factory (`DllGetClassObject`, friendly `IClassFactory` `out nint`,
  `ComInterfaceMarshaller`), shell icon handlers (`CreateIconFromResourceEx`, ICONDIR, MSIX
  multi-PNG best-fit), and a Native Hosting (DNNE / nethost) section (nethost from
  `Microsoft.NETCore.App.Host.win-<rid>`, `DNNE_API_OVERRIDE=`, `dnne_abort` via
  `/alternatename`, `%(ResolvedAppHostPack.PackageDirectory)`)
- dotnet-project-init: `.sln`→`.slnx` migration (`dotnet sln migrate`) and mixed C#/C++
  toolset modernization (PlatformToolset v143→v145, CppWinRT 3.0 proxy winmd verification)
- embedded-cpp: C++-standard-vs-libc decoupling, libstdc++ size flags
  (`--enable-clocale=generic`, `--disable-libstdcxx-verbose`), flaky GCC ICE under parallel
  builds, UPX-too-slow caveat, long-running-freeze leak diagnosis via host valgrind harness
  + `/proc` polling, release-only-what-links discipline, and MQTT QoS 0 retained for telemetry
- shell-wsl: one-connection `tar`-over-SSH deployment (`-ch`/symlink follow), version-aware
  updater (`--version` vs GitHub tag + portable semver comparator), and output quieting
  (`apt-get -qq` over `apt`, keep stderr/status lines)
- Source: Shmuelie.WinRTServer v3 redesign, mfi-custom-code Buildroot/MIPS/deploy sessions,
  reusable .NET COM/DNNE interop techniques, and a PowerShell worktree-migration script

## [1.11.0] - 2026-07-20

### Added
- shell-wsl skill: Cargo.lock reproducibility section — commit lockfile for binaries,
  unpinned transitive deps break over time (cookie/time incompatibility example),
  fixes via pin/constrain/drop-feature, Docker COPY gotcha, `cargo tree -i` diagnosis
- msix-store-submission skill: installer parity section (file-type associations, App Paths,
  context menus, PATH via execution aliases when migrating from Inno Setup/MSI) and
  VM testing section (signing, -AllowUnsigned, Developer Mode, Insider CLSID)
- Source: a Rust build-failure session and a packaged VS Code MSIX session

## [1.10.2] - 2026-05-31

### Fixed
- Assembly version access pattern in dotnet-project-init: corrected to use AOT-safe
  `typeof(T).Assembly` instead of `Assembly.GetExecutingAssembly()` (stack-frame
  reflection is not Native AOT compatible)

## [1.10.1] - 2026-05-20

### Changed
- Updated dotnet-project-init skill:
  - Added MTP vs VSTest runner conflict warning for .NET 10+ (`xunit.runner.visualstudio`
    is a VSTest adapter and conflicts with `global.json` MTP config)
  - Added assembly version access pattern (`AssemblyInformationalVersionAttribute`)
- Source: windows-tmux versioning session

## [1.10.0] - 2026-05-10

### Added
- New **msix-store-submission** skill: Microsoft Store submission for any MSIX app —
  Partner Center identity alignment (Name, Publisher CN, PhoneProductId), signing config
  (AppxPackageSigningEnabled=false, GenerateTemporaryStoreCertificate), self-contained
  packaging with framework PackageDependency stripping MSBuild target, 4-part version
  requirements, solution platform locking, CI/CD workflow with MSBuild, and submission checklist
- Source: modern-meeter Store submission commits + copilot-instructions.md

## [1.9.0] - 2026-05-10

### Added
- New **icon-assets** skill: application and NuGet package icon creation — MSIX visual
  asset sets (all required sizes, targetsize/altform-unplated naming), NuGet PackageIcon
  csproj wiring, web favicons, platform-appropriate design style guidelines (Fluent for
  Windows, Material for Android), SVG source convention, and generation tool options
  (ImageMagick, Inkscape CLI, icotool, design tools, AI generation)
- Source: modern-meeter, windows-tmux, modern-proxy, matroska-full-support, WinRTServer,
  app-routing, shmuelie.englard.net asset patterns + Microsoft design guidelines

## [1.8.0] - 2026-05-07

### Added
- Old kernel / uClibc compatibility section to embedded-cpp skill:
  - `statx` syscall failure on pre-4.11 kernels (`UCLIBC_USE_TIME64` fix)
  - `std::filesystem` auto-detection causing `CLI11_HAS_FILESYSTEM` issues
  - Relative vs absolute path pitfalls on embedded devices
  - Carriage return corruption from Windows-edited scripts
- MQTT topic ID deduplication patterns (connector/device/name triple-duplication fix)
- Multi-project monorepo versioning (per-project CHANGELOGs, `project/vX.Y.Z` tag pattern)
- Source: 14 WSL mfi-custom-code sessions, 3 cloud sessions (modern-meeter, easy-shul, tehillim)

## [1.7.2] - 2026-03-28

### Fixed
- plugin.json description now mentions all skill areas (added Roslyn, Qualcomm AIC)
- plugin.json keywords now include `qualcomm`, `aic100`, `stable-diffusion`
- README sources now includes kemono-helpers repo

## [1.7.1] - 2026-03-26

### Changed
- Expanded the known SSH hosts used for session sweeps
- Scanned 2 Mac sessions (macOS build server setup) — learnings noted but too
  niche for a standalone skill; will consolidate if more macOS/CI sessions emerge

## [1.7.0] - 2026-03-25

### Added
- HTTP API client patterns to typescript-cli skill: DDoS-Guard bypass (`Accept: text/css`),
  forced gzip decompression, Swagger/OpenAPI response drift, cookie-based auth,
  and multi-key filename indexing for O(1) matching
- Source: kemono-helpers session (11 turns)

## [1.6.0] - 2026-03-24

### Added
- New **roslyn-sourcegen** skill: Roslyn incremental source generators — IIncrementalGenerator
  pipeline design, equatable models with EquatableArray\<T\>, ForAttributeWithMetadataName,
  testing with CSharpGeneratorDriver, analyzer diagnostic patterns, NuGet packaging layout,
  nested type handling, and common pitfalls (parameter modifiers, async return types)
- Source: 4 sessions covering WSDL source generator, COM interface versioning generator,
  OneFuzz MSBuild-to-generator conversion, and telemetry event generator

## [1.5.1] - 2026-03-22

### Changed
- Restructured copilot-instructions sweep process into 10 explicit steps
- VS Code session scanning (steps 2-4) now clearly separated: JSONL/JSON files,
  state.vscdb CLI sessions, and SSH remote host extraction with known hosts list

## [1.5.0] - 2026-03-22

### Added
- ComfyUI WebSocket integration patterns (AsyncAPI, per-channel streaming, progress relay)
- Proxmox administration patterns (system update scripts, container troubleshooting, drive health, backup optimization)
- Jellyfin server administration (hardware acceleration setup, media troubleshooting)
- Expanded VS Code session discovery in copilot-instructions (4 format types, remote host extraction)

### Changed
- Updated homelab-infra skill with learnings from Proxmox, Jellyfin, and ComfyUI remote sessions

## [1.4.0] - 2026-03-22

### Added
- New **qualcomm-aic** skill: Qualcomm Cloud AI 100 NPU development — SDK management,
  GLIBCXX RUNPATH conflict, ONNX→QPC compilation, SD model type detection via safetensors
  keys, LoRA auto-activation control, job ETA, and SD WebUI API patterns
- Source: Qualcomm Cloud AI 100 development sessions

## [1.3.1] - 2026-03-22

### Changed
- Expanded copilot-instructions with detailed VS Code chat JSONL parsing guide for skill sweeps

## [1.3.0] - 2026-03-22

### Added
- `.github/copilot-instructions.md` to guide periodic skill sweeps
- "Updating Skills from New Sessions" section in README

## [1.2.0] - 2026-03-22

### Added
- CHANGELOG.md following Keep a Changelog format
- CHANGELOG.md to project structure in README

## [1.1.0] - 2026-03-22

### Added
- Keep a Changelog and Semantic Versioning guidance to the `dotnet-project-init` skill
- CHANGELOG.md

## [1.0.0] - 2026-03-21

### Added
- Initial plugin release with 8 skills:
  - **winui3-msix** — WinUI 3 binding, MSIX packaging, WinAppSDK test architecture
  - **csharp-interop** — CsWin32, LibraryImport, ConPTY, Native AOT patterns
  - **dotnet-project-init** — Directory.Build.props, CI workflows, project scaffolding
  - **deploy-scripts** — MSIX loose-file, WinAppDeployCmd, ADB deployment
  - **typescript-cli** — Process pools, atomic caching, rate limiting, shutdown
  - **embedded-cpp** — Buildroot cross-compilation, CMake, binary size optimization, Catch2
  - **shell-wsl** — Shell script patterns, WSL quirks, embedded device deployment, Rust/Cargo
  - **homelab-infra** — Proxmox GPU passthrough, HA dashboards, Jellyfin plugins, ComfyUI nodes
- `plugin.json` manifest for `copilot plugin install`
- `.github/plugin/marketplace.json` for marketplace discovery

[Unreleased]: https://github.com/shmuelie/shmuelie-skills/compare/v3.7.0...HEAD
[3.7.0]: https://github.com/shmuelie/shmuelie-skills/compare/v3.6.0...v3.7.0
[3.6.0]: https://github.com/shmuelie/shmuelie-skills/compare/v3.5.0...v3.6.0
[3.5.0]: https://github.com/shmuelie/shmuelie-skills/compare/v3.4.0...v3.5.0
[3.4.0]: https://github.com/shmuelie/shmuelie-skills/compare/v3.3.0...v3.4.0
[3.3.0]: https://github.com/shmuelie/shmuelie-skills/compare/v3.2.0...v3.3.0
[3.2.0]: https://github.com/shmuelie/shmuelie-skills/compare/v3.1.0...v3.2.0
[3.1.0]: https://github.com/shmuelie/shmuelie-skills/compare/v3.0.0...v3.1.0
[3.0.0]: https://github.com/shmuelie/shmuelie-skills/compare/v2.12.0...v3.0.0
[2.12.0]: https://github.com/shmuelie/shmuelie-skills/compare/v2.11.0...v2.12.0
[2.11.0]: https://github.com/shmuelie/shmuelie-skills/compare/v2.10.0...v2.11.0
[2.10.0]: https://github.com/shmuelie/shmuelie-skills/compare/v2.9.0...v2.10.0
[2.9.0]: https://github.com/shmuelie/shmuelie-skills/compare/v2.8.0...v2.9.0
[2.8.0]: https://github.com/shmuelie/shmuelie-skills/compare/v2.7.0...v2.8.0
[2.7.0]: https://github.com/shmuelie/shmuelie-skills/compare/v2.6.0...v2.7.0
[2.6.0]: https://github.com/shmuelie/shmuelie-skills/compare/v2.5.0...v2.6.0
[2.5.0]: https://github.com/shmuelie/shmuelie-skills/compare/v2.4.0...v2.5.0
[2.4.0]: https://github.com/shmuelie/shmuelie-skills/compare/v2.3.0...v2.4.0
[2.3.0]: https://github.com/shmuelie/shmuelie-skills/compare/v2.2.0...v2.3.0
[2.2.0]: https://github.com/shmuelie/shmuelie-skills/compare/v2.1.0...v2.2.0
[2.1.0]: https://github.com/shmuelie/shmuelie-skills/compare/v2.0.0...v2.1.0
[2.0.0]: https://github.com/shmuelie/shmuelie-skills/releases/tag/v2.0.0
