#!/bin/sh
# gen_config.sh <configuration> <snapshots>: what FFmpeg's configure generates for a target, and the
# sources its make compiles, into <snapshots>/<configuration>/.
#
# A configuration is made on a machine of its own system and architecture; gen_multiplatform.py writes
# the descriptor from all of them:
#
#   linux-x86_64 linux-aarch64 macosx-aarch64   clang of the system
#   windows-x86_64                              cl.exe, and nasm
#   windows-aarch64                             clang-cl, and clang for the NEON sources
#   windows-aarch64-cl                          cl.exe, which assembles none of them
#
# On Windows it runs in an MSYS2 shell with the environment of vcvarsall.bat, and needs its make.
# Consumers never run this: FFmpeg reaches them as the compat.ffmpeg package.
set -eu

name="$1"
mkdir -p "$2"
out="$(cd "$2" && pwd)/$name"
here="$(cd "$(dirname "$0")" && pwd)"
version="${FFMPEG_VERSION:-8.1.2}"
src="$(sh "$here/fetch_upstream.sh")"
bld="$(mktemp -d)"
trap 'rm -rf "$bld"' EXIT

case "$name" in
    linux-*|macosx-*)   set -- --cc="${CC:-clang}" ;;
    windows-x86_64)     set -- --toolchain=msvc ;;
    windows-aarch64)    set -- --toolchain=msvc --arch=aarch64 --cc=clang-cl --as='clang --target=aarch64-pc-windows-msvc' ;;
    windows-aarch64-cl) set -- --toolchain=msvc --arch=aarch64 --disable-asm ;;
    *) echo "gen_config.sh: no configuration '$name'" >&2; exit 2 ;;
esac

# Every internal component; nothing of the machine is looked for (--disable-autodetect), so that the
# snapshot is reproducible and a consumer's build needs no library of its system.
cd "$bld"
"$src/configure" "$@" --disable-autodetect --disable-programs --disable-doc

# ffversion.h is normally a make-time product; generate it here with a RELATIVE
# output path (an absolute path would leak into the include guard).
sh "$src/ffbuild/version.sh" "$src" libavutil/ffversion.h

# The `make -n` dry run is the ground truth for which .c/.S/.asm files this
# frozen configuration compiles (CONFIG_* gating + _select closures resolved).
# make on Windows does not open the /d/... paths configure wrote.
case "$name" in windows-*) sed -i -E 's#(^|[ =])/([a-z])/#\1\2:/#g' Makefile ffbuild/config.mak ;; esac
make -n > make-n.log 2>/dev/null || true
grep -oE "[A-Za-z0-9_/.:+-]*(ffmpeg-$version|src)/lib[A-Za-z0-9_/.+-]+\.(c|S|asm)" make-n.log \
    | sed -E "s#^.*(ffmpeg-$version|src)/lib#src/lib#" | sort -u > sources.txt
[ -s sources.txt ] || { echo "gen_config.sh: make -n named no source" >&2; exit 1; }

rm -rf "$out"
mkdir -p "$out"
tar cf - config.h config_components.h $(ls config.asm config_components.asm 2>/dev/null) sources.txt \
    libavutil/avconfig.h libavutil/ffversion.h libav*/*_list.c | tar xf - -C "$out"
echo "$out: $(wc -l < sources.txt) sources"
