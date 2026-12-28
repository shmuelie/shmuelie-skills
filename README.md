# shmuelie-skills

Public portable agent skills, grouped into 14 focused plugins for **GitHub
Copilot CLI**, the **GitHub Copilot app**, **Visual Studio Code**, **Claude**
(Claude Code CLI and Cowork / desktop), **OpenAI Codex**, and other Agent
Skills-compatible harnesses.

### Quick install

**GitHub Copilot CLI** (full aggregate or focused plugin):

```text
copilot plugin install shmuelie/shmuelie-skills
```

```text
copilot plugin marketplace add shmuelie/shmuelie-skills
copilot plugin install shmuelie-dotnet@shmuelie-skills
```

**Claude Code CLI**:

```text
claude plugin marketplace add shmuelie/shmuelie-skills
claude plugin install shmuelie-dotnet@shmuelie-skills
```

**Agent Skills CLI (`npx skills`)**:

```text
npx skills add shmuelie/shmuelie-skills
```

See the [installation guide](docs/installation.md) for **GitHub Copilot app**,
**Visual Studio Code**, **Claude Cowork**, **OpenAI Codex**, and verification
commands.

## Plugins

| Plugin | Focus |
|---|---|
| [`shmuelie-authoring`](docs/plugins/shmuelie-authoring.md) | RFC-style specifications, readability, project proposals, artwork, and DocFX sites |
| [`shmuelie-ci`](docs/plugins/shmuelie-ci.md) | Azure Pipelines PowerShell YAML, Managed DevOps Pools for private GitHub repos, Windows/Linux self-hosted GitHub Actions runners, and OIDC Trusted Publishing |
| [`shmuelie-copilot`](docs/plugins/shmuelie-copilot.md) | Copilot sessions, reports, playbooks, scripted batch execution, and plugin/extension authoring |
| [`shmuelie-data`](docs/plugins/shmuelie-data.md) | Local and cloud Parquet/Delta data analysis with LINQPad and DuckDB.NET |
| [`shmuelie-devenv`](docs/plugins/shmuelie-devenv.md) | Shell/WSL reliability, user-mode Windows OpenSSH over Dev Tunnels, local .NET and Streamable HTTP OAuth 2.1 MCP servers, and read-only threat-model file analysis |
| [`shmuelie-dotnet`](docs/plugins/shmuelie-dotnet.md) | Core .NET and C# engineering: setup, shared APIs, interop, Roslyn, OpenAPI clients, and event contracts |
| [`shmuelie-github`](docs/plugins/shmuelie-github.md) | GitHub issues, design preparation, PRs, labels, milestones, and releases |
| [`shmuelie-microsoft-store`](docs/plugins/shmuelie-microsoft-store.md) | Microsoft Store MSIX submission, Partner Center compliance, and delta listing automation |
| [`shmuelie-msix`](docs/plugins/shmuelie-msix.md) | MSIX servicing tasks, visual icon assets, and loose-file or remote deployment scripts |
| [`shmuelie-nuget`](docs/plugins/shmuelie-nuget.md) | .NET libraries, NuGet packages, CI, and versioned releases |
| [`shmuelie-powershell`](docs/plugins/shmuelie-powershell.md) | PowerShell scripting, profiles, PowerShell Gallery publishing, and Microsoft DSC v3 resources |
| [`shmuelie-systems`](docs/plugins/shmuelie-systems.md) | Embedded C++, homelab infrastructure, and AI accelerators |
| [`shmuelie-typescript`](docs/plugins/shmuelie-typescript.md) | Reliable TypeScript and Node.js command-line applications |
| [`shmuelie-winui`](docs/plugins/shmuelie-winui.md) | WinUI 3 apps, Windows Community Toolkit, Native AOT, system-tray shells, and Windows desktop auth |

## Documentation

- [Overview](docs/index.md)
- [Installation](docs/installation.md)
- [Plugins & skills](docs/plugins/index.md)
- [Contributing](docs/contributing.md)
- [Changelog](CHANGELOG.md)
