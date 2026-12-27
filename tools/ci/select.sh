#!/usr/bin/env bash
# Which workspace members and which descriptors a change reaches (the `select` job of validate.yml).
# Reads EVENT_NAME, BASE_REF, EVENT_BEFORE, UPDATE_PR; writes MEMBERS to $GITHUB_ENV and the step outputs to
# $GITHUB_OUTPUT. To see what a branch would select:
#   EVENT_NAME=pull_request BASE_REF=main GITHUB_ENV=/tmp/env GITHUB_OUTPUT=/tmp/out bash tools/ci/select.sh
set -eo pipefail
RUNNER_TEMP="${RUNNER_TEMP:-$(mktemp -d)}"
GITHUB_STEP_SUMMARY="${GITHUB_STEP_SUMMARY:-/dev/null}"
# A FULL RUN IS NO LONGER SOMETHING A PR CAN TRIGGER BY ACCIDENT.
#
# Every reason to distrust the diff used to escalate to the whole
# workspace. On a PR that is the wrong trade twice over: it buries
# the change under ~22 shards of unrelated work, and it puts the
# PR's own legs behind an hour of queue, so the thing being reviewed
# is the last thing to report. Touching this file was enough to
# trigger it -- which meant a one-line CI edit could not be reviewed
# against a fast signal, measured repeatedly on #390, #391 and #392.
#
# So `full` now answers only where "check everything" is the actual
# request: the weekly cron and a manual `workflow_dispatch`. On a PR
# or a push, the same reasons instead WIDEN NOTHING and say so --
# `widen` records them, the summary prints them, and a human who
# wants the sweep runs the workflow by hand.
#
# What is deliberately NOT weakened: descriptor and member changes
# still select their members exactly as before. The only thing that
# changed is what happens when the diff cannot be classified.
full() {
  echo "MEMBERS=__ALL__" >> "$GITHUB_ENV"
  echo "pkgs=__ALL__" >> "$GITHUB_OUTPUT"
  echo "relevant=true" >> "$GITHUB_OUTPUT"
  echo "full run: $1"
  exit 0
}

UNTRUSTED=""
widen() {
  case "$EVENT_NAME" in
    schedule|workflow_dispatch) full "$1" ;;
  esac
  UNTRUSTED="${UNTRUSTED}${UNTRUSTED:+; }$1"
  echo "note: '$1' would once have forced a full workspace run;" \
       "selecting only what the diff names. Run this workflow" \
       "manually (workflow_dispatch) for the full sweep."
}

