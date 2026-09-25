#!/bin/bash
# org-worker-repin-1.sh: put the inventory-limit fix into the org CI worker's
# slot and bring the worker back (ZEO-RT-SOW-32).
#
# WHY. The org worker is blocked. It proves it owns no running work by listing
# every admitted repository's pipelines, and the org repo's first page reached
# 1,096,416 bytes; the worker refuses provider responses over 1 MiB. So it can
# neither reconcile nor restart. The fix ($COMMIT) can't pass the org CI that
# this worker runs, so it was merged by the operator without its required
# check, and it reaches the worker by this manual re-pin rather than
# self-deploy (deploy-watch needs main's CI to record it).
#
# WHO. The operator, at matormini's screen, in Terminal: it signs with the org
# code-signing identity (R-31e item 2). The freeze stays on throughout; it is
# lifted separately, after the drain fix (#154) has rolled out.
#
# WHAT IT DOES
#   1. Preflight, read-only: Aqua session; identity listed; FREEZE on; the
#      staged build is the log-proven one (digest, record, signed log); the
#      plist and slot are as re-pin 2 left them; the worker is loaded and not
#      admitting work (its newest observation is BLOCKED), so nothing can be
#      cut off. Any failure: exit 2, nothing changed.
#   2. Signs a copy in the deploy builder's layout and proves the binding.
#   3. Keeps the current bytes under bin/org-worker-previous/<sha256>/.
#   4. Swaps the slot the way the fixed engine does: bootout, wait until
#      launchd has removed the job, atomic rename, bootstrap (retrying the
#      transient refusal after the job is gone), confirm it runs the slot with
#      a new pid. If the new bytes do not start, the previous bytes go back.
#   5. Runs `zeo ci worker reconcile` with the new bytes, retrying for up to
#      10 minutes while a pipeline is still assigned to the worker.
#   6. Waits up to 15 minutes for the worker to record ENABLED.
#
# Exit codes: 0 ENABLED; 1 the new bytes run but the worker is not ENABLED
# yet (see NEXT; nothing to roll back); 2 preflight failed, nothing changed;
# 3 the new bytes did not start and the previous bytes are back; 4 neither
# started. The last line is always "NEXT: ...".
# Log: /Volumes/ZeoWork/tmp/zeo-rt/org-worker-repin/runs/<UTC stamp>/.
#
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

LABEL=org.zeroemployee.zeo.ci.worker.org.20260920.v3
PLAN=org-runtime-worker-20260920-v4
WROOT=/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920
LA=/Users/rodbot/Library/LaunchAgents
SL=/Users/rodbot/.local/share/zeo/bin/slots
SD=/Users/rodbot/.local/share/zeo/self-deploy-20260923
PREVIOUS_ROOT=/Users/rodbot/.local/share/zeo/bin/org-worker-previous
BUILD_ROOT=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
RUNS=/Volumes/ZeoWork/tmp/zeo-rt/org-worker-repin/runs
LAUNCHCTL=/bin/launchctl
CODESIGN=/usr/bin/codesign
BIND_CHECK=/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21/bind-check.sh
# The plist re-pin 2 installed for the org worker (SOW-28).
PLIST_SHA=e6e4bd78544443e18651dc2e9309c3976980780f77338eb24625519558370e58
SETTLE=120
START=60
RECONCILE_FOR=600
ENABLE_FOR=900
POLL=10

# ZEO_REPIN_SANDBOX=<dir>: a fake tree and fake tools, for tests only.
if [ -n "${ZEO_REPIN_SANDBOX:-}" ]; then
  S=$ZEO_REPIN_SANDBOX
  LA=$S/LaunchAgents; SL=$S/slots; SD=$S/self-deploy; PREVIOUS_ROOT=$S/previous; WROOT=$S/worker
  RUNS=$S/runs; LAUNCHCTL=$S/bin/launchctl; CODESIGN=$S/bin/codesign; BIND_CHECK=$S/bin/bind-check.sh
  PKG=$S/pkg; SETTLE=5; START=5; RECONCILE_FOR=${ZEO_REPIN_RECONCILE_FOR:-8}; ENABLE_FOR=${ZEO_REPIN_ENABLE_FOR:-8}; POLL=1
fi

