# shmuelie-dotnet

Core .NET and C# engineering: shared APIs, repository setup, managed/native
interop, Roslyn source generators, OpenAPI client generation, and diagnostic
event contracts.

WinUI 3, MSIX packaging/assets, Microsoft Store submission, and LINQPad/DuckDB
data analysis now live in dedicated sibling plugins: `shmuelie-winui`,
`shmuelie-msix`, `shmuelie-microsoft-store`, and `shmuelie-data`.

**Version:** 2.0.0

## Install

```text
copilot plugin marketplace add shmuelie/shmuelie-skills
copilot plugin install shmuelie-dotnet@shmuelie-skills
```

Update or remove:

```text
copilot plugin update shmuelie-dotnet
copilot plugin uninstall shmuelie-dotnet
```

## Skills

### shared-dotnet-api

Host-independent typed operations with thin PowerShell and CLI adapters.
Includes a dependency-free synthetic read/mutation example with executable
cross-host tests for binding, `-WhatIf`, output, cancellation, and errors.

### openapi-client-generation

Reproducible Kiota client generation with pinned inputs/tooling, preserved
specification enrichment, endpoint ownership, and fake-transport tests.
Trimming and AOT claims are qualified by the tested runtime combination.

### event-contracts

Typed diagnostic event schemas, missing-value handling, retry/activity
correlation, and field-level inspection with a synthetic EventSource contract
example and explicit ETW/EventPipe/sink boundaries.

### csharp-interop

COM and P/Invoke interop: CsWin32 setup and `[GeneratedComInterface]` COM
(build-task mode, in-memory generation, 3-slot `IInspectable` vtable padding
for WinRT interop interfaces), COM server/class-factory (`DllGetClassObject`,
`ComInterfaceMarshaller`), shell icon handlers (`CreateIconFromResourceEx`),
native hosting via DNNE/nethost, `LibraryImport` marshalling, the ConPTY HPCON
calling-convention bug, `NativeLibrary.SetDllImportResolver`, Native AOT +
trimming, VT escape-sequence parsing, IPC message patterns, and plugin path
security.

### dotnet-project-init

Modern .NET repository setup: `Directory.Build.props` centralized configuration,
`global.json` test-runner setup for .NET 10+, `.sln`→`.slnx` migration, mixed
C#/C++ toolset modernization, GitHub Actions CI for .NET and MSIX, project
instructions, and general versioning reminders. Detailed library packaging and
publication belong to `shmuelie-nuget`.

### roslyn-sourcegen

Roslyn incremental source generators: `IIncrementalGenerator` pipeline design,
equatable pipeline models with `EquatableArray<T>`, `ForAttributeWithMetadataName`,
testing with `CSharpGeneratorDriver`, analyzer diagnostic patterns, NuGet
packaging layout, nested-type handling, and common pitfalls. Includes a
synthetic Windows Message Compiler `.mc` AdditionalFiles scenario with
language/include options, full-code HResult preservation, and compilation tests.

## Example requests

```text
Share one typed .NET API between a PowerShell module and a CLI.
Set up this repository with Directory.Build.props and a .slnx solution.
Generate a COM interface with CsWin32 and GeneratedComInterface.
Fix this incremental generator so caching works correctly.
Generate a reproducible Kiota HTTP client for this OpenAPI spec.
```

## Requirements

Requirements vary by skill and may include a current .NET SDK, CsWin32, Kiota,
or Roslyn packages.

## Changelog

Each skill has its own `CHANGELOG.md`; marketplace-wide history is in the
[repository changelog](../../../CHANGELOG.md).
