# Set console colors without modifying Windows Terminal settings.
try {
    $Host.UI.RawUI.BackgroundColor = 'Black'
    $Host.UI.RawUI.ForegroundColor = 'White'
    if ($Host.UI.SupportsVirtualTerminal) {
        $esc = [char]27
        # OSC 11 sets the default background in compatible terminals.
        [Console]::Write("$esc]11;#000000$([char]7)")
    }
    Clear-Host
} catch { }
function global:prompt {
    $location = (Get-Location).Path
    if ($location.StartsWith($HOME + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) {
        $location = '~' + $location.Substring($HOME.Length)
    } elseif ($location -eq $HOME) { $location = '~' }
    Write-Host ($location.Replace('\','/')) -ForegroundColor Cyan -NoNewline
    if (Get-Command git -ErrorAction SilentlyContinue) {
        $branch = git branch --show-current 2>$null
        if ($branch) { Write-Host "  git:$branch" -ForegroundColor Magenta -NoNewline }
    }
    Write-Host ''
    Write-Host ([char]0x276F) -ForegroundColor Cyan -NoNewline
    return ' '
}
if (Get-Module -ListAvailable PSReadLine) {
    Import-Module PSReadLine
    Set-PSReadLineOption -EditMode Emacs
    if ((Get-Command Set-PSReadLineOption).Parameters.ContainsKey('PredictionSource')) {
        Set-PSReadLineOption -PredictionSource History
    }
}
function global:z {
    param([string]$Name)
    if (-not $Name) { Set-Location $HOME; return }
    if (Test-Path -LiteralPath $Name -PathType Container) { Set-Location -LiteralPath $Name; return }
    foreach ($root in @("$HOME/dev", "$HOME/projects", "$HOME/source/repos")) {
        $target = Join-Path $root $Name
        if (Test-Path -LiteralPath $target -PathType Container) { Set-Location -LiteralPath $target; return }
    }
    Write-Warning "Directory not found: $Name"
}
function global:test {
    if (Test-Path ./mvnw.cmd) { & ./mvnw.cmd test }
    elseif (Test-Path ./gradlew.bat) { & ./gradlew.bat test }
    elseif (Test-Path ./pom.xml) { & mvn test }
    else { Write-Warning 'No Maven or Gradle project found.' }
}
function global:lg { & git log --oneline --graph --decorate -20 }
function global:linux { & wsl.exe --cd (Get-Location).Path }
