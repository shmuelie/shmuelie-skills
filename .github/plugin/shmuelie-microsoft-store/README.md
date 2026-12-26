# shmuelie-microsoft-store

Microsoft Store packaging, Partner Center submission, compliance verification,
and automated delta Store listing bundles.

**Version:** 1.2.0

## Install

```text
copilot plugin marketplace add shmuelie/shmuelie-skills
copilot plugin install shmuelie-microsoft-store@shmuelie-skills
```

Update or remove:

```text
copilot plugin update shmuelie-microsoft-store
copilot plugin uninstall shmuelie-microsoft-store
```

## Skills

### msix-store-submission

Microsoft Store submission for any MSIX app: Partner Center identity alignment
(including real `PhonePublisherId` and `uap17:UpdateWhileInUse=defer`), signing
configuration, unsigned-publisher rules, Store `.csproj` flags, RID-gated
self-contained packaging with framework-dependency stripping, Native AOT console
`Exe` packaging (`IncludePublishItemsOutputGroup` + tool-only
`Microsoft.WindowsAppSDK.Base`), MakePri `scale-100` collision avoidance, 4-part
`uint16` versioning and 3-way tag/csproj/manifest parity, `<= 1,500`-char Store
release notes, Native AOT `.appxsym` PDB parity, deterministic CI +
`/PDBALTPATH:%_PDB%` path stripping, verified `.msixupload` + provenance,
Store `winget --source msstore` install docs, Actions `retention-days` hygiene,
pre-public compliance checklist, Store vs. `winget-pkgs` signing matrix,
installer parity, and WACK / clean-VM testing.

### store-listing-automation

Microsoft Store Partner Center listing automation: canonical multi-locale
`store/listing.json` + Draft 2020-12 JSON Schema, end-user Store copy rules
excluding implementation jargon (such as Native AOT / NAOT, frameworks, and
packaging internals), exact Partner Center API
`imageType` enums and 7 canonical Store artwork sizes with upper-two-thirds
safe-zone design rules (titled poster/box/compact cards + text-free 16:9 hero
and 1000×800 background), clean-UI 1920×1080 desktop screenshots, Partner
Center H.264/AAC-LC Fast Start trailers + WebVTT captions, Keep a Changelog
release-note drafting (`<!-- internal -->` filtering), offline validation
(including binary PNG/ICO/MP4 atom/`ffprobe` checks and 21-word keyword limit),
deterministic cross-PowerShell SHA-256 delta-only `*_store-listing.zip`
bundles, direct Partner Center Submission API automation
(`Submit-MicrosoftStore.mjs` with release-intent gating, Pricing v2
preservation, `targetPublishMode=Manual`, and chunked SAS Blob upload), and
Windows PowerShell 5.1 ASCII/encoding guardrails.

## Changelog

Each skill has its own `CHANGELOG.md`; marketplace-wide history is in the
[repository changelog](../../../CHANGELOG.md).
