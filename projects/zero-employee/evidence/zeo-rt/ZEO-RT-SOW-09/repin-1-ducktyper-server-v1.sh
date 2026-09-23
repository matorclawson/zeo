#!/bin/bash
# repin-1-ducktyper-server-v1.sh: re-pin 1, the DuckTyper CI server only (retry).
# The v2 run of 2026-09-23T17:17:58Z passed the other three jobs; this server
# rolled back after 1200s blocked in its first open() on /Volumes/ZeoWork,
# waiting on the macOS Removable Volumes prompt. The grant for this exact
# binary (path and cdhash) was recorded at 17:39:50Z. Run it while watching
# the screen: if a prompt appears anyway, answering it is the operator's call.
# v2 (after SOW-07): preflight accepts a job that is loaded but stopped (for
# example after a hold exited it cleanly), still checking its plist and
# program by sha256. A hold file still refuses the run.
# Prepared by ZEO-RT from the ZEO-RT-SOW-04 package. Run by the operator.
#
# What it does:
#   - Moves the four runtime CI jobs to one qualified binary, built from
#     zero-employee main e0892043 (PRs 140-143), with KeepAlive true in every
#     plist.
#   - Switches one job at a time: bootout, install plist, bootstrap, health
#     check. Order: org worker, org controller, DuckTyper worker, DuckTyper
#     server. That is SOW-04's start order, and also R-31b's. Each worker comes
#     back before its controller, so no newly dispatched job lands on a worker
#     that is about to stop.
#   - On a failed health check, restores that job's previous plist, and with it
#     the previous binary (never modified), confirms the old version is healthy
#     again, and stops. Jobs not yet reached are left as they are.
#
# Tools: bash, launchctl, plutil, shasum, the zeo binary, and basic file
# utilities (cp, mv, mkdir, ls, grep, date, sleep, tee). No Python.
#
# Usage:
#   repin-1-v1.sh --preflight-only   read-only checks, then exit
#   repin-1-v1.sh                    preflight, then the re-pin
#
# Run it when no CI gate is executing on either venue. A worker stopped
# mid-job is detected (it records BLOCKED, not STOPPED), and that job is rolled
# back.
#
# Log and state: /Volumes/ZeoWork/tmp/zeo-rt/repin-1/runs/<UTC stamp>/.
# The last lines are one "RESULT <label> PASS|ROLLED-BACK|ROLLBACK-FAILED|NOT-RUN"
# per job.
# Exit codes: 0 all PASS; 1 rolled back; 2 preflight failed, nothing changed;
# 3 a rollback did not restore health.

set -u
umask 077

