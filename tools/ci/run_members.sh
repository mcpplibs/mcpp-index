#!/usr/bin/env bash
# run_members.sh — run workspace members one by one, timing each.
#
# The same script CI runs and you run locally, on purpose: a timing table that
# only exists in CI cannot be used while deciding what to optimise, and a local
# harness that differs from CI measures something else.
#
#   bash tools/ci/run_members.sh --all
#   bash tools/ci/run_members.sh opencv-module protobuf
#   bash tools/ci/run_members.sh --all --shard 1/3                 # CI's linux shard 1
#   bash tools/ci/run_members.sh --all --shard 0/2 --platform windows
#   bash tools/ci/run_members.sh --all --cache local               # bypass the package cache
#
# --shard N/M reproduces the split CI runs: the assignment comes from
# tools/ci/plan_shards.lua, the same script CI's `select` job calls, so shard N
# here holds the members shard N holds there. Shard indices are 0-based.
# --platform selects which column of tests/data/member-timings.tsv to read and
# defaults to the host.
#
# Env:
#   MCPP              path to the mcpp binary (default: `mcpp` on PATH)
#   MCPP_TIMINGS      where to append `<seconds>\t<member>\t<ok|FAIL>` rows
#   MCPP_HOME         test home; mwrap defaults to target/mwrap-test-home
#
# Exit status is non-zero if any member failed. The timing table is printed
# regardless — a slow run is worth measuring even when it breaks.
set -u

MCPP="${MCPP:-mcpp}"
timings="${MCPP_TIMINGS:-}"
cache=""
shard=""
members=()
all=0

# Which column of tests/data/member-timings.tsv --shard reads. Defaults to the host,
# because the host is the machine whose times are being reproduced.
case "$(uname -s)" in
    Linux)                   platform=linux   ;;
    Darwin)                  platform=macos   ;;
    MINGW*|MSYS*|CYGWIN*)    platform=windows ;;
    *)                       platform=linux   ;;
esac

while [ $# -gt 0 ]; do
    case "$1" in
        --all)      all=1; shift ;;
        --shard)    shard="$2"; shift 2 ;;
        --platform) platform="$2"; shift 2 ;;
        --cache)    cache="$2"; shift 2 ;;
        --timings)  timings="$2"; shift 2 ;;
        -h|--help)  sed -n '2,25p' "$0"; exit 0 ;;
        -*)         echo "unknown option: $1" >&2; exit 2 ;;
        *)          members+=("$1"); shift ;;
    esac
done

# `--all` reads the workspace manifest rather than the directory, so a member
# that exists on disk but is not registered is not silently tested.
#
# Both filters below are load-bearing. mcpp.toml's PROSE mentions the path too
# — line 3 says "tests/members/ — each consumes this repo's own packages",
# which this grep matches with an empty tail, and `mcpp test -p ""` is not a
# useful thing to run. Requiring a real directory also means a name that only
# appears in a comment (`tests/members/asio-ssl` is discussed in one) cannot
# turn into a phantom member.
if [ "$all" = 1 ]; then
    while IFS= read -r m; do
        [ -n "$m" ] || continue
        if [ ! -d "tests/members/$m" ] && [ ! -d "tests/members/mwrap/$m" ]; then continue; fi
        members+=("$m")
    done < <(grep -oE 'tests/members/(mwrap/)?[A-Za-z0-9._-]+' mcpp.toml \
             | sed -E 's|tests/members/(mwrap/)?||' | sort -u)
fi

if [ "${#members[@]}" -eq 0 ]; then
    echo "no members selected — pass names or --all" >&2
    exit 2
fi

