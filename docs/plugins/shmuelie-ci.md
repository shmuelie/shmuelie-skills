---
title: shmuelie-ci
description: GitHub Copilot CLI plugin for Azure Pipelines PowerShell YAML authoring, Managed DevOps Pools for private GitHub repositories, and Windows self-hosted GitHub Actions runners.
---

# shmuelie-ci

CI/CD engineering for Azure Pipelines PowerShell YAML, Managed DevOps Pools for
private GitHub repositories, and Windows self-hosted GitHub Actions runners.
**3 skills.**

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
| [windows-self-hosted-runner](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-ci/skills/windows-self-hosted-runner/SKILL.md) | Clean Windows runner bootstrap, service identity, SDK access, readiness, and hybrid Linux/Windows CI |
