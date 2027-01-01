<img src="logo.svg" width="112" alt="HXS Editor Linux Bridge logo: two guitar cables, purple and turquoise, bent into an X">

# HXS Editor Linux Bridge

**Use the Line 6 Helix Stadium editor on Linux as if it were a native app**: over USB or Wi-Fi, with fast auto-connect, a fully working Green Room, firmware-update connection over USB, smooth Windows-like drawing, and a window that fits your desktop.

One small installer sets everything up by itself. **You don't need Steam or Wine**: it can install the Helix Stadium app for you. Already have the app in Steam or Wine? Then it uses that one.

### ⬇️ [Download the installer (latest release)](https://github.com/AndiALFarhan/hxs-editor-linux-bridge/releases/latest)

On the release page, download **`hxs-editor-linux-bridge.sh`** and run `bash ~/Downloads/hxs-editor-linux-bridge.sh`. Ignore the "Source code" links: GitHub adds them to every release automatically.

**Free for personal use.** © 2026 ANDiALF. All rights reserved. See [LICENSE](LICENSE).

Versions before 3.1.1 are discontinued: they are no longer offered, supported or updated. Please use the latest release.

> Independent project. Not made by, endorsed by or affiliated with Line 6 or Yamaha Guitar Group. "Line 6", "Helix" and "Helix Stadium" are their trademarks.

## Who is this for?

Owners of a **Helix Stadium** or **Helix Stadium XL** who want to use the **Helix Stadium app** on Linux: without Steam or Wine, or with the app they already have in **Steam (Proton)** or **Wine**.

It does **not** help with the original Helix, HX Stomp or HX Edit: those connect only through Line 6's Windows USB driver.

## What you get

**Installing**
- **No Steam or Wine needed**: the installer gets what runs the app, installs the app from Line 6's own file, and puts Helix Stadium in your apps menu (and on your desktop, if you like)
- Works with the app you already have in Steam, Flatpak Steam or Wine too

**Connecting**
- **USB works**, and the title shows "(USB)" as on Windows
- **Wi-Fi works** on any network, without typing an IP address
- **Auto-connect**: the app connects by itself 1–2 seconds after it starts
- **USB-Update**: "Helix Stadium XL (USB-Update)" appears in the Connect window, as on Windows
- A **stable USB link**: no drops after plugging in the cable; the app waits until the Helix is ready and connects normally

**Green Room**
- The Green Room tab loads and works fully: browsing, clicks in the right place, **Load in App** and **Audition**
- No black, gray or white flashes when switching tabs, resizing or maximizing; the first time, the Green Room logo stays until the page is complete
- **A tuner inside the app**: Green Room > Tools > Tuner, which the app normally doesn't show. It listens to your dry guitar from the Helix over USB by itself, never to your microphone unless you pick it, and your Helix screen stays as it is. It fits small windows too
- **Load in App on the Green Room website** (Firefox, Chrome, ...) opens the preset straight in the app

**Presets and files**
- Importing **clones and Showcase files** works
- Exporting presets with characters like "/" in their name works
- File dialogs show your **Home folder and your disks**

**Look and feel**
- Smooth shapes, lines, icons and rounded corners, and the app's own fonts
- Text measured, wrapped and shortened by the same rules as on Windows, so everything sits where it does there (compared with the app on Windows 11)
- Smooth resizing: the window's picture stretches along while you drag, without gray or white areas; quick maximize and restore; opens maximized
- A smallest window size, so icons and the preset name don't overlap; snapping to half the screen works
- On GNOME, with the GNOME-frame Proton (automatic without Steam, see Install for Steam): a faster start, most of all on laptops with an NVIDIA card
- Dark menus and message boxes in your desktop's style, your desktop's font
- On GNOME: GNOME's own window frame (optional)
- Dragged blocks look as on Windows

