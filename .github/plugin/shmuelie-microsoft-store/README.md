# shmuelie-microsoft-store

Microsoft Store packaging, Partner Center submission, compliance verification,
and automated delta Store listing bundles.

**Version:** 1.0.1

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

Microsoft Store submission for any MSIX app: Partner Center identity alignment,
signing configuration, unsigned-publisher rules, Store `.csproj` flags,
RID-gated self-contained packaging with framework-dependency stripping, 4-part
`uint16` versioning and 3-way tag/csproj/manifest parity, `<= 1,500`-char Store
release notes, Native AOT `.appxsym` PDB parity, deterministic CI +
`/PDBALTPATH:%_PDB%` path stripping, `.msixupload` + provenance, Actions
`retention-days` hygiene, pre-public compliance checklist, Store vs.
`winget-pkgs` signing matrix, installer parity, and WACK / clean-VM testing.

### store-listing-automation

Microsoft Store Partner Center listing automation: source-controlled
`store/listing.json` + JSON Schema CI validation, 7 Partner Center artwork
sizes, 10-screenshot and H.264/AAC-LC Fast Start trailer pipelines with WebVTT
captions, deterministic `*_store-listing.zip` submission bundles, canonical
cross-PowerShell SHA-256 delta-only diffing
(`PendingUpload`/`Uploaded`/`PendingDelete`), and Windows PowerShell 5.1
ASCII/encoding guardrails.

## Changelog

Each skill has its own `CHANGELOG.md`; marketplace-wide history is in the
[repository changelog](../../../CHANGELOG.md).
