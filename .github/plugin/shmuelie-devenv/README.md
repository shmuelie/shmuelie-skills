# shmuelie-devenv

Developer-environment engineering: reliable shell and WSL workflows,
elevation-free user-mode Windows OpenSSH over Dev Tunnels, local .NET MCP
servers, and read-only threat-model file analysis.

PowerShell/DSC, CI/runners, and MSIX deployment scripts now live in dedicated
sibling plugins: `shmuelie-powershell`, `shmuelie-ci`, and `shmuelie-msix`.

**Version:** 2.3.0

## Install

```text
copilot plugin marketplace add shmuelie/shmuelie-skills
copilot plugin install shmuelie-devenv@shmuelie-skills
```

Update or remove:

```text
copilot plugin update shmuelie-devenv
copilot plugin uninstall shmuelie-devenv
```

## Skills

### local-mcp-server-development

Build local MCP servers in .NET that drive desktop applications via COM/WinRT:
STA dispatching, tool gating, ProgID probing, single-file publish for stdio
transport, and checking for an existing server before authoring a new one.

### mcp-http-oauth

Build remote Streamable HTTP MCP servers with OAuth 2.1 discovery (`RFC 9728`,
`RFC 8414`, bounded `RFC 7591` DCR with `https:` / `RFC 8252` loopback checks),
read/write scope separation and anti-escalation refresh tokens, draft-by-default
and `dryRun` mutating tools, and surfacing upstream HTTP validation errors.

### shell-wsl

Reliable shell scripting and WSL: `exit` vs `return`, quoting, `mkdir -p`,
`set -euo pipefail`, Bash/ShellCheck pitfalls (`if ! func`, `SC2337`, `SC1003`),
`tmux 3.8a` `terminal-features` (`progressbar` OSC `9;4` / `hyperlinks` OSC 8),
Python `~/.local` shadowing -> `uv tool` migration, `pipx --force` cleanup,
WSL systemd detection, APT keyring refresh, one-connection `tar`-over-SSH
deployment, version-aware updaters, output quieting, embedded device deployment,
Cargo.lock reproducibility, and Rust/Cargo clippy patterns. Includes tmux
server, session, and child-process environment boundaries.

### threat-model-files

Read-only `.tm7` serialization and namespace inspection, nested properties,
diagram-scoped relationships, STRIDE/triage reporting, and explicit unknowns.
Includes a reduced synthetic fixture and a profile-gated parsing example.

### windows-usermode-sshd

Elevation-free, loopback-only user-mode Windows OpenSSH server (`sshd.exe`) over
Microsoft Dev Tunnels with `dtssh`: avoiding `SYSTEM` S4U logon failures on
Entra-joined devices, hardened per-user `sshd_config` (lowercase `AllowUsers`,
key-only auth, ED25519 host key ACLs), headless `AtLogOn` Task Scheduler
autostart via `conhost.exe --headless`, leaked terminal environment scrubbing,
and `dtssh` `ProxyCommand` client setup.

## Example requests

```text
Fix this shell script so set -e does not terminate the caller.
Build a local MCP server for a Windows desktop application.
Triage the threats in this .tm7 threat model file.
Set up elevation-free user-mode Windows sshd over a Microsoft Dev Tunnel.
```

## Platform notes

- Shell guidance applies to Linux, macOS, WSL, and remote Unix-like targets.
- COM/WinRT MCP servers require Windows and a suitable .NET SDK.
- User-mode Windows OpenSSH hosting requires Windows 10/11 OpenSSH Server and Microsoft Dev Tunnels (`devtunnel` + `dtssh` on clients).

## Changelog

Each skill has its own `CHANGELOG.md`; marketplace-wide history is in the
[repository changelog](../../../CHANGELOG.md).
