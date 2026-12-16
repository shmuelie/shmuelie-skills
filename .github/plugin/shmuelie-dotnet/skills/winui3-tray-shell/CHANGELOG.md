# Changelog — winui3-tray-shell

Notable changes to the **winui3-tray-shell** skill. Repository-wide and
marketplace history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-16

### Added
- Initial skill: `H.NotifyIcon.WinUI` `ContextMenuMode.PopupMenu` `Command`-only
  gotcha, window restore from tray (`OverlappedPresenter` + `CsWin32`
  `SetForegroundWindow`), `--minimized` startup, minimize-to-tray, single-instance
  `AppInstance` activation, MSIX `windows.startupTask`, and Windows toast
  notifications with `SetAppLogoOverride` and background error surfacing (#72).
