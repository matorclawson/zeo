#!/bin/bash
# repin-3.sh: bring org CI back and give deploy-watch the drain (ZEO-RT-SOW-32).
#
# WHY. The org CI worker is blocked: a self-deploy stopped it mid-dispatch,
# Woodpecker kept pipeline 140 "running" on its stopped agent, and the worker
# cannot prove quiescence because the org repo's pipeline listing passed its
# 1 MiB bound. The combined fix ($COMMIT) lets the worker read that listing,
# cancel a pipeline orphaned on its own stopped agent, drain before a switch,
# and adds R-35c (zeo stream up, zeo seat pane-env). It cannot pass the org CI
# this worker runs, so the operator merged it without its required check, and
# it reaches the two jobs that matter by this manual re-pin:
#   1. the org worker: the fixed bytes, then `zeo ci worker reconcile` (which
#      now cancels pipeline 140 itself), then ENABLED: org CI is back;
#   2. deploy-watch: the engine that drains a worker before switching it.
#      deploy-watch never switches its own slot (SOW-14).
# Once main's CI passes on $COMMIT (about 12 minutes after step 1), the
# controller records it and deploy-watch deploys it to the six jobs, draining
# each worker that supports it. The DuckTyper worker still runs an older build
# and is switched as before, once.
#
# WHO. The operator, at matormini's screen, in Terminal: it signs with the org
# code-signing identity (R-31e item 2). No freeze is needed; if step 2 fails,
# NEXT says to set one before $COMMIT becomes deployable.
#
# Every swap: the new bytes are signed in the deploy builder's layout and
# bound to the signed build log (bind-check.sh); the current bytes are kept
# under bin/<job>-previous/<sha256>/; bootout, wait until launchd has removed
# the job, atomic rename, bootstrap (retrying launchd's transient refusal),
# confirm the job runs the slot with a new pid; the plist digest is checked
# unchanged. New bytes that do not start are replaced by the previous ones.
#
# Usage: repin-3.sh [--preflight-only]
# Exit: 0 both done; 1 org CI is back but deploy-watch was rolled back (NEXT);
#       2 preflight failed, nothing changed; 3 the org worker did not come
#       back (NEXT); 4 a rollback failed (NEXT). The last line is "NEXT: ...".
# Log: /Volumes/ZeoWork/tmp/zeo-rt/repin-3/runs/<UTC stamp>/.
# Tools: bash, launchctl, plutil, shasum, codesign, security (identity list
# only), lipo, otool, cmp, grep. No Python.

set -u
umask 077

PKG=/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-32
COMMIT=@COMMIT@
REQUEST=@REQUEST@
UNSIGNED_SHA=@UNSIGNED_SHA@
LOG_SHA=@LOG_SHA@

IDENTITY="ZEO Runtime Code Signing"
IDENTIFIER=org.zeroemployee.zeo
REQ='identifier "org.zeroemployee.zeo" and certificate root = H"093e02c58091461dddc1320ec7f163b9854590b9"'

WORKER_LABEL=org.zeroemployee.zeo.ci.worker.org.20260920.v3
WORKER_PLIST_SHA=e6e4bd78544443e18651dc2e9309c3976980780f77338eb24625519558370e58
WATCH_LABEL=org.zeroemployee.zeo.ci.deploy.watch.20260923
WATCH_PLIST_SHA=142e6ca0c75cd69aa4b5cb638c99716d92dc5a217ab790489076104335098286
PLAN=org-runtime-worker-20260920-v4
WROOT=/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920
LA=/Users/rodbot/Library/LaunchAgents
SL=/Users/rodbot/.local/share/zeo/bin/slots
SD=/Users/rodbot/.local/share/zeo/self-deploy-20260923
BINROOT=/Users/rodbot/.local/share/zeo/bin
LOGS=/Users/rodbot/Library/Logs/zeo
BUILD_ROOT=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
RUNS=/Volumes/ZeoWork/tmp/zeo-rt/repin-3/runs
LAUNCHCTL=/bin/launchctl
CODESIGN=/usr/bin/codesign
BIND_CHECK=/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21/bind-check.sh
SETTLE=120; START=60; RECONCILE_FOR=600; ENABLE_FOR=900; WATCH_FOR=600; POLL=10; RETRY=30

