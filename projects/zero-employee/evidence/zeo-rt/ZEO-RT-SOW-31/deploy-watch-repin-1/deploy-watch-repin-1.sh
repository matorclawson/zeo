#!/bin/bash
# deploy-watch-repin-1.sh: put the fixed self-deploy engine into deploy-watch's
# own slot (ZEO-RT-SOW-31).
#
# WHY. The first automatic deploy (#150's merge, 2026-09-24) left the org
# worker out of launchd twice: launchctl bootout returned while the worker was
# still exiting, and the bootstrap right after it was refused ("37: Operation
# already in progress"). The fix (zero-employee PR "Keep self-deployed jobs
# loaded across a bootout that returns early") is merged as $COMMIT. The
# engine runs inside deploy-watch, and deploy-watch never switches its own
# slot: a manual re-pin updates it (SOW-14). Until it runs the fix, any
# deploy would repeat the outage, which is why the operator's FREEZE is on.
#
# WHO. The operator, at matormini's screen, in Terminal. It signs with the org
# code-signing identity (R-31e item 2), which ZEO-RT's session cannot use.
#
# WHAT IT DOES
#   1. Preflight, read-only: an Aqua session; the signing identity is listed;
#      FREEZE is on and deploy-watch's last pass said "frozen"; the commit is
#      the newest deployable record (what deploy-watch deploys next); the staged
#      build is the log-proven one (digest, record, signed log); the slot,
#      plist and job are as re-pin 2 left them. Any failure: exit 2, nothing
#      changed.
#   2. Signs a copy of the log-proven build in the deploy builder's own layout
#      (state/builds/<commit>/signed), verifies the pinned requirement, and
#      proves the binding (bind-check.sh: stripped, only __LINKEDIT vmsize
#      differs).
#   3. Keeps deploy-watch's current bytes under
#      bin/deploy-watch-previous/<sha256>/ (never overwritten, never deleted).
#   4. Swaps the slot: bootout, wait until launchd has removed the job,
#      atomic rename of the verified bytes over the slot, bootstrap (retrying
#      launchd's transient refusal after the job is gone), confirm it is
#      loaded. The plist's digest is checked unchanged before and after.
#   5. Health, within 600 s: the job runs the slot with a new pid, and writes a
#      new "phase=deploy.watch outcome=frozen" line with no error; the pid is
#      unchanged at the end. On failure, the previous bytes go back the same
#      way and are checked the same way.
#   6. On PASS, moves FREEZE to state/freeze-archive/FREEZE-<stamp> (moved,
#      not deleted). Running this script is the operator's act of lifting the
#      freeze (R-31e item 7). deploy-watch's next pass (within 5 minutes) then
#      deploys $COMMIT to the six jobs with the fixed engine; ZEO-RT watches
#      it and records it.
#
# SCREEN. No dialog is expected: deploy-watch's slot path and signing identity
# are unchanged since re-pin 2, which recorded its grant. If macOS asks
# whether "zeo-darwin-arm64" may access files on a removable volume, click
# Allow. No keychain dialog is expected; codesign uses the key as it does for
# every deploy.
#
# Usage:
#   deploy-watch-repin-1.sh --preflight-only   step 1 and a trial signature
#   deploy-watch-repin-1.sh                    all steps
#
# Exit codes: 0 PASS (freeze lifted); 1 rolled back to the previous bytes
# (freeze stays); 2 preflight failed, nothing changed; 3 the rollback did not
# restore health (freeze stays). The last line is always "NEXT: ...".
# Log: /Volumes/ZeoWork/tmp/zeo-rt/deploy-watch-repin/runs/<UTC stamp>/.
#
# Tools: bash, launchctl, plutil, shasum, codesign, security (identity list
# only), lipo, otool, cmp, ps, grep. No Python.

set -u
umask 077

PKG=/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-31
# The log-proven build of the fix's merge (filled in from ZEO-RT's build of it).
COMMIT=c5f539ee3fb9478b8271a390b623d65c1eaa6f2d
REQUEST=b8f260f7c1e306e8ea6d701ae6a88271aa4a0bbb48119386b5a2b85bd61f2545
UNSIGNED_SHA=8241351caefa9599481128fb507613d054bf25da62ec52ec0e1b1191cf4d7391
LOG_SHA=a6ab5a963b42b5440e9bc4109fae0529917f14e1377cf9974601e89062fb6a1c

