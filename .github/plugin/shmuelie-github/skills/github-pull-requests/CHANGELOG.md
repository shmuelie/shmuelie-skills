# Changelog - github-pull-requests

Following [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-27

### Added
- Documented preserving required status-check names with a lightweight
  aggregator job when converting single jobs into matrices, server-side stacked
  PR updates via `gh pr edit --base main` + `gh pr update-branch`, and piping
  bulleted Markdown through `--body-file -` to avoid `gh` flag parsing errors
  (#146).

## 2026-09-20

### Added
- PR creation/update, review coordination, guarded authorized merges, and
  scenarios for stacked branches, failed checks, and changed heads.
