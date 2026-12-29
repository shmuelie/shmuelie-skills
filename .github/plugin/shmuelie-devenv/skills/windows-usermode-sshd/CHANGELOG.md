# Changelog — windows-usermode-sshd

Notable changes to the **windows-usermode-sshd** skill. Repository-wide and
marketplace history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-28

### Added
- Documented stopping/disabling the built-in `SYSTEM` `sshd` service, the
  Microsoft Store MSIX `WindowsApps\pwsh.exe` App Execution Alias caveat and
  non-MSIX `C:\Program Files\PowerShell\7\pwsh.exe` fallback, Linux
  `/usr/local/bin/devtunnel` non-interactive `PATH` placement, and runnable
  end-to-end verification checks (loopback listener, key auth + PowerShell 7
  shell, password rejection, SFTP, and PowerShell remoting subsystem) (#154, #159).

## 2026-12-25

### Added
- Initial skill: elevation-free, loopback-only user-mode Windows OpenSSH server
  (`sshd.exe`) over Microsoft Dev Tunnels with `dtssh`, covering Entra-joined
  S4U avoidance, hardened per-user `sshd_config` (lowercase `AllowUsers`,
  key-only auth, ED25519 host key ACLs), headless `AtLogOn` Task Scheduler
  autostart via `conhost.exe --headless`, leaked terminal environment
  scrubbing, and `dtssh` `ProxyCommand` client setup (#129).