PLIST=$LA/$LABEL.plist
SLOT=$SL/$LABEL/zeo-darwin-arm64
STATE=$SD/state
OBS=$WROOT/local-ci/workers/$PLAN/observations
DOMAIN=gui/$(id -u)
STAMP=$(date -u +%Y%m%dT%H%M%SZ)
RUN=$RUNS/$STAMP
LOG=$RUN/org-worker-repin.log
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
newest_obs() { ls -1 "$OBS" 2>/dev/null | grep -E '^[0-9]+-[A-Z]+\.json$' | tail -1; }
finish() { say "RESULT $LABEL $RESULT"; echo "NEXT: $2"; exit "$1"; }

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
started() { # <old pid>: running the slot with another pid
  local old=$1 i=0 pid
  while [ $i -lt "$START" ]; do
    pid=$(svc pid)
    [ -n "$pid" ] && [ "$pid" != "$old" ] && [ "$(svc state)" = running ] && [ "$(svc program)" = "$SLOT" ] && { say "  running: pid $pid"; return 0; }
    i=$((i + 1)); sleep 1
  done
  say "  not running the slot within ${START}s (state=$(svc state) pid=$(svc pid))"
  return 1
}

preflight() {
  local ok=0 last
  say "PREFLIGHT org-worker re-pin 1 (ZEO-RT-SOW-32), commit $COMMIT"
  case "$COMMIT$REQUEST$UNSIGNED_SHA$LOG_SHA" in *@*) say "  the package is not filled in"; return 1 ;; esac
  if [ -z "${ZEO_REPIN_SANDBOX:-}" ]; then
    [ "$(launchctl managername 2>/dev/null)" = Aqua ] || { say "  not an Aqua session: run this in Terminal at matormini's screen"; ok=1; }
    security find-identity -v -p codesigning 2>/dev/null | grep -qF "\"$IDENTITY\"" || { say "  signing identity \"$IDENTITY\" is not listed"; ok=1; }
    local lg=$BUILD_ROOT/local-ci/requests/$REQUEST/output.log
    [ "$(sha "$lg")" = "$LOG_SHA" ] && grep -qE "^\[[^]]*\] $UNSIGNED_SHA  bin/zeo-darwin-arm64$" "$lg" \
      && say "  signed log ${LOG_SHA:0:12} records the build" || { say "  the build log does not record $UNSIGNED_SHA"; ok=1; }
  fi
  [ -e "$STATE/FREEZE" ] && say "  FREEZE is on" || { say "  FREEZE is not on: the operator creates $STATE/FREEZE first, so deploy-watch cannot switch this worker meanwhile"; ok=1; }
  [ "$(sha "$PKG_BIN")" = "$UNSIGNED_SHA" ] && say "  package build: $UNSIGNED_SHA" || { say "  package build differs from $UNSIGNED_SHA"; ok=1; }
  local b=$STATE/builds/$COMMIT
  [ "$(sha "$b/unsigned/zeo-darwin-arm64")" = "$UNSIGNED_SHA" ] && grep -qF "\"sha256\":\"$UNSIGNED_SHA\"" "$b/unsigned.json" 2>/dev/null \
    && say "  staged build: $b/unsigned" || { say "  staged build at $b is missing or differs"; ok=1; }
  [ "$(sha "$PLIST")" = "$PLIST_SHA" ] && say "  plist: ${PLIST_SHA:0:12}" || { say "  plist differs from $PLIST_SHA"; ok=1; }
  [ "$(plutil -extract ProgramArguments.0 raw -o - "$PLIST" 2>/dev/null)" = "$SLOT" ] || { say "  plist does not run $SLOT"; ok=1; }
  [ -f "$SLOT" ] && "$CODESIGN" -v -R="$REQ" "$SLOT" >/dev/null 2>&1 && say "  current slot: $(sha "$SLOT") (verified)" || { say "  current slot missing or unverified"; ok=1; }
  [ "$(svc state)" = running ] && [ "$(svc program)" = "$SLOT" ] && say "  $LABEL running pid $(svc pid)" || { say "  $LABEL is not running its slot"; ok=1; }
  last=$(newest_obs)
  case "$last" in *-BLOCKED.json) say "  worker is not admitting work ($(plutil -extract reason raw -o - "$OBS/$last" 2>/dev/null))" ;;
    *) say "  worker's newest observation is ${last:-none}, not BLOCKED: it may be running work; ZEO-RT decides first"; ok=1 ;; esac
  return $ok
}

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

