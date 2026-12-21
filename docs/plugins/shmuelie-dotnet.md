---
title: shmuelie-dotnet
description: GitHub Copilot CLI plugin for .NET and C# engineering, shared APIs, managed/native interop, Roslyn source generators, OpenAPI clients, and event contracts.
---

# shmuelie-dotnet

Core .NET and C# engineering: shared APIs, repository setup, managed/native
interop, Roslyn source generators, OpenAPI client generation, and diagnostic
event contracts. **6 skills.**

WinUI 3, MSIX packaging/assets, Microsoft Store submission, and LINQPad/DuckDB
data analysis live in [`shmuelie-winui`](shmuelie-winui.md),
[`shmuelie-msix`](shmuelie-msix.md),
[`shmuelie-microsoft-store`](shmuelie-microsoft-store.md), and
[`shmuelie-data`](shmuelie-data.md).

[Plugin README](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-dotnet/README.md)

## Install

```text
copilot plugin marketplace add shmuelie/shmuelie-skills
copilot plugin install shmuelie-dotnet@shmuelie-skills
```

## Skills

| Skill | Use it for |
|---|---|
| [csharp-interop](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-dotnet/skills/csharp-interop/SKILL.md) | COM, P/Invoke, Native AOT, and native hosting |
| [dotnet-project-init](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-dotnet/skills/dotnet-project-init/SKILL.md) | General repository, solution, application, test, and CI setup |
| [event-contracts](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-dotnet/skills/event-contracts/SKILL.md) | Typed diagnostic fields, retry/activity correlation, and decoded-event inspection |
| [openapi-client-generation](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-dotnet/skills/openapi-client-generation/SKILL.md) | Reproducible HTTP clients, endpoint ownership, and fake-transport validation |
| [roslyn-sourcegen](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-dotnet/skills/roslyn-sourcegen/SKILL.md) | Incremental generators, analyzers, and synthetic `.mc` catalog generation |
| [shared-dotnet-api](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-dotnet/skills/shared-dotnet-api/SKILL.md) | Shared typed .NET operations with thin PowerShell and CLI adapters and executable cross-host tests |
