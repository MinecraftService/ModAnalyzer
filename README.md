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

The script downloads `ModAnalyzer.exe` from this repository into `%TEMP%\ModAnalyzer` and starts it. If `ModAnalyzer.exe` is next to the script, the script uses that local file.
