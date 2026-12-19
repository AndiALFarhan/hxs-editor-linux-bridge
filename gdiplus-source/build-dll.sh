#!/bin/sh
# Rebuild gdiplus.dll (written next to this script): Wine's GDI+ from Proton 11's Wine, with
# wine-gdiplus.patch (the app's own fonts found by name, smooth shapes and
# lines, fuller small text). Wine's GDI+ is LGPL-2.1-or-later; so is this
# patch. Needs git, autoconf, flex, bison, gcc, x86_64-w64-mingw32-gcc.
#   HXS_WINE_SRC  where to keep the Wine source (default ~/.cache/hxs-build)
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
WORK="${HXS_WINE_SRC:-$HOME/.cache/hxs-build}"
REPO=https://github.com/ValveSoftware/wine.git
BRANCH=proton_11.0
COMMIT=957ac7cfa4f533fe995b3cccdddf9646b25f16f0
mkdir -p "$WORK"
if [ ! -d "$WORK/wine/.git" ]; then
    git clone --branch "$BRANCH" --single-branch "$REPO" "$WORK/wine"
fi
cd "$WORK/wine"
git fetch -q origin "$BRANCH" || true
git checkout -q -f "$COMMIT" -- dlls/gdiplus
git checkout -q "$COMMIT" 2>/dev/null || git checkout -q --detach "$COMMIT"
git apply "$HERE/wine-gdiplus.patch"
if [ ! -f configure ]; then
    autoreconf -fi
    tools/make_requests
    tools/make_specfiles
    # Only GDI+ is built: Vulkan's generated files (made from Khronos XML by a
    # script with more needs) just have to exist.
    touch include/wine/vulkan.h dlls/winevulkan/loader_thunks.c dlls/winevulkan/loader_thunks.h \
          dlls/winevulkan/vulkan_thunks.c dlls/winevulkan/vulkan_thunks.h dlls/winevulkan/winevulkan.json
fi
mkdir -p "$WORK/build64"
cd "$WORK/build64"
if [ ! -f Makefile ]; then
    ../wine/configure --enable-win64 --without-x --without-freetype --without-gstreamer \
        --without-vulkan --without-opengl --without-pulse --without-alsa --without-oss \
        --without-sane --without-gphoto --without-cups --without-dbus --without-gnutls \
        --without-krb5 --without-netapi --without-pcap --without-usb --without-v4l2 \
        --without-wayland --without-xcomposite --without-xinerama --without-xrandr \
        --without-xshape --without-xshm --without-xxf86vm --without-xinput --without-xinput2 \
        --without-xcursor --without-xfixes --without-osmesa --without-sdl --without-udev \
        --without-unwind --without-capi --without-inotify --without-pthread_np
fi
make -j"$(nproc)" dlls/gdiplus/x86_64-windows/gdiplus.dll
x86_64-w64-mingw32-strip -o "$HERE/gdiplus.dll" dlls/gdiplus/x86_64-windows/gdiplus.dll
# Wine's "Wine builtin DLL" mark at 0x40 becomes "HXS Wine GDI+": Wine then
# loads this file from system32 as a native DLL (the app's setting is
# native-first) instead of its own copy, and the bridge can recognise it.
python3 -I - "$HERE/gdiplus.dll" <<'EOF'
import sys
p = sys.argv[1]
d = bytearray(open(p, "rb").read())
assert d[0x40:0x50] == b"Wine builtin DLL", "unexpected DLL header"
d[0x40:0x50] = b"HXS Wine GDI+\0\0\0"
open(p, "wb").write(d)
EOF
echo "built: $HERE/gdiplus.dll"
