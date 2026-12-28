---
title: shmuelie-ci
description: GitHub Copilot CLI plugin for Azure Pipelines PowerShell YAML authoring, Managed DevOps Pools for private GitHub repositories, Windows and Linux self-hosted GitHub Actions runners, and OIDC Trusted Publishing.
---

# shmuelie-ci

CI/CD engineering for Azure Pipelines PowerShell YAML, Managed DevOps Pools for
private GitHub repositories, Windows and Linux self-hosted GitHub Actions
runners, and OIDC Trusted Publishing.
**5 skills.**

[Plugin README](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-ci/README.md)

## Install

```text
copilot plugin marketplace add shmuelie/shmuelie-skills
copilot plugin install shmuelie-ci@shmuelie-skills
```

## Skills

| Skill | Use it for |
|---|---|
| [azure-pipelines-powershell](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-ci/skills/azure-pipelines-powershell/SKILL.md) | Pipeline expression timing, PowerShell value binding, versioning, and publication gates |
| [azure-pipelines-private-github](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-ci/skills/azure-pipelines-private-github/SKILL.md) | `$0` Visual Studio credit Managed DevOps Pools, Entra/MSA provisioning workarounds, PAT-less GitHub App tokens, and branch-protection cutover |
| [linux-self-hosted-runner](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-ci/skills/linux-self-hosted-runner/SKILL.md) | Multi-slot Proxmox LXC Linux runners, `fromJSON(vars.*)` dynamic workflow routing, and PAT-less GitHub App budget failover |
| [oidc-trusted-publishing](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-ci/skills/oidc-trusted-publishing/SKILL.md) | Tokenless GitHub Actions OIDC publishing for npm, VS Code Marketplace (`vsce --oidc`), Open VSX, and Visual Studio VSIX (`VsixPublisher -oidc`) |
| [windows-self-hosted-runner](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-ci/skills/windows-self-hosted-runner/SKILL.md) | Clean Windows runner bootstrap, service identity, SDK access, readiness, and hybrid Linux/Windows CI |
