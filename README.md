# HXS Editor Linux Bridge

**Use the Line 6 Helix Stadium editor on Linux as if it were a native app**: over USB or Wi-Fi, with fast auto-connect, a fully working Green Room, firmware-update connection over USB, smooth Windows-like drawing, and a window that fits your desktop.

One small installer. Run it once after installing the Helix Stadium app, and it sets everything up by itself.

### ⬇️ [Download the installer (latest release)](https://github.com/AndiALFarhan/hxs-editor-linux-bridge/releases/latest)

On the release page, download **`hxs-editor-linux-bridge.sh`** and run `bash ~/Downloads/hxs-editor-linux-bridge.sh`. Ignore the "Source code" links: GitHub adds them to every release automatically.

**Free for personal use.** © 2026 ANDiALF. All rights reserved. See [LICENSE](LICENSE).

Versions before 3.1.1 are discontinued: they are no longer offered, supported or updated. Please use the latest release.

> Independent project. Not made by, endorsed by or affiliated with Line 6 or Yamaha Guitar Group. "Line 6", "Helix" and "Helix Stadium" are their trademarks.

## Who is this for?

Owners of a **Helix Stadium** or **Helix Stadium XL** who run the **Helix Stadium app** on Linux through **Steam (Proton)** or **Wine**.

It does **not** help with the original Helix, HX Stomp or HX Edit: those connect only through Line 6's Windows USB driver.

## What you get

**Connecting**
- **USB works**, and the title shows "(USB)" as on Windows
- **Wi-Fi works** on any network, without typing an IP address
- **Auto-connect**: the app connects by itself 1–2 seconds after it starts
- **USB-Update**: "Helix Stadium XL (USB-Update)" appears in the Connect window, as on Windows
- A **stable USB link**: no drops after plugging in the cable; the app waits until the Helix is ready and connects normally

**Green Room**
- The Green Room tab loads and works fully: browsing, clicks in the right place, **Load in App** and **Audition**
- No black or white flashes when switching tabs, resizing or maximizing; the loading screen shows as on Windows
- **Load in App on the Green Room website** (Firefox, Chrome, ...) opens the preset straight in the app

**Presets and files**
- Importing **clones and Showcase files** works
- Exporting presets with characters like "/" in their name works
- File dialogs show your **Home folder and your disks**

**Look and feel**
- Smooth shapes, lines and icons, fuller text, the app's own fonts
- Smooth resizing: the window's picture stretches along while you drag, without gray or white areas; opens maximized
- A smallest window size, so icons and the preset name don't overlap; snapping to half the screen works
- On GNOME, with the GNOME-frame Proton (step 4 below): a faster start, most of all on laptops with an NVIDIA card
- Dark menus and message boxes in your desktop's style, your desktop's font
- On GNOME: GNOME's own window frame (optional)
- Dragged blocks look as on Windows

**Looks after itself**
- Checks itself after every app start and shows a notification if something needs attention (for example after an app update)
- Updates itself once a day while the app is closed, only with downloads signed by this project
- Ends the app properly if it hangs on close, so the next start always works

## Install

1. Install the **Helix Stadium app** (Windows version from Line 6) and run it once through Steam/Proton (add it as a "non-Steam game") or Wine.
2. Download **hxs-editor-linux-bridge.sh** from the [latest release](../../releases/latest) and run it in a terminal:
   ```
   bash ~/Downloads/hxs-editor-linux-bridge.sh
   ```
3. Start the Helix Stadium app. **The first time**, open the *Devices* menu and connect to **"Helix Stadium"** once. After that it connects by itself.
4. **On GNOME, for the native window frame:** restart Steam, then choose *Helix Stadium → Properties → Compatibility → "Proton 11.0 + GNOME frame (HXS)"*.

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

Other options: `--prefix DIR` (choose the Wine prefix), `--yes` (no questions), `--no-webview2`, `--text` (no dialog windows), `--report` (writes one text file to share when asking for help; your home folder, user and computer names and network addresses are replaced with placeholders).

## What it installs

Everything is installed for your user only. `--uninstall` removes all of it and restores the previous settings.

- The bridge program (`~/.local/share/hxs-editor-linux-bridge/`) and a user service that starts it at login. It only listens on `127.0.0.1`, so nothing else on the network can reach it.
- A NetworkManager profile "Helix Stadium USB" for your Helix's USB link
- Three DLLs in the Helix Stadium app folder / prefix, used only by the Helix app
- Optional: Microsoft WebView2 for Green Room (downloaded from Microsoft)
- Optional (asks for your password once): a USB access rule, only needed for USB-Update
- Look settings (menu colours, fonts, file-dialog sidebar, drive links) in the app's prefix only
- On GNOME with Steam: a patched copy of the app's Proton for the native window frame

## Requirements

- Linux (x86-64) with **NetworkManager** (default on Ubuntu, Fedora, Mint, Pop!_OS and most desktops)
- Python 3.9+ (used by the installer), `ip` (iproute2), `curl`
- Steam (normal or Flatpak) with Proton, or Wine. **Snap Steam isn't supported.**

## Known limits

- Networks that block devices from seeing each other (some hotel or guest Wi-Fi) prevent Wi-Fi connections. Use the USB cable or a phone hotspot there.
- **Firmware updates over USB-Update**: connecting and the "latest firmware" check work exactly as on Windows; an actual firmware update over this connection hasn't been run yet. Updating the normal way is unaffected.
- After plugging in the cable, the Helix needs about 40 seconds before it can be reached over USB.
- Maximizing can still show one frame (about 0.1 s) that isn't drawn yet.
- **Tested on:** Ubuntu with GNOME (Wayland), Proton 11.0 through normal Steam, Flatpak Steam and umu-launcher, Helix Stadium XL firmware 1.5, Helix Stadium app 1.5.0.37. Other setups should work; reports are welcome.

## Help

- `bash hxs-editor-linux-bridge.sh --check` shows whether everything works and whether the bridge sees the Helix.
- `bash hxs-editor-linux-bridge.sh --report` makes a text file to attach when you ask for help ([Issues](../../issues)).
- "Load in App" in the browser does nothing? Your browser may ask the first time which program to open it with: choose *Helix Stadium (Green Room links)*.
- No USB-Update entry? `--check` shows whether it's ready; "not accessible to you" means the USB access rule is missing: run the installer again and allow it.

## License

**Free for personal use. No redistribution, modification or resale.** © 2026 ANDiALF, all rights reserved; see [LICENSE](LICENSE). Please share a link to this page instead of the file.

Third-party parts keep their own licenses: see [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md). The GDI+ part is LGPL; its full source is in [`gdiplus-source/`](gdiplus-source/).
