# Warframe on Apple Silicon Macs, free (Sikarugir)

Run the official Windows build of Warframe on an M-series Mac with Sikarugir, a free, open-source Wine wrapper that uses Apple's Game Porting Toolkit. No CrossOver license needed.

**Status:** one working run on a MacBook Air M3 (16 GB), macOS 26, Sikarugir Creator 1.0.2, template 1.0.31, engine `WS12WineSikarugir10.0_8`. Tested by the author: the launcher installs and updates the game, and Warframe runs great with no issues on this setup. Results on other Macs and versions may differ.

**What this package does not include:** Warframe, Wine, or any Sikarugir files. You download everything from the official sources, so nothing here redistributes anyone's software.

**Account risk:** running a game under Wine or a translation layer is not something Digital Extremes officially supports. I have not found a published statement about account actions for it either way. Use an account you can accept that risk on, and check their support pages yourself.

## Requirements
- Apple Silicon Mac (M1 or later), macOS 14 or newer, Rosetta 2
- About 65 GB free disk space. The launcher needs roughly 53 GB for the download and install, and it refuses to start the download if free space is too low.
- Homebrew

## Quick start
```
bash setup.sh
```
The script checks free space, installs Rosetta and Sikarugir Creator, and downloads the official `Warframe.msi` into your Downloads folder. It cannot do the graphical steps below, so it prints them at the end.

## Manual steps (graphical)
1. Open **Sikarugir Creator** (in `/Applications`).
2. Click **Download Template**, then **Change** under the engine and download `WS12WineSikarugir10.0_8`. Select it.
3. Click **Create**, name the wrapper `Warframe`, save it in the default folder, then choose **Launch it** to open its **Configure** window.
4. **Tools** tab, **Config Utility (winecfg)**, **Libraries** tab: add an override for `dwrite` and set it to **Disable**.
5. **Tools** tab, **Command Line (cmd)**. In the console, type:
   ```
   msiexec /i "Z:\Users\<your mac username>\Downloads\Warframe.msi"
   ```
   There is no visible installer window. Check it worked with:
   ```
   dir /s /b C:\users\Sikarugir\AppData\Local\Warframe\Launcher.exe
   ```
   You should see a `...\Downloaded\Public\Tools\Launcher.exe` path.
6. **Configuration** tab, "Windows app" field. Enter this, press Return, then check the text stayed:
   ```
   "C:\users\Sikarugir\AppData\Local\Warframe\Downloaded\Public\Tools\Launcher.exe"
   ```
7. Click **Test Run**. In the folder dialog choose `C:\Program Files\Warframe` (under `drive_c`).
8. Log in yourself and let the download finish. The launcher is partly blank or white under Wine, and the buttons may be the only parts you can see.

## Troubleshooting
- **Blank grey window:** wait about 2 minutes, then try Winetricks `corefonts`, then `vcrun2022`.
- **Launcher turns black after login:** add `--in-process-gpu` after the launcher path in the "Windows app" field (reported for the Steam version on Linux, unverified here).
- **"Not enough free hard-disk space":** free more space and restart the launcher.
- **Renderer problems:** on the Configuration tab try **DirectX to Vulkan (DXVK)**. The default is DXMT.

## What I did not confirm
- Which of the steps above is the minimal set. The `dwrite` override is taken from CrossOver community tips; the Winetricks installs may not be needed.
- Other hardware. This was tested on one machine (M3 Air, 16 GB); there are no benchmarks or numbers yet, only the author's report that it runs well.
- `setup.sh`. It was written from the manual run and has not been run end to end; the manual steps are the tested path.

## Disclaimer
Unofficial and unaffiliated with Digital Extremes, Apple, or the Sikarugir project. "Warframe" is a trademark of Digital Extremes. Provided as is, under the MIT license. Contributions that make the steps shorter or more reliable are welcome.
