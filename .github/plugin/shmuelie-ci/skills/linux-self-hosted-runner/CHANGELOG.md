# Changelog

All notable changes to `linux-self-hosted-runner` will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/),
and this project adheres to [Semantic Versioning](https://semver.org/).

## [Unreleased]

## 2026-12-27

### Added
- Initial `linux-self-hosted-runner` skill covering multi-slot unprivileged
  Proxmox LXC runner hosts (`nesting=1,keyctl=1`, `gh-runner@.service`,
  `gh-runners.slice`), `fromJSON(vars.USE_SELF_HOSTED_LINUX ...)` dynamic
  workflow routing, PAT-less GitHub App reactive budget-annotation failover,
  and operational health verification (#138).
