#!/usr/bin/env bash
# The workspace job's matrix: how many shards each platform gets (the `select` job of validate.yml).
# Reads MEMBERS (`__ALL__` or names); writes `matrix` and `members` to $GITHUB_OUTPUT and the matrix to /tmp/matrix.json.
set -eo pipefail
emit() {   # platform os suffix ext mcpp xlings toolchain shards
  for i in $(seq 0 $(( $8 - 1 ))); do
    printf '{"platform":"%s","os":"%s","suffix":"%s","ext":"%s","mcpp":"%s","xlings":"%s","toolchain":"%s","shard":%d,"shards":%d},' \
           "$1" "$2" "$3" "$4" "$5" "$6" "$7" "$i" "$8"
  done
}
# Shard count follows the WORK, per platform, measured.
#
# It used to be binary — full run: linux 3 / macos 1 / windows 2,
# anything else: 1 each — which asserts two things that are not
# true. "A partial run is small": touching a widely consumed
# descriptor selects every member that consumes it, and this PR's
# `pkgs/compat/openssl.lua` selected four; one linux shard took
# grpc-codegen (3563s) and grpc-module (1701s) back to back and was
# cancelled at exactly 1h30m, the job cap. "A full macOS run fits in
# one shard": at 6922s measured it does not — it fit only while the
# total sat just under the cap, and the run that added grpc-codegen
# (1715s on macOS) pushed it to 1h30m20s.
#
# Sharding is not only a wall-clock lever. Each shard is its own job
# with its own `timeout-minutes`, so it is also how the work is made
# to FIT. That is the half the "macOS concurrency is 1, so extra
# shards run back to back" note above left out: back to back is fine
# when the alternative is not finishing.
#
# tests/data/member-timings.tsv already holds every member's measured
# cost and plan_shards.lua already packs by it (LPT), so the fan-out
# comes from the same table: sum this run's members for that
# platform and take one shard per ~70 minutes, which leaves ~20
# minutes of headroom under the 90-minute cap for a cold cache.
#
# The caps are where runner concurrency comes back in: linux 4,
# macOS 2, windows 2. Past those, more shards buy fit that is
# already there and pay another checkout + mcpp download + cache
# restore.
#
# linux was 3 — "the measured concurrency, a 4th shard would queue".
# That cap outlived its premise twice over: the workspace grew, and
# the second toolchain leg means linux emits 2 x N jobs, so it
# queues at any N. It is now 4, which is what the formula asks for.
#
# Full run, from the table: linux 15891s over 4 -> ~74min slowest
# shard, macOS 6922s over 2 -> ~57, windows 8043s over 2 -> ~67.
#
# linux is still the tight one, and the number to watch is the
# SLOWEST shard against the 90-minute job cap, not the average.
# Simulated on the current table: 3-way 98min, 4-way 74, 5-way 60.
# The levers, in order: raise the linux cap to 5, then the job
# timeout.
#
# Keep tests/data/member-timings.tsv fresh — that is not housekeeping. An
# untimed member is priced at the MEDIAN, so a heavy newcomer packs
# like a trivial one. `mysql-connector-cpp` (881s) and
# `libmysqlclient` (329s) landed on shard 0 next to grpc-codegen
# exactly that way and pushed it past the cap, and the stale table
# then hid the overflow by under-counting the total.
# `plan_shards.lua <platform> 0 0` reports the platform's total cost.
#
# This used to sum the timing table's rows inline, which was the same
# answer only while the table listed every member. It now lists just
# the heavy ones, so summing rows measures a fraction of the work:
# 10965s instead of 16095s on linux, i.e. 3 shards where 4 are
# needed, i.e. a slowest shard of 107 minutes against a 90-minute
# cap. Asking plan_shards keeps ONE definition of both "which members
# are there" and "what does an untimed one cost".
#
# The estimate is tuned on linux (16095s vs 15891s measured, +1.3%).
# macOS and windows members are cheaper on average than the default,
# so their totals come out high — harmless here because both are
# already at their cap, and erring toward more shards is the safe
# direction. Revisit if either cap moves.
shards_for() {   # platform cap -> shard count
  local secs sel=""
  [ "$MEMBERS" = "__ALL__" ] || sel="$MEMBERS"
  secs=$(lua5.4 tools/ci/plan_shards.lua "$1" 0 0 $sel)
  local n=$(( secs / 4200 + 1 ))
  [ "$n" -gt "$2" ] && n="$2"
  echo "$1 work: ${secs}s (measured) -> $n shard(s)" >&2
  echo "$n"
}
# linux 3 -> 4. The cap was the binding constraint, not the ~70min
# target: `secs / 4200 + 1` asks for 4 on the refreshed table
# (15891s) and has been getting clamped back to 3. Simulated on that
# table, slowest shard: 3-way 98min (OVER the 90min job cap — and
# `linux default 0/3` was in fact cancelled at 90min on run
# 31266814148), 4-way 74min, 5-way 60min. 4 is the formula's own
# answer and leaves 16 minutes for a cold cache; 5 is there if that
# stops being enough.
#
# SUPERSEDED 2026-09-06: it stopped being enough. The table is now
# 23925s rather than 15891s, so the paragraph above describes a
# measurement that no longer holds; see the dated block below the
# concurrency note for what replaced it.
#
# This does cross the concurrency line the old comment drew: with two
# toolchain legs linux now emits 8 jobs against a measured runner
# concurrency of 3, so shards queue. Queuing is the right trade —
# back-to-back shards still finish, a shard over the cap does not.
# ── 2026-09-06: linux 4 -> 6, windows 2 -> 5 ────────────────────
#
# The caps were the binding constraint again, and the table has grown
# about 50% since they were set. Measured with `plan_shards.lua` on
# this tree: linux 23925s, macos 16676s, windows 18435s, so the
# formula asks for 6 / 4 / 5 and was being clamped to 4 / 2 / 2.
# Windows at 18435s over two shards is roughly 150 minutes a shard,
# over the 90-minute job cap before a cold cache is even considered.
#
# Observed, not predicted. On the 2026.9.6.3 pin move (#361) three
# shards were cancelled at exactly 90 minutes: `linux default 0/4`,
# `linux default 3/4` and `windows default 0/2`. The two linux ones
# passed on a re-run against the warm registry cache; the Windows one
# timed out AGAIN at 1h30m13s with the cache restored, because the
# pin change invalidates every MEMBER build and that shard carries
# godot-cpp-m twice (9.5 and 10 minutes) plus opencv.
#
# macos stays at 2. It has never been cancelled, so raising it would
# be a prediction rather than a measurement; the formula's 4 is there
# the day it is.
#
# ── 2026-11-20: macos 2 -> 3 ────────────────────────────────────
#
# Observed: on mcpp-index#845 `workspace (macos default 1/2)` was
# cancelled at the 90-minute cap. It carried grpc-cpu (1783s, untimed
# for macos and so priced at the default) and grpc-protobuf-stack,
# whose graph builds gRPC again (cancelled at unit 1800 of 1989).
# Both now have macos rows; three shards put them apart.
#
# ── 2026-11-23: macos 3 -> 4, windows 5 -> 6 ────────────────────
#
# Observed on a sweep of nearly every member (mcpp-index#873, run
# 45072153807) and on main's scheduled sweep (run 45031389806):
# `macos default 0/3` and `2/3` cancelled at the 90-minute cap on
# both, `1/3` finished in 83 minutes; `windows default 0/5` cancelled
# at 90 minutes, its siblings finished in 77 to 84. One more shard
# each puts the slowest under the cap with the margin a cold cache
# needs; the formula's estimate (9 each) still prices both high.
#
# ── 2026-11-23: macos 4 -> 6, with its timing rows measured ─────
#
# Observed on the re-run of that sweep (run 45082422612): `macos
# default 0/4` and `3/4` cancelled at the cap with every member they
# reached passing, `2/4` finished in 86 minutes. The macOS rows of
# tests/data/member-timings.tsv were stale (grpc-codegen 1156s against 2103s
# measured; godot-cpp, grpc-tools and godot-math untimed at 90s against
# 875s, 778s and 541s), so LPT packed blind. With the rows measured
# from that run, four shards still put the slowest at about 86 minutes
# of members; six put it at about 58.
#
# ── 2026-12-04: macos 6 -> 8, windows 6 -> 8, linux 6 -> 8 ──────
#
# Observed on a full cold run (mcpp-index#979, run 47360333124, both
# attempts): `macos default 1/6`, `4/6`, `5/6` and `windows default
# 0/6` cancelled at the cap during `mcpp test`. Members with no row
# were priced at 90s (boost-libs 1054s, boost-module 952s, ffmpeg-cpu
# 563s on macOS; godot-cpp 729s, grpc-tools 599s and 34 more on
# Windows), and the macOS wrapper rows left out their installed
# checks (opencv-webp 281s against 1236s). With the rows measured
# from that run, six shards put the slowest at about 112 minutes on
# macOS and 108 on Windows; eight put it at about 80 and 79.
#
# The run of those rows (47434758792) cancelled `linux default 3/6`
# at the cap in grpc-cpu, its siblings taking 47 to 88 minutes: the
# linux rows had the same gaps (godot-cpp 544s, boost-libs 394s,
# huxerui-archive 385s untimed). With them measured from that run,
# six shards put the slowest at about 90 minutes, eight at about 72;
# the llvm leg follows with three more.
#
# ── 2026-12-05: linux 8 -> 10 ──────────────────────────────────
#
# The run of eight (47452136996) cancelled `linux default 1/8` at the
# cap in grpc-protobuf-stack, its siblings taking 45 to 71 minutes.
# The member and installed-check work of the eight shards is about
# 540 minutes, 68 a shard before setup, so eight leave no margin
# however the members are split. The 90s default also priced every
# member without a row alike, from a few seconds to 388s
# (huxerui-map), so the split was uneven as well. With
# every member read at 60s or more given a row (the larger reading of
# the two runs), ten put the slowest at about 69 minutes of members.
ln=$(shards_for linux 10)
mn=$(shards_for macos 8)
wn=$(shards_for windows 8)
# THE TWO LINUX LEGS ARE NOT THE SAME COST, AND THE PLANNER CANNOT
# SEE THAT. `plan_shards.lua` takes a PLATFORM and reads one timing
# table; it has no toolchain dimension, so `linux default` and
# `linux llvm` receive an identical split of an identical estimate.
# They are not identical work: the llvm leg resolves a different
# compiler with no sysroot, and it is the slower of the two.
#
# Measured on this PR: with both legs at 6, every `linux default`
# shard finished and `linux llvm 5/6` was cancelled at 1h30m16s. The
# split was right for the leg the table was measured on and wrong for
# the other one.
#
# Giving llvm its own count is the smallest correct fix. Teaching the
# planner about toolchains is the larger one, and it needs a timing
# table per leg that CI does not produce yet.
lln=$(( ln + 3 ))
# A shard holds one member at least: a selective run of one member
# gave the llvm leg four shards, three of which set up a runner and
# built nothing.
if [ "$MEMBERS" != "__ALL__" ]; then
  count=$(echo $MEMBERS | wc -w)
  [ "$count" -lt 1 ] && count=1
  [ "$lln" -gt "$count" ] && lln=$count
