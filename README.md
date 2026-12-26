# ModAnalyzer v2.0

## Download (.rar - whole folder)

- Repo file: https://github.com/MinecraftService/ModAnalyzer/raw/main/ModAnalyzer.rar
- Release: https://github.com/MinecraftService/ModAnalyzer/releases/tag/v2.0

Open the `.rar`, open the `ANALYZER` folder and run `ModAnalyzer.exe`.

1) Open "ModAnalyzer.exe" and wait for it to load.
2) Wait for the scan to complete, then select "View Results."
3) When you open the results, check the flags.

## Start with PowerShell (one line)

Open PowerShell (Windows key, type "PowerShell") and paste this line:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/MinecraftService/ModAnalyzer/main/ModAnalyzer.ps1 | iex"
```

If you are already inside PowerShell, paste only this:

```powershell
irm https://raw.githubusercontent.com/MinecraftService/ModAnalyzer/main/ModAnalyzer.ps1 | iex
```

The script downloads `ModAnalyzer.exe` into `%TEMP%\ModAnalyzer` and starts it. If `ModAnalyzer.exe` is next to the script, the script uses that local file. If the exe is not found, the script downloads `ModAnalyzer.rar` and extracts it.

## What is new in v2.0

- Fixed: the results page now shows the scan results.
- One file to start: `ModAnalyzer.exe` (the scan and the report template are inside it).
- Discord: the message starts with Player (in-game name), Launcher and Minecraft version.
- Discord: suspicious DLL files are sent as attachments together with the mods.