if [ -n "${ZEO_REPIN_SANDBOX:-}" ]; then
  S=$ZEO_REPIN_SANDBOX
  LA=$S/LaunchAgents; SL=$S/slots; SD=$S/self-deploy; BINROOT=$S/bin-root; WROOT=$S/worker; LOGS=$S/logs
  RUNS=$S/runs; LAUNCHCTL=$S/bin/launchctl; CODESIGN=$S/bin/codesign; BIND_CHECK=$S/bin/bind-check.sh; PKG=$S/pkg
  SETTLE=5; START=5; RECONCILE_FOR=${ZEO_REPIN_RECONCILE_FOR:-8}; ENABLE_FOR=8; WATCH_FOR=8; POLL=1; RETRY=1
fi

STATE=$SD/state
OBS=$WROOT/local-ci/workers/$PLAN/observations
WATCH_STDOUT=$LOGS/ci-deploy-watch-20260923/watch.stdout
DOMAIN=gui/$(id -u)
STAMP=$(date -u +%Y%m%dT%H%M%SZ)
RUN=$RUNS/$STAMP
LOG=$RUN/repin-3.log
PKG_BIN=$PKG/unsigned/zeo-darwin-arm64

PREFLIGHT_ONLY=0
[ "${1:-}" = "--preflight-only" ] && PREFLIGHT_ONLY=1
[ $# -gt 0 ] && [ "$PREFLIGHT_ONLY" = 0 ] && { echo "usage: $0 [--preflight-only]"; exit 2; }
mkdir -p "$RUN" || { echo "cannot create $RUN"; echo "NEXT: nothing changed; tell ZEO-RT that $RUN could not be created"; exit 2; }
exec > >(tee -a "$LOG") 2>&1

say() { echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) $*"; }
sha() { shasum -a 256 "$1" 2>/dev/null | cut -d' ' -f1; }
# The current job: set by use().
use() { LABEL=$1; PLIST=$LA/$1.plist; SLOT=$SL/$1/zeo-darwin-arm64; PLIST_SHA=$2; PREVIOUS_ROOT=$BINROOT/$3-previous; }
svc() {
  local line
  line=$("$LAUNCHCTL" print "$DOMAIN/$LABEL" 2>/dev/null | grep -E "^	$1 = " | head -1)
  echo "${line#*= }"
}
loaded() { "$LAUNCHCTL" print "$DOMAIN/$LABEL" >/dev/null 2>&1; }
newest_obs() { ls -1 "$OBS" 2>/dev/null | grep -E '^[0-9]+-[A-Z]+\.json$' | tail -1; }
lines_of() { if [ -f "$1" ]; then grep -c '' "$1"; else echo 0; fi; }
finish() { say "RESULT org-worker=$R_WORKER deploy-watch=$R_WATCH"; echo "NEXT: $2"; exit "$1"; }

bootout_gone() {
  "$LAUNCHCTL" bootout "$DOMAIN/$LABEL" 2>&1 | grep -v -E 'No such process|Could not find service' || true
  local i=0
  while loaded; do
    i=$((i + 1)); [ $i -gt "$SETTLE" ] && { say "  $LABEL did not leave launchd within ${SETTLE}s"; return 1; }
    sleep 1
  done
}
bootstrap_loaded() {
  local attempt out
  for attempt in 1 2 3 4 5; do
    if out=$("$LAUNCHCTL" bootstrap "$DOMAIN" "$PLIST" 2>&1); then
      loaded && return 0
      say "  bootstrap returned but $LABEL is not loaded"; return 1
    fi
    case "$out" in
      *"Input/output error"*) say "  bootstrap attempt $attempt refused (transient)"; bootout_gone || return 1; sleep $((attempt * 2)) ;;
      *) say "  bootstrap refused: $(echo "$out" | head -1)"; return 1 ;;
    esac
  done
  say "  bootstrap refused five times"; return 1
}
swap_in() { # <file> <sha>
  local src=$1 want=$2 tmp=$SLOT.repin
  [ "$(sha "$PLIST")" = "$PLIST_SHA" ] || { say "  plist changed before the swap"; return 1; }
  bootout_gone || return 1
  rm -f "$tmp"
  cp "$src" "$tmp" && chmod 0700 "$tmp" || { say "  copy failed"; bootstrap_loaded; return 1; }
  [ "$(sha "$tmp")" = "$want" ] || { say "  copied bytes differ"; rm -f "$tmp"; bootstrap_loaded; return 1; }
  mv -f "$tmp" "$SLOT" || { say "  rename failed"; bootstrap_loaded; return 1; }
  [ "$(sha "$PLIST")" = "$PLIST_SHA" ] || { say "  plist changed during the swap"; return 1; }
  bootstrap_loaded
}
started() { # <old pid>
  local old=$1 i=0 pid
  while [ $i -lt "$START" ]; do
    pid=$(svc pid)
    [ -n "$pid" ] && [ "$pid" != "$old" ] && [ "$(svc state)" = running ] && [ "$(svc program)" = "$SLOT" ] && { say "  running: pid $pid"; return 0; }
    i=$((i + 1)); sleep 1
  done
  say "  not running the slot within ${START}s (state=$(svc state) pid=$(svc pid))"; return 1
}
keep_previous() {
  PREV_SHA=$(sha "$SLOT"); PREV=$PREVIOUS_ROOT/$PREV_SHA/zeo-darwin-arm64
  if [ ! -e "$PREV" ]; then
    mkdir -p "$(dirname "$PREV")" && cp "$SLOT" "$PREV.tmp" && chmod 0700 "$PREV.tmp" && mv "$PREV.tmp" "$PREV" || return 1
  fi
  [ "$(sha "$PREV")" = "$PREV_SHA" ] || return 1
  say "  kept previous $PREV_SHA"
}
# switch_or_back: the signed bytes in; if they do not start, the previous back.
# Returns 0 switched, 1 rolled back, 2 neither runs, 3 nothing changed.
switch_or_back() {
  local old; old=$(svc pid)
  say "SWITCH $LABEL to $SIGNED_SHA"
  keep_previous || { say "  keeping the previous bytes failed"; return 3; }
  if swap_in "$RUN/signed-zeo-darwin-arm64" "$SIGNED_SHA" && started "$old"; then return 0; fi
  say "ROLLBACK $LABEL to $PREV_SHA"; old=$(svc pid)
  if swap_in "$PREV" "$PREV_SHA" && started "$old"; then return 1; fi
  return 2
}

