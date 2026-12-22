#!/usr/bin/env bash
# install_mcpp.sh — install an mcpp release for the steps of this job.
#
#   bash tools/ci/install_mcpp.sh                    # MCPP_VERSION, the workflow's pin
#   bash tools/ci/install_mcpp.sh 2026.12.22.3       # another release
#   bash tools/ci/install_mcpp.sh run:50893607948    # the candidate a CI run of mcpp built
#   bash tools/ci/install_mcpp.sh "" "$RUNNER_TEMP/home"
#
# A candidate is the bundle before its release: the artifact `release-openkal`
# of a run of mcpp-community/mcpp, which its release publishes unchanged. The
# sweep with it finds what a release would break here while it can still be
# corrected. Reading it takes `gh` and GH_TOKEN.
#
# From 2026.12.20.1 a release is an openkal bundle, one archive for every
# platform (bin/mcpp, bin/mcpp.exe, the runner and the image); there is no
# per-platform archive and no registry inside it. The bundle is unpacked in the
# working directory, and the steps after this one receive:
#
#   MCPP                  the program, in the spelling of the system
#   MCPP_HOME             the second argument, else ~/.mcpp, the home the
#                         workflow's caches cover
#   MCPP_XLINGS_PROVIDER  builtin: mcpp's own registry in MCPP_HOME, whatever
#                         xlings the runner holds
#
# and the bundle's bin directory on PATH.
set -euo pipefail

version="${1:-${MCPP_VERSION:?MCPP_VERSION is not set and no version was given}}"
home="${2:-$HOME/.mcpp}"

if [[ "$version" == run:* ]]; then
  run="${version#run:}"
  [[ "$run" =~ ^[0-9]+$ ]] || { echo "::error::'$version' names no run: write run:<its number>"; exit 2; }
  candidate="$PWD/mcpp-candidate"
  for attempt in 1 2 3; do
    rm -rf "$candidate"
    gh run download "$run" -R mcpp-community/mcpp -n release-openkal -D "$candidate" && break
    [[ $attempt -lt 3 ]] || { echo "::error::run $run of mcpp-community/mcpp gave no artifact release-openkal"; exit 1; }
    sleep 10
  done
  bundles=("$candidate"/mcpp-[0-9]*-openkal-bundle.tar.gz)
  [[ ${#bundles[@]} -eq 1 && -f "${bundles[0]}" ]] || { echo "::error::run $run holds no single openkal bundle"; exit 1; }
  name=$(basename "${bundles[0]}" .tar.gz)
  mv "${bundles[0]}" "$name.tar.gz"
  rm -rf "$candidate"
else
  name="mcpp-$version-openkal-bundle"
  curl -L -fsS --retry 5 --retry-all-errors --retry-delay 10 -o "$name.tar.gz" \
    "https://github.com/mcpp-community/mcpp/releases/download/v$version/$name.tar.gz"
fi
tar -xzf "$name.tar.gz"
rm -f "$name.tar.gz"

root="$PWD/$name"
program="$root/bin/mcpp"
if [[ "${RUNNER_OS:-}" == Windows ]]; then
  program=$(cygpath -m "$root/bin/mcpp.exe")
  root=$(cygpath -m "$root")
  home=$(cygpath -m "$home")
fi
"$program" --version

{
  echo "MCPP=$program"
  echo "MCPP_HOME=$home"
  echo "MCPP_XLINGS_PROVIDER=builtin"
} >> "${GITHUB_ENV:?not a GitHub Actions job}"
echo "$root/bin" >> "$GITHUB_PATH"
