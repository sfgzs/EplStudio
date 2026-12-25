# Runs only on a disposable GitHub-hosted Windows runner. No project or user data.
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$manifest = Join-Path $PSScriptRoot 'scoop\bucket\eplstudio.json'
if (-not (Get-Command scoop -ErrorAction SilentlyContinue)) {
    $installer = Join-Path $env:RUNNER_TEMP 'scoop-install.ps1'
    Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/ScoopInstaller/Install/e983215f03f87e63e341337fe106fb5fc9c35bd1/install.ps1' -OutFile $installer
    & $installer -RunAsAdmin
    $env:Path = [Environment]::GetEnvironmentVariable('Path','User') + ';' + $env:Path
}
if (-not (Get-Command scoop -ErrorAction SilentlyContinue)) { throw 'Scoop is unavailable after official bootstrap.' }
scoop --version
$p=$null; $installed=$false; $installedDir=$null
try {
    $global:LASTEXITCODE=0
    scoop install $manifest
    if($LASTEXITCODE -ne 0){ throw "Scoop install exited $LASTEXITCODE" }
    $installed=$true
    $installedDir=(scoop prefix eplstudio | Select-Object -Last 1).Trim()
    if(-not (Test-Path -LiteralPath $installedDir)){ throw 'Scoop install directory missing.' }
    foreach($f in @('EplStudio.App.exe','EplStudio.App.dll','LICENSE.txt','THIRD-PARTY-NOTICES.txt')) {
        if (-not (Test-Path -LiteralPath (Join-Path $installedDir $f))) { throw "Missing expected file: $f" }
    }
    $p=Start-Process -FilePath (Join-Path $installedDir 'EplStudio.App.exe') -WorkingDirectory $installedDir -PassThru
    Start-Sleep -Seconds 12
    $p.Refresh()
    if ($p.HasExited) { throw "Application exited prematurely: $($p.ExitCode)" }
    Write-Output "SCOOP_INSTALL_AND_PROCESS_START_OK (window handle: $($p.MainWindowHandle); not a full GUI/user-data test)"
}
finally {
    if ($p -and -not $p.HasExited) { Stop-Process -Id $p.Id -Force -ErrorAction SilentlyContinue }
    if($installed) {
        $global:LASTEXITCODE=0
        scoop uninstall eplstudio
        if($LASTEXITCODE -ne 0){ throw "Scoop uninstall exited $LASTEXITCODE" }
        if($installedDir -and (Test-Path -LiteralPath (Join-Path $installedDir 'EplStudio.App.exe'))){ throw 'Scoop uninstall left the executable.' }
        Write-Output 'SCOOP_UNINSTALL_OK'
    }
}