IDENTITY="ZEO Runtime Code Signing"
IDENTIFIER=org.zeroemployee.zeo
REQ='identifier "org.zeroemployee.zeo" and certificate root = H"093e02c58091461dddc1320ec7f163b9854590b9"'

LABEL=org.zeroemployee.zeo.ci.deploy.watch.20260923
LA=/Users/rodbot/Library/LaunchAgents
SL=/Users/rodbot/.local/share/zeo/bin/slots
SD=/Users/rodbot/.local/share/zeo/self-deploy-20260923
PREVIOUS_ROOT=/Users/rodbot/.local/share/zeo/bin/deploy-watch-previous
LOGS=/Users/rodbot/Library/Logs/zeo
BUILD_ROOT=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
DEPLOYABLE=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/server-ci/deployable
RUNS=/Volumes/ZeoWork/tmp/zeo-rt/deploy-watch-repin/runs
LAUNCHCTL=/bin/launchctl
CODESIGN=/usr/bin/codesign
BIND_CHECK=/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21/bind-check.sh
# The plist re-pin 2 installed for deploy-watch (SOW-28).
PLIST_SHA=142e6ca0c75cd69aa4b5cb638c99716d92dc5a217ab790489076104335098286
WINDOW=600
SETTLE=120

# ZEO_REPIN_SANDBOX=<dir> runs against a fake tree and fake tools, for tests
# only. It never touches the live paths.
if [ -n "${ZEO_REPIN_SANDBOX:-}" ]; then
  S=$ZEO_REPIN_SANDBOX
  LA=$S/LaunchAgents; SL=$S/slots; SD=$S/self-deploy; PREVIOUS_ROOT=$S/previous
  LOGS=$S/logs; RUNS=$S/runs; LAUNCHCTL=$S/bin/launchctl; CODESIGN=$S/bin/codesign
  DEPLOYABLE=$S/deployable
  BIND_CHECK=$S/bin/bind-check.sh; PKG=$S/pkg; WINDOW=${ZEO_REPIN_WINDOW:-6}; SETTLE=5
fi

PLIST=$LA/$LABEL.plist
SLOT=$SL/$LABEL/zeo-darwin-arm64
STATE=$SD/state
STDOUT=$LOGS/ci-deploy-watch-20260923/watch.stdout
DOMAIN=gui/$(id -u)
STAMP=$(date -u +%Y%m%dT%H%M%SZ)
RUN=$RUNS/$STAMP
LOG=$RUN/deploy-watch-repin.log
PKG_BIN=$PKG/unsigned/zeo-darwin-arm64