PKG=/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-04
NEW_SHA=e98daa881199cd113e1b79d6a6df5647c9c4e7a6cd7b31e2fce3d2eb864e698f
BIN_DIR=/Users/rodbot/.local/share/zeo/bin/zeo-standing-main-e0892043-20260923
BIN=$BIN_DIR/zeo-darwin-arm64
LA=/Users/rodbot/Library/LaunchAgents
DOMAIN=gui/$(id -u)
STAMP=$(date -u +%Y%m%dT%H%M%SZ)
RUN=/Volumes/ZeoWork/tmp/zeo-rt/repin-1/runs/$STAMP
LOG=$RUN/repin-1.log
SERVER_WINDOW=1200   # seconds for a controller's first full cycle
WORKER_WINDOW=300    # seconds for a worker to enable
OLD_WINDOW=180       # seconds for a restored old job to prove healthy
PREFLIGHT_ONLY=0
[ "${1:-}" = "--preflight-only" ] && PREFLIGHT_ONLY=1
[ $# -gt 0 ] && [ "$PREFLIGHT_ONLY" = 0 ] && { echo "usage: $0 [--preflight-only]"; exit 2; }

ORG_PROG=/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
ORG_PROG_SHA=54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1

JOBS="ducktyper-server"

# job <name>: sets the job's facts. Old values are from SOW-04's rollback
# table; new values are from its package SHA256SUMS.
job() {
  HOLD=""; OBS=""
  case "$1" in
    org-worker)
      LABEL=org.zeroemployee.zeo.ci.worker.org.20260920.v3; KIND=worker
      NEW_PLIST_SHA=5f6e3562b3eef3ac31ce415ff64db40ab431529e1558e2ae65b8d5206564d90e
      DEST=$LA/$LABEL.plist
      OLD=/Users/rodbot/.local/share/zeo-independent/pr131-reconcile-20260921/worker-priority-fix/worker.plist
      OLD_SHA=7ff73bfe7370777a13e8d7557c6bc00138b0eaec6e28eddef64e1ca04f5b2a13
      OLD_PROG=$ORG_PROG; OLD_PROG_SHA=$ORG_PROG_SHA
      STDOUT=/Users/rodbot/Library/Logs/zeo/ci-worker-org-20260920-v3/worker.stdout
      OBS=/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920/local-ci/workers/org-runtime-worker-20260920-v3/observations ;;
    org-controller)
      LABEL=org.zeroemployee.zeo.ci.controller.org.20260920; KIND=server
      NEW_PLIST_SHA=b916e37b0100dcc51d3dcc75a3e785470c7227159297057e74d2947b5b700c46
      DEST=$LA/$LABEL.plist
      OLD=/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/controller.plist
      OLD_SHA=123bac255a088806f8abdfd6306622bb7ce1a510f778868b86639a933882e9ae
      OLD_PROG=$ORG_PROG; OLD_PROG_SHA=$ORG_PROG_SHA
      STDOUT=/Users/rodbot/Library/Logs/zeo/ci-controller-org-20260920/controller.stdout
      HOLD=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/server-ci/held/org-runtime-production-20260920-v1.json ;;
    ducktyper-worker)
      LABEL=org.zeroemployee.zeo.ci.worker.ducktyper.20260919; KIND=worker
      NEW_PLIST_SHA=876ac4755207780437863af067575425ff861c3979ca64ae485b358cc5ddf72d
      DEST=$LA/$LABEL.plist
      OLD=$LA/$LABEL.plist
      OLD_SHA=b79028726247747732bafbafbe1343da0e6890962fbb79fd196ee8eaa9565c32
      OLD_PROG=/Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/qualified-worker-unit/zeo-darwin-arm64
      OLD_PROG_SHA=d54127ea5652c9483e64a91870ac93e289f378855e611276304858243decf9f6
      STDOUT=/Users/rodbot/Library/Logs/zeo/ducktyper-ci-migration-20260919/worker-launchd.stdout
      OBS=/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1/local-ci/workers/ducktyper-worker-20260919-v2/observations ;;
    ducktyper-server)
      LABEL=org.zeroemployee.zeo.ci.server.ducktyper.20260919; KIND=server
      NEW_PLIST_SHA=635b839037da8de2b97dfb286662693135a6d1f3af49031c7f38e4c95792e749
      DEST=$LA/$LABEL.plist
      OLD=$LA/$LABEL.plist
      OLD_SHA=9a61f7a571f46d1ac91c1c8b80e7a2e2b459730a67dc7461fe1df1ae15340bcf
      OLD_PROG=/Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/qualified-ci-integration/zeo-darwin-arm64
      OLD_PROG_SHA=c189469061cde55d53c2418f30313ec670a5f8a7b8f07e7777dd14437fd82dd1
      STDOUT=/Users/rodbot/Library/Logs/zeo/ducktyper-ci-migration-20260919/server-launchd.stdout
      HOLD=/Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/server-runtime/server-ci/held/ducktyper-production-20260919-v2.json ;;
    *) return 1 ;;
  esac
  NEW_PLIST=$PKG/plists/$LABEL.plist
  BACKUP=$RUN/before/$LABEL.plist
}

say() { echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) $*"; }
sha() { shasum -a 256 "$1" 2>/dev/null | cut -d' ' -f1; }

# svc <label> <field>: one top-level field (state, pid, program, path) from
# launchctl print; empty if the job is not loaded.
svc() {
  local line
  line=$(launchctl print "$DOMAIN/$1" 2>/dev/null | grep -E "^	$2 = " | head -1)
  echo "${line#*= }"
}
loaded() { launchctl print "$DOMAIN/$1" >/dev/null 2>&1; }
now_ns() { echo "$(date +%s)000000000"; }
lines_of() { if [ -f "$1" ]; then grep -c '' "$1"; else echo 0; fi; }

