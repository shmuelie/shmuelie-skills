# Changelog — typescript-cli

Notable changes to the **typescript-cli** skill. Repository-wide and marketplace
history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-27

### Added
- Documented Node 22+/23+ `require(esm)` `ERR_REQUIRE_ASYNC_MODULE` with
  `gulp-cli` top-level `await`, `CI=true pnpm install --frozen-lockfile` for
  non-interactive shells, and preferring explicit `package.json` `"files"`
  allowlists + `npm pack --dry-run` over `.npmignore` (#145).

## 2026-12-09

### Added
- Documented Windows MSIX App Execution Alias (`IO_REPARSE_TAG_APPEXECLINK`)
  `fs.existsSync`/`fs.statSync` `EACCES` failures in Node.js, including the
  dead-symlink-safe `readlinkSync` + `lstatSync` + `accessSync` probe,
  `resolvedViaAlias` tracking, `WindowsApps` scan/watch avoidance, and
  `win32`-scoped `PATH` trimming (#63).

## 2026-03-25

### Added
- HTTP API client patterns: bot-protection bypass headers, forced gzip
  decompression, Swagger/OpenAPI response drift, cookie-based auth, and multi-key
  filename indexing for O(1) matching.

## 2026-03-21

### Added
- Initial skill: process pool management, atomic cache writes (`.tmp` + rename),
  cache versioning with migration, adaptive rate limiting, SIGINT graceful
  shutdown, multi-tier file matching, Windows `MAX_PATH` handling, and `??` vs
  `||` pitfalls.
