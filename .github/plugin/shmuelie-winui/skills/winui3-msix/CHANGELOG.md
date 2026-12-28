# Changelog — winui3-msix

Notable changes to the **winui3-msix** skill. Repository-wide and marketplace
history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-27

### Added
- Documented Windows App SDK `DeploymentManagerAutoInitializer`
  `[ModuleInitializer]` crash and startup overhead on unpackaged/CLI subcommands
  (e.g., `app.exe dsc ...`) and preferring upstream compiled tasks in
  `Microsoft.Windows.SDK.BuildTools.MSIX.dll` over raw `MakeAppx.exe` `<Exec>`
  wrappers (#144).

## 2026-12-21

### Added
- Documented `ScrollViewer` + `StackPanel` (`MaxWidth`/`Stretch`) horizontal
  overflow/chevron clipping fix, custom title-bar UIA pitfalls (live
  `AutomationProperties.Name`, `AccessibilityView="Raw"` on decorative
  separators, `NavigationViewItem` `AutomationId`), `PasswordBox` (`Peek`) for
  sensitive tokens, `AutoSuggestBox` post-submit clearing, `32px` icon-button
  alignment, dynamic `IAppInfoProvider` version display, conditional
  `NavigationViewItem` live fallback, `uap17:UpdateWhileInUse="defer"`, and
  PFN/integrity-based packaged peer verification (#79).

### Changed
- Trimmed the Windows Community Toolkit summary to cross-reference the new
  dedicated `winui3-community-toolkit` skill (#81).

## 2026-12-16

### Changed
- Modernized data binding guidance to C# 13/14 `partial` `[ObservableProperty]`
  (`CommunityToolkit.Mvvm` 8.4+) with compiled `{x:Bind}` everywhere and active
  `MVVMTK0045` enforcement; demoted legacy reflection `{Binding}` + `[Bindable]`
  notes to a fallback caveat (#70).
- Updated test architecture to prefer a dedicated WinUI-free `*.ViewModels`
  library with thin platform seams over `<Compile Include>` file globs (#70).

### Added
- Reactive MVVM page lifecycle (`AsyncPageViewModelBase`: TTL caching,
  `SemaphoreSlim` deduplication, `OnNavigatedTo`/`OnNavigatedFrom`, cancellable
  commands, and `IMessenger` invalidation) (#70).
- XAML and windowing gotchas (`InitializeComponent()` inline
  `IsSelected="True"`/`IsOn="True"` crash, built-in `NavigationView` Settings,
  `AppWindow.SetIcon` loose-asset copying, visible-monitor window bounds,
  custom title bar + theme sync, `Resources.resw`, `AutomationProperties`) and
  `CommunityToolkit.WinUI` `8.2.x` control patterns (#70).

## 2026-09-11

### Added
- Packaging and bundling troubleshooting covering compatible VS MSBuild,
  single-architecture restore scope, publish-property conflicts, native tool
  discovery, recursive bundle inputs, and older-platform `.appx` payload names.

## 2026-03-21

### Added
- Initial skill: WinUI 3 data binding pitfalls (`{x:Bind}` vs `{Binding}` vs
  `[Bindable]`), MSIX packaging (`EnableMsixTooling`, manifest requirements,
  loose-file registration), WinAppSDK test project architecture, and dependency
  injection patterns.