# newest_obs: newest worker observation file name (names start with ns time).
newest_obs() { ls -1 "$OBS" 2>/dev/null | grep -E '^[0-9]+-[A-Z]+\.json$' | tail -1; }
# obs_since <ns> <STATE>: newest observation newer than ns is STATE.
obs_since() {
  local n; n=$(newest_obs)
  [ -n "$n" ] || return 1
  [ "${n%%-*}" -gt "$1" ] || return 1
  case "$n" in *-"$2".json) return 0 ;; esac
  return 1
}

bootout_wait() {
  launchctl bootout "$DOMAIN/$1" 2>&1 | grep -v -E 'No such process|Could not find service' || true
  local i=0
  while loaded "$1"; do
    i=$((i + 1)); [ $i -gt 60 ] && return 1; sleep 1
  done
  return 0
}

# ---------------------------------------------------------------- preflight
preflight() {
  local fail=0 j p
  say "PREFLIGHT package $PKG"
  if ! (cd "$PKG" && shasum -a 256 -c SHA256SUMS >"$RUN/before/package-shasum.txt" 2>&1); then
    say "  package integrity: FAILED (see before/package-shasum.txt)"; fail=1
  else
    say "  package integrity: $(grep -c ': OK$' "$RUN/before/package-shasum.txt") OK"
  fi
  [ "$(sha "$PKG/zeo-darwin-arm64")" = "$NEW_SHA" ] || { say "  new binary sha256 differs from SOW-04"; fail=1; }
  if [ -e "$BIN" ] && [ "$(sha "$BIN")" != "$NEW_SHA" ]; then
    say "  $BIN exists with another sha256; refusing to overwrite"; fail=1
  fi
  # The new binary reads both controller stores (read-only).
  for p in /Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime /Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/server-runtime; do
    if "$PKG/zeo-darwin-arm64" ci local list --runtime-root "$p" >"$RUN/before/list-$(basename "$(dirname "$p")").json" 2>&1; then
      say "  new binary reads $p: $(grep -o '"id":' "$RUN/before/list-$(basename "$(dirname "$p")").json" | grep -c '') request ids"
    else
      say "  new binary cannot read $p"; fail=1
    fi
  done
  for j in $JOBS; do
    job "$j"
    say "PREFLIGHT $j ($LABEL)"
    launchctl print "$DOMAIN/$LABEL" >"$RUN/before/$LABEL.print" 2>&1
    [ "$(sha "$NEW_PLIST")" = "$NEW_PLIST_SHA" ] || { say "  new plist sha256 differs from SOW-04"; fail=1; }
    plutil -lint "$NEW_PLIST" >/dev/null || { say "  new plist fails plutil -lint"; fail=1; }
    [ "$(plutil -extract ProgramArguments.0 raw -o - "$NEW_PLIST" 2>/dev/null)" = "$BIN" ] || { say "  new plist does not run $BIN"; fail=1; }
    [ "$(plutil -extract KeepAlive raw -o - "$NEW_PLIST" 2>/dev/null)" = "true" ] || { say "  new plist KeepAlive is not true"; fail=1; }
    [ "$(plutil -extract Label raw -o - "$NEW_PLIST" 2>/dev/null)" = "$LABEL" ] || { say "  new plist label differs"; fail=1; }
    loaded "$LABEL" || { say "  not loaded"; fail=1; }
    [ "$(svc "$LABEL" path)" = "$OLD" ] || { say "  loaded from '$(svc "$LABEL" path)', expected $OLD"; fail=1; }
    [ "$(svc "$LABEL" program)" = "$OLD_PROG" ] || { say "  runs '$(svc "$LABEL" program)', expected $OLD_PROG"; fail=1; }
    [ "$(sha "$OLD")" = "$OLD_SHA" ] || { say "  current plist sha256 differs from SOW-04's rollback table"; fail=1; }
    [ "$(sha "$OLD_PROG")" = "$OLD_PROG_SHA" ] || { say "  current program sha256 differs from SOW-04's rollback table"; fail=1; }
    if [ "$DEST" != "$OLD" ] && [ -e "$DEST" ]; then say "  $DEST already exists"; fail=1; fi
    if [ -n "$HOLD" ] && [ -e "$HOLD" ]; then say "  hold file present: $HOLD (clearing it is not this script's)"; fail=1; fi
    if [ "$KIND" = worker ] && [ -z "$(newest_obs)" ]; then say "  no worker observations in $OBS"; fail=1; fi
    cp -p "$OLD" "$BACKUP" && [ "$(sha "$BACKUP")" = "$OLD_SHA" ] || { say "  could not keep a copy of the current plist"; fail=1; }
    say "  state=$(svc "$LABEL" state) pid=$(svc "$LABEL" pid) program=$(svc "$LABEL" program)"
  done
  return $fail
}

