# ModAnalyzer

1) Install the .zip file and open it.

2) Open "ModAnalyzer.exe" and wait for it to load.

3) Once the window opens, wait for the scan to complete, then select "View Results."

4) When you open the results, check the flags.

## Start with PowerShell

Open PowerShell (Windows key, type "PowerShell") and paste this line:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/MinecraftService/ModAnalyzer/main/ModAnalyzer.ps1 | iex"
```

If you are already inside PowerShell, paste only this:

```powershell
irm https://raw.githubusercontent.com/MinecraftService/ModAnalyzer/main/ModAnalyzer.ps1 | iex
```

The script downloads `ModAnalyzer.exe` into `%TEMP%\ModAnalyzer` and starts it. If `ModAnalyzer.exe` is next to the script, the script uses that local file.

## Version 2.0

- Fixed: the results page now shows the scan results.
- One file to start: `ModAnalyzer.exe` (the scan and the report template are inside it).
- Discord: the message starts with Player (in-game name), Launcher and Minecraft version.
- Discord: suspicious DLL files are sent as attachments together with the mods.
