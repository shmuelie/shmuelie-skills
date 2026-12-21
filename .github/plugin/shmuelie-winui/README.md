# shmuelie-winui

WinUI 3 and Windows desktop application engineering: modern `{x:Bind}`/MVVM
architecture, Windows Community Toolkit controls, Native AOT guardrails,
system-tray shells, and Windows desktop authentication.

**Version:** 1.0.0

## Install

```text
copilot plugin marketplace add shmuelie/shmuelie-skills
copilot plugin install shmuelie-winui@shmuelie-skills
```

Update or remove:

```text
copilot plugin update shmuelie-winui
copilot plugin uninstall shmuelie-winui
```

## Skills

### winui3-msix

WinUI 3 applications: C# 13/14 `partial` `[ObservableProperty]` with compiled
`{x:Bind}`, WinUI-free `*.ViewModels` test architecture with platform seams,
reactive TTL-cached MVVM lifecycles, XAML/windowing/UIA accessibility gotchas
(`ScrollViewer` overflow, live title-bar `AutomationProperties`, `PasswordBox`
tokens, dynamic `IAppInfoProvider` version, conditional `NavigationView`
fallback), MSIX packaging (`EnableMsixTooling`, manifest requirements,
`uap17:UpdateWhileInUse="defer"`, PFN/integrity peer verification, loose-file
registration), and dependency injection patterns. Includes packaging failure
diagnostics for VS MSBuild, RID/restore scope, trimming/AOT configuration,
recursive bundle inputs, and older-platform payloads.

### winui3-community-toolkit

Windows Community Toolkit (`CommunityToolkit.WinUI.*` `8.2.x` and
`CommunityToolkit.Mvvm` `8.4+`) for WinUI 3: verified `nuget.org` packages vs.
Labs warnings, Native AOT reflection-removal migrations (`ObservableValidator`,
`ObservableRecipient.IsActive`, `AdvancedCollectionView`, `SwitchPresenter`,
`Shimmer`, `IValueConverter`), concrete `SettingsCard`/`Segmented`/
`GridSplitter`/`WrapPanel`/`MetadataControl`/`NetworkHelper`/
`DispatcherQueueTimer.Debounce` recipes with cleanup rules, and C# 13/14
`partial` `[ObservableProperty]` MVVM patterns.

### winui3-native-aot

Native AOT (`PublishAot=true`) for WinUI 3: day-one AOT/trim analyzer
guardrails, self-contained WinAppSDK requirement, CsWinRT `partial` discipline,
the `ComboBox.ItemsSource = string[]` runtime AOT crash, zero-reflection
replacements for JSON/YAML/validation/messaging/DI/XAML, `DisplayArea.FindAll()`
workaround, Windows Community Toolkit AOT compatibility matrix,
`vcvarsall`/`vswhere` x64+arm64 linking, native sidecar DLLs, `.appxsym` PDB
parity with `/PDBALTPATH:%_PDB%` source-path stripping, and runtime
`HasCLR=False` / zero-CoreCLR verification.

### winui3-tray-shell

System-tray and background WinUI 3 desktop apps: `H.NotifyIcon.WinUI`
`ContextMenuMode.PopupMenu` `Command`-only gotcha, windowless tray-only
`ContextMenuStrip` menus, pure Win32 `Shell_NotifyIconW` AOT tray hosts,
dual-subsystem `Exe` + `WinExe` CLI/tray launchers, async host shutdown deadlock
avoidance, window restore from tray, `--minimized` startup, minimize-to-tray,
single-instance `AppInstance` activation, MSIX `windows.startupTask`, and
Windows toast notifications (logo overrides, indeterminate
`AppNotificationProgressBar` XML cards, and background error surfacing).

### windows-desktop-auth

Windows desktop authentication across WinUI 3, WPF, WinForms, and headless
helpers: MSAL + WAM broker HWND anchoring (never `GetConsoleWindow()`),
silent-token `IsSignedIn` / `MsalUiRequiredException` guardrails, DPAPI token
cache vs MSIX `%LOCALAPPDATA%` virtualization, cancellable device-code and
WebView2 `ICustomWebUi` fallbacks, and windowed Windows Hello
(`UserConsentVerifier`).

## Changelog

Each skill has its own `CHANGELOG.md`; marketplace-wide history is in the
[repository changelog](../../../CHANGELOG.md).