# ------------------------------------------------------------------- health
# health_new: the job runs the new binary, stays up, and shows a full cycle
# (server) or an enabled worker, with no hold file.
health_new() {
  local since_ns=$1 skip=$2 window deadline pid line
  if [ "$KIND" = server ]; then window=$SERVER_WINDOW; else window=$WORKER_WINDOW; fi
  deadline=$(( $(date +%s) + window ))
  while [ "$(date +%s)" -lt "$deadline" ]; do
    if [ -n "$HOLD" ] && [ -e "$HOLD" ]; then REASON="hold file written: $HOLD"; return 1; fi
    if [ "$(svc "$LABEL" state)" = running ] && [ "$(svc "$LABEL" program)" = "$BIN" ]; then
      pid=$(svc "$LABEL" pid)
      if [ "$KIND" = server ]; then
        line=$(tail -n +"$((skip + 1))" "$STDOUT" 2>/dev/null | grep -F ' phase=cycle ' | tail -1)
        if [ -n "$line" ]; then
          say "  cycle: $line"
          [ -n "$HOLD" ] && [ -e "$HOLD" ] && { REASON="hold file written: $HOLD"; return 1; }
          return 0
        fi
      else
        if obs_since "$since_ns" ENABLED; then
          sleep 30
          if [ "$(svc "$LABEL" pid)" = "$pid" ] && [ "$(svc "$LABEL" state)" = running ]; then
            say "  observation: $(newest_obs)"
            line=$(tail -n +"$((skip + 1))" "$STDOUT" 2>/dev/null | grep -F 'phase=worker.' | tail -1)
            [ -n "$line" ] && say "  progress: $line"
            return 0
          fi
          REASON="worker restarted after enabling (pid $pid -> $(svc "$LABEL" pid))"; return 1
        fi
        if obs_since "$since_ns" BLOCKED; then REASON="worker BLOCKED: $OBS/$(newest_obs)"; return 1; fi
      fi
    fi
    sleep 10
  done
  REASON="not healthy within ${window}s (state=$(svc "$LABEL" state) program=$(svc "$LABEL" program))"
  return 1
}

# health_old: a restored job runs its previous program and stays up for 60s,
# with no hold file; a worker records ENABLED again.
health_old() {
  local since_ns=$1 deadline pid
  OLD_REASON="not running the previous program within ${OLD_WINDOW}s"
  deadline=$(( $(date +%s) + OLD_WINDOW ))
  while [ "$(date +%s)" -lt "$deadline" ]; do
    if [ "$(svc "$LABEL" state)" = running ] && [ "$(svc "$LABEL" program)" = "$OLD_PROG" ]; then
      pid=$(svc "$LABEL" pid)
      if [ "$KIND" = server ] || obs_since "$since_ns" ENABLED; then
        sleep 60
        if [ "$(svc "$LABEL" pid)" = "$pid" ] && { [ -z "$HOLD" ] || [ ! -e "$HOLD" ]; }; then return 0; fi
        if [ -n "$HOLD" ] && [ -e "$HOLD" ]; then OLD_REASON="previous version restored but held by $HOLD; clearing it needs its reason and class recorded first"; return 1; fi
        OLD_REASON="previous version restarted (pid $pid -> $(svc "$LABEL" pid))"
      fi
    fi
    sleep 10
  done
  return 1
}

# ------------------------------------------------------------------ actions
rollback() {
  local since_ns
  say "ROLLBACK $LABEL: $REASON"
  bootout_wait "$LABEL" || say "  bootout did not complete"
  if [ "$DEST" != "$OLD" ]; then
    [ -e "$DEST" ] && mv "$DEST" "$RUN/after/removed-$LABEL.plist"
  else
    cp -p "$BACKUP" "$DEST.repin-tmp" && mv "$DEST.repin-tmp" "$DEST"
  fi
  if [ "$(sha "$OLD")" != "$OLD_SHA" ] || [ "$(sha "$OLD_PROG")" != "$OLD_PROG_SHA" ]; then
    say "  previous plist or program no longer matches its sha256"; return 1
  fi
  since_ns=$(now_ns)
  launchctl bootstrap "$DOMAIN" "$OLD" || { say "  bootstrap of the previous plist failed"; return 1; }
  if health_old "$since_ns"; then
    say "  restored: state=$(svc "$LABEL" state) pid=$(svc "$LABEL" pid) program=$(svc "$LABEL" program)"
    return 0
  fi
  say "  previous version not healthy: $OLD_REASON"
  REASON="$REASON; then $OLD_REASON"
  return 1
}

