# shmuelie-ci

CI/CD engineering for Azure Pipelines PowerShell YAML, Managed DevOps Pools for
private GitHub repositories, and Windows self-hosted GitHub Actions runners.

**Version:** 1.0.1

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

### windows-self-hosted-runner

Clean-image Windows runner bootstrap, workload-compatible toolchains, actual
service identity, job-scoped SDK permissions, readiness evidence, short-lived
credentials, created-resource-only recovery, hybrid Linux/Windows CI offloading,
and GitHub-hosted `windows-2025` / `windows-11-arm` split patterns.

## Changelog

Each skill has its own `CHANGELOG.md`; marketplace-wide history is in the
[repository changelog](../../../CHANGELOG.md).
