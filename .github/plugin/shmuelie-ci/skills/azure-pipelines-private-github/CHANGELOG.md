# Changelog — azure-pipelines-private-github

Notable changes to the **azure-pipelines-private-github** skill. Repository-wide
and marketplace history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-23

### Added
- Initial skill covering Azure Pipelines with Managed DevOps Pools for private
  and personal GitHub repositories: `$0` out-of-pocket Visual Studio Azure
  credit billing, Stateless/Stateful scaling, Entra ID and personal MSA
  provisioning workarounds (including temporary native Entra SP pool creation
  and `az.cmd` Python bypass), PAT-less GitHub App Manifest + zero-dependency
  `node:crypto` RS256 token minting with offline tests, dual-runner and elevated
  Windows agent gotchas, and `app_id: 9426` branch-protection cutover (#117, #118).
