# Changelog — homelab-infra

Notable changes to the **homelab-infra** skill. Repository-wide and marketplace
history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-27

### Added
- Proxmox ZFS ARC sizing (`/etc/modprobe.d/zfs.conf` + `proxmox-boot-tool
  refresh`), HP Linux fan/BIOS telemetry (`hp-wmi-sensors` / `hp-bioscfg`),
  Home Assistant `proxmoxve_custom` + PBS-only `proxmox_sensors` pairing,
  Lovelace HACS vs local resource conflict avoidance, HAOS add-on to Proxmox
  LXC migration (`ha backups new --app`, `ip6=auto`, verified cutover), and
  Immich/Audiobookshelf/Jellyfin media library patterns (#143).

## 2026-03-22

### Added
- ComfyUI WebSocket integration patterns, Proxmox administration patterns, and
  Jellyfin server administration.

## 2026-03-21

### Added
- Initial skill: Proxmox NVIDIA GPU passthrough to LXC containers, Home Assistant
  dashboard YAML and entity naming, Jellyfin plugin provider architecture, and
  ComfyUI custom node development.
