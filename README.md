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

- New: the scanner does NOT check .exe files inside the mods folder anymore. It checks for a masqueraded program (for example Discord.exe) using the Windows traces: Journal (Security 4688 process creation, Application-Experience/Program-Inventory 903/904), BAM (HKLM\SYSTEM\CurrentControlSet\Services\bam\State\UserSettings\<SID>) and Prefetch (C:\Windows\Prefetch\DISCORD.EXE-*.pf).
- New: "EXE camuffato rilevato: <name>" (Detection). A known program (discord.exe, discordcanary.exe, discordptb.exe, chrome.exe, firefox.exe, msedge.exe, spotify.exe, telegram.exe, steam.exe, explorer.exe, svchost.exe, taskmgr.exe, cmd.exe, powershell.exe, notepad.exe) that ran from a non-official path (Desktop, Download, Temp, mods folder...) is flagged. Official paths are accepted (example: Discord.exe in AppData\Local\Discord\). If Prefetch shows the program ran but the official program is not installed, it is flagged too.
- New: if the found .exe still exists, the scanner also checks its digital signature, PDB path and the Quan Client color triggerbot strings (Quan Client, Triggerbot Enabled, Triggerbot Disabled, Target Color Selection, Hide UI Automatically, imgui_impl_dx9, imgui_impl_win32, PostMessageW, D3D11CreateDevice, Direct3DCreate9), and adds SHA-256.
- New: the found .exe is uploaded to gofile.io and the public link is sent to Discord in the link message ("EXE camuffato - <name>: https://gofile.io/d/...").
- New: the exe asks for administrator rights (UAC). BAM, Prefetch and the Security Journal can only be read as administrator.
- New: scanner flags a mod ONLY for these cheat functions: triggerbot (doAttack or tick/onTick), aimassist, shieldbreaker, hitflick (kb displacement). Other old signatures (known clients, Critical, selfdestruct, closestPlayer, code strings, camouflage, Base62/XOR) no longer flag. Base64 stays a cheat flag.
- New: ALL mods of the mods folder are uploaded to one public gofile.io folder. Discord receives the folder link in a separate message "Locker - link mod". If the folder upload fails, flagged mods use single links (gofile.io, then tmpfiles.org), then attachments (max 10 files, about 9.5 MB).
- New: two separate sections in the left sidebar: "Mod unknown" (mods not verified by Modrinth) and "Mod replacate" (mods added to the mods folder after Minecraft start).
- New: "Mod sostituita" (replaced) flag: a mod is replaced ONLY when its .jar is added to the mods folder after the start of the running Minecraft process (creation or last write time after game start). No other criteria are used.
- New: "Mod non verificata da Modrinth" (unknown) flag. The scanner flags mods that Modrinth does not verify: hash not official and project not found on Modrinth (or compare time exceeded). The flag appears in the console, on the results page and on Discord.
- New: any Base64 use is always a cheat flag (Rilevamento, "Mod cheat rilevata").
- Fixed: Prism Launcher / PrismClient support. The scanner finds Prism instances where the game folder is inside `<instance>\minecraft` or `<instance>\.minecraft`, and reads a custom InstanceDir from prismlauncher.cfg.
- Fixed: the scanner detects Dawn Client (dawn-standalone, formerly Feather) window title.
- Fixed: the results page now shows the scan results.
- One file to start: `ModAnalyzer.exe` (the scan and the report template are inside it).
- Faster: the scan lists all Minecraft instances in the console and checks only the one in use (or the most recent).
- The scanner panel ("View Results") stays open after the scan.
- PowerShell start now uses a ZIP package (works on every Windows, no external unrar needed).
- Discord: the message starts with Player (in-game name), Launcher and Minecraft version.
- Discord: two blank lines between one flag and the next; emoji show the level: red = evident cheat, warning = suspicious, info = notice.
- DLL: DLL files are not scanned or flagged anymore.
