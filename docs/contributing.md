---
title: Contributing
description: How to author, validate, and document reusable GitHub Copilot CLI skills and focused plugins for the Shmuelie Copilot Skills marketplace.
---

# Contributing

A useful skill captures a repeatable technique, a non-obvious failure mode, or a
workflow that applies beyond one repository.

## Choose an owner

Every skill belongs to exactly one focused plugin. Reuse an existing plugin when
the topic fits coherently; create a new plugin only for a distinct subject area.

## Create the skill

```text
.github/plugin/<plugin>/skills/<skill-name>/SKILL.md
.github/plugin/<plugin>/skills/<skill-name>/CHANGELOG.md
```

Each skill directory contains its own `SKILL.md` and `CHANGELOG.md`.

Required frontmatter:

```markdown
---
name: example-skill
description: "Specific capability and trigger phrases. Use when asked to..."
---
```

## Content expectations

- Explain when the pattern applies and when it does not.
- Include commands, code, error messages, and concrete fixes.
- Document failure modes and tradeoffs, not only the happy path.
- Remove credentials, private endpoints, and organization-only dependencies.
- Prefer public documentation links and portable examples.

## Manifests and cross-harness catalog sync

- **Focused plugins (`.github/plugin/<plugin>/plugin.json`)** use the closed
  **Agent Plugins 1.0** schema
  (`"$schema": "https://agent-plugins.org/schemas/1.0.0/plugin.schema.json"`).
  Do **not** add legacy `skills` or `readme` fields — skills are discovered
  automatically from `<plugin-root>/skills/<name>/SKILL.md`, and `README.md`
  lives at the plugin root by convention.
- **Root aggregate (`plugin.json`)** remains in **legacy Copilot plugin format**
  (no Agent Plugins `$schema`, preserving its 14-path `skills` array) so
  `copilot plugin install shmuelie/shmuelie-skills` stays backward compatible
  without introducing a root `skills/` directory.
- **Cross-harness catalog (`.claude-plugin/marketplace.json`)** is generated
  from `.github/plugin/marketplace.json` and the focused `plugin.json` files.
  Whenever you edit a focused `plugin.json` or `.github/plugin/marketplace.json`,
  regenerate it with:

  ```powershell
  pwsh -NoProfile -File ./scripts/Sync-Marketplace.ps1
  ```

  Do not add per-plugin `.claude-plugin/plugin.json` files — Claude reads
  plugin metadata directly from `.claude-plugin/marketplace.json`.

## Update release surfaces

1. Add an entry to the skill's own `CHANGELOG.md` (each skill directory has one).
2. Update the owning plugin README.
3. Record the change under `## [Unreleased]` in the repository `CHANGELOG.md`.
4. Update the root README and documentation site if the catalog changed.
5. Run `pwsh -NoProfile -File ./scripts/Sync-Marketplace.ps1` if any plugin
   manifest or `.github/plugin/marketplace.json` metadata changed.

**Do not bump any version for a content change.** Plugin versions
(`plugin.json` and their `marketplace.json` entries) and the catalog
`metadata.version` change only when a release is cut — see
[Releasing](#releasing). Between releases, versions stay fixed and changes
accumulate under `[Unreleased]`.

## Releasing

A release is the only time versions change:

1. Choose the plugins included in the release and their new semantic versions.
2. Update each released plugin's `plugin.json` and its `.github/plugin/marketplace.json`
   entry; update `metadata.version` only if the catalog composition changed.
3. Run `pwsh -NoProfile -File ./scripts/Sync-Marketplace.ps1` to keep
   `.claude-plugin/marketplace.json` in sync.
4. Move the relevant `[Unreleased]` notes into a dated version section in the
   repository `CHANGELOG.md` and update the comparison links.
5. Update the `**Version:**` header in each released plugin README.
6. Commit, tag the release, and publish.

## Validate

```powershell
pwsh -NoProfile -File ./scripts/Test-Marketplace.ps1
copilot plugin marketplace add .
copilot plugin marketplace browse shmuelie-skills
```

The validator enforces Agent Plugins 1.0 focused manifest rules, the legacy root
aggregate contract, exact `.claude-plugin/marketplace.json` parity, portable
Agent Skills `SKILL.md` frontmatter bounds (`name` 1–64 chars lowercase
kebab-case matching directory; non-empty `description` ≤ 1,024 chars), unique
skill ownership, no root `skills/` directory, and valid documentation links and
plugin pages.

To build or preview the [DocFX](https://dotnet.github.io/docfx/) documentation
site (`docs/docfx.json`, `docs/toc.yml`, pinned in `.config/dotnet-tools.json`):

```powershell
dotnet tool restore
dotnet docfx docs/docfx.json --warningsAsErrors
dotnet docfx docs/docfx.json --serve
```
