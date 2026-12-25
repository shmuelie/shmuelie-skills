---
title: shmuelie-powershell
description: GitHub Copilot CLI plugin for PowerShell scripting, interactive profiles, PowerShell Gallery publishing, and Microsoft DSC v3 resources.
---

# shmuelie-powershell

PowerShell engineering: safe cmdlets, interactive PSReadLine profiles,
PowerShell Gallery releases, and Microsoft DSC v3 resources. **4 skills.**

[Plugin README](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-powershell/README.md)

## Install

```text
copilot plugin marketplace add shmuelie/shmuelie-skills
copilot plugin install shmuelie-powershell@shmuelie-skills
```

## Skills

| Skill | Use it for |
|---|---|
| [dsc-v3-resources](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-powershell/skills/dsc-v3-resources/SKILL.md) | Native AOT command-based DSC v3 resources, MSIX discovery, adapter pretest gotchas, and discovery performance |
| [powershell-gallery-publishing](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-powershell/skills/powershell-gallery-publishing/SKILL.md) | Tag-triggered PowerShell Gallery publishing and module releases |
| [powershell-profile](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-powershell/skills/powershell-profile/SKILL.md) | Profiles, PSReadLine, prompts, and terminal recovery |
| [powershell-scripting](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-powershell/skills/powershell-scripting/SKILL.md) | Safe destructive and bulk cmdlets, PS 5.1 encoding, regex hygiene, and Pester CI sharding |

## Bundled LSP server

`shmuelie-powershell` ships LSP configuration for
[`@libredsc/dsc-language-server`](https://github.com/LibreDsc/dsc-vscode-completion/tree/main/server)
(`com.github.copilot/lsp.json` for GitHub Copilot CLI and `.lsp.json` for
Claude Code), mapping `.yaml`, `.yml`, and `.json` (the server self-filters to
DSC configuration documents and ignores ordinary YAML/JSON files).

**Prerequisites:** Node.js 22+, `dsc` on `PATH`, and:

```text
npm install -g @libredsc/dsc-language-server
```

Verify registration in GitHub Copilot CLI with `copilot lsp list` or
`/lsp test dsc`. If `dsc-language-server` is not installed, all skills continue
to load without error.
