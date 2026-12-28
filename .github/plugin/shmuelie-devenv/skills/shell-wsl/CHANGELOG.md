# Changelog — shell-wsl

Notable changes to the **shell-wsl** skill. Repository-wide and marketplace
history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-27

### Added
- `tmux 3.8a` `terminal-features` forwarding for Windows Terminal SSH
  (`progressbar` OSC `9;4`, `hyperlinks` OSC 8 + `Shift+Ctrl+Click`,
  detach/reattach requirement, `pane_pb_progress`, and `PROMPT_COMMAND`
  auto-clear) (#142).
- Bash/ShellCheck error-handling pitfalls (`if ! func` disabling `set -e`,
  `SC2337` `grep -q` under `pipefail`, `SC1003` ST-terminated escapes),
  `~/.local` Python package shadowing -> `uv tool` migration, `pipx --force`
  metadata loop cleanup, and APT `/etc/apt/keyrings/*.gpg` refresh (#142).

## 2026-09-11

### Added
- tmux server-vs-pane environment guidance: scope temporary variables to the
  created child, avoid leaking one-off values through global server state, and
  prefer fresh panes/windows for alternate toolchains.

## 2026-08-02

### Added
- One-connection `tar`-over-SSH deployment (`-ch` / symlink follow), a
  version-aware updater (`--version` vs GitHub tag with a portable semver
  comparator), and output quieting (`apt-get -qq`, keeping stderr/status lines).

## 2026-07-20

### Added
- Cargo.lock reproducibility: commit the lockfile for binaries, how unpinned
  transitive dependencies break over time, and `cargo tree -i` diagnosis.

## 2026-03-21

### Added
- Initial skill: shell script bugs (`exit` vs `return`, quoting, `mkdir -p`),
  `set -euo pipefail`, WSL systemd detection, APT troubleshooting, embedded device
  deployment, and Rust/Cargo clippy patterns.