switch() {
  local since_ns skip
  say "SWITCH $LABEL ($KIND)"
  skip=$(lines_of "$STDOUT")
  since_ns=$(now_ns)
  if ! bootout_wait "$LABEL"; then REASON="bootout did not complete"; return 1; fi
  say "  booted out"
  if [ "$KIND" = worker ]; then
    local i=0
    until obs_since "$since_ns" STOPPED; do
      if obs_since "$since_ns" BLOCKED; then REASON="worker stopped BLOCKED (held a claim): $OBS/$(newest_obs)"; return 1; fi
      i=$((i + 1)); [ $i -gt 30 ] && { REASON="no STOPPED observation after bootout (newest: $(newest_obs))"; return 1; }
      sleep 1
    done
    say "  observation: $(newest_obs)"
  fi
  cp "$NEW_PLIST" "$DEST.repin-tmp" && chmod 0600 "$DEST.repin-tmp" && mv "$DEST.repin-tmp" "$DEST" || { REASON="could not install plist"; return 1; }
  [ "$(sha "$DEST")" = "$NEW_PLIST_SHA" ] || { REASON="installed plist sha256 differs"; return 1; }
  say "  installed $DEST ($(sha "$DEST" | cut -c1-12))"
  if ! launchctl bootstrap "$DOMAIN" "$DEST"; then REASON="bootstrap failed"; return 1; fi
  say "  bootstrapped: state=$(svc "$LABEL" state) pid=$(svc "$LABEL" pid)"
  health_new "$since_ns" "$skip" || return 1
  launchctl print "$DOMAIN/$LABEL" >"$RUN/after/$LABEL.print" 2>&1
  return 0
}

main() {
  local j status=0 results=""
  say "repin-1-ducktyper-server-v1: run $STAMP, log $LOG"
  if ! preflight; then
    say "PREFLIGHT FAILED: nothing was changed"
    for j in $JOBS; do job "$j"; say "RESULT $LABEL NOT-RUN"; done
    return 2
  fi
  say "PREFLIGHT PASSED"
  if [ "$PREFLIGHT_ONLY" = 1 ]; then
    say "preflight only: nothing was changed"
    return 0
  fi

  if [ ! -e "$BIN" ]; then
    mkdir -p -m 0700 "$BIN_DIR" && cp "$PKG/zeo-darwin-arm64" "$BIN.repin-tmp" && chmod 0700 "$BIN.repin-tmp" \
      && [ "$(sha "$BIN.repin-tmp")" = "$NEW_SHA" ] && mv "$BIN.repin-tmp" "$BIN" \
      || { say "binary install failed: nothing else was changed"; for j in $JOBS; do job "$j"; say "RESULT $LABEL NOT-RUN"; done; return 2; }
  fi
  say "binary $BIN sha256 $(sha "$BIN")"
  mkdir -p -m 0700 /Users/rodbot/Library/Logs/zeo/ci-controller-org-20260920 /Users/rodbot/Library/Logs/zeo/ci-worker-org-20260920-v3

  for j in $JOBS; do
    job "$j"
    if [ "$status" != 0 ]; then results="$results
RESULT $LABEL NOT-RUN"; continue; fi
    REASON=""
    if switch; then
      say "PASS $LABEL"
      results="$results
RESULT $LABEL PASS"
    elif rollback; then
      results="$results
RESULT $LABEL ROLLED-BACK ($REASON)"; status=1
    else
      results="$results
RESULT $LABEL ROLLBACK-FAILED ($REASON)"; status=3
    fi
  done
  say "done"
  echo "$results" | grep -v '^$'
  return $status
}

mkdir -p "$RUN/before" "$RUN/after" || exit 2
main 2>&1 | tee -a "$LOG"
exit "${PIPESTATUS[0]}"
