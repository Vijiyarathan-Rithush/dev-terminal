$ErrorActionPreference = 'Stop'
$destination = Join-Path $HOME '.dev-terminal'
$profilePath = $PROFILE.CurrentUserAllHosts
$start = '# BEGIN DEV-TERMINAL'
$end = '# END DEV-TERMINAL'
New-Item -ItemType Directory -Path $destination -Force | Out-Null
Copy-Item (Join-Path $PSScriptRoot 'profile.ps1') (Join-Path $destination 'profile.ps1') -Force
New-Item -ItemType Directory -Path (Split-Path $profilePath) -Force | Out-Null
$content = ''
if (Test-Path $profilePath) { $content = [IO.File]::ReadAllText($profilePath) }
if (-not $content.Contains($start)) {
    if (Test-Path $profilePath) {
        Copy-Item $profilePath ($profilePath + '.dev-terminal.' + (Get-Date -Format 'yyyyMMddHHmmssfff') + '.bak')
    }
    $block = @'
# BEGIN DEV-TERMINAL
. (Join-Path $HOME '.dev-terminal/profile.ps1')
# END DEV-TERMINAL
'@
    [IO.File]::WriteAllText($profilePath, ($content + [Environment]::NewLine + $block + [Environment]::NewLine), (New-Object System.Text.UTF8Encoding($true)))
}
Write-Host 'Installed. Open a new PowerShell window.' -ForegroundColor Green