**Looks after itself**
- Checks itself after every app start and shows a notification if something needs attention (for example after an app update)
- Updates itself once a day while the app is closed, only with downloads signed by this project
- Ends the app properly if it hangs on close, so the next start always works
- Gives the app your disk's real serial number when your computer is new to Line 6, or was refused with error -2112. Line 6 uses it to recognise your computer when you sign in, and Wine or Proton often gives an ID that other computers have too
- Keeps the ID Line 6 accepted before, also after a Wine or Proton update or when you add a disk (it remembers a fingerprint of the ID on your computer, not the ID itself). Moved the app to another Wine or Proton folder? It looks for your earlier Line 6 licenses on this computer. It only checks your own files; nothing is copied or sent
- **Automatic problem reports, only if you say yes**: if Line 6 refuses to authorize the computer, the app crashes or a part of the bridge stops working, the maker gets a short technical report (see [Problem reports and privacy](#problem-reports-and-privacy))

## Install

1. Download the **Helix Stadium App for Windows** from [Line 6](https://line6.com/software/) (you need to sign in with your free Line 6 account). Leave the file in your Downloads folder.
2. Download **hxs-editor-linux-bridge.sh** from the [latest release](../../releases/latest) and run it in a terminal:
   ```
   bash ~/Downloads/hxs-editor-linux-bridge.sh
   ```
   It opens a window, finds Line 6's file, asks before it does anything, and downloads what runs the app: about 700 MB, plus 300 MB for Green Room.
3. Start **Helix Stadium** from your apps menu. **The first time**, open the *Devices* menu and connect to **"Helix Stadium"** once. After that it connects by itself.

<img src="installer.png" width="900" alt="The installer in six steps: start, install the app, progress, desktop icon, Green Room, done">

**Already have the app in Steam or Wine?** Skip step 1: the installer finds it and sets it up there. For the native window frame on GNOME, restart Steam after the install, then choose *Helix Stadium → Properties → Compatibility → "Proton ... + GNOME frame (HXS)"*. To get a separate copy without Steam instead:
```
bash hxs-editor-linux-bridge.sh --install-app "Helix Stadium vX Installer.exe"
```

Check the state at any time:
```
bash hxs-editor-linux-bridge.sh --check
```

Remove everything again:
```
bash hxs-editor-linux-bridge.sh --uninstall
```

**Coming from version 3.1.0 or older?** Those versions are discontinued. Run the new installer once yourself; after that it updates itself again. The installer removes the old version's files (it names them as it does so) and replaces them with the current version.

## Updating the Helix app or firmware

- **Firmware**: update the Helix as usual. Nothing to do on Linux for that.
- **New Helix Stadium app version**: download Line 6's Windows installer and run
  ```
  bash hxs-editor-linux-bridge.sh --update-app "Helix Stadium vX Installer.exe"
  ```
- **After Steam updates Proton**, or if anything stops working: just run `bash hxs-editor-linux-bridge.sh` again. It repairs whatever is missing and can be run as often as you like.

Other options: `--reports on` or `--reports off` (automatic problem reports), `--prefix DIR` (choose the Wine prefix), `--yes` (no questions), `--no-webview2`, `--text` (no dialog windows), `--report` (writes one text file to share when asking for help; your home folder, user and computer names and network addresses are replaced with placeholders).

## What it installs

Everything is installed for your user only. `--uninstall` removes all of it and restores the previous settings.

- The bridge program (`~/.local/share/hxs-editor-linux-bridge/`) and a user service that starts it at login. It only listens on `127.0.0.1`, so nothing else on the network can reach it.
- A NetworkManager profile "Helix Stadium USB" for your Helix's USB link
- Three DLLs in the Helix Stadium app folder / prefix, used only by the Helix app
- Optional: Microsoft WebView2 for Green Room (downloaded from Microsoft)
- Optional (asks for your password once): a USB access rule, only needed for USB-Update
- Only on Ubuntu 24.04 without Steam (asks for your password once): a system rule that allows the app's sandbox, the same one newer Ubuntu versions already have
- Look settings (menu colours, fonts, file-dialog sidebar, drive links) in the app's prefix only
- On GNOME: a patched copy of the app's Proton for the native window frame
- Only when it installs the app for you: the app, a private copy of Proton (which is based on Wine; only this app uses it), umu-launcher and Valve's runtime, all in `~/.local/share/helix-stadium` (about 4 GB), and an entry in your apps menu. `--uninstall` asks separately whether to remove these too.

## Problem reports and privacy

Automatic reports are **off until you say yes**. The installer asks once; if the bridge updated itself, a notification asks the first time something goes wrong. Change it at any time with `--reports on` or `--reports off`.

- **Sent:** what went wrong (such as "authorization failed: error -2112"), the versions of the bridge, the app, Linux, the desktop and Proton or Wine, the type of graphics card and disk, whether the disk ID is a real or a generic one, and a random report code.
- **Never sent:** serial numbers, the disk ID itself, your name, user or computer name, Line 6 account, presets or files.
- Reports go through Cloudflare to a private list that only the maker can read. Your IP address is used only to limit how many reports can come in; it isn't added to the report.
- The same problem is reported at most once a week, and at most three reports are sent a day.

## Requirements

- Linux (x86-64) with **NetworkManager** (default on Ubuntu, Fedora, Mint, Pop!_OS and most desktops)
- Python 3.10+ (3.9 is enough with Steam or Wine), `ip` (iproute2), `curl`
- About 5 GB of free disk space to install the app without Steam or Wine
- Steam and Wine are optional. **Snap Steam isn't supported.**

## Known limits

- Networks that block devices from seeing each other (some hotel or guest Wi-Fi) prevent Wi-Fi connections. Use the USB cable or a phone hotspot there.
- **Firmware updates over USB-Update**: connecting and the "latest firmware" check work as on Windows (compared side by side); an actual firmware update over this connection hasn't been run yet. Updating the normal way is unaffected.
- After plugging in the cable, the Helix needs about 40 seconds before it can be reached over USB.
- Maximizing can still show one frame (about 0.1 s) that isn't drawn yet.
- Letters have gray smoothing, not the coloured edges of Windows' ClearType, and shortened names ("...") can sit a few pixels differently.
- **Tested on:** Ubuntu 26.04 with GNOME (Wayland), Proton 11.0 through normal Steam, Flatpak Steam and umu-launcher; without Steam or Wine on a clean Ubuntu 24.04; Helix Stadium XL firmware 1.5, Helix Stadium app 1.5.0.37. Other setups should work; reports are welcome.

## Help

- `bash hxs-editor-linux-bridge.sh --check` shows whether everything works and whether the bridge sees the Helix.
- `bash hxs-editor-linux-bridge.sh --report` makes a text file to attach when you ask for help ([Issues](../../issues)).
- "Load in App" in the browser does nothing? Your browser may ask the first time which program to open it with: choose *Helix Stadium (Green Room links)*.
- No USB-Update entry? `--check` shows whether it's ready; "not accessible to you" means the USB access rule is missing: run the installer again and allow it.

## License

**Free for personal use. No redistribution, modification or resale.** © 2026 ANDiALF, all rights reserved; see [LICENSE](LICENSE). Please share a link to this page instead of the file.

Third-party parts keep their own licenses: see [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md). The GDI+ part is LGPL; its full source is in [`gdiplus-source/`](gdiplus-source/).
