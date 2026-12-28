# Changelog

All notable changes to `oidc-trusted-publishing` will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/),
and this project adheres to [Semantic Versioning](https://semver.org/).

## [Unreleased]

## 2026-12-27

### Added
- Initial `oidc-trusted-publishing` skill covering tokenless GitHub Actions OIDC
  Trusted Publishing for npm (Node 24 / `npm >= 11.5.1`, omitting
  `registry-url` in `actions/setup-node`, post-Sep 2026 `npm stage publish`
  default `ENEEDAUTH` trap), Visual Studio Code Marketplace (`@vscode/vsce` 4+
  `--oidc`), Open VSX, and Visual Studio Marketplace VSIX
  (`VsixPublisher.exe publish -oidc` and `VsixPub0023` `<Tags>` validation)
  (#139).