PREFLIGHT_ONLY=0
[ "${1:-}" = "--preflight-only" ] && PREFLIGHT_ONLY=1
[ $# -gt 0 ] && [ "$PREFLIGHT_ONLY" = 0 ] && { echo "usage: $0 [--preflight-only]"; exit 2; }

mkdir -p "$RUN" || { echo "cannot create $RUN"; echo "NEXT: nothing changed; tell ZEO-RT that $RUN could not be created"; exit 2; }
exec > >(tee -a "$LOG") 2>&1

say() { echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) $*"; }
sha() { shasum -a 256 "$1" 2>/dev/null | cut -d' ' -f1; }
svc() {
  local line
  line=$("$LAUNCHCTL" print "$DOMAIN/$LABEL" 2>/dev/null | grep -E "^	$1 = " | head -1)
  echo "${line#*= }"
}
loaded() { "$LAUNCHCTL" print "$DOMAIN/$LABEL" >/dev/null 2>&1; }
lines_of() { if [ -f "$1" ]; then grep -c '' "$1"; else echo 0; fi; }
finish() { # <exit> <NEXT text>
  say "RESULT $LABEL $RESULT"
  echo "NEXT: $2"
  exit "$1"
}

# ------------------------------------------------------------------ launchd
# bootout_gone: launchctl bootout can return while launchd is still stopping
# the job (the SOW-31 incident). Wait until launchd no longer knows it.
bootout_gone() {
  "$LAUNCHCTL" bootout "$DOMAIN/$LABEL" 2>&1 | grep -v -E 'No such process|Could not find service' || true
  local i=0
  while loaded; do
    i=$((i + 1)); [ $i -gt "$SETTLE" ] && { say "  $LABEL did not leave launchd within ${SETTLE}s"; return 1; }
    sleep 1
  done
  return 0
}
# bootstrap_loaded: retry only launchd's transient refusal, each time after
# the job is gone; then confirm launchd holds it.
bootstrap_loaded() {
  local attempt out
  for attempt in 1 2 3 4 5; do
    if out=$("$LAUNCHCTL" bootstrap "$DOMAIN" "$PLIST" 2>&1); then
      loaded && return 0
      say "  bootstrap returned but $LABEL is not loaded"; return 1
    fi
    case "$out" in
      *"Input/output error"*) say "  bootstrap attempt $attempt refused (transient): $(echo "$out" | head -1)"; bootout_gone || return 1; sleep $((attempt * 2)) ;;
      *) say "  bootstrap refused: $(echo "$out" | head -1)"; return 1 ;;
    esac
  done
  say "  bootstrap refused five times"; return 1
}
# swap_in <file> <sha>: verified bytes into the slot, atomically, job restarted.
swap_in() {
  local src=$1 want=$2 tmp=$SLOT.repin
  [ "$(sha "$PLIST")" = "$PLIST_SHA" ] || { say "  plist changed before the swap"; return 1; }
  bootout_gone || return 1
  rm -f "$tmp"
  cp "$src" "$tmp" && chmod 0700 "$tmp" || { say "  copy into the slot directory failed"; bootstrap_loaded; return 1; }
  [ "$(sha "$tmp")" = "$want" ] || { say "  copied bytes differ"; rm -f "$tmp"; bootstrap_loaded; return 1; }
  mv -f "$tmp" "$SLOT" || { say "  rename over the slot failed"; bootstrap_loaded; return 1; }
  [ "$(sha "$PLIST")" = "$PLIST_SHA" ] || { say "  plist changed during the swap"; return 1; }
  bootstrap_loaded
}
# healthy <since-line-count>: new pid on the slot, a clean frozen pass, same pid.
healthy() {
  local skip=$1 deadline=$(( $(date +%s) + WINDOW )) pid line
  while [ "$(date +%s)" -lt "$deadline" ]; do
    pid=$(svc pid)
    if [ -n "$pid" ] && [ "$(svc state)" = running ] && [ "$(svc program)" = "$SLOT" ]; then
      line=$(tail -n +"$((skip + 1))" "$STDOUT" 2>/dev/null | grep -F ' phase=deploy.watch ' | tail -1)
      if [ -n "$line" ]; then
        case "$line" in *" error="*) say "  first pass failed: $line"; return 1 ;; esac
        case "$line" in *" outcome=frozen "*) ;; *) say "  first pass was not frozen: $line"; return 1 ;; esac
        sleep 2
        [ "$(svc pid)" = "$pid" ] || { say "  $LABEL restarted after its first pass"; return 1; }
        say "  healthy: pid $pid, $line"
        return 0
      fi
    fi
    sleep 2
  done
  say "  no clean pass within ${WINDOW}s (state=$(svc state) pid=$(svc pid) program=$(svc program))"
  return 1
}

