# Runs only on a disposable GitHub-hosted Windows runner. No project or user data.
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$manifest = Join-Path $PSScriptRoot 'manifests\s\sfgzs\EplStudio\0.5.0'
$wg = Get-Command winget.exe -ErrorAction SilentlyContinue
if (-not $wg) { throw 'WinGet is not installed on this runner; runtime test not performed.' }
function Invoke-WinGet {
    param([Parameter(ValueFromRemainingArguments)][string[]]$Arguments)
    & $wg.Source @Arguments
    if ($LASTEXITCODE -ne 0) { throw "WinGet command '$($Arguments[0])' exited $LASTEXITCODE" }
}
Invoke-WinGet -Arguments @('--version')
Invoke-WinGet -Arguments @('validate','--manifest',$manifest)
# Enable local-manifest testing only inside this fresh runner, not on the user's PC.
Invoke-WinGet -Arguments @('settings','--enable','LocalManifestFiles')
$packageRoot = Join-Path $env:LOCALAPPDATA 'Microsoft\WinGet\Packages'
$aliasPath = Join-Path $env:LOCALAPPDATA 'Microsoft\WinGet\Links\eplstudio.exe'
$p = $null; $installedDir=$null; $installed=$false
try {
    Invoke-WinGet -Arguments @('install','--manifest',$manifest,'--scope','user','--silent','--disable-interactivity')
    $installed=$true
    $folders = @(Get-ChildItem -LiteralPath $packageRoot -Directory -ErrorAction Stop | Where-Object Name -like 'sfgzs.EplStudio*')
    if($folders.Count -ne 1){ throw 'Expected exactly one managed EplStudio directory.' }
    $installedDir = $folders[0].FullName
    foreach($f in @('EplStudio.App.exe','EplStudio.App.dll','LICENSE.txt','THIRD-PARTY-NOTICES.txt')) {
        if (-not (Test-Path -LiteralPath (Join-Path $installedDir $f))) { throw "Missing expected file: $f" }
    }
    if (-not (Test-Path -LiteralPath $aliasPath)) { throw 'WinGet executable alias missing.' }
    $p=Start-Process -FilePath $aliasPath -WorkingDirectory $installedDir -PassThru
    Start-Sleep -Seconds 12
    $p.Refresh()
    if ($p.HasExited) { throw "Application exited prematurely: $($p.ExitCode)" }
    Write-Output "WIN_GET_INSTALL_AND_PROCESS_START_OK (window handle: $($p.MainWindowHandle); not a full GUI/user-data test)"
}
finally {
    if ($p -and -not $p.HasExited) { Stop-Process -Id $p.Id -Force -ErrorAction SilentlyContinue }
    if($installed) {
        Invoke-WinGet -Arguments @('uninstall','--id','sfgzs.EplStudio','--exact','--silent','--disable-interactivity')
        if($installedDir -and (Test-Path -LiteralPath (Join-Path $installedDir 'EplStudio.App.exe'))){ throw 'Uninstall left the installed executable.' }
        if(Test-Path -LiteralPath $aliasPath){ throw 'Uninstall left the alias.' }
        Write-Output 'WIN_GET_UNINSTALL_OK'
    }
}
