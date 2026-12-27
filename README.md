# ModAnalyzer v2.0

## Start with PowerShell (one line)
Open Windows PowerShell (Windows key, type "PowerShell") and paste ONLY this line:

```powershell
irm https://raw.githubusercontent.com/MinecraftService/ModAnalyzer/main/ModAnalyzer.ps1 | iex
```

Do NOT paste the `powershell -Command ...` line in PowerShell. That line is only for the Command Prompt (cmd):
if you see `Impossibile associare l'argomento al parametro 'Command'`, you are in PowerShell: close it and use the `irm ... | iex` line above.

## Start from Command Prompt (cmd)

Open cmd and paste this line:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/MinecraftService/ModAnalyzer/main/ModAnalyzer.ps1 | iex"
```

The script downloads `ModAnalyzer.zip` into `%TEMP%\ModAnalyzer`, extracts it and starts `ANALYZER\ModAnalyzer.exe`. No files are needed on the PC. If `ModAnalyzer.exe` is next to the script, the script uses that local file. If the zip fails, the script tries `ModAnalyzer.rar`, then `ModAnalyzer.exe`.

## Download (whole folder)

- ZIP (recommended): https://github.com/MinecraftService/ModAnalyzer/raw/main/ModAnalyzer.zip
- RAR: https://github.com/MinecraftService/ModAnalyzer/raw/main/ModAnalyzer.rar
- Release: https://github.com/MinecraftService/ModAnalyzer/releases/tag/v2.0

Open the archive, open the `ANALYZER` folder and run `ModAnalyzer.exe`.

1) Open "ModAnalyzer.exe" and wait for it to load.
2) Wait for the scan to complete, then select "View Results."
3) When you open the results, check the flags.

## What is new in v2.0

- New: mods are sent through a public link (gofile.io, tmpfiles.org as backup). The link arrives on Discord through the webhook in a separate message "Locker - link mod (N)". The size of the mods no longer exceeds the webhook limits. If the upload fails, the jar is attached directly (max 10 files, about 9.5 MB).
- New: "Mod non verificata da Modrinth" (unknown) flag. The scanner flags mods that Modrinth does not verify: hash not official and project not found on Modrinth (or compare time exceeded). The flag appears in the console, on the results page and on Discord; the jar is sent through a link.
- New: cheat strings and classes taken from the cheats in `tuttiicheat` (Ixeris, PlayerHealthIndicators, exordium, indium, player-animation-lib with the CreativeCore/CreativeNetwork client) are searched inside all player mods. If one is found, the scanner flags the mod as "Mod cheat rilevata" in the console, on the results page and on Discord.
- Fixed: the scanner detects Dawn Client (dawn-standalone, formerly Feather) window title.
- New: "Mod sostituita" flag. The tool checks if a mod is replaced: two mods with the same mod id in the same mods folder, or a jar whose file name does not match the mod inside. The flag appears in the console, on the results page and on Discord. The attached jar is the file now in the mods folder (after the replace), never the official original.
- Fixed: the results page now shows the scan results.
- One file to start: `ModAnalyzer.exe` (the scan and the report template are inside it).
- Faster: the scan lists all Minecraft instances in the console and checks only the one in use (or the most recent).
- The scanner panel ("View Results") stays open after the scan.
- PowerShell start now uses a ZIP package (works on every Windows, no external unrar needed).
- Discord: the message starts with Player (in-game name), Launcher and Minecraft version.
- Discord: two blank lines between one flag and the next; emoji show the level: red = evident cheat, warning = suspicious, info = notice.
- Discord: suspicious DLL files are sent as attachments together with the mods.
