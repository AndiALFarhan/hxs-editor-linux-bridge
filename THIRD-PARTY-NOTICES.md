# Third-party notices

HXS Editor Linux Bridge is © 2026 ANDiALF, all rights reserved (see `LICENSE`). It contains or uses the following third-party parts, each under its own license.

## Wine GDI+ (gdiplus.dll), LGPL-2.1-or-later

The installer puts a modified build of Wine's GDI+ into the Helix app's prefix. Wine's GDI+ is licensed under the GNU Lesser General Public License, version 2.1 or later, and so is the modified version. The license is in [`gdiplus-source/COPYING.LIB`](gdiplus-source/COPYING.LIB).

Complete corresponding source: Wine from <https://github.com/ValveSoftware/wine>, branch `proton_11.0`, commit `957ac7cfa4f533fe995b3cccdddf9646b25f16f0`, plus [`gdiplus-source/wine-gdiplus.patch`](gdiplus-source/wine-gdiplus.patch). [`gdiplus-source/build-dll.sh`](gdiplus-source/build-dll.sh) rebuilds the DLL. You may use your own build instead: `build-dll.sh` writes `gdiplus.dll`; copy it to `~/.local/share/hxs-editor-linux-bridge/gdiplus/gdiplus.dll` and the bridge puts that file into the app's prefix (within 10 minutes, while the app is closed). Running the installer again puts the project's build back.

## Python runtime

The bridge program is compiled with Nuitka and contains the CPython 3.12 runtime and standard library (python-build-standalone), including statically linked OpenSSL, zlib, bzip2, xz/liblzma, libffi, expat and mpdecimal. Copyright © 2001 Python Software Foundation; All Rights Reserved. Licensed under the PSF License Agreement; the full text is in [`licenses/PYTHON-LICENSE.txt`](licenses/PYTHON-LICENSE.txt), and the licenses of the included libraries (and of Nuitka's runtime parts) are in [`licenses/BUNDLED-LIBRARIES.txt`](licenses/BUNDLED-LIBRARIES.txt).

## Microsoft WebView2

Not included. If you choose it during install, the installer downloads Microsoft's WebView2 runtime directly from Microsoft; it is covered by Microsoft's own license terms.