fi
{
  printf '{"include":['
  # linux runs TWICE: once on mcpp's default toolchain and once on
  # llvm. Not redundancy — the two differ in a way that decides
  # whether a descriptor is correct. mcpp's linux default (gcc)
  # reaches the compiler through --sysroot into a clean xlings
  # subos, so the HOST /usr/include is not on the search path;
  # llvm has no sysroot and the host's headers are. compat.ffmpeg
  # put its vendored source root on -idirafter (below the system
  # dirs) and was green here for months while being broken on any
  # developer box with libavutil-dev installed — the gcc leg
  # structurally cannot see that class of bug.
  #
  # Cost, measured: this doubles linux to 6 jobs (2 x 3 shards) at
  # ~75min each, against a measured linux runner concurrency of 3 —
  # so the second leg QUEUES behind the first rather than running
  # beside it, and a full run's linux wall-clock roughly doubles.
  # That is the price of the coverage; the levers if it hurts are
  # in the shards_for comment above.
  emit linux   ubuntu-latest  linux-x86_64   tar.gz bin/mcpp     registry/bin/xlings     default "$ln"
  emit linux   ubuntu-latest  linux-x86_64   tar.gz bin/mcpp     registry/bin/xlings     llvm    "$lln"
  emit macos   macos-15       macosx-arm64   tar.gz bin/mcpp     registry/bin/xlings     default "$mn"
  # WINDOWS IS PINNED, like macOS above, and for a reason that cost
  # a day to find. `windows-latest` rolled to the Visual Studio 18
  # image (MSVC STL 14.51), and mcpp builds windows with clang
  # targeting x86_64-pc-windows-msvc -- so every package here
  # compiles against an STL written for a different front end.
  #
  # Most survive that. `huxerui.huxerui` did not:
  #
  #     xutility:320: error: static assertion failed: unexpected size
  #     in instantiation of 'std::_Find_vectorized<
  #         const huxerui::detail::NodeExtensionHandle, ...>'
  #
  # MSVC STL's vectorized `std::find` is guarded by a trait that
  # decides whether the element type can be compared bitwise.
  # `NodeExtensionHandle` is 24 bytes with no padding, trivially
  # copyable, `operator==` defaulted -- the guard admits it under
  # clang, and the helper it dispatches to implements 1/2/4/8-byte
  # elements and static_asserts on the rest. Guard and implementation
  # disagree about what "vectorizable" means, and only clang is there
  # to notice.
  #
  # NOT this index's bug, and not the package's: the same source, the
  # same clang, compiles on the 2022 image's STL. Upstream HuxerUI's
  # own mcpp CI is green for exactly that reason -- it pins
  # `windows-2022`. Reported as mcpp-community/mcpp#609 so the pin can
  # be lifted when the toolchain combination works.
  #
  # 13 of the 14 members on the shard that failed were unaffected, so
  # this is not a blanket breakage -- which is precisely why a rolling
  # label is the wrong thing to stand on: the next image moves the set
  # of packages that happen to trip it, and the failure arrives
  # attributed to whatever descriptor changed that week.
  emit windows windows-2022   windows-x86_64 zip    bin/mcpp.exe registry/bin/xlings.exe default "$wn"
  printf ']}'
} | sed 's/,]}/]}/' > /tmp/matrix.json
echo "matrix=$(cat /tmp/matrix.json)" >> "$GITHUB_OUTPUT"
echo "members=$MEMBERS" >> "$GITHUB_OUTPUT"
cat /tmp/matrix.json
