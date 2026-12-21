---
title: Plugins
---

# Plugins

Each skill belongs to exactly one focused plugin. The aggregate root plugin
(`shmuelie-skills`) loads all eight skill directories without duplicating skill
ownership.

| Plugin | Skills | Focus |
|---|---:|---|
| [`shmuelie-authoring`](shmuelie-authoring.md) | 4 | RFC-style specifications, readability, project proposals, and artwork |
| [`shmuelie-copilot`](shmuelie-copilot.md) | 6 | Copilot sessions, reports, playbooks, scripted batch execution, and plugin/extension authoring |
| [`shmuelie-devenv`](shmuelie-devenv.md) | 10 | PowerShell, DSC v3 resources, shell, deployment, CI, local MCP servers, and threat-model files |
| [`shmuelie-dotnet`](shmuelie-dotnet.md) | 16 | Shared .NET APIs, API clients, interop, diagnostics, DuckDB, WinUI 3, Community Toolkit, Native AOT, tray/auth, MSIX, Store listing automation, and assets |
| [`shmuelie-github`](shmuelie-github.md) | 5 | Issue/PR workflows, design readiness, repository administration, and releases |
| [`shmuelie-nuget`](shmuelie-nuget.md) | 4 | Library projects, NuGet authoring, CI, and releases |
| [`shmuelie-systems`](shmuelie-systems.md) | 3 | Embedded C++, homelab infrastructure, and AI accelerators |
| [`shmuelie-typescript`](shmuelie-typescript.md) | 1 | Reliable TypeScript and Node.js command-line applications |

Total: **49 skills** across **8 focused plugins**.

## Installing

Install the aggregate plugin for all 49 skills:

```text
copilot plugin install shmuelie/shmuelie-skills
```

Or add the marketplace and install individual plugins — see the
[installation guide](../installation.md).
