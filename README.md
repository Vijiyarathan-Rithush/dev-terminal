# Dev Terminal

Minimal PowerShell prompt with a cyan path, purple Git branch and history suggestions.

## Install on Windows

Download this repository as a ZIP using Code > Download ZIP, extract it, and open PowerShell in the extracted folder. Review the scripts, then run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1
```

For PowerShell 7, replace powershell with pwsh. Install separately in each edition you use. Open a new window afterwards. If your existing execution policy blocks profiles, review it with Get-ExecutionPolicy -List; on a personal PC you may choose Set-ExecutionPolicy -Scope CurrentUser RemoteSigned. Organizational policies may override this.

No administrator rights or prompt framework required. Git, Maven, IntelliJ and WSL are optional and must be installed separately for their respective commands. Existing profiles are backed up before modification.

## Commands

- z socialcard: find a project in ~/dev, ~/projects or ~/source/repos, or navigate to a path.
- test: run Maven or Gradle tests.
- lg: show Git history.
- linux: open WSL in the current directory.
- idea .: use IntelliJ's own command-line launcher if configured on PATH.

The prompt uses terminal palette colors; exact shades depend on your terminal theme. PSReadLine history predictions require a compatible installed version.

## Uninstall

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\uninstall.ps1
```

Use the same PowerShell edition as installation. This removes the profile integration while preserving other profile settings and backups. The copied profile remains in ~/.dev-terminal and can be deleted manually after uninstalling from all editions.

## Status

Initial implementation; not yet tested on Windows.

## Background

The profile requests pure black (#000000) using console colors and OSC 11. If your terminal does not support that sequence or uses a custom palette, set Windows Terminal > Settings > your PowerShell profile > Appearance > Background color to #000000, with opacity 100% and acrylic disabled. The profile does not rewrite Windows Terminal settings.
