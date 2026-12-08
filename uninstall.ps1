$ErrorActionPreference = 'Stop'
$profilePath = $PROFILE.CurrentUserAllHosts
if (Test-Path $profilePath) {
    $content = [IO.File]::ReadAllText($profilePath)
    $updated = [regex]::Replace($content, '(?ms)^# BEGIN DEV-TERMINAL\r?\n.*?^# END DEV-TERMINAL\r?\n?', '')
    if ($updated -ne $content) {
        Copy-Item $profilePath ($profilePath + '.dev-terminal.' + (Get-Date -Format 'yyyyMMddHHmmssfff') + '.bak')
        [IO.File]::WriteAllText($profilePath, $updated, (New-Object System.Text.UTF8Encoding($true)))
    }
}
Write-Host 'Profile integration removed. Open a new PowerShell window.' -ForegroundColor Green
