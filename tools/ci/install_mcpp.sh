#!/usr/bin/env bash
# Download the pinned mcpp release into the current directory and unpack it.
#
#   bash tools/ci/install_mcpp.sh <linux-x86_64|macosx-arm64|windows-x86_64> [tar.gz|zip]
#
# Reads MCPP_VERSION. Writes to $GITHUB_ENV: MCPP_ROOT, the unpacked release (a
# released mcpp resolves its registry from beside itself), and MCPP, its program.
# A job that wants another home sets MCPP_HOME after this.
set -eo pipefail
suffix="$1"; ext="${2:-tar.gz}"
name="mcpp-${MCPP_VERSION}-${suffix}"
curl -L -fsS --retry 5 --retry-all-errors --retry-delay 10 -o "$name.$ext" \
  "https://github.com/mcpp-community/mcpp/releases/download/v${MCPP_VERSION}/$name.$ext"
case "$ext" in
  zip) powershell -NoProfile -Command "Expand-Archive -Force -Path '$name.$ext' -DestinationPath '.'" ;;
  *)   tar -xzf "$name.$ext" ;;
esac
root="$PWD/$name"
program="$root/bin/mcpp"
if [[ "$suffix" == windows-* ]]; then
  root=$(cygpath -m "$root")
  program="$root/bin/mcpp.exe"
fi
echo "MCPP_ROOT=$root" >> "$GITHUB_ENV"
echo "MCPP=$program" >> "$GITHUB_ENV"