check_job() { # preflight for the current job
  local ok=0
  [ "$(sha "$PLIST")" = "$PLIST_SHA" ] && say "  $LABEL plist ${PLIST_SHA:0:12}" || { say "  $LABEL plist differs from $PLIST_SHA"; ok=1; }
  [ "$(plutil -extract ProgramArguments.0 raw -o - "$PLIST" 2>/dev/null)" = "$SLOT" ] || { say "  $LABEL plist does not run $SLOT"; ok=1; }
  [ -f "$SLOT" ] && "$CODESIGN" -v -R="$REQ" "$SLOT" >/dev/null 2>&1 && say "  $LABEL slot $(sha "$SLOT" | cut -c1-12) (verified)" || { say "  $LABEL slot missing or unverified"; ok=1; }
  [ "$(svc state)" = running ] && [ "$(svc program)" = "$SLOT" ] && say "  $LABEL running pid $(svc pid)" || { say "  $LABEL is not running its slot"; ok=1; }
  return $ok
}
preflight() {
  local ok=0 last
  say "PREFLIGHT repin-3 (ZEO-RT-SOW-32), commit $COMMIT"
  case "$COMMIT$REQUEST$UNSIGNED_SHA$LOG_SHA" in *@*) say "  the package is not filled in"; return 1 ;; esac
  if [ -z "${ZEO_REPIN_SANDBOX:-}" ]; then
    [ "$(launchctl managername 2>/dev/null)" = Aqua ] || { say "  not an Aqua session: run this in Terminal at matormini's screen"; ok=1; }
    security find-identity -v -p codesigning 2>/dev/null | grep -qF "\"$IDENTITY\"" || { say "  signing identity \"$IDENTITY\" is not listed"; ok=1; }
    local lg=$BUILD_ROOT/local-ci/requests/$REQUEST/output.log
    [ "$(sha "$lg")" = "$LOG_SHA" ] && grep -qE "^\[[^]]*\] $UNSIGNED_SHA  bin/zeo-darwin-arm64$" "$lg" \
      && say "  signed log ${LOG_SHA:0:12} records the build" || { say "  the build log does not record $UNSIGNED_SHA"; ok=1; }
  fi
  [ "$(sha "$PKG_BIN")" = "$UNSIGNED_SHA" ] && say "  package build ${UNSIGNED_SHA:0:12}" || { say "  package build differs from $UNSIGNED_SHA"; ok=1; }
  local b=$STATE/builds/$COMMIT
  [ "$(sha "$b/unsigned/zeo-darwin-arm64")" = "$UNSIGNED_SHA" ] && grep -qF "\"sha256\":\"$UNSIGNED_SHA\"" "$b/unsigned.json" 2>/dev/null \
    && say "  staged build $b/unsigned" || { say "  staged build at $b is missing or differs"; ok=1; }
  use "$WORKER_LABEL" "$WORKER_PLIST_SHA" org-worker; check_job || ok=1
  last=$(newest_obs)
  case "$last" in *-BLOCKED.json) say "  org worker is not admitting work ($(plutil -extract reason raw -o - "$OBS/$last" 2>/dev/null))" ;;
    *) say "  org worker's newest observation is ${last:-none}, not BLOCKED: it may be running work; ZEO-RT decides first"; ok=1 ;; esac
  use "$WATCH_LABEL" "$WATCH_PLIST_SHA" deploy-watch; check_job || ok=1
  last=$(grep -F ' phase=deploy.watch ' "$WATCH_STDOUT" 2>/dev/null | tail -1)
  case "$last" in *" outcome=deployed "*|*" outcome=deploy_failed "*|"") say "  deploy-watch's last pass is not idle: ${last:-none}"; ok=1 ;;
    *) say "  deploy-watch's last pass: $(echo "$last" | grep -o 'outcome=[a-z_]*')" ;; esac
  return $ok
}
sign() {
  local dir=$STATE/builds/$COMMIT
  say "SIGN $COMMIT"
  mkdir -p "$dir/signed" || return 1
  cp "$dir/unsigned/zeo-darwin-arm64" "$dir/signed/zeo-darwin-arm64.repin" && chmod 0700 "$dir/signed/zeo-darwin-arm64.repin" && mv -f "$dir/signed/zeo-darwin-arm64.repin" "$dir/signed/zeo-darwin-arm64" || return 1
  "$CODESIGN" --force --sign "$IDENTITY" --identifier "$IDENTIFIER" --timestamp=none "$dir/signed/zeo-darwin-arm64" >"$RUN/codesign.txt" 2>&1 \
    || { say "  signing failed: $(head -1 "$RUN/codesign.txt")"; return 1; }
  "$CODESIGN" -v -R="$REQ" "$dir/signed/zeo-darwin-arm64" >>"$RUN/codesign.txt" 2>&1 || { say "  signed binary does not satisfy the pinned requirement"; return 1; }
  "$BIND_CHECK" "$dir/unsigned/zeo-darwin-arm64" "$dir/signed/zeo-darwin-arm64" | sed 's/^/  /'
  [ "${PIPESTATUS[0]}" = 0 ] || { say "  signed binary is not bound to the build log"; return 1; }
  SIGNED_SHA=$(sha "$dir/signed/zeo-darwin-arm64")
  printf '{"commit":"%s","request":"%s","unsigned_sha256":"%s","signed_sha256":"%s","identity":"%s","requirement":"%s","stripped_equal":"true"}' \
    "$COMMIT" "$REQUEST" "$UNSIGNED_SHA" "$SIGNED_SHA" "$IDENTITY" "$(printf '%s' "$REQ" | sed 's/"/\\"/g')" >"$dir/signing.json"
  cp "$dir/signed/zeo-darwin-arm64" "$RUN/signed-zeo-darwin-arm64" || return 1
  say "  signed $SIGNED_SHA (log-proven $UNSIGNED_SHA)"
}

