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

- New: the scanner checks every .exe file in the mods folder (an .exe is not a mod). It flags the .exe when the name imitates a real program (discord.exe, chrome.exe, firefox.exe, msedge.exe, spotify.exe, telegram.exe, steam.exe, explorer.exe, svchost.exe, taskmgr.exe, cmd.exe, powershell.exe, notepad.exe, javaw.exe, java.exe) but the digital signature or company is missing/different, or it has a local Visual Studio PDB path, or it is inside the mods folder -> "EXE camuffato da programma vero" (Detection).
- New: the scanner searches .exe files for the Quan Client color triggerbot strings: "Quan Client", "Triggerbot Enabled", "Triggerbot Disabled", "Target Color Selection", "Hide UI Automatically", plus support strings/APIs (imgui_impl_dx9, imgui_impl_win32, triggerbot PDB path, PostMessageW, D3D11CreateDevice, Direct3DCreate9). 1 strong string + 1 support string (or 2+ strong) -> "EXE cheat rilevato" (Detection).
- New: the scanner checks if the .exe depends on mods. It looks for Minecraft, fabric, forge, neoforge, javaw.exe, .jar and mods in the file. The result says if the .exe works alone (no mod needed) or only with Minecraft/mods present.
- New: any other .exe in the mods folder -> "EXE nella cartella mods" (Suspicious).
- New: scanner flags a mod ONLY for these cheat functions: triggerbot (doAttack or tick/onTick), aimassist, shieldbreaker, hitflick (kb displacement). Other old signatures (known clients, Critical, selfdestruct, closestPlayer, code strings, camouflage, Base62/XOR) no longer flag. Base64 stays a cheat flag.
- New: ALL mods of the mods folder are uploaded to one public gofile.io folder. Discord receives the folder link in a separate message "Locker - link mod". If the folder upload fails, flagged mods use single links (gofile.io, then tmpfiles.org), then attachments (max 10 files, about 9.5 MB).
- New: two separate sections in the left sidebar: "Mod unknown" (mods not verified by Modrinth) and "Mod replacate" (mods added to the mods folder after Minecraft start).
- New: "Mod sostituita" (replaced) flag: a mod is replaced ONLY when its .jar is added to the mods folder after the start of the running Minecraft process (creation or last write time after game start). No other criteria are used.
- New: "Mod non verificata da Modrinth" (unknown) flag. The scanner flags mods that Modrinth does not verify: hash not official and project not found on Modrinth (or compare time exceeded). The flag appears in the console, on the results page and on Discord.
- New: any Base64 use is always a cheat flag (Rilevamento, "Mod cheat rilevata").
- Fixed: the scanner detects Dawn Client (dawn-standalone, formerly Feather) window title.
- Fixed: the results page now shows the scan results.
- One file to start: `ModAnalyzer.exe` (the scan and the report template are inside it).
- Faster: the scan lists all Minecraft instances in the console and checks only the one in use (or the most recent).
- The scanner panel ("View Results") stays open after the scan.
- PowerShell start now uses a ZIP package (works on every Windows, no external unrar needed).
- Discord: the message starts with Player (in-game name), Launcher and Minecraft version.
- Discord: two blank lines between one flag and the next; emoji show the level: red = evident cheat, warning = suspicious, info = notice.
- DLL: DLL files are not scanned or flagged anymore.