RESULT=NOT-RUN
preflight || finish 2 "nothing changed; send ZEO-RT this log: $LOG"
say "PREFLIGHT PASSED"
[ "$PREFLIGHT_ONLY" = 1 ] && finish 0 "run $0 without --preflight-only"
sign || finish 2 "nothing changed in launchd; signing failed; send ZEO-RT this log: $LOG"

PREV_SHA=$(sha "$SLOT")
PREV=$PREVIOUS_ROOT/$PREV_SHA/zeo-darwin-arm64
if [ ! -e "$PREV" ]; then
  mkdir -p "$(dirname "$PREV")" && cp "$SLOT" "$PREV.tmp" && chmod 0700 "$PREV.tmp" && mv "$PREV.tmp" "$PREV" \
    || finish 2 "nothing changed in launchd; keeping the previous bytes failed; send ZEO-RT this log: $LOG"
fi
[ "$(sha "$PREV")" = "$PREV_SHA" ] || finish 2 "nothing changed in launchd; the kept previous bytes differ; send ZEO-RT this log: $LOG"
say "KEPT previous $PREV_SHA at $PREV"

OLD_PID=$(svc pid)
SINCE=$(date +%s)000000000
say "SWITCH $LABEL to $SIGNED_SHA"
if ! { swap_in "$RUN/signed-zeo-darwin-arm64" "$SIGNED_SHA" && started "$OLD_PID"; }; then
  say "ROLLBACK $LABEL to $PREV_SHA"
  OLD_PID=$(svc pid)
  if swap_in "$PREV" "$PREV_SHA" && started "$OLD_PID"; then
    RESULT=ROLLED-BACK; finish 3 "nothing; the worker runs its previous bytes (still blocked); send ZEO-RT this log: $LOG"
  fi
  RESULT=ROLLBACK-FAILED; finish 4 "run: launchctl bootstrap $DOMAIN $PLIST ; then send ZEO-RT this log: $LOG"
fi

say "RECONCILE with the new bytes (up to ${RECONCILE_FOR}s)"
deadline=$(( $(date +%s) + RECONCILE_FOR )); reconciled=0; out=""
while [ "$(date +%s)" -lt "$deadline" ]; do
  if out=$("$SLOT" ci worker reconcile --runtime-root "$WROOT" --plan "$PLAN" 2>&1); then reconciled=1; say "  reconciled"; break; fi
  say "  reconcile refused: $(echo "$out" | tail -1)"
  case "$out" in *owned_execution_active*|*execution_unresolved*|*unavailable*) sleep 30 ;; *) break ;; esac
done
if [ "$reconciled" = 0 ]; then
  RESULT=RUNNING-NOT-RECONCILED
  case "$out" in
    *owned_execution_active*) finish 1 "cancel org Woodpecker pipeline 140 (PR #152), then tell ZEO-RT; ZEO-RT runs the reconcile (the fixed bytes are in place)" ;;
    *) finish 1 "tell ZEO-RT; the fixed bytes run but the reconcile was refused: $(echo "$out" | tail -1); log: $LOG" ;;
  esac
fi

say "WAIT for ENABLED (up to ${ENABLE_FOR}s; the worker retries every few minutes)"
deadline=$(( $(date +%s) + ENABLE_FOR ))
while [ "$(date +%s)" -lt "$deadline" ]; do
  n=$(newest_obs)
  if [ -n "$n" ] && [ "${n%%-*}" -gt "$SINCE" ]; then
    case "$n" in
      *-ENABLED.json) RESULT=PASS; say "  ENABLED ($n)"; finish 0 "nothing; org CI is back. The freeze stays on until the drain fix (#154) rolls out; ZEO-RT records this" ;;
    esac
  fi
  sleep "$POLL"
done
RESULT=RUNNING-NOT-ENABLED
finish 1 "tell ZEO-RT; reconciled but not ENABLED within ${ENABLE_FOR}s (newest: $(newest_obs)); log: $LOG"
