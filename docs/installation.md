---
title: Installation
description: Install focused Agent Plugins 1.0 packages or the Copilot CLI aggregate catalog across GitHub Copilot CLI, Copilot app, VS Code, Claude, OpenAI Codex, and Agent Skills harnesses.
---

# Installation

Install only the focused plugins you need (supported across every target
harness) or use the aggregate root plugin in GitHub Copilot CLI.

## GitHub Copilot CLI

### Aggregate installation

The legacy root `plugin.json` includes every skill from all 14 focused plugins:

```text
copilot plugin install shmuelie/shmuelie-skills
```

### Focused marketplace installation

Add the marketplace once, browse it, then install individual focused plugins:

```text
copilot plugin marketplace add shmuelie/shmuelie-skills
copilot plugin marketplace browse shmuelie-skills
copilot plugin install shmuelie-dotnet@shmuelie-skills
copilot plugin install shmuelie-winui@shmuelie-skills
copilot plugin install shmuelie-msix@shmuelie-skills
copilot plugin install shmuelie-microsoft-store@shmuelie-skills
copilot plugin install shmuelie-powershell@shmuelie-skills
copilot plugin install shmuelie-ci@shmuelie-skills
```

### Direct subdirectory installation

A focused plugin can also be installed without registering the marketplace:

```text
copilot plugin install shmuelie/shmuelie-skills:.github/plugin/shmuelie-dotnet
```

### Verify, update, or remove (Copilot CLI)

```text
copilot plugin list
copilot plugin update plugin-name
copilot plugin update --all
copilot plugin uninstall plugin-name

copilot plugin marketplace update shmuelie-skills
copilot plugin marketplace remove shmuelie-skills
```

In an interactive session, run `/skills list` to inspect loaded skills.

## GitHub Copilot app

Strict Agent Plugins 1.0 surfaces should register the marketplace and install
focused plugins rather than the legacy root aggregate:

1. Open the **Customize** sidebar in the GitHub Copilot app.
2. Open marketplace settings and add `shmuelie/shmuelie-skills`.
3. Browse `shmuelie-skills` and install the focused plugins you want (for example
   `shmuelie-dotnet`, `shmuelie-github`, or `shmuelie-ci`).
4. Verify installed skills appear in your session's customization / skills list.

## Visual Studio Code

Visual Studio Code consumes the focused **Agent Plugins 1.0** packages from
`.github/plugin/marketplace.json`:

1. Register `shmuelie/shmuelie-skills` in your VS Code Copilot plugin
   marketplace settings (avoid installing the legacy root aggregate).
2. Browse the marketplace and install individual focused plugins.
3. Reload or open a new Copilot chat session and verify the installed skills are
   discoverable in the Skills / Customizations view.

## Claude (Claude Code CLI & Cowork / desktop)

The repository publishes a synced `.claude-plugin/marketplace.json` listing all
14 focused plugins (omitting the legacy root aggregate):

### Claude Code CLI

```text
claude plugin marketplace add shmuelie/shmuelie-skills
claude plugin install shmuelie-dotnet@shmuelie-skills
claude plugin install shmuelie-github@shmuelie-skills
```

Verify with `claude plugin list` or `/skills` inside a session.

### Claude Cowork / desktop

1. Open **Add → Add marketplace** and enter `shmuelie/shmuelie-skills`.
2. Browse the 14 focused plugins and install the ones relevant to your work.

> **Note:** `shmuelie-copilot` targets GitHub Copilot workflows (session
> management, playbooks, and Copilot CLI plugin/extension authoring) and is
> marked accordingly in its description.

## OpenAI Codex & Other Agent Skills Harnesses

`.claude-plugin/marketplace.json` also enables **OpenAI Codex** legacy
marketplace discovery and structured **`npx skills`** installation (usable with
Cursor, Gemini CLI, OpenCode, and other Agent Skills-compatible clients):

```text
npx skills add shmuelie/shmuelie-skills --list
npx skills add shmuelie/shmuelie-skills
```

You can also point any Agent Skills-compatible loader directly at individual
`.github/plugin/<plugin>/skills/<skill>/SKILL.md` directories. Companion
`*.prompt.md` files inside a few skills are optional and safely ignored by
harnesses that do not load prompt templates.

## Environment scope

Plugin installation is local to the environment where each agent harness runs.
Install again in WSL, containers, SSH hosts, or remote development machines.

## Troubleshooting

- Confirm the repository and plugin subdirectory are reachable.
- Refresh the marketplace catalog before installing a newly added plugin.
- Reinstall after testing changes from a local clone.
- On strict Agent Plugins 1.0 surfaces (Copilot app, VS Code), install focused
  plugins from the marketplace rather than the legacy root aggregate.
- Use `copilot plugin list` or `claude plugin list` to confirm which plugins are
  installed and active.
