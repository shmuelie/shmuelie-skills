# Changelog — windows-desktop-auth

Notable changes to the **windows-desktop-auth** skill. Repository-wide and
marketplace history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-16

### Added
- Initial skill: MSAL + WAM broker HWND anchoring in `WinExe` apps (avoiding
  `GetConsoleWindow()`), silent-token `IsSignedIn` / `MsalUiRequiredException`
  pitfall, DPAPI token cache vs MSIX `%LOCALAPPDATA%` virtualization,
  cancellable device-code and WebView2 `ICustomWebUi` fallback flows, and
  windowed Windows Hello (`UserConsentVerifier`) from desktop windows and
  headless helper processes (#73).
