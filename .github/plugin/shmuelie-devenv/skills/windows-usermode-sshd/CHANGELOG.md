# Changelog — windows-usermode-sshd

Notable changes to the **windows-usermode-sshd** skill. Repository-wide and
marketplace history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-25

### Added
- Initial skill: elevation-free, loopback-only user-mode Windows OpenSSH server
  (`sshd.exe`) over Microsoft Dev Tunnels with `dtssh`, covering Entra-joined
  S4U avoidance, hardened per-user `sshd_config` (lowercase `AllowUsers`,
  key-only auth, ED25519 host key ACLs), headless `AtLogOn` Task Scheduler
  autostart via `conhost.exe --headless`, leaked terminal environment
  scrubbing, and `dtssh` `ProxyCommand` client setup (#129).