# A push to main has a diff too — it was just never asked for.
#
# This used to be `event != pull_request -> full`, so every merge
# re-tested all 67 members on all three platforms: ~11 hours of
# runner time to re-confirm what the PR had already gone green on
# minutes earlier. The premise was that a push has no base to diff
# against, and that is not true: merges here are squashes, so
# `github.event.before` is the previous main and
# `before..HEAD` reproduces exactly the file list the PR saw
# (verified on 698b95ee — same ten paths).
#
# schedule and workflow_dispatch stay full. They are not "a change
# landed", they are "check everything", which is the whole point of
# the weekly net above.
#
# Two-dot for push, three-dot for pull_request, deliberately: a PR
# wants its own commits against the merge base, while a push wants
# what actually landed on this branch.
# `proposed`: the run judges a change offered to main, so it is selected by what the branch changes. A
# pull request a workflow opens with its own token starts no `pull_request` run; the workflow dispatches
# this one on its `bot/` branch instead, and it has to answer `required` the same way.
proposed=false
case "$EVENT_NAME" in
  pull_request) proposed=true ;;
  workflow_dispatch)
    case "${GITHUB_REF_NAME:-}" in bot/*) [ -n "${UPDATE_PR:-}" ] || proposed=true ;; esac ;;
esac
case "$EVENT_NAME" in
  pull_request)
    base="origin/$BASE_REF"; range="$base...HEAD" ;;
  push)
    base="$EVENT_BEFORE"
    # All-zero on branch creation; absent object after a
    # force-push that dropped it. Either way there is nothing to
    # diff against.
    #
    # `widen` no longer exits on a push, so this has to leave a
    # USABLE range behind. `HEAD` alone (the root-to-HEAD diff)
    # would name every file in the repo and select every member --
    # a full run by another name, which is what this change exists
    # to stop. An empty range selects nothing, and `widen` has
    # already said why; the summary carries it to a human, who can
    # dispatch the sweep. Rare either way: merges here are squashes,
    # so `event.before` is present on every normal push.
    usable=1
    case "$base" in
      ""|0000000000000000000000000000000000000000)
        widen "push with no predecessor"; usable=0 ;;
    esac
    if [ "$usable" = 1 ]; then
      git cat-file -e "$base^{commit}" 2>/dev/null \
        || { widen "push predecessor $base not in history"; usable=0; }
    fi
    if [ "$usable" = 1 ]; then range="$base..HEAD"; else range=""; fi ;;
  workflow_dispatch)
    if [ -n "$UPDATE_PR" ]; then
      base=$(python3 tools/ci/autoupdate/automation.py verify --pr "$UPDATE_PR")
      range="$base...HEAD"
    elif [ "$proposed" = true ]; then
      base="origin/$DEFAULT_BRANCH"; range="$base...HEAD"
    else
      full "event=workflow_dispatch"
    fi ;;
  *)
    full "event=$EVENT_NAME" ;;
esac
if [ -n "$range" ]; then
  changed=$(git diff --name-only $range)
else
  changed=""
fi
printf 'changed files vs %s:\n%s\n' "${base:-<none>}" "$changed"
sel=""; pkgsel=""; descriptors=""; version_dirs=""; template_script=false
add() { case " $sel " in *" $1 "*) ;; *) sel="$sel $1" ;; esac; }
while IFS= read -r f; do
  [ -n "$f" ] || continue
  case "$f" in
    .github/workflows/validate.yml|tools/ci/*)
      # The installed-template check has a job of its own, which a change to
      # the script has to run (validate.yml, grpc-installed-template).
      case "$f" in tools/ci/check_installed_template.py) template_script=true ;; esac
      widen "$f" ;;
    mcpp.toml)
      # Workspace manifest. Every new-package PR appends to the
      # members list, so that alone must NOT force a full run:
      # select the added members; anything else in this file
      # (indices, settings) affects everyone → full.
      if ! diff -q <(git show "$base:mcpp.toml" | grep -vE 'tests/members/') \
                   <(grep -vE 'tests/members/' mcpp.toml) >/dev/null; then
        widen "mcpp.toml non-member change"
      fi
      for p in $(comm -13 <(git show "$base:mcpp.toml" | grep -oE 'tests/members/(mwrap/)?[A-Za-z0-9._-]+' | sort -u) \
                          <(grep -oE 'tests/members/(mwrap/)?[A-Za-z0-9._-]+' mcpp.toml | sort -u)); do
        add "${p##*/}"
      done ;;
    tests/members/*)
      m=${f#tests/members/}; m=${m#mwrap/}; m=${m%%/*}
      # A deleted/renamed member dir implies a mcpp.toml edit,
      # which already forces a full run above.
      if [ -d "tests/members/$m" ] || [ -d "tests/members/mwrap/$m" ]; then add "$m"; fi ;;
    pkgs/*.lua)   # `*` crosses `/` in a case pattern
      # A DELETED descriptor is in the diff but not on disk, and its
      # CN urls are gone with it — nothing left to reach. The members
      # it reaches are selected after the loop, all descriptors at
      # once (tools/ci/select_members.py).
      if [ -f "$f" ]; then pkgsel="$pkgsel $f"; fi
      descriptors="$descriptors $f" ;;
    # tools/ holds OFFLINE descriptor-generation and publishing
    # helpers (tools/compat-*/, tools/gtc/, publish_mcpp_index.sh).
    # Nothing under it is consumed by a package build: when one of
    # them actually changes a package, the generated pkgs/*.lua
    # changes with it and the rule above selects the right members.
    # So a tools/ edit alone selects nothing rather than forcing a
    # full workspace rebuild.
    # The timing table decides how work is DISTRIBUTED across
    # shards, never what gets built — no member's result can change
    # because a measured number moved. It used to fall through to
    # the `*)` catch-all below and force a full run, which is the
    # most expensive way in this workflow to test nothing: the next
    # full run reads the new numbers anyway.
    #
    # Note this makes the file invisible to CI. A malformed row is
    # then silent, and `plan_shards` prices anything it cannot parse
    # at the median — the exact failure mode that overflowed a shard
    # here. Guard it in `lint` if that ever bites.
    tests/data/member-timings.tsv) : ;;
    # A project that builds one package at each of its versions: the
    # `package-versions` job runs it, no workspace member does.
    tests/standalone/versions/*)
      d=${f#tests/standalone/versions/}; d=${d%%/*}
      case " $version_dirs " in *" $d "*) ;; *) version_dirs="$version_dirs $d" ;; esac ;;
    # The lint job reads these on every run, and openkal-compat.yml owns its own.
    tests/lint/*|tests/data/*|tests/standalone/openkal/*) : ;;
    # `.xpkgindex/` is what the site is rendered from; no build reads it.
    *.md|docs/*|.agents/*|.github/*|.xpkgindex/*|tools/*) : ;;
    *) widen "unclassified change: $f" ;;
  esac
done <<EOF
$changed
EOF
# The members a changed descriptor reaches: those whose declared
# dependency graph holds its identity, directly or through other
# packages of this index (tools/ci/select_members.py says how the
# graph is read). It replaced a substring search for the short name,
# under which pkgs/o/os.lua selected 113 members and two consumed it.
python3 tools/ci/tests/test_select_members.py
if [ -n "$descriptors" ]; then
  for m in $(python3 tools/ci/select_members.py ${base:+--base "$base"} \
               --cache "$RUNNER_TEMP/select-manifests.json" $descriptors); do
    add "$m"
  done
fi
sel=${sel# }
echo "MEMBERS=$sel" >> "$GITHUB_ENV"
echo "selected members: ${sel:-<none>}"
pkgsel=${pkgsel# }
echo "pkgs=$pkgsel" >> "$GITHUB_OUTPUT"
echo "changed descriptors: ${pkgsel:-<none>}"
echo "version_dirs=${version_dirs# }" >> "$GITHUB_OUTPUT"
echo "base=${base:-}" >> "$GITHUB_OUTPUT"
# Whether a build reads anything the change touched. A proposed change that touches
# only documents and repository settings runs no build job.
relevant=true
if [ "$proposed" = true ]; then
  relevant=false
  while IFS= read -r f; do
    case "$f" in
      pkgs/*.lua|tests/*|tools/ci/*|README.md|README.zh-CN.md|mcpp.toml|index.toml|.github/workflows/validate.yml)
        relevant=true ;;
    esac
  done <<EOF
$changed
EOF
fi
echo "relevant=$relevant" >> "$GITHUB_OUTPUT"
echo "template_script=$template_script" >> "$GITHUB_OUTPUT"

# Carried to the run summary, not just the log. A widened reason is
# the one thing here a reviewer has to see WITHOUT opening a job:
# it says this run deliberately tested less than the old behaviour
# would have, and what to do about it.
if [ -n "$UNTRUSTED" ]; then
  {
    echo "### Selective run (full sweep not triggered)"
    echo
    echo "These would once have forced a full workspace run:"
    echo
    echo "- $UNTRUSTED"
    echo
    echo "Selected members: \`${sel:-<none>}\`"
    echo
    echo "Run this workflow manually (**Run workflow** /"
    echo "\`workflow_dispatch\`) for the full sweep."
  } >> "$GITHUB_STEP_SUMMARY"
fi
