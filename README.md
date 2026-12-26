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

The script downloads `ModAnalyzer.rar` into `%TEMP%\ModAnalyzer`, extracts it and starts `ANALYZER\ModAnalyzer.exe`. No files are needed on the PC: if `ModAnalyzer.exe` is next to the script, the script uses that local file.

## Download (.rar - whole folder)

- Repo file: https://github.com/MinecraftService/ModAnalyzer/raw/main/ModAnalyzer.rar
- Release: https://github.com/MinecraftService/ModAnalyzer/releases/tag/v2.0

Open the `.rar`, open the `ANALYZER` folder and run `ModAnalyzer.exe`.

1) Open "ModAnalyzer.exe" and wait for it to load.
2) Wait for the scan to complete, then select "View Results."
3) When you open the results, check the flags.

## What is new in v2.0

- Fixed: the results page now shows the scan results.
- One file to start: `ModAnalyzer.exe` (the scan and the report template are inside it).
- Faster: the scan lists all Minecraft instances in the console and checks only the one in use (or the most recent).
- The scanner panel ("View Results") stays open after the scan.
- Discord: the message starts with Player (in-game name), Launcher and Minecraft version.
- Discord: two blank lines between one flag and the next; emoji show the level: red = evident cheat, warning = suspicious, info = notice.
- Discord: suspicious DLL files are sent as attachments together with the mods.
