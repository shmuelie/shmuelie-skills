# shmuelie-ci

CI/CD engineering for Azure Pipelines PowerShell YAML, Managed DevOps Pools for
private GitHub repositories, Windows and Linux self-hosted GitHub Actions
runners, and OIDC Trusted Publishing.

**Version:** 1.1.0

## Install

```text
copilot plugin marketplace add shmuelie/shmuelie-skills
copilot plugin install shmuelie-ci@shmuelie-skills
```

Update or remove:

```text
copilot plugin update shmuelie-ci
copilot plugin uninstall shmuelie-ci
```

## Skills

### azure-pipelines-powershell

Azure Pipelines expression phases, safe PowerShell value binding, explicit
publication gates, and project-owned package versions, with pure no-network
transformation examples.

### azure-pipelines-private-github

Running Azure Pipelines backed by Managed DevOps Pools for private or personal
GitHub repositories on `$0` out-of-pocket Visual Studio Azure credits, Entra ID
and personal MSA provisioning workarounds, PAT-less GitHub App authentication,
dual-runner and elevated Windows agent gotchas, and `app_id: 9426`
branch-protection cutover.

### linux-self-hosted-runner

Multi-slot unprivileged Proxmox LXC Linux runner hosts (`nesting=1,keyctl=1`,
`gh-runner@.service`, `gh-runners.slice`), dynamic `fromJSON(vars.USE_SELF_HOSTED_LINUX ...)`
workflow routing, PAT-less GitHub App reactive budget-annotation failover, and
runner health verification.

### oidc-trusted-publishing

Tokenless GitHub Actions OIDC Trusted Publishing for npm (Node 24 / `npm >= 11.5.1`,
omitting `registry-url` in `setup-node`, post-Sep 2026 `npm stage publish`
default `ENEEDAUTH` trap), Visual Studio Code Marketplace (`@vscode/vsce` 4+
`--oidc`), Open VSX, and Visual Studio Marketplace VSIX
(`VsixPublisher.exe publish -oidc` and `VsixPub0023` `<Tags>` checks).

### windows-self-hosted-runner

Clean-image Windows runner bootstrap, workload-compatible toolchains, actual
service identity, job-scoped SDK permissions, readiness evidence, short-lived
credentials, created-resource-only recovery, hybrid Linux/Windows CI offloading,
and GitHub-hosted `windows-2025` / `windows-11-arm` split patterns.

## Changelog

Each skill has its own `CHANGELOG.md`; marketplace-wide history is in the
[repository changelog](../../../CHANGELOG.md).
