# Changelog — plugin-authoring

Notable changes to the **plugin-authoring** skill. Repository-wide and
marketplace history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-23

### Added
- Documented portable **Agent Plugins 1.0** manifests (`$schema`, closed schema
  fields, automatic `skills/` discovery, `com.github.copilot/` namespace),
  legacy multi-path aggregate manifests, generated `.claude-plugin/marketplace.json`
  cross-harness catalogs, Agent Skills frontmatter length/naming bounds, and
  multi-surface distribution (Copilot CLI, Copilot app, VS Code, Claude, Codex,
  and `npx skills`) (#116, #119).

### Changed
- Clarified that `.github/skills/` symlinks are optional in multi-plugin
  marketplace repositories, documenting the Windows `core.symlinks` / Developer
  Mode tradeoff and the portable `copilot plugin marketplace add .` workflow
  (#107, #114).

## 2026-12-21

### Added
- Documented Copilot CLI `1.0.128+` extensions
  (`~/.copilot/extensions/<name>/extension.mjs`, `joinSession()`,
  `session.rpc.ui.snapshot()`, `assistant.idle`, structured tool/subagent/
  compaction event fields, default `no-result` passive permission handler, and
  privacy scrubbing) (#88).

## 2026-08-09

### Added
- Hooks (lifecycle plugins) section: the plugin loader drops `plugin.json`
  `hooks`; file-based `copilot-hooks.json` loads only via Agency `--plugin-dir`
  or in-repo `.github/hooks/`; `${PLUGIN_ROOT}`; Copilot CLI has no completion
  event (only `errorOccurred`); fire-and-forget launcher rules.

## 2026-08-03

### Added
- Initial skill: author single plugins and independently versioned multi-plugin
  marketplaces for the public GitHub Copilot CLI, including manifests, skill
  conventions, in-repository discovery, versioning, and a validation checklist.

### Changed
- Rewritten around native public Copilot CLI marketplace commands, dropping any
  private orchestration tooling and per-engine internal conventions.