# ---------------------------------------------------------------- preflight
preflight() {
  local ok=0 last
  say "PREFLIGHT deploy-watch re-pin 1 (ZEO-RT-SOW-31), commit $COMMIT"
  case "$COMMIT$REQUEST$UNSIGNED_SHA$LOG_SHA$PLIST_SHA" in *@*) say "  the package is not filled in"; return 1 ;; esac
  if [ -z "${ZEO_REPIN_SANDBOX:-}" ]; then
    [ "$(launchctl managername 2>/dev/null)" = Aqua ] || { say "  not an Aqua session: run this in Terminal at matormini's screen"; ok=1; }
    security find-identity -v -p codesigning 2>/dev/null | grep -qF "\"$IDENTITY\"" || { say "  signing identity \"$IDENTITY\" is not listed"; ok=1; }
  fi
  [ -e "$STATE/FREEZE" ] && say "  FREEZE is on" || { say "  FREEZE is not on: the operator creates $STATE/FREEZE before this runs"; ok=1; }
  last=$(grep -F ' phase=deploy.watch ' "$STDOUT" 2>/dev/null | tail -1)
  case "$last" in *" outcome=frozen "*) say "  deploy-watch's last pass: frozen" ;; *) say "  deploy-watch's last pass is not frozen: ${last:-none}"; ok=1 ;; esac
  [ -e "$SD/state/deployed/$COMMIT.json" ] && { say "  $COMMIT is already recorded as deployed"; ok=1; }
  # Once the freeze lifts, deploy-watch deploys the newest deployable record,
  # so it must be this commit: main after the fix, not an older merge.
  local newest
  newest=$(for f in "$DEPLOYABLE"/*.json; do [ -e "$f" ] && printf '%s %s\n' "$(plutil -extract recorded_at raw -o - "$f" 2>/dev/null)" "$(basename "$f" .json)"; done | sort | tail -1)
  [ "${newest#* }" = "$COMMIT" ] && say "  newest deployable: $COMMIT (${newest%% *})" || { say "  the newest deployable is not $COMMIT: ${newest:-none}"; ok=1; }
  [ "$(sha "$PKG_BIN")" = "$UNSIGNED_SHA" ] && say "  package build: $UNSIGNED_SHA" || { say "  package build differs from $UNSIGNED_SHA"; ok=1; }
  local b=$STATE/builds/$COMMIT
  [ "$(sha "$b/unsigned/zeo-darwin-arm64")" = "$UNSIGNED_SHA" ] && say "  staged build: $b/unsigned" || { say "  staged build at $b/unsigned is missing or differs"; ok=1; }
  grep -qF "\"sha256\":\"$UNSIGNED_SHA\"" "$b/unsigned.json" 2>/dev/null && grep -qF "\"request\":\"$REQUEST\"" "$b/unsigned.json" \
    && say "  build record names request ${REQUEST:0:12}" || { say "  $b/unsigned.json does not name this build"; ok=1; }
  local lg=$BUILD_ROOT/local-ci/requests/$REQUEST/output.log
  if [ -z "${ZEO_REPIN_SANDBOX:-}" ]; then
    [ "$(sha "$lg")" = "$LOG_SHA" ] && grep -qE "^\[[^]]*\] $UNSIGNED_SHA  bin/zeo-darwin-arm64$" "$lg" \
      && say "  signed log ${LOG_SHA:0:12} records the build" || { say "  the build log does not record $UNSIGNED_SHA"; ok=1; }
  fi
  [ "$(sha "$PLIST")" = "$PLIST_SHA" ] && say "  plist: $PLIST_SHA" || { say "  plist differs from $PLIST_SHA"; ok=1; }
  [ "$(plutil -extract ProgramArguments.0 raw -o - "$PLIST" 2>/dev/null)" = "$SLOT" ] || { say "  plist does not run $SLOT"; ok=1; }
  [ -f "$SLOT" ] && "$CODESIGN" -v -R="$REQ" "$SLOT" >/dev/null 2>&1 && say "  current slot: $(sha "$SLOT") (verified)" || { say "  current slot missing or unverified"; ok=1; }
  [ "$(svc state)" = running ] && [ "$(svc program)" = "$SLOT" ] && say "  $LABEL running pid $(svc pid)" || { say "  $LABEL is not running its slot"; ok=1; }
  return $ok
}

trial_sign() {
  local t=$RUN/trial
  mkdir -p "$t" && cp "$PKG_BIN" "$t/zeo-darwin-arm64" || return 1
  say "PREFLIGHT trial signature (scratch copy)"
  "$CODESIGN" --force --sign "$IDENTITY" --identifier "$IDENTIFIER" --timestamp=none "$t/zeo-darwin-arm64" >"$t/codesign.txt" 2>&1 \
    || { say "  trial signature failed: $(head -1 "$t/codesign.txt")"; return 1; }
  "$CODESIGN" -v -R="$REQ" "$t/zeo-darwin-arm64" >>"$t/codesign.txt" 2>&1 || { say "  trial signature does not satisfy the pinned requirement"; return 1; }
  "$BIND_CHECK" "$PKG_BIN" "$t/zeo-darwin-arm64" | sed 's/^/  /'; local rc=${PIPESTATUS[0]}
  rm -f "$t/zeo-darwin-arm64"
  return "$rc"
}

# --------------------------------------------------------------------- sign
# The deploy builder's layout, so deploy-watch sees one history. It signs
# again from the same unsigned build when it deploys $COMMIT.
sign() {
  local dir=$STATE/builds/$COMMIT
  UNSIGNED=$dir/unsigned/zeo-darwin-arm64
  SIGNED=$dir/signed/zeo-darwin-arm64
  say "SIGN $COMMIT"
  mkdir -p "$dir/signed" || return 1
  cp "$UNSIGNED" "$SIGNED.repin" && chmod 0700 "$SIGNED.repin" && mv -f "$SIGNED.repin" "$SIGNED" || return 1
  "$CODESIGN" --force --sign "$IDENTITY" --identifier "$IDENTIFIER" --timestamp=none "$SIGNED" >"$RUN/codesign.txt" 2>&1 \
    || { say "  signing failed: $(head -1 "$RUN/codesign.txt")"; return 1; }
  "$CODESIGN" -v -R="$REQ" "$SIGNED" >>"$RUN/codesign.txt" 2>&1 || { say "  signed binary does not satisfy the pinned requirement"; return 1; }
  "$BIND_CHECK" "$UNSIGNED" "$SIGNED" | sed 's/^/  /'
  [ "${PIPESTATUS[0]}" = 0 ] || { say "  signed binary is not bound to the build log"; return 1; }
  SIGNED_SHA=$(sha "$SIGNED")
  printf '{"commit":"%s","request":"%s","unsigned_sha256":"%s","signed_sha256":"%s","identity":"%s","requirement":"%s","stripped_equal":"true"}' \
    "$COMMIT" "$REQUEST" "$UNSIGNED_SHA" "$SIGNED_SHA" "$IDENTITY" "$(printf '%s' "$REQ" | sed 's/"/\\"/g')" >"$dir/signing.json"
  cp "$SIGNED" "$RUN/signed-zeo-darwin-arm64" || return 1
  say "  signed $SIGNED_SHA (log-proven $UNSIGNED_SHA)"
}

# ---------------------------------------------------------------------- run
RESULT=NOT-RUN
if ! preflight; then
  finish 2 "nothing changed; send ZEO-RT this log: $LOG"
fi
if [ -z "${ZEO_REPIN_SANDBOX:-}" ] || [ -n "${ZEO_REPIN_TRIAL:-}" ]; then
  trial_sign || finish 2 "nothing changed; the trial signature failed; send ZEO-RT this log: $LOG"
fi
say "PREFLIGHT PASSED"
[ "$PREFLIGHT_ONLY" = 1 ] && finish 0 "run $0 without --preflight-only to re-pin deploy-watch"

sign || finish 2 "nothing changed in launchd; signing failed; send ZEO-RT this log: $LOG"

PREV_SHA=$(sha "$SLOT")
PREV=$PREVIOUS_ROOT/$PREV_SHA/zeo-darwin-arm64
if [ ! -e "$PREV" ]; then
  mkdir -p "$(dirname "$PREV")" && cp "$SLOT" "$PREV.tmp" && chmod 0700 "$PREV.tmp" && mv "$PREV.tmp" "$PREV" \
    || finish 2 "nothing changed in launchd; keeping the previous bytes failed; send ZEO-RT this log: $LOG"
fi
[ "$(sha "$PREV")" = "$PREV_SHA" ] || finish 2 "nothing changed in launchd; the kept previous bytes differ; send ZEO-RT this log: $LOG"
say "KEPT previous $PREV_SHA at $PREV"

say "SWITCH $LABEL to $SIGNED_SHA"
skip=$(lines_of "$STDOUT")
if swap_in "$RUN/signed-zeo-darwin-arm64" "$SIGNED_SHA" && healthy "$skip"; then
  mkdir -p "$STATE/freeze-archive" && mv "$STATE/FREEZE" "$STATE/freeze-archive/FREEZE-$STAMP" \
    || { RESULT=PASS-FROZEN; finish 1 "deploy-watch runs the fix, but moving FREEZE failed; move $STATE/FREEZE aside to lift the freeze"; }
  say "UNFROZEN: FREEZE moved to $STATE/freeze-archive/FREEZE-$STAMP"
  RESULT=PASS
  finish 0 "nothing; deploy-watch deploys $COMMIT to the six jobs within 5 minutes, and ZEO-RT records it"
fi

say "ROLLBACK $LABEL to $PREV_SHA"
skip=$(lines_of "$STDOUT")
if swap_in "$PREV" "$PREV_SHA" && healthy "$skip"; then
  RESULT=ROLLED-BACK
  finish 1 "nothing; the freeze stays on and deploy-watch runs its previous bytes; send ZEO-RT this log: $LOG"
fi
RESULT=ROLLBACK-FAILED
finish 3 "run: launchctl bootstrap $DOMAIN $PLIST ; then send ZEO-RT this log: $LOG (the freeze stays on)"
