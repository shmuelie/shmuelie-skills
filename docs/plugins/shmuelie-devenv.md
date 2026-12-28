---
title: shmuelie-devenv
description: GitHub Copilot CLI plugin for shell and WSL reliability, user-mode Windows OpenSSH over Dev Tunnels, local .NET and Streamable HTTP OAuth 2.1 MCP servers, and read-only threat-model file analysis.
---

# shmuelie-devenv

Build reliable shell/WSL workflows, elevation-free user-mode Windows OpenSSH
over Dev Tunnels, local .NET and Streamable HTTP OAuth 2.1 MCP servers, and
read-only threat-model file analysis. **5 skills.**

PowerShell/DSC, CI/runners, and MSIX deployment scripts live in
[`shmuelie-powershell`](shmuelie-powershell.md),
[`shmuelie-ci`](shmuelie-ci.md), and [`shmuelie-msix`](shmuelie-msix.md).

[Plugin README](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-devenv/README.md)

## Install

```text
copilot plugin marketplace add shmuelie/shmuelie-skills
copilot plugin install shmuelie-devenv@shmuelie-skills
```

## Skills

| Skill | Use it for |
|---|---|
| [local-mcp-server-development](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-devenv/skills/local-mcp-server-development/SKILL.md) | Local .NET MCP servers for desktop automation |
| [mcp-http-oauth](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-devenv/skills/mcp-http-oauth/SKILL.md) | Remote Streamable HTTP MCP OAuth 2.1, scope enforcement, safe write tools, and upstream error surfacing |
| [shell-wsl](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-devenv/skills/shell-wsl/SKILL.md) | Reliable shell scripts, tmux 3.8a OSC 9;4/8, WSL, Python/pipx/APT hygiene, SSH deployment, and Cargo |
| [threat-model-files](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-devenv/skills/threat-model-files/SKILL.md) | Read-only tm7 dictionaries, diagrams, threat triage, and unresolved references |
| [windows-usermode-sshd](https://github.com/shmuelie/shmuelie-skills/blob/main/.github/plugin/shmuelie-devenv/skills/windows-usermode-sshd/SKILL.md) | Elevation-free loopback-only Windows OpenSSH (`sshd.exe`) over Microsoft Dev Tunnels (`dtssh`) |