R_WORKER=NOT-RUN; R_WATCH=NOT-RUN
preflight || finish 2 "nothing changed; send ZEO-RT this log: $LOG"
say "PREFLIGHT PASSED"
[ "$PREFLIGHT_ONLY" = 1 ] && finish 0 "run $0 without --preflight-only"
sign || finish 2 "nothing changed in launchd; signing failed; send ZEO-RT this log: $LOG"

# ------------------------------------------------------------ 1. org worker
use "$WORKER_LABEL" "$WORKER_PLIST_SHA" org-worker
SINCE=$(date +%s)000000000
switch_or_back; rc=$?
case $rc in
  3) R_WORKER=NOT-RUN; finish 2 "nothing changed in launchd; keeping the org worker's previous bytes failed; log: $LOG" ;;
  1) R_WORKER=ROLLED-BACK; finish 3 "nothing more; the new bytes did not start on the org worker; send ZEO-RT this log: $LOG" ;;
  2) R_WORKER=ROLLBACK-FAILED; finish 4 "run: launchctl bootstrap $DOMAIN $PLIST ; then send ZEO-RT this log: $LOG" ;;
esac
say "RECONCILE the org worker (it cancels a pipeline orphaned on its stopped agent)"
deadline=$(( $(date +%s) + RECONCILE_FOR )); out=""; reconciled=0
while [ "$(date +%s)" -lt "$deadline" ]; do
  if out=$("$SLOT" ci worker reconcile --runtime-root "$WROOT" --plan "$PLAN" 2>&1); then reconciled=1; say "  reconciled"; break; fi
  say "  reconcile refused: $(echo "$out" | tail -1)"
  case "$out" in *owned_execution_active*|*execution_unresolved*|*unavailable*|*reserved*) sleep "$RETRY" ;; *) break ;; esac