# --shard N/M selects shard N of M. The assignment is NOT decided here:
# tools/ci/plan_shards.lua owns it and CI's `select` job calls the same script.
# Two implementations of one question drift apart, and a local shard that
# splits differently from CI's measures a different split than the one being
# tuned — which defeats the reason this script is shared in the first place.
#
# Round-robin remains as the fallback for a machine with no lua. It is worse
# (it knows nothing about how long anything takes) but it is never wrong, and
# it keeps --shard usable where plan_shards.lua cannot run.
if [ -n "$shard" ]; then
    idx=${shard%%/*}
    cnt=${shard##*/}
    lua=""
    for cand in lua5.4 lua; do
        command -v "$cand" >/dev/null 2>&1 && { lua=$cand; break; }
    done
    picked=()
    if [ -n "$lua" ]; then
        for m in $("$lua" tools/ci/plan_shards.lua "$platform" "$idx" "$cnt" "${members[@]}"); do
            picked+=("$m")
        done
        how="measured split for $platform"
    else
        i=0
        for m in "${members[@]}"; do
            [ $((i % cnt)) -eq "$idx" ] && picked+=("$m")
            i=$((i + 1))
        done
        how="round-robin — no lua on PATH, so times were not consulted"
    fi
    members=("${picked[@]+"${picked[@]}"}")
    echo "shard $idx/$cnt ($how) -> ${#members[@]} member(s)"
fi

[ -n "$cache" ] && export MCPP_BUILD_CACHE="$cache"
for m in "${members[@]}"; do
    if [ -d "tests/members/mwrap/$m" ]; then
        # Mixing a full compat project alias with later namespace-only aliases
        # reuses xlings candidates across workspace members. A single complete
        # built-in candidate index avoids that order-dependent ambiguity.
        export MCPP_HOME="${MCPP_HOME:-$PWD/target/mwrap-test-home}"
        if [ ! -d "$MCPP_HOME/registry" ]; then
            "$MCPP" index update || exit $?
        fi
        python3 tools/ci/prepare_builtin_index.py --home "$MCPP_HOME" || exit $?
        break
    fi
done
echo "cache mode: ${MCPP_BUILD_CACHE:-global (default)}"

rows=$(mktemp)
trap 'rm -f "$rows"' EXIT
rc=0

# THE BUILD-PLUGIN NAMING RULE (mcpp#734). The engine warns when a package
# provides a build-program module under a reserved second segment of `mcpp.`
# (`mcpp.rules.*`, `mcpp.plugins.*`, ...) without being in namespace `mcpp`
# (mcpp SPEC-007 §9). The index admits no such package: a member whose build
# prints that warning fails. One rule, stated once, in the engine.
naming_rule='which belongs to the modules maintained by the mcpp project'
log=$(mktemp)
trap 'rm -f "$rows" "$log"' EXIT

for m in "${members[@]}"; do
    echo "::group::mcpp test -p $m"
    t0=$(date +%s)
    if "$MCPP" test -p "$m" 2>&1 | tee "$log"; [ "${PIPESTATUS[0]}" -eq 0 ]; then status=ok; else status=FAIL; rc=1; fi
    if grep -q "$naming_rule" "$log"; then
        echo "::error::member $m builds a plugin whose module names a reserved segment of mcpp. (mcpp SPEC-007 §9)"
        status=FAIL; rc=1
    fi
    t1=$(date +%s)
    echo "::endgroup::"
    printf '%s\t%s\t%s\n' "$((t1 - t0))" "$m" "$status" >> "$rows"
    printf '  %-34s %5ss  %s\n' "$m" "$((t1 - t0))" "$status"
done

[ -n "$timings" ] && cat "$rows" >> "$timings"

echo
echo "── slowest members ──────────────────────────────────────────"
total=$(awk -F'\t' '{s += $1} END {print s+0}' "$rows")
sort -rn "$rows" | head -15 | awk -F'\t' -v tot="$total" '
    { pct = tot > 0 ? ($1 * 100 / tot) : 0
      printf "  %6ss  %5.1f%%  %-34s %s\n", $1, pct, $2, $3 }'
echo "  ────────"
printf '  %6ss  total across %s member(s)\n' "$total" "${#members[@]}"

exit "$rc"
