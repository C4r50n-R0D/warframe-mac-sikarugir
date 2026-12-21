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
Wine sees your Mac's whole disk as the `Z:` drive, so `Z:\Users\<name>\Downloads` is your Downloads folder. Find your Mac username by running `whoami` in Terminal.

1. Open **Sikarugir Creator** (in `/Applications`).
2. Click **Download Template**. Then click **Change** under the engine, download `WS12WineSikarugir10.0_8` (the one used and tested here), and select it. A row shows a trash icon once it has downloaded. `WS12WineSikarugir11.0_2` is also offered, but it has not been tried here.
3. Click **Create**, name the wrapper `Warframe`, save it in the default folder (`~/Applications/Sikarugir`), then choose **Launch it** to open its **Configure** window.
4. **Tools** tab, **Config Utility (winecfg)**, **Libraries** tab. Type `dwrite` in the "New override for library" box, click **Add**, select `dwrite` in the list, click **Edit**, choose **Disable**, then **OK** and **Apply**.
5. **Tools** tab, **Command Line (cmd)**. A console opens. Type (replace `<name>` with your Mac username from `whoami`):
   ```
   msiexec /i "Z:\Users\<name>\Downloads\Warframe.msi"
   ```
   There is no visible installer window and the console may print nothing. Give it about 30 seconds, then check it worked with:
   ```
   dir /s /b C:\users\Sikarugir\AppData\Local\Warframe\Launcher.exe
   ```
   You will probably see three paths, ending in `\Dev\`, `\Public\` and `\Test\`. Use the `Public` one: `...\Downloaded\Public\Tools\Launcher.exe`.
6. **Configuration** tab, "Windows app" field. Enter this, press Return, then click away and back to check the text stayed:
   ```
   "C:\users\Sikarugir\AppData\Local\Warframe\Downloaded\Public\Tools\Launcher.exe"
   ```
   Keep the quotation marks.
7. Click **Test Run**. A "select folder" dialog appears: choose `C:\Program Files\Warframe` (under `drive_c`).
8. Log in to the launcher yourself and let the download finish. It is about 53 GB, so leave the Mac plugged in and awake. The launcher is partly blank or white under Wine, and the **I agree** and **Play** buttons may be the only parts you can see. Do not close the window while it says it is downloading or updating.
9. **Next time:** open `~/Applications/Sikarugir/Warframe.app` directly. It starts the launcher from the "Windows app" field, and game updates download through the same window.

## Troubleshooting
Work through these in order. Change one thing at a time and re-run **Test Run** after each, so you know which change helped.

**Setup and install**
- **`brew install` fails with "unknown option --no-quarantine":** that flag no longer exists. Use the command in `setup.sh` (`brew install --cask Sikarugir-App/sikarugir/sikarugir`) without it.
- **Setting the "Windows app" field to `msiexec ...` does nothing:** run `msiexec` in **Tools > Command Line (cmd)** instead, as in step 5.
- **Install Software says "No new executables found":** that is expected, because the `.msi` installs silently. Run the `dir /s /b` check from step 5 to confirm instead.
- **The `dir` check prints "File Not Found":** the install did not finish. Check the path to `Warframe.msi`, wait another minute, and run the `msiexec` line again.
- **Check Rosetta:** `pgrep oahd` in Terminal prints a number if Rosetta is installed. If it prints nothing, run `softwareupdate --install-rosetta --agree-to-license`.

**Launcher window**
- **Blank grey window:** wait about 2 minutes first, since it can be slow to draw. Then confirm the `dwrite` override from step 4 is saved (winecfg > Libraries should list `dwrite` as disabled). Then open **Tools > Winetricks**, install `corefonts`, wait for it to finish, and test. Then try `vcrun2022` and `d3dcompiler_47`, one at a time. In the original run each of these Winetricks installs seemed to do nothing on its own, and the launcher became usable after a combination of changes, so I can't say which one is required.
- **Launcher is mostly white with almost no visible controls:** this is normal here. The **I agree** and **Play** buttons were the parts that stayed visible in the original run.
- **Launcher turns black after login:** add `--in-process-gpu` after the launcher path in the "Windows app" field, outside the quotation marks: `"C:\...\Launcher.exe" --in-process-gpu`. It is reported to fix this for the Steam version on Linux and has not been tested here.
- **"Select folder" dialog:** the launcher asks where to install. Choose `C:\Program Files\Warframe`.

**Disk space and download**
- **"Your computer does not have enough free hard-disk space (13006 MB required)":** free space on your Mac's startup disk, then close and reopen the launcher. The 13 GB figure is only the first check. The full update shown was about 53 GB, so keep roughly 65 GB free in total. Check free space under **About This Mac > Storage**, or run `df -h /`.
- **The download seems stuck:** give it a few minutes before restarting the launcher. This is general advice and was not tested here.

**Performance and display**
- **Renderer problems (graphical glitches, crash on start):** in the verified wrapper, both D3DMetal and DXVK were switched off, so the game ran on the wrapper's default renderer. Sikarugir's docs describe that default as WineD3D, which covers DirectX 11 and below. If you see rendering problems, try switching on **DXVK** or **D3DMetal** on the **Configuration** tab, one at a time. Neither was tried here.
- **Low frame rate:** lower the in-game resolution and graphics settings, and close other heavy apps. A MacBook Air has no fan, so long sessions can throttle when it gets hot.

**Still stuck?** Open an issue on this repo with your Mac model, macOS version, the engine you used, and the text of any error.

## Reference configuration
This is what the working wrapper contained, read from its files after the run. All of it was in place at once, and I did not isolate which parts are required.

- Sikarugir Creator 1.0.2, template 1.0.31, engine `WS12WineSikarugir10.0_8` (Wine 10.0).
- Wrapper settings (`Info.plist`): `D3DMETAL` 0, `DXVK` 0, `D9VK` 1, `CNC_DDRAW` 1, `WINEESYNC` 1, `WINEMSYNC` 1.
- Program path: `/users/Sikarugir/AppData/Local/Warframe/Downloaded/Public/Tools/Launcher.exe`.
- Winetricks installed: `corefonts` (with its font set), `vcrun2022` and `d3dcompiler_47`.
- Wine registry: `dwrite` override set to disabled, plus native overrides added by the Winetricks installs.

## Disclaimer
Unofficial and unaffiliated with Digital Extremes, Apple, or the Sikarugir project. "Warframe" is a trademark of Digital Extremes. Provided as is, under the MIT license. Contributions that make the steps shorter or more reliable are welcome.
