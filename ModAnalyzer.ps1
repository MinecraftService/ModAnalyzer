# ModAnalyzer v2.0 - avvio con PowerShell
#
# Uso (PowerShell):
#   irm https://raw.githubusercontent.com/MinecraftService/ModAnalyzer/main/ModAnalyzer.ps1 | iex
#
# Lo script usa ModAnalyzer.exe se e' nella stessa cartella. Altrimenti scarica
# ModAnalyzer.rar (la cartella ANALYZER completa: exe, scanner, template) in
# %TEMP%\ModAnalyzer, lo estrae e avvia ModAnalyzer.exe.

$ErrorActionPreference = 'Stop'

$repo = 'MinecraftService/ModAnalyzer'
$raw = "https://raw.githubusercontent.com/$repo/main"
$relBase = "https://github.com/$repo/releases/latest/download"
$dir = Join-Path $env:TEMP 'ModAnalyzer'
$rar = Join-Path $dir 'ModAnalyzer.rar'
$pkg = Join-Path $dir 'ANALYZER'
$exe = Join-Path $pkg 'ModAnalyzer.exe'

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

# Controlla se serve scaricare: il pacchetto manca oppure la dimensione sul repo e' diversa.
$needDownload = $true
$url = "$raw/ModAnalyzer.rar"
try {
    $head = Invoke-WebRequest -Uri $url -Method Head -UseBasicParsing
    if ((Test-Path -LiteralPath $rar) -and (Test-Path -LiteralPath $exe)) {
        $remoteLen = 0
        try { $remoteLen = [int64]($head.Headers['Content-Length'] | Select-Object -First 1) } catch { }
        $localLen = (Get-Item -LiteralPath $rar).Length
        if ($remoteLen -gt 0 -and $remoteLen -eq $localLen) { $needDownload = $false }
    }
} catch { }

if ($needDownload) {
    Write-Host 'Download di ModAnalyzer.rar...'
    $ok = $false
    foreach ($src in @($url, "$relBase/ModAnalyzer.rar")) {
        try {
            Invoke-WebRequest -Uri $src -OutFile "$rar.download" -UseBasicParsing
            $ok = $true
            break
        } catch { }
    }

    if ($ok) {
        Move-Item -Force -LiteralPath "$rar.download" -Destination $rar
        if (Test-Path -LiteralPath $pkg) { Remove-Item -Recurse -Force -LiteralPath $pkg }
        & "$env:SystemRoot\System32\tar.exe" -xf $rar -C $dir
        if (-not (Test-Path -LiteralPath $exe)) {
            $found = Get-ChildItem -LiteralPath $dir -Recurse -Filter 'ModAnalyzer.exe' -ErrorAction SilentlyContinue |
                     Sort-Object Length -Descending | Select-Object -First 1
            if (-not $found) { throw 'ModAnalyzer.exe non trovato nel pacchetto scaricato.' }
            $exe = $found.FullName
        }
    } else {
        # Fallback: scarica solo l'eseguibile.
        Write-Host 'Download di ModAnalyzer.exe...'
        New-Item -ItemType Directory -Force -Path $pkg | Out-Null
        $ok = $false
        foreach ($src in @("$raw/ModAnalyzer.exe", "$relBase/ModAnalyzer.exe")) {
            try {
                Invoke-WebRequest -Uri $src -OutFile "$exe.download" -UseBasicParsing
                $ok = $true
                break
            } catch { }
        }
        if (-not $ok) { throw 'Download non riuscito: controlla la connessione o scarica ModAnalyzer.rar dal repo.' }
        Move-Item -Force -LiteralPath "$exe.download" -Destination $exe
    }
}

Write-Host 'Avvio ModAnalyzer.exe...'
Start-Process -FilePath $exe -WorkingDirectory (Split-Path -Parent $exe) -Wait
