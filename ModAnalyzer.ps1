# ModAnalyzer v2.0 - avvio con PowerShell
#
# Uso (in PowerShell):
#   irm https://raw.githubusercontent.com/MinecraftService/ModAnalyzer/main/ModAnalyzer.ps1 | iex
#
# Lo script usa ModAnalyzer.exe se e' nella stessa cartella. Altrimenti scarica
# ModAnalyzer.zip (cartella ANALYZER completa: exe, scanner, template) in
# %TEMP%\ModAnalyzer, lo estrae e avvia ANALYZER\ModAnalyzer.exe.
# Se lo zip non si scarica, prova con ModAnalyzer.rar oppure con il solo exe.

$ErrorActionPreference = 'Stop'

$repo = 'MinecraftService/ModAnalyzer'
$raw = "https://raw.githubusercontent.com/$repo/main"
$relBase = "https://github.com/$repo/releases/latest/download"
$dir = Join-Path $env:TEMP 'ModAnalyzer'
$zip = Join-Path $dir 'ModAnalyzer.zip'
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

function Find-AnalyzerExe {
    if (Test-Path -LiteralPath $exe) { return $exe }
    $found = Get-ChildItem -LiteralPath $dir -Recurse -Filter 'ModAnalyzer.exe' -ErrorAction SilentlyContinue |
             Sort-Object Length -Descending | Select-Object -First 1
    if ($found) { return $found.FullName }
    return $null
}

function Expand-Package([string]$archive) {
    if (Test-Path -LiteralPath $pkg) { Remove-Item -Recurse -Force -LiteralPath $pkg }
    if ($archive.EndsWith('.zip', [System.StringComparison]::OrdinalIgnoreCase)) {
        try { Expand-Archive -LiteralPath $archive -DestinationPath $dir -Force }
        catch {
            Add-Type -AssemblyName System.IO.Compression.FileSystem
            [System.IO.Compression.ZipFile]::ExtractToDirectory($archive, $dir)
        }
    } else {
        & "$env:SystemRoot\System32\tar.exe" -xf $archive -C $dir
    }
}

# Scarica ModAnalyzer.zip (o lo riscarica se sul repo e' cambiato).
$needDownload = $true
$urlZip = "$raw/ModAnalyzer.zip"
try {
    $head = Invoke-WebRequest -Uri $urlZip -Method Head -UseBasicParsing
    if ((Test-Path -LiteralPath $zip) -and (Find-AnalyzerExe)) {
        $remoteLen = 0
        try { $remoteLen = [int64]($head.Headers['Content-Length'] | Select-Object -First 1) } catch { }
        $localLen = (Get-Item -LiteralPath $zip).Length
        if ($remoteLen -gt 0 -and $remoteLen -eq $localLen) { $needDownload = $false }
    }
} catch { }

if ($needDownload) {
    $done = $false

    Write-Host 'Download di ModAnalyzer.zip...'
    $ok = $false
    foreach ($src in @($urlZip, "$relBase/ModAnalyzer.zip")) {
        try {
            Invoke-WebRequest -Uri $src -OutFile "$zip.download" -UseBasicParsing
            $ok = $true
            break
        } catch { }
    }
    if ($ok) {
        Move-Item -Force -LiteralPath "$zip.download" -Destination $zip
        Expand-Package $zip
        $exe = Find-AnalyzerExe
        if ($exe) { $done = $true }
    }

    if (-not $done) {
        Write-Host 'Download di ModAnalyzer.rar...'
        $ok = $false
        foreach ($src in @("$raw/ModAnalyzer.rar", "$relBase/ModAnalyzer.rar")) {
            try {
                Invoke-WebRequest -Uri $src -OutFile "$rar.download" -UseBasicParsing
                $ok = $true
                break
            } catch { }
        }
        if ($ok) {
            Move-Item -Force -LiteralPath "$rar.download" -Destination $rar
            Expand-Package $rar
            $exe = Find-AnalyzerExe
            if ($exe) { $done = $true }
        }
    }

    if (-not $done) {
        # Ultimo tentativo: solo l'eseguibile.
        Write-Host 'Download di ModAnalyzer.exe...'
        New-Item -ItemType Directory -Force -Path $pkg | Out-Null
        foreach ($src in @("$raw/ModAnalyzer.exe", "$relBase/ModAnalyzer.exe")) {
            try {
                Invoke-WebRequest -Uri $src -OutFile "$exe.download" -UseBasicParsing
                Move-Item -Force -LiteralPath "$exe.download" -Destination $exe
                $done = $true
                break
            } catch { }
        }
    }

    if (-not $done) { throw 'Download non riuscito: controlla la connessione o scarica ModAnalyzer.zip dal repo.' }
}

$found = Find-AnalyzerExe
if (-not $found) { throw 'ModAnalyzer.exe non trovato nel pacchetto scaricato.' }

Write-Host 'Avvio ModAnalyzer.exe...'
Start-Process -FilePath $found -WorkingDirectory (Split-Path -Parent $found) -Wait
