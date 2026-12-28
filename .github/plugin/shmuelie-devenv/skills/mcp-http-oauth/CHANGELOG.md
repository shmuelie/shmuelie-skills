# Changelog

All notable changes to `mcp-http-oauth` will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/),
and this project adheres to [Semantic Versioning](https://semver.org/).

## [Unreleased]

## 2026-12-27

### Added
- Initial `mcp-http-oauth` skill covering Streamable HTTP MCP OAuth 2.1
  (`RFC 9728` Protected Resource Metadata, `RFC 8414` Authorization Server
  Metadata, bounded `RFC 7591` DCR with `https:` / `RFC 8252` loopback
  validation), read/write scope separation and refresh anti-escalation,
  `dryRun`/draft-by-default write tools, and surfacing upstream HTTP validation
  bodies in MCP errors (#140).
