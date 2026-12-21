---
title: Shmuelie Copilot Skills
---

# Shmuelie Copilot Skills

Reusable [GitHub Copilot CLI](https://docs.github.com/en/copilot/concepts/agents/copilot-cli/about-cli-plugins)
skills distilled from real software, infrastructure, automation, and authoring
projects.

The marketplace supports two installation styles:

- **Aggregate plugin** — install every skill with one command.
- **Focused plugins** — install only the subject areas you use.

## Quick start

```text
copilot plugin install shmuelie/shmuelie-skills
```

Then, inside an interactive session:

```text
/skills list
```

See the [installation guide](installation.md) for focused plugins, updates, and
troubleshooting.

## Marketplace at a glance

| Plugins | Skills | Aggregate installs |
|---:|---:|---:|
| 8 | 49 | 1 |

## Focused plugins

| Plugin | Skills | Best for |
|---|---:|---|
| [`shmuelie-nuget`](plugins/shmuelie-nuget.md) | 4 | Library projects, NuGet authoring, CI, and releases |
| [`shmuelie-github`](plugins/shmuelie-github.md) | 5 | Issue/PR workflows, design readiness, repository administration, and releases |
| [`shmuelie-copilot`](plugins/shmuelie-copilot.md) | 6 | Copilot sessions, reports, playbooks, scripted batch execution, and plugin/extension authoring |
| [`shmuelie-devenv`](plugins/shmuelie-devenv.md) | 10 | PowerShell, DSC v3 resources, shell, deployment, CI, local MCP servers, and threat-model files |
| [`shmuelie-authoring`](plugins/shmuelie-authoring.md) | 4 | RFC-style specifications, readability, project proposals, and artwork |
| [`shmuelie-dotnet`](plugins/shmuelie-dotnet.md) | 16 | Shared .NET APIs, API clients, interop, diagnostics, DuckDB, WinUI 3, Community Toolkit, Native AOT, tray/auth, MSIX, Store listing automation, and assets |
| [`shmuelie-systems`](plugins/shmuelie-systems.md) | 3 | Embedded C++, homelab infrastructure, and AI accelerators |
| [`shmuelie-typescript`](plugins/shmuelie-typescript.md) | 1 | Reliable TypeScript and Node.js command-line applications |

The aggregate `shmuelie-skills` plugin references all eight focused skill
directories. Each skill has exactly one focused owning plugin.

## How skills activate

Copilot CLI uses each skill's frontmatter `description` as its discovery
surface, so the relevant skill loads automatically when a request matches. You
can also name a skill explicitly:

```text
Use the powershell-scripting skill to review this deployment script.
```

A skill supplies domain context and workflow guidance. It does not install the
external tools it documents.

## Public by design

The marketplace excludes credentials, private endpoints, organization-only
systems, and tooling unavailable to public Copilot CLI users. See the
[contribution guide](contributing.md) to add a skill.
