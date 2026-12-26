# ModAnalyzer - avvio con PowerShell
#
# Uso (PowerShell):
#   irm https://raw.githubusercontent.com/MinecraftService/ModAnalyzer/main/ModAnalyzer.ps1 | iex
#
# Lo script usa ModAnalyzer.exe se e' nella stessa cartella, altrimenti lo
# scarica dal repo GitHub (o dalla release) in %TEMP%\ModAnalyzer e lo avvia.

$ErrorActionPreference = 'Stop'

$repo = 'MinecraftService/ModAnalyzer'
$raw = "https://raw.githubusercontent.com/$repo/main"
$rel = "https://github.com/$repo/releases/latest/download/ModAnalyzer.exe"
$dir = Join-Path $env:TEMP 'ModAnalyzer'
$exe = Join-Path $dir 'ModAnalyzer.exe'

# Se lo script si trova in una cartella con ModAnalyzer.exe, usa quello locale.
$localExe = $null
try {
    if ($PSScriptRoot) {
        $cand = Join-Path $PSScriptRoot 'ModAnalyzer.exe'
        if (Test-Path -LiteralPath $cand) { $localExe = $cand }
    }
} catch { }

if ($localExe) {
    Write-Host 'Avvio ModAnalyzer.exe locale...'
    Start-Process -FilePath $localExe -WorkingDirectory (Split-Path -Parent $localExe) -Wait
    exit 0
}

New-Item -ItemType Directory -Force -Path $dir | Out-Null

# Controlla se serve scaricare: il file manca oppure la dimensione sul repo e' diversa.
$needDownload = $true
$url = "$raw/ModAnalyzer.exe"
try {
    $head = Invoke-WebRequest -Uri $url -Method Head -UseBasicParsing
    if (Test-Path -LiteralPath $exe) {
        $remoteLen = 0
        try { $remoteLen = [int64]($head.Headers['Content-Length'] | Select-Object -First 1) } catch { }
        $localLen = (Get-Item -LiteralPath $exe).Length
        if ($remoteLen -gt 0 -and $remoteLen -eq $localLen) { $needDownload = $false }
    }
} catch { }

if ($needDownload) {
    Write-Host 'Download di ModAnalyzer.exe...'
    $ok = $false
    foreach ($src in @($url, $rel)) {
        try {
            Invoke-WebRequest -Uri $src -OutFile "$exe.download" -UseBasicParsing
            $ok = $true
            break
        } catch { }
    }
    if (-not $ok) {
        # Fallback: scarica il pacchetto dal repo ed estrae ModAnalyzer.exe.
        Write-Host 'Scarico il pacchetto ModAnalyzer.rar...'
        $rar = Join-Path $dir 'ModAnalyzer.rar'
        Invoke-WebRequest -Uri "$raw/ModAnalyzer.rar" -OutFile $rar -UseBasicParsing
        $out = Join-Path $dir 'pkg'
        if (Test-Path -LiteralPath $out) { Remove-Item -Recurse -Force -LiteralPath $out }
        New-Item -ItemType Directory -Force -Path $out | Out-Null
        & "$env:SystemRoot\System32\tar.exe" -xf $rar -C $out
        $found = Get-ChildItem -LiteralPath $out -Recurse -Filter 'ModAnalyzer.exe' -ErrorAction SilentlyContinue |
                 Sort-Object Length -Descending | Select-Object -First 1
        if (-not $found) { throw 'ModAnalyzer.exe non trovato nel pacchetto scaricato.' }
        Copy-Item -Force -LiteralPath $found.FullName -Destination "$exe.download"
    }
    Move-Item -Force -LiteralPath "$exe.download" -Destination $exe
}

Write-Host 'Avvio ModAnalyzer.exe...'
Start-Process -FilePath $exe -WorkingDirectory $dir -Wait