done
[ "$reconciled" = 1 ] || { R_WORKER=RUNNING-NOT-RECONCILED; finish 3 "tell ZEO-RT; the fixed bytes run on the org worker but its reconcile was refused: $(echo "$out" | tail -1); log: $LOG"; }
say "WAIT for the org worker to be ENABLED (up to ${ENABLE_FOR}s)"
deadline=$(( $(date +%s) + ENABLE_FOR )); enabled=0
while [ "$(date +%s)" -lt "$deadline" ]; do
  n=$(newest_obs)
  case "$n" in *-ENABLED.json) [ "${n%%-*}" -gt "$SINCE" ] && { enabled=1; say "  ENABLED ($n)"; break; } ;; esac
  sleep "$POLL"
done
[ "$enabled" = 1 ] || { R_WORKER=RUNNING-NOT-ENABLED; finish 3 "tell ZEO-RT; the org worker reconciled but is not ENABLED yet (newest: $(newest_obs)); log: $LOG"; }
R_WORKER=PASS

# ---------------------------------------------------------- 2. deploy-watch
use "$WATCH_LABEL" "$WATCH_PLIST_SHA" deploy-watch
skip=$(lines_of "$WATCH_STDOUT")
switch_or_back; rc=$?
case $rc in
  3) R_WATCH=NOT-RUN; finish 1 "touch $STATE/FREEZE before main's CI passes on $COMMIT, then tell ZEO-RT: org CI is back; deploy-watch was not switched (keeping its previous bytes failed); log: $LOG" ;;
  1) R_WATCH=ROLLED-BACK; finish 1 "touch $STATE/FREEZE before main's CI passes on $COMMIT (~12 min), then tell ZEO-RT: org CI is back, but deploy-watch still runs the engine without the drain; log: $LOG" ;;
  2) R_WATCH=ROLLBACK-FAILED; finish 4 "touch $STATE/FREEZE ; launchctl bootstrap $DOMAIN $PLIST ; then send ZEO-RT this log: $LOG" ;;
esac
say "WAIT for deploy-watch's first pass (up to ${WATCH_FOR}s)"
deadline=$(( $(date +%s) + WATCH_FOR ))
while [ "$(date +%s)" -lt "$deadline" ]; do
  line=$(tail -n +"$((skip + 1))" "$WATCH_STDOUT" 2>/dev/null | grep -F ' phase=deploy.watch ' | tail -1)
  if [ -n "$line" ]; then
    case "$line" in *" error="*) R_WATCH=UNHEALTHY; say "  first pass failed: $line"; finish 1 "touch $STATE/FREEZE, then tell ZEO-RT: deploy-watch's first pass failed; log: $LOG" ;; esac
    R_WATCH=PASS; say "  first pass: $line"
    finish 0 "nothing; org CI is back and deploy-watch drains workers. ZEO-RT watches main's CI on $COMMIT and the deploy that follows"
  fi
  sleep "$POLL"
done
R_WATCH=NO-PASS
finish 1 "touch $STATE/FREEZE, then tell ZEO-RT: deploy-watch wrote no pass within ${WATCH_FOR}s; log: $LOG"
