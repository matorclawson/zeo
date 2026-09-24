#!/bin/bash
# repin-2-v5.sh: re-pin 2, the last manual re-pin (R-31 amendment 5, execution order 6).
# Prepared by ZEO-RT (ZEO-RT-SOW-21, SOW-22). v2 adds, on the operator's review of
# 2026-09-23: the keychain proof (step 6a), and a last line "NEXT: ..." saying
# exactly what the operator does next, for every exit code.
# v3 (ZEO-RT-SOW-23, after v2's exit 3 of 2026-09-23T23:36Z): preflight refuses
# unless each worker's newest observation is ENABLED and its storage passes
# the worker's own capacity rule on both volumes; a rollback of a worker
# that runs its previous program but is not ENABLED says so.
# v4 (R-34b, ZEO-RT-SOW-26): both workers move to plans whose reserves are
# their measured job peak plus 10 GiB (org v3 -> v4, 16 GiB; DuckTyper v2 -> v3,
# 18 GiB), installed in step 3. A plan change retires the old plan's claim with
# ci worker reconcile, and the new plan claims the venue. The DuckTyper worker,
# blocked on a claim that needs reconciling, is stopped and reconciled first
# (step 4a); if that is refused, nothing is switched.
# v5 (ZEO-RT-SOW-27, after v4's exit 2 of 2026-09-24T02:55:54Z): every file an
# earlier run of this package left is accounted for in preflight. This
# package's current bytes are left as they are; an earlier version of this
# package's own file (configs by known digest, binaries archived by digest
# under self-deploy-20260923/bin) is moved to
# ~/.local/share/zeo/repin-2-archive/<stamp>/, never deleted; anything
# untraceable refuses.
# Run by the operator, at matormini's screen, in Terminal in the logged-in
# desktop session: it signs with the org code-signing identity, and macOS asks
# for first privacy grants on screen.
#
# What it does, in order. Each step runs only if the steps before it passed.
#   1. Preflight, read-only. Package integrity, the log-proven build, the
#      signing identity, the four live jobs as re-pin 1 left them, and no
#      hold files. A trial signature of a scratch copy is made and removed.
#   2. Signs a copy of the log-proven build with "ZEO Runtime Code Signing".
#      Checks it against the pinned requirement and binds it to the signed
#      build log (R-31b: stripped copies differ only in __LINKEDIT vmsize).
#   3. Installs configuration. These are the operator's acts under R-31e
#      item 4; each file is additive, and nothing reads it until a job is
#      switched.
#        - the org-repo server's plan, its publisher policy (authorized on
#          #729 comment 5803300862) and its server policy, in a new root;
#        - controller policy v2 (org-runtime-production-20260920-v2,
#          self_deploy true);
#        - the supervisor and deploy configurations.
#   4. Places the signed binary in seven fixed slots
#      (~/.local/share/zeo/bin/slots/<label>/zeo-darwin-arm64), each by an
#      atomic rename of verified bytes.
#   4a. Stops the DuckTyper worker and reconciles its claim (R-34b). If that
#      is refused, it is put back as it was and the run stops.
#   5. Switches the four live jobs, one at a time. Each is gated on health,
#      the same health the deploy engine uses:
#        - a fresh heartbeat from the new process;
#        - a server completes a full cycle, with no hold;
#        - a worker is ENABLED, and its SSH tunnels are still up at 15 min.
#      Order: org worker, org controller (moves to policy v2), DuckTyper
#      worker, DuckTyper server.
#      A failed job is rolled back to its re-pin 1 plist and binary, and the
#      run stops. Jobs not yet reached are left as they are.
#   6. Starts three new jobs: the org-repo server (posts ci/zeo/org), the
#      supervisor, and deploy-watch. A failed new job is booted out and its
#      plist moved into the run directory. The four switched jobs keep
#      running.
#   6a. Keychain proof, before self-deploy is switched on. Right after the
#      org-repo server is healthy on this build, a second signed build (main
#      a53c7767, log-proven, request 4d311d93) is swapped into the same slot
#      and the job restarted. It must complete a clean cycle, which reads the
#      App key, with no dialog. Then this build is restored and checked
#      again. If the proof fails, deploy-watch is not started (self-deploy
#      stays off) and the failure is a finding.
#   7. With the org-repo server healthy, it boots out the stale labels
#      org.zeroemployee.zeo.ci.server.org.20260914 and
#      org.zeroemployee.zeo.ci.worker.canary.20260914 (agent 1). Their plists
#      are moved to ~/.local/share/zeo/launchagents-archive/, never deleted.
#   8. Records the commit as deployed, so deploy-watch does not rebuild it,
#      and records each slot's first privacy grant (zeo ci deploy
#      record-grants). Slots whose jobs are not yet settled are recorded
#      later by deploy-watch itself.
#
# SCREEN. macOS may ask "“zeo-darwin-arm64” would like to access files on a
# removable volume" once per slot. Slots that may ask: both workers, the
# DuckTyper server, the org-repo server, the supervisor and deploy-watch.
# The controller's files are all on the internal disk. The script prints
# SCREEN and rings the bell before each such job starts. Click Allow. The
# job's health window (20 min) includes the time the dialog waits.
#
# KEYCHAIN. No keychain dialog is expected. The App key is read by Apple's
# /usr/bin/security, never by zeo itself, and security already reads it for
# the controller every minute. If one appears anyway, it names "security":
# answer Always Allow (the operator's authorization of 2026-09-23). During
# the keychain proof (about 2 min, announced), answer nothing: a dialog
# there makes the proof fail on its own, and the script says when to answer.
#
# It takes about 45 minutes: each worker must hold its tunnels for 15.
#
# Tools: bash, launchctl, plutil, shasum, codesign, security (identity list
# only), lipo, otool, cmp, ps, and the zeo binary being installed. No Python.
#
# Usage:
#   repin-2-v5.sh --preflight-only   read-only checks and the trial signature
#   repin-2-v5.sh                    preflight, then the re-pin
#
# Log and state: /Volumes/ZeoWork/tmp/zeo-rt/repin-2/runs/<UTC stamp>/.
# The last lines are one "RESULT <label> PASS|ROLLED-BACK|ROLLBACK-FAILED|
# REMOVED|NOT-RUN" per job, then RESULT lines for the retirements and grants.
# Exit codes: 0 all PASS; 1 a job was rolled back or removed, or the keychain
# proof failed; 2 preflight or setup failed, and no job was changed; 3 a
# rollback did not restore health. The very last line is always "NEXT: ...".

set -u
umask 077

PKG=/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21
# From the qualification of #149's merge 25967602 (SOW-22).
COMMIT=259676026202e032be12652eff79badb9d1ff7f7
REQUEST=fd9440a9c467e18cb10fcf3ac01c28092c500a8d91b7ec049502020a31397472
UNSIGNED_SHA=aa15dd6e73395853679789e5cedc5771be77aaa44edd92304fc3eae147636985
LOG_SHA=68afcb99b6c20580dce7559ee1d3f91dcf628636dbc2f44559bfe2293597105c
# The second build for the keychain proof: main a53c7767 (SOW-21).
PROOF_COMMIT=a53c7767978003ccbee04b3e9a2ba36db62a4fad
PROOF_REQUEST=4d311d93f145dd5ce0e044a2297c43d4573c0fc9d4d1b6c7ebd7e0d8f0a440c1
PROOF_SHA=c3f689b286aee0cdcf16a10b01f6162dd8cf623179b6b6310bc5ad4eed36c820
PROOF_LOG_SHA=6e6f068f2af65b53f33e533c4b2c10c9fe47887c9c645bf0862ab2b8820b240d
PROOF_WINDOW=300

IDENTITY="ZEO Runtime Code Signing"
IDENTIFIER=org.zeroemployee.zeo
REQ='identifier "org.zeroemployee.zeo" and certificate root = H"093e02c58091461dddc1320ec7f163b9854590b9"'

LA=/Users/rodbot/Library/LaunchAgents
DOMAIN=gui/$(id -u)
SL=/Users/rodbot/.local/share/zeo/bin/slots
SD=/Users/rodbot/.local/share/zeo/self-deploy-20260923
SUP=/Users/rodbot/.local/share/zeo/supervisor-20260923
R6=/Users/rodbot/.local/share/zeo/org-repo-server-20260923/server-runtime
CR=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime
DR=/Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/server-runtime
OW=/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920
DW=/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1
BUILD_ROOT=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
LOGS=/Users/rodbot/Library/Logs/zeo
OLD_BIN=/Users/rodbot/.local/share/zeo/bin/zeo-standing-main-e0892043-20260923/zeo-darwin-arm64
OLD_BIN_SHA=e98daa881199cd113e1b79d6a6df5647c9c4e7a6cd7b31e2fce3d2eb864e698f

# Installed files are compared by sha256 with the canonical bytes that
# zeo writes (measured by sandbox installs), so a rerun skips what is
# already in place and refuses anything different.
CTL_V2_SHA=2d6ec33224067d1cc481dd9bacb9fc5d204ab95dca1b8b1b6b2b55af0aa3bb60
R6_PLAN_SHA=46964e16a4175b78ed61b3e63f4c0445936794faf7ebc4c9704f280bcd0ca0dc
R6_PUB_SHA=458f543d001da9c0e3018a9f18069ae011c3c3b372081169d29602f1e301dd88
R6_POLICY_SHA=63ee767bd1cddf7f6949ade9a7947851e87397db48a7b0ba23994f5053aea9c0
BUILD_PLAN_SHA=7df20fae7abcb6111f9a2411bb04f67ef0699163e49d69832b69b3a33ab9db65

STAMP=$(date -u +%Y%m%dT%H%M%SZ)
RUN=/Volumes/ZeoWork/tmp/zeo-rt/repin-2/runs/$STAMP
LOG=$RUN/repin-2.log
ARCHIVE=/Users/rodbot/.local/share/zeo/launchagents-archive/repin-2-$STAMP
# v5: files an earlier run of this package left behind. Each is this
# package's current bytes (left as is), an earlier version of this package's
# own file (moved under STATE_ARCHIVE, keeping its path, never deleted), or
# untraceable (preflight refuses).
STATE_ARCHIVE=/Users/rodbot/.local/share/zeo/repin-2-archive/$STAMP
# SOW-21's package copies, placed by the v2 run at 2026-09-23T23:32:35Z.
KNOWN_SUPERVISOR=57b4bada12670af6fcc8115f4fdbff3314bdbafc4c636d9ee054906cd96742d3
KNOWN_DEPLOY=926663526e0d3c60d0b9b6e2031b40d7e3734cbf8243c13252133bfa22bc488a
SERVER_WINDOW=1200   # a server's first full cycle, including a privacy dialog
WORKER_WINDOW=1200   # a worker's tunnels must be up at TUNNEL_AGE within this
TUNNEL_AGE=900       # 15 min (R-31b; the PR 143 lesson)
TUNNEL_MIN=840       # an ssh child counts once it has run 14 min
SUP_WINDOW=600
WATCH_WINDOW=600
OLD_WINDOW=180       # a restored re-pin 1 job proves healthy within this
PREFLIGHT_ONLY=0
[ "${1:-}" = "--preflight-only" ] && PREFLIGHT_ONLY=1
[ $# -gt 0 ] && [ "$PREFLIGHT_ONLY" = 0 ] && { echo "usage: $0 [--preflight-only]"; exit 2; }

SWITCHED="org-worker org-controller ducktyper-worker ducktyper-server"
ADDED="org-repo-server supervisor deploy-watch"

# job <name>: the job's facts. OLD_* are re-pin 1's (SOW-10), for rollback.
job() {
  HOLD=""; OLD_HOLD=""; OBS=""; OLD_PLIST_SHA=""; NEW=0; PROMPT=no
  PLAN_OLD=""; PLAN_NEW=""; WROOT=""; VENUE=""; NEW_POLICY=""; NEW_POLICY_SHA=""; OLD_POLICY_SHA=""; OBS_OLD=""; OBS_NEW=""; READMIT=0
  case "$1" in
    org-worker)
      LABEL=org.zeroemployee.zeo.ci.worker.org.20260920.v3; KIND=worker; PROMPT=yes
      OLD_PLIST_SHA=5f6e3562b3eef3ac31ce415ff64db40ab431529e1558e2ae65b8d5206564d90e
      # R-34b: the plan changes v3 -> v4, reserves right-sized to 16 GiB.
      PLAN_OLD=org-runtime-worker-20260920-v3; PLAN_NEW=org-runtime-worker-20260920-v4; WROOT=$OW
      VENUE=/Volumes/ZeoOrg20260920/runtime-ci/colima
      OLD_POLICY_SHA=5253385d12016b304f47985d45034228b6d6e264acee6a6b9d39b5a1856ba9b4
      NEW_POLICY_SHA=3d4295ef0cd0ecf6cac534421a793d3d00d72a1af90fa5784cf7bdba2821361f
      STDOUT=$LOGS/ci-worker-org-20260920-v3/worker.stdout ;;
    ducktyper-worker)
      LABEL=org.zeroemployee.zeo.ci.worker.ducktyper.20260919; KIND=worker; PROMPT=yes
      OLD_PLIST_SHA=876ac4755207780437863af067575425ff861c3979ca64ae485b358cc5ddf72d
      STDOUT=$LOGS/ducktyper-ci-migration-20260919/worker-launchd.stdout
      # R-34b: the plan changes v2 -> v3, reserves right-sized to 18 GiB. It is
      # re-admitted: blocked is accepted, and it is reconciled first (step 4a).
      PLAN_OLD=ducktyper-worker-20260919-v2; PLAN_NEW=ducktyper-worker-20260919-v3; WROOT=$DW; READMIT=1
      VENUE=/Volumes/ZeoCI20260914/runtime-ci/colima
      OLD_POLICY_SHA=928e22eca25d8e8cd159192be72dcf7212040dec66ae6863a62a3c66ba0ad449
      NEW_POLICY_SHA=0ea0a97f5ff62ae44d94cb2e2e4a0c83e3f028197f94d60acb4593ea1cdc6cb9 ;;
    org-controller)
      LABEL=org.zeroemployee.zeo.ci.controller.org.20260920; KIND=server
      OLD_PLIST_SHA=b916e37b0100dcc51d3dcc75a3e785470c7227159297057e74d2947b5b700c46
      HB=$CR/server-ci/heartbeat/org-runtime-production-20260920-v2.json
      HOLD=$CR/server-ci/held/org-runtime-production-20260920-v2.json
      OLD_HOLD=$CR/server-ci/held/org-runtime-production-20260920-v1.json
      STDOUT=$LOGS/ci-controller-org-20260920/controller.stdout ;;
    ducktyper-server)
      LABEL=org.zeroemployee.zeo.ci.server.ducktyper.20260919; KIND=server; PROMPT=yes
      OLD_PLIST_SHA=635b839037da8de2b97dfb286662693135a6d1f3af49031c7f38e4c95792e749
      HB=$DR/server-ci/heartbeat/ducktyper-production-20260919-v2.json
      HOLD=$DR/server-ci/held/ducktyper-production-20260919-v2.json
      OLD_HOLD=$HOLD
      STDOUT=$LOGS/ducktyper-ci-migration-20260919/server-launchd.stdout ;;
    org-repo-server)
      LABEL=org.zeroemployee.zeo.ci.server.orgrepo.20260923; KIND=server; NEW=1; PROMPT=maybe
      HB=$R6/server-ci/heartbeat/org-repo-production-20260923-v1.json
      HOLD=$R6/server-ci/held/org-repo-production-20260923-v1.json
      STDOUT=$LOGS/ci-server-orgrepo-20260923/server.stdout ;;
    supervisor)
      LABEL=org.zeroemployee.zeo.ci.supervise.20260923; KIND=supervisor; NEW=1; PROMPT=yes
      HB=$SUP/state/heartbeat.json
      STDOUT=$LOGS/ci-supervise-20260923/supervise.stdout ;;
    deploy-watch)
      LABEL=org.zeroemployee.zeo.ci.deploy.watch.20260923; KIND=watch; NEW=1; PROMPT=yes
      HB=""
      STDOUT=$LOGS/ci-deploy-watch-20260923/watch.stdout ;;
    *) return 1 ;;
  esac
  # A worker whose plan changes: observations and heartbeat move to the new
  # plan's directory; its old plan's directory holds the STOPPED record.
  if [ -n "$PLAN_NEW" ]; then
    OBS_OLD=$WROOT/local-ci/workers/$PLAN_OLD/observations; OBS_NEW=$WROOT/local-ci/workers/$PLAN_NEW/observations
    OBS=$OBS_OLD; HB=$WROOT/local-ci/workers/$PLAN_NEW/heartbeat.json
    NEW_POLICY=$PKG/workers/$PLAN_NEW.json
  fi
  DEST=$LA/$LABEL.plist
  NEW_PLIST=$PKG/plists/$LABEL.plist
  NEW_PLIST_SHA=$(grep -F "  plists/$LABEL.plist" "$PKG/SHA256SUMS" 2>/dev/null | cut -d' ' -f1)
  BACKUP=$RUN/before/$LABEL.plist
  SLOT=$SL/$LABEL/zeo-darwin-arm64
}

say() { echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) $*"; }
sha() { shasum -a 256 "$1" 2>/dev/null | cut -d' ' -f1; }
svc() {
  local line
  line=$(launchctl print "$DOMAIN/$1" 2>/dev/null | grep -E "^	$2 = " | head -1)
  echo "${line#*= }"
}
loaded() { launchctl print "$DOMAIN/$1" >/dev/null 2>&1; }
now_ns() { echo "$(date +%s)000000000"; }
lines_of() { if [ -f "$1" ]; then grep -c '' "$1"; else echo 0; fi; }
newest_obs() { ls -1 "$OBS" 2>/dev/null | grep -E '^[0-9]+-[A-Z]+\.json$' | tail -1; }
obs_since() {
  local n; n=$(newest_obs)
  [ -n "$n" ] || return 1
  [ "${n%%-*}" -gt "$1" ] || return 1
  case "$n" in *-"$2".json) return 0 ;; esac
  return 1
}
# obs_reason: the newest observation's reason field, if any.
obs_reason() { local n; n=$(newest_obs); [ -n "$n" ] && plutil -extract reason raw -o - "$OBS/$n" 2>/dev/null || echo none; }
# storage_ok: the worker's own capacity rule (internal/localci/external_storage.go:
# free - ceil(total/5) >= reserve), on its venue volume and on the parent
# volume that holds the venue's image, read from its installed policy.
storage_ok() {
  local pol=${1:-$(dirname "$OBS")/policy.json} ok=0 m r line total free floor head
  for pair in "mount_point reserved_bytes" "parent_mount_point parent_reserved_bytes"; do
    set -- $pair
    m=$(plutil -extract "storage.$1" raw -o - "$pol" 2>/dev/null); r=$(plutil -extract "storage.$2" raw -o - "$pol" 2>/dev/null)
    [ -n "$m" ] && [ -n "$r" ] || { say "  storage policy $pol has no $1/$2"; ok=1; continue; }
    line=$(df -k "$m" 2>/dev/null | awk 'NR==2{print $2, $4}')
    [ -n "$line" ] || { say "  cannot measure $m"; ok=1; continue; }
    total=$(( ${line% *} * 1024 )); free=$(( ${line#* } * 1024 )); floor=$(( (total + 4) / 5 )); head=$(( free - floor - r ))
    if [ "$head" -lt 0 ]; then
      say "  storage $m: $(( free >> 30 )) GiB free, needs $(( (floor + r) >> 30 )) GiB (floor $(( floor >> 30 )) + reserve $(( r >> 30 ))): REFUSED, $(( -head >> 30 )) GiB short"; ok=1
    else
      say "  storage $m: $(( free >> 30 )) GiB free, headroom $(( head >> 30 )) GiB over floor and reserve"
    fi
  done
  return $ok
}
bootout_wait() {
  launchctl bootout "$DOMAIN/$1" 2>&1 | grep -v -E 'No such process|Could not find service' || true
  local i=0
  while loaded "$1"; do
    i=$((i + 1)); [ $i -gt 60 ] && return 1; sleep 1
  done
  return 0
}
screen() {
  printf '\a'
  say "SCREEN: $LABEL starts now. If macOS asks whether “zeo-darwin-arm64” may access files on a removable volume, click Allow."
}

# Heartbeat fields, read with plutil (it reads JSON).
hb_get() { plutil -extract "$2" raw -o - "$1" 2>/dev/null; }
hb_epoch() {
  local at; at=$(hb_get "$1" at) || return 1
  at=${at%%.*}; at=${at%Z}
  TZ=UTC date -j -f %Y-%m-%dT%H:%M:%S "$at" +%s 2>/dev/null
}
# hb_fresh <since epoch> <pid>: the heartbeat was written by pid at or after since.
hb_fresh() {
  [ -f "$HB" ] || return 1
  local e; e=$(hb_epoch "$HB") || return 1
  [ "$e" -ge "$1" ] && [ "$(hb_get "$HB" pid)" = "$2" ]
}
# tunnels <pid>: ssh children of pid that have run at least TUNNEL_MIN seconds.
etime_s() {
  local t=$1 d=0 h=0 m=0 s=0
  case "$t" in *-*) d=${t%%-*}; t=${t#*-} ;; esac
  IFS=: read -r a b c <<<"$t"
  if [ -n "${c:-}" ]; then h=$a; m=$b; s=$c; else m=$a; s=$b; fi
  echo $(( 10#$d * 86400 + 10#$h * 3600 + 10#$m * 60 + 10#$s ))
}
tunnels() {
  local n=0 ppid et comm
  while read -r ppid et comm; do
    [ "$ppid" = "$1" ] || continue
    case "$comm" in *ssh) ;; *) continue ;; esac
    [ "$(etime_s "$et")" -ge "$TUNNEL_MIN" ] && n=$((n + 1))
  done < <(ps -A -o ppid=,etime=,comm= 2>/dev/null)
  echo $n
}

# ---------------------------------------------------------------- preflight
PKG_BIN=$PKG/unsigned/zeo-darwin-arm64
PROOF_BIN=$PKG/proof/zeo-darwin-arm64
preflight() {
  local fail=0 j logged
  say "PREFLIGHT package $PKG"
  for v in COMMIT REQUEST UNSIGNED_SHA LOG_SHA; do
    [ "${!v}" != PENDING ] || { say "  $v is not filled in: this package is not built yet"; fail=1; }
  done
  if ! (cd "$PKG" && shasum -a 256 -c SHA256SUMS >"$RUN/before/package-shasum.txt" 2>&1); then
    say "  package integrity: FAILED (see before/package-shasum.txt)"; fail=1
  else
    say "  package integrity: $(grep -c ': OK$' "$RUN/before/package-shasum.txt") OK"
  fi
  # The log-proven build: its bytes, its architecture, and the signed log.
  [ "$(sha "$PKG_BIN")" = "$UNSIGNED_SHA" ] || { say "  unsigned build sha256 differs from $UNSIGNED_SHA"; fail=1; }
  [ "$(lipo -archs "$PKG_BIN" 2>/dev/null)" = arm64 ] && lipo -info "$PKG_BIN" 2>/dev/null | grep -q Non-fat \
    || { say "  unsigned build is not a thin arm64 Mach-O"; fail=1; }
  local out=$BUILD_ROOT/local-ci/requests/$REQUEST/output.log
  [ "$(sha "$out")" = "$LOG_SHA" ] || { say "  signed build log $out: sha256 differs from $LOG_SHA"; fail=1; }
  logged=$(grep -E '[0-9a-f]{64}  bin/zeo-darwin-arm64$' "$out" 2>/dev/null | grep -oE '[0-9a-f]{64}' | tail -1)
  [ "$logged" = "$UNSIGNED_SHA" ] || { say "  build log records '$logged' for bin/zeo-darwin-arm64, not $UNSIGNED_SHA"; fail=1; }
  grep -q "vcs.revision=$COMMIT" "$out" 2>/dev/null || { say "  build log does not record vcs.revision=$COMMIT"; fail=1; }
  # The keychain proof's second build, bound to its own signed log.
  local pout=$BUILD_ROOT/local-ci/requests/$PROOF_REQUEST/output.log
  [ "$(sha "$PROOF_BIN")" = "$PROOF_SHA" ] || { say "  proof build sha256 differs from $PROOF_SHA"; fail=1; }
  [ "$(sha "$pout")" = "$PROOF_LOG_SHA" ] || { say "  proof build log $pout: sha256 differs from $PROOF_LOG_SHA"; fail=1; }
  grep -E '[0-9a-f]{64}  bin/zeo-darwin-arm64$' "$pout" 2>/dev/null | grep -qF "$PROOF_SHA" || { say "  proof build log does not record $PROOF_SHA"; fail=1; }
  grep -q "vcs.revision=$PROOF_COMMIT" "$pout" 2>/dev/null || { say "  proof build log does not record vcs.revision=$PROOF_COMMIT"; fail=1; }
  # Signing: the desktop session and the identity (its name only).
  if [ "$(launchctl managername 2>/dev/null)" != Aqua ]; then
    say "  not the logged-in desktop session (launchctl managername: $(launchctl managername 2>/dev/null)): signing needs it"
    [ "$PREFLIGHT_ONLY" = 1 ] || fail=1
  fi
  security find-identity -v -p codesigning 2>/dev/null | grep -qF "\"$IDENTITY\"" \
    || { say "  signing identity \"$IDENTITY\" not found in the keychain search list"; fail=1; }
  # Installed plans and policies: absent, or already exactly these bytes.
  [ "$(sha "$BUILD_ROOT/local-ci/plans/ci-deploy-build-20260923-v1.json")" = "$BUILD_PLAN_SHA" ] \
    || { say "  deploy build plan not installed in $BUILD_ROOT with sha256 $BUILD_PLAN_SHA"; fail=1; }
  same_or_absent "$CR/server-ci/policies/org-runtime-production-20260920-v2.json" "$CTL_V2_SHA" || fail=1
  same_or_absent "$R6/local-ci/plans/org-server-production-20260923-v1.json" "$R6_PLAN_SHA" || fail=1
  same_or_absent "$R6/delivery-authority/policies/org-server-publisher-20260923-v1.json" "$R6_PUB_SHA" || fail=1
  same_or_absent "$R6/server-ci/policies/org-repo-production-20260923-v1.json" "$R6_POLICY_SHA" || fail=1
  [ "$(sha "$OLD_BIN")" = "$OLD_BIN_SHA" ] || { say "  re-pin 1 binary $OLD_BIN sha256 differs (rollback needs it)"; fail=1; }
  for j in $SWITCHED; do
    job "$j"
    say "PREFLIGHT $j ($LABEL)"
    launchctl print "$DOMAIN/$LABEL" >"$RUN/before/$LABEL.print" 2>&1
    check_new_plist || fail=1
    loaded "$LABEL" || { say "  not loaded"; fail=1; }
    [ "$(svc "$LABEL" path)" = "$DEST" ] || { say "  loaded from '$(svc "$LABEL" path)', expected $DEST"; fail=1; }
    [ "$(svc "$LABEL" program)" = "$OLD_BIN" ] || { say "  runs '$(svc "$LABEL" program)', expected re-pin 1's $OLD_BIN"; fail=1; }
    [ "$(sha "$DEST")" = "$OLD_PLIST_SHA" ] || { say "  current plist sha256 differs from re-pin 1's"; fail=1; }
    if [ -n "$OLD_HOLD" ] && [ -e "$OLD_HOLD" ]; then say "  hold file present: $OLD_HOLD (clearing it is not this script's)"; fail=1; fi
    if [ -n "$HOLD" ] && [ -e "$HOLD" ]; then say "  hold file present: $HOLD"; fail=1; fi
    if [ "$KIND" = worker ]; then
      case "$(newest_obs)" in
        "") say "  no worker observations in $OBS"; fail=1 ;;
        *-ENABLED.json) say "  newest observation: $(newest_obs)" ;;
        *) if [ "$READMIT" = 1 ]; then
             say "  newest observation is $(newest_obs) ($(obs_reason)); accepted: it is re-admitted under $PLAN_NEW after a reconcile (step 4a)"
           else
             say "  newest observation is $(newest_obs) ($(obs_reason)), not ENABLED: a worker must be serving before it is switched"; fail=1
           fi ;;
      esac
      # The owner of its venue is its current plan, and the new plan's policy
      # is either absent or exactly the package's.
      [ "$(plutil -extract policy_digest raw -o - "$VENUE/.zeo-worker-admission-owner.json" 2>/dev/null)" = "$OLD_POLICY_SHA" ] \
        && say "  venue owner: $PLAN_OLD" || { say "  venue owner is not $PLAN_OLD ($(plutil -extract policy_digest raw -o - "$VENUE/.zeo-worker-admission-owner.json" 2>/dev/null))"; fail=1; }
      same_or_absent "$WROOT/local-ci/workers/$PLAN_NEW/policy.json" "$NEW_POLICY_SHA" || fail=1
      [ "$(sha "$NEW_POLICY")" = "$NEW_POLICY_SHA" ] || { say "  package policy $NEW_POLICY differs from $NEW_POLICY_SHA"; fail=1; }
      say "  storage under $PLAN_NEW (R-34b reserves):"
      storage_ok "$NEW_POLICY" || fail=1
    fi
    cp -p "$DEST" "$BACKUP" && [ "$(sha "$BACKUP")" = "$OLD_PLIST_SHA" ] || { say "  could not keep a copy of the current plist"; fail=1; }
    say "  state=$(svc "$LABEL" state) pid=$(svc "$LABEL" pid)"
  done
  for j in $ADDED; do
    job "$j"
    say "PREFLIGHT $j ($LABEL, new)"
    check_new_plist || fail=1
    loaded "$LABEL" && { say "  already loaded"; fail=1; }
    [ -e "$DEST" ] && { say "  $DEST already exists"; fail=1; }
  done
  say "PREFLIGHT stale labels (retired in step 7)"
  stale_state org.zeroemployee.zeo.ci.server.org.20260914 6504668debf438133ccae38e527ca47b285c5225cfdee83b355a2161b73dd602 || fail=1
  stale_state org.zeroemployee.zeo.ci.worker.canary.20260914 15f0fb4e83958340a9a100878e9fa67c02b9069b93929671608c761a3af9652c || fail=1
  prior_state || fail=1
  local free; free=$(df -k /Users/rodbot | awk 'NR==2{print $4}')
  [ "${free:-0}" -gt 2097152 ] || { say "  less than 2 GiB free on the internal disk"; fail=1; }
  if [ "$fail" = 0 ] && [ "$(launchctl managername 2>/dev/null)" = Aqua ]; then
    trial_sign || fail=1
  fi
  return $fail
}
same_or_absent() {
  [ ! -e "$1" ] && return 0
  [ "$(sha "$1")" = "$2" ] && { say "  already installed: $1"; return 0; }
  say "  $1 exists with another sha256 (expected $2)"; return 1
}
check_new_plist() {
  local ok=0
  [ -n "$NEW_PLIST_SHA" ] && [ "$(sha "$NEW_PLIST")" = "$NEW_PLIST_SHA" ] || { say "  package plist sha256 missing or different"; ok=1; }
  plutil -lint "$NEW_PLIST" >/dev/null 2>&1 || { say "  package plist fails plutil -lint"; ok=1; }
  [ "$(plutil -extract ProgramArguments.0 raw -o - "$NEW_PLIST" 2>/dev/null)" = "$SLOT" ] || { say "  package plist does not run $SLOT"; ok=1; }
  [ "$(plutil -extract KeepAlive raw -o - "$NEW_PLIST" 2>/dev/null)" = true ] || { say "  package plist KeepAlive is not true"; ok=1; }
  [ "$(plutil -extract Label raw -o - "$NEW_PLIST" 2>/dev/null)" = "$LABEL" ] || { say "  package plist label differs"; ok=1; }
  return $ok
}
stale_state() {
  local l=$1 want=$2 p=$LA/$1.plist
  if [ -e "$p" ]; then
    [ "$(sha "$p")" = "$want" ] || { say "  $l: plist sha256 differs from $want"; return 1; }
    say "  $l: plist present, loaded=$(loaded "$l" && echo yes || echo no) state=$(svc "$l" state)"
  else
    loaded "$l" && { say "  $l: loaded but its plist is gone"; return 1; }
    say "  $l: already retired"
  fi
  return 0
}
trial_sign() {
  local t=$RUN/trial
  mkdir -p "$t" && cp "$PKG_BIN" "$t/zeo-darwin-arm64" || return 1
  say "PREFLIGHT trial signature (scratch copy; no dialog expected)"
  if ! codesign --force --sign "$IDENTITY" --identifier "$IDENTIFIER" --timestamp=none "$t/zeo-darwin-arm64" >"$t/codesign.txt" 2>&1; then
    say "  trial signature failed: $(head -1 "$t/codesign.txt")"; rm -f "$t/zeo-darwin-arm64"; return 1
  fi
  codesign -v -R="$REQ" "$t/zeo-darwin-arm64" >>"$t/codesign.txt" 2>&1 || { say "  trial signature does not satisfy the pinned requirement"; rm -f "$t/zeo-darwin-arm64"; return 1; }
  "$PKG/bind-check.sh" "$PKG_BIN" "$t/zeo-darwin-arm64" | sed 's/^/  /' ; local rc=${PIPESTATUS[0]}
  rm -f "$t/zeo-darwin-arm64"
  return "$rc"
}

# --------------------------------------------------------------------- sign
# Mirrors the deploy builder's layout, so deploy-watch sees one history.
sign() {
  local dir=$SD/state/builds/$COMMIT
  UNSIGNED=$dir/unsigned/zeo-darwin-arm64
  SIGNED=$dir/signed/zeo-darwin-arm64
  say "SIGN $COMMIT"
  mkdir -p "$dir/unsigned" "$dir/signed" || return 1
  if [ ! -e "$UNSIGNED" ]; then
    cp "$PKG_BIN" "$UNSIGNED.tmp" && chmod 0700 "$UNSIGNED.tmp" && mv "$UNSIGNED.tmp" "$UNSIGNED" || return 1
  fi
  [ "$(sha "$UNSIGNED")" = "$UNSIGNED_SHA" ] || { say "  staged unsigned build differs"; return 1; }
  [ -e "$dir/unsigned.json" ] || { unsigned_record >"$dir/unsigned.json" || return 1; }
  # An earlier run's signed build and its record are archived, never deleted.
  if [ -e "$SIGNED" ]; then
    traceable_bin "$SIGNED" && supersede "$SIGNED" || { say "  $SIGNED is not traceable to this package"; return 1; }
    [ -e "$dir/signing.json" ] && { supersede "$dir/signing.json" || return 1; }
  fi
  mkdir -p "$dir/signed" || return 1
  cp "$UNSIGNED" "$SIGNED" && chmod 0700 "$SIGNED" || return 1
  codesign --force --sign "$IDENTITY" --identifier "$IDENTIFIER" --timestamp=none "$SIGNED" >"$RUN/codesign.txt" 2>&1 \
    || { say "  signing failed: $(head -1 "$RUN/codesign.txt")"; return 1; }
  codesign -v -R="$REQ" "$SIGNED" >>"$RUN/codesign.txt" 2>&1 || { say "  signed binary does not satisfy the pinned requirement"; return 1; }
  "$PKG/bind-check.sh" "$UNSIGNED" "$SIGNED" | sed 's/^/  /'
  [ "${PIPESTATUS[0]}" = 0 ] || { say "  signed binary is not bound to the build log"; return 1; }
  SIGNED_SHA=$(sha "$SIGNED")
  printf '{"commit":"%s","request":"%s","unsigned_sha256":"%s","signed_sha256":"%s","identity":"%s","requirement":"%s","stripped_equal":"true"}' \
    "$COMMIT" "$REQUEST" "$UNSIGNED_SHA" "$SIGNED_SHA" "$IDENTITY" "$(printf '%s' "$REQ" | sed 's/"/\\"/g')" >"$dir/signing.json"
  local arch=$SD/bin/zeo-${COMMIT:0:12}-${SIGNED_SHA:0:12}
  mkdir -p "$arch" && cp "$SIGNED" "$arch/zeo-darwin-arm64.tmp" && mv "$arch/zeo-darwin-arm64.tmp" "$arch/zeo-darwin-arm64" || return 1
  say "  signed sha256 $SIGNED_SHA (log-proven $UNSIGNED_SHA); archived $arch"
  codesign -dvvv "$SIGNED" 2>&1 | grep -E '^(Identifier|Authority|CDHash)=' | sed 's/^/  /'
  # The keychain proof's second build, signed and bound the same way. It
  # stays in the run directory and is never recorded as deployed.
  PROOF_SIGNED=$RUN/proof/signed/zeo-darwin-arm64
  say "SIGN keychain-proof build $PROOF_COMMIT"
  mkdir -p "$(dirname "$PROOF_SIGNED")" && cp "$PROOF_BIN" "$PROOF_SIGNED" && chmod 0700 "$PROOF_SIGNED" || return 1
  codesign --force --sign "$IDENTITY" --identifier "$IDENTIFIER" --timestamp=none "$PROOF_SIGNED" >>"$RUN/codesign.txt" 2>&1 \
    || { say "  signing the proof build failed"; return 1; }
  codesign -v -R="$REQ" "$PROOF_SIGNED" >>"$RUN/codesign.txt" 2>&1 || { say "  signed proof build does not satisfy the pinned requirement"; return 1; }
  "$PKG/bind-check.sh" "$PROOF_BIN" "$PROOF_SIGNED" | sed 's/^/  /'
  [ "${PIPESTATUS[0]}" = 0 ] || { say "  signed proof build is not bound to its build log"; return 1; }
  PROOF_SIGNED_SHA=$(sha "$PROOF_SIGNED")
  say "  proof build signed sha256 $PROOF_SIGNED_SHA (log-proven $PROOF_SHA)"
  codesign -dvvv "$PROOF_SIGNED" 2>&1 | grep -E '^CDHash=' | sed 's/^/  /'
  return 0
}

# ------------------------------------------------------------------- setup
install_one() { # <description> <target> <sha> <zeo args...>
  local what=$1 target=$2 want=$3; shift 3
  if [ -e "$target" ]; then
    [ "$(sha "$target")" = "$want" ] && { say "  $what: already installed"; return 0; }
    say "  $what: $target exists with another sha256"; return 1
  fi
  "$SIGNED" "$@" >>"$RUN/installs.txt" 2>&1 || { say "  $what: install failed: $(tail -1 "$RUN/installs.txt")"; return 1; }
  [ "$(sha "$target")" = "$want" ] || { say "  $what: installed bytes differ from the sandbox-measured $want"; return 1; }
  say "  $what: installed"
}
# supersede <file>: move it under STATE_ARCHIVE, keeping its full path.
supersede() {
  local to="$STATE_ARCHIVE$1"
  mkdir -p "$(dirname "$to")" && mv "$1" "$to" && say "  archived earlier $1 -> $to"
}
# traceable_bin <file>: its bytes are a signed build of this commit that an
# earlier run archived under $SD/bin by digest.
traceable_bin() {
  local s; s=$(sha "$1")
  [ -n "$s" ] && [ "$(sha "$SD/bin/zeo-${COMMIT:0:12}-${s:0:12}/zeo-darwin-arm64")" = "$s" ]
}
# prior_file <file> <current sha> <known earlier shas...>: its disposition,
# one of absent, identical, earlier, untraceable.
prior_file() {
  local f=$1 cur=$2 s k; shift 2
  [ -e "$f" ] || { echo absent; return; }
  s=$(sha "$f")
  [ "$s" = "$cur" ] && { echo identical; return; }
  for k in "$@"; do [ "$s" = "$k" ] && { echo earlier; return; }; done
  echo untraceable
}
unsigned_record() { printf '{"commit":"%s","request":"%s","sha256":"%s"}' "$COMMIT" "$REQUEST" "$UNSIGNED_SHA"; }
# prior_state: preflight's account of every file an earlier run left.
prior_state() {
  local fail=0 d f j dir=$SD/state/builds/$COMMIT
  say "PREFLIGHT files from earlier runs of this package"
  d=$(prior_file "$SUP/supervisor.json" "$(sha "$PKG/config/supervisor.json")" "$KNOWN_SUPERVISOR"); say "  $SUP/supervisor.json: $d"; [ "$d" = untraceable ] && fail=1
  d=$(prior_file "$SD/deploy.json" "$(sha "$PKG/config/deploy.json")" "$KNOWN_DEPLOY"); say "  $SD/deploy.json: $d"; [ "$d" = untraceable ] && fail=1
  f=$dir/unsigned/zeo-darwin-arm64
  if [ -e "$f" ]; then [ "$(sha "$f")" = "$UNSIGNED_SHA" ] && say "  $f: identical" || { say "  $f: untraceable"; fail=1; }; fi
  f=$dir/unsigned.json
  if [ -e "$f" ]; then [ "$(cat "$f")" = "$(unsigned_record)" ] && say "  $f: identical" || { say "  $f: untraceable"; fail=1; }; fi
  f=$dir/signed/zeo-darwin-arm64
  if [ -e "$f" ]; then
    if traceable_bin "$f"; then say "  $f: earlier ($(sha "$f" | cut -c1-12), archived by digest)"; else say "  $f: untraceable"; fail=1; fi
    if [ -e "$dir/signing.json" ]; then
      grep -qF "\"signed_sha256\":\"$(sha "$f")\"" "$dir/signing.json" && say "  $dir/signing.json: earlier (records that build)" || { say "  $dir/signing.json: untraceable"; fail=1; }
    fi
  elif [ -e "$dir/signing.json" ]; then say "  $dir/signing.json: untraceable (no signed build beside it)"; fail=1
  fi
  for j in $SWITCHED $ADDED; do
    job "$j"
    [ -e "$SLOT" ] || continue
    if traceable_bin "$SLOT"; then say "  $SLOT: earlier ($(sha "$SLOT" | cut -c1-12))"; else say "  $SLOT: untraceable"; fail=1; fi
  done
  return $fail
}
place_file() { # <src> <dest> [known earlier shas...]
  local src=$1 dest=$2; shift 2
  case "$(prior_file "$dest" "$(sha "$src")" "$@")" in
    identical) return 0 ;;
    earlier) supersede "$dest" || return 1 ;;
    untraceable) say "  $dest exists with other content, not traceable to this package"; return 1 ;;
  esac
  cp "$src" "$dest.tmp" && mv "$dest.tmp" "$dest"
}
setup() {
  local j
  say "SETUP configuration (operator acts, R-31e item 4)"
  mkdir -p -m 0700 "$R6" "$SUP/state" "$SD/state" "$LOGS/ci-server-orgrepo-20260923" "$LOGS/ci-supervise-20260923" "$LOGS/ci-deploy-watch-20260923" || return 1
  chmod 0700 "$R6" || return 1
  install_one "org-repo server plan" "$R6/local-ci/plans/org-server-production-20260923-v1.json" "$R6_PLAN_SHA" \
    ci local install --runtime-root "$R6" --file "$PKG/org-server/template-plan.json" || return 1
  install_one "org-repo publisher policy" "$R6/delivery-authority/policies/org-server-publisher-20260923-v1.json" "$R6_PUB_SHA" \
    delivery policy install --runtime-root "$R6" --file "$PKG/org-server/publisher-policy.json" || return 1
  install_one "org-repo server policy" "$R6/server-ci/policies/org-repo-production-20260923-v1.json" "$R6_POLICY_SHA" \
    ci server install --runtime-root "$R6" --file "$PKG/org-server/server-policy.json" || return 1
  install_one "controller policy v2 (self_deploy)" "$CR/server-ci/policies/org-runtime-production-20260920-v2.json" "$CTL_V2_SHA" \
    ci server install --runtime-root "$CR" --file "$PKG/config/controller-policy-v2.json" || return 1
  for j in org-worker ducktyper-worker; do
    job "$j"
    install_one "$PLAN_NEW (R-34b reserves)" "$WROOT/local-ci/workers/$PLAN_NEW/policy.json" "$NEW_POLICY_SHA" \
      ci worker install --runtime-root "$WROOT" --file "$NEW_POLICY" || return 1
  done
  place_file "$PKG/config/supervisor.json" "$SUP/supervisor.json" "$KNOWN_SUPERVISOR" || return 1
  place_file "$PKG/config/deploy.json" "$SD/deploy.json" "$KNOWN_DEPLOY" || return 1
  say "  supervisor and deploy configurations in place"
  say "SETUP slots"
  for j in $SWITCHED $ADDED; do
    job "$j"
    mkdir -p -m 0700 "$(dirname "$SLOT")" || return 1
    if [ -e "$SLOT" ] && [ "$(sha "$SLOT")" != "$SIGNED_SHA" ]; then
      traceable_bin "$SLOT" && supersede "$SLOT" || { say "  $SLOT: not traceable to this package"; return 1; }
    fi
    cp "$SIGNED" "$SLOT.repin-tmp" && chmod 0700 "$SLOT.repin-tmp" || return 1
    [ "$(sha "$SLOT.repin-tmp")" = "$SIGNED_SHA" ] && codesign -v -R="$REQ" "$SLOT.repin-tmp" >/dev/null 2>&1 \
      || { say "  $SLOT: copy does not verify"; rm -f "$SLOT.repin-tmp"; return 1; }
    mv -f "$SLOT.repin-tmp" "$SLOT" || return 1
    say "  $SLOT"
  done
}

# ------------------------------------------------------------------ health
# health_new: the engine's health (R-31b, R-31a.5) for the new program.
health_new() {
  local since_ns=$1 skip=$2 since=$3 window deadline pid line last_note=0
  case "$KIND" in
    server) window=$SERVER_WINDOW ;; worker) window=$WORKER_WINDOW ;;
    supervisor) window=$SUP_WINDOW ;; watch) window=$WATCH_WINDOW ;;
  esac
  deadline=$(( since + window ))
  REASON="not healthy within ${window}s"
  while [ "$(date +%s)" -lt "$deadline" ]; do
    if [ -n "$HOLD" ] && [ -e "$HOLD" ]; then REASON="hold file written: $HOLD"; return 1; fi
    if [ "$(svc "$LABEL" state)" = running ] && [ "$(svc "$LABEL" program)" = "$SLOT" ]; then
      pid=$(svc "$LABEL" pid)
      case "$KIND" in
        server)
          if hb_fresh "$since" "$pid"; then
            [ "$(hb_get "$HB" state)" = held ] && { REASON="heartbeat says held"; return 1; }
            line=$(tail -n +"$((skip + 1))" "$STDOUT" 2>/dev/null | grep -F ' phase=cycle ' | tail -1)
            if [ "$(hb_get "$HB" cycle)" -ge 1 ] 2>/dev/null && [ -n "$line" ]; then
              say "  heartbeat: $(cat "$HB")"
              say "  cycle: $line"
              return 0
            fi
          fi ;;
        supervisor)
          if hb_fresh "$since" "$pid" && [ "$(hb_get "$HB" cycle)" -ge 1 ] 2>/dev/null; then
            say "  heartbeat: $(cat "$HB")"
            line=$(tail -n +"$((skip + 1))" "$STDOUT" 2>/dev/null | grep -F 'phase=supervise.pass' | tail -1)
            [ -n "$line" ] && say "  pass: $line"
            return 0
          fi ;;
        watch)
          line=$(tail -n +"$((skip + 1))" "$STDOUT" 2>/dev/null | grep -F ' phase=deploy.watch ' | tail -1)
          if [ -n "$line" ]; then
            case "$line" in *" error="*) REASON="deploy-watch pass failed: $line"; return 1 ;; esac
            sleep 30
            [ "$(svc "$LABEL" pid)" = "$pid" ] || { REASON="deploy-watch restarted after its first pass"; return 1; }
            say "  pass: $line"
            return 0
          fi ;;
        worker)
          if obs_since "$since_ns" BLOCKED; then REASON="worker BLOCKED: $OBS/$(newest_obs)"; return 1; fi
          if hb_fresh "$since" "$pid"; then
            [ "$(hb_get "$HB" state)" = blocked ] && { REASON="heartbeat says blocked"; return 1; }
            if obs_since "$since_ns" ENABLED && [ $(( $(date +%s) - since )) -ge "$TUNNEL_AGE" ]; then
              local n; n=$(tunnels "$pid")
              if [ "$n" -ge 2 ]; then
                say "  observation: $(newest_obs); tunnels up 15 min: $n"
                say "  heartbeat: $(cat "$HB")"
                return 0
              fi
              REASON="tunnels down at 15 min ($n of 2)"
            fi
            if [ $(( $(date +%s) - last_note )) -ge 300 ]; then
              last_note=$(date +%s)
              say "  waiting for the tunnels to reach 15 min ($(( $(date +%s) - since ))s so far; $(newest_obs))"
            fi
          fi ;;
      esac
    fi
    sleep 10
  done
  [ "$REASON" = "not healthy within ${window}s" ] && REASON="$REASON (state=$(svc "$LABEL" state) program=$(svc "$LABEL" program))"
  return 1
}
# health_old: a restored re-pin 1 job runs its program for 60s with no hold;
# a worker records ENABLED again.
health_old() {
  local since_ns=$1 deadline pid
  OLD_REASON="not running the previous program within ${OLD_WINDOW}s"
  deadline=$(( $(date +%s) + OLD_WINDOW ))
  while [ "$(date +%s)" -lt "$deadline" ]; do
    if [ "$(svc "$LABEL" state)" = running ] && [ "$(svc "$LABEL" program)" = "$OLD_BIN" ]; then
      pid=$(svc "$LABEL" pid)
      if [ "$KIND" = server ] || obs_since "$since_ns" ENABLED; then
        sleep 60
        if [ "$(svc "$LABEL" pid)" = "$pid" ] && { [ -z "$OLD_HOLD" ] || [ ! -e "$OLD_HOLD" ]; }; then return 0; fi
        if [ -n "$OLD_HOLD" ] && [ -e "$OLD_HOLD" ]; then OLD_REASON="previous version restored but held by $OLD_HOLD"; return 1; fi
        OLD_REASON="previous version restarted (pid $pid -> $(svc "$LABEL" pid))"
      fi
    fi
    sleep 10
  done
  # Say precisely what is wrong when the old program runs but the worker
  # never became ENABLED (v2's exit 3: it was blocked before the switch).
  if [ "$KIND" = worker ] && [ "$(svc "$LABEL" state)" = running ] && [ "$(svc "$LABEL" program)" = "$OLD_BIN" ] && ! obs_since "$since_ns" ENABLED; then
    OLD_REASON="running the previous program, but the worker is not ENABLED (newest: $(newest_obs), $(obs_reason))"
    OLD_NOT_ENABLED=1
  fi
  return 1
}

# ----------------------------------------------------------------- actions
# reconcile_plan <plan>: retire that plan's claim on the job's venue (it fences
# and proves the provider and venue quiescent first; it never starts work).
# No claim to retire is not an error here.
reconcile_plan() {
  local out
  out=$("$SIGNED" ci worker reconcile --runtime-root "$WROOT" --plan "$1" 2>&1); local rc=$?
  echo "$(date -u +%FT%TZ) reconcile $1: rc=$rc $out" >>"$RUN/reconcile.txt"
  if [ $rc = 0 ]; then say "  reconciled $1"; return 0; fi
  case "$out" in *ci.worker_no_prior_ownership*) say "  $1 holds no claim (nothing to reconcile)"; return 0 ;; esac
  RECONCILE_ERR=$(printf '%s' "$out" | head -1); return 1
}
# readmit_prepare: step 4a. The DuckTyper worker is blocked on a claim that
# needs reconciling, so it is stopped and reconciled before anything else is
# switched. If that is refused, it is put back as it was and the run stops.
readmit_prepare() {
  job ducktyper-worker
  say "READMIT $LABEL: stop it and retire $PLAN_OLD's claim before switching anything"
  bootout_wait "$LABEL" || { say "  bootout did not complete"; return 1; }
  if reconcile_plan "$PLAN_OLD"; then
    [ -e "$VENUE/.zeo-worker-admission-owner.json" ] && { say "  the venue still has an owner after the reconcile"; launchctl bootstrap "$DOMAIN" "$DEST"; return 1; }
    say "  it stays stopped until its switch, then claims the venue under $PLAN_NEW"
    READMITTED=1; return 0
  fi
  say "  reconcile refused: $RECONCILE_ERR"
  launchctl bootstrap "$DOMAIN" "$DEST" && say "  put back as it was: $(svc "$LABEL" state), $(svc "$LABEL" program)"
  case "$RECONCILE_ERR" in
    *execution_unresolved*|*pending_execution*) NEXT_OVERRIDE="ask the DuckTyper stream to cancel the DuckTyper pipeline still attached to agent 2 (its newest ci/woodpecker status), then rerun this script. Nothing was switched." ;;
    *) NEXT_OVERRIDE="send ZEO-RT \"re-pin 2 readmit refused\" and $LOG; nothing was switched." ;;
  esac
  return 1
}
rollback() {
  local since_ns
  say "ROLLBACK $LABEL: $REASON"
  bootout_wait "$LABEL" || say "  bootout did not complete"
  if [ -n "$PLAN_NEW" ]; then
    # Retire the new plan's claim if it made one, so the old plan can claim
    # again. If the old plan still owns the venue, there is nothing to retire.
    local owner; owner=$(plutil -extract policy_digest raw -o - "$VENUE/.zeo-worker-admission-owner.json" 2>/dev/null)
    say "  venue owner: ${owner:-none}"
    [ "$owner" != "$NEW_POLICY_SHA" ] || reconcile_plan "$PLAN_NEW" || { say "  reconcile of $PLAN_NEW refused: $RECONCILE_ERR"; OLD_REASON="the new plan's claim could not be retired ($RECONCILE_ERR)"; REASON="$REASON; then $OLD_REASON"
      NEXT_OVERRIDE="a pipeline is still attached to $LABEL ($RECONCILE_ERR): wait for it to finish, or ask its stream to cancel it, then send ZEO-RT \"re-pin 2 exit 3\" and $LOG. Leave matormini as it is."; return 1; }
    OBS=$OBS_OLD
  fi
  cp -p "$BACKUP" "$DEST.repin-tmp" && mv "$DEST.repin-tmp" "$DEST"
  if [ "$(sha "$DEST")" != "$OLD_PLIST_SHA" ] || [ "$(sha "$OLD_BIN")" != "$OLD_BIN_SHA" ]; then
    say "  previous plist or program no longer matches its sha256"; return 1
  fi
  since_ns=$(now_ns)
  launchctl bootstrap "$DOMAIN" "$DEST" || { say "  bootstrap of the previous plist failed"; return 1; }
  if health_old "$since_ns"; then
    say "  restored: state=$(svc "$LABEL" state) pid=$(svc "$LABEL" pid) program=$(svc "$LABEL" program)"
    return 0
  fi
  say "  previous version not healthy: $OLD_REASON"
  REASON="$REASON; then $OLD_REASON"
  return 1
}
remove_new() {
  say "REMOVE $LABEL: $REASON"
  bootout_wait "$LABEL" || say "  bootout did not complete"
  [ -e "$DEST" ] && mv "$DEST" "$RUN/after/removed-$LABEL.plist"
  loaded "$LABEL" && return 1
  return 0
}
switch() {
  local since_ns since skip
  say "SWITCH $LABEL ($KIND$([ "$NEW" = 1 ] && echo ', new'))"
  skip=$(lines_of "$STDOUT")
  since_ns=$(now_ns); since=$(date +%s)
  if [ "$NEW" = 0 ] && [ "$READMIT" = 1 ]; then
    # Stopped and reconciled in step 4a.
    loaded "$LABEL" && { REASON="expected stopped since step 4a"; return 1; }
    say "  stopped and reconciled since step 4a"
  elif [ "$NEW" = 0 ]; then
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
      # R-34b: the plan changes, so the old plan's claim is retired first.
      if [ -n "$PLAN_NEW" ]; then
        reconcile_plan "$PLAN_OLD" || { REASON="reconcile of $PLAN_OLD refused: $RECONCILE_ERR"; return 1; }
      fi
    fi
  fi
  [ -n "$PLAN_NEW" ] && OBS=$OBS_NEW
  cp "$NEW_PLIST" "$DEST.repin-tmp" && chmod 0600 "$DEST.repin-tmp" && mv "$DEST.repin-tmp" "$DEST" || { REASON="could not install plist"; return 1; }
  [ "$(sha "$DEST")" = "$NEW_PLIST_SHA" ] || { REASON="installed plist sha256 differs"; return 1; }
  say "  installed $DEST ($(sha "$DEST" | cut -c1-12))"
  [ "$PROMPT" != no ] && screen
  [ "$KIND" = server ] && say "  keychain: none expected. If a dialog names \"security\" and \"zeo-delivery\", answer Always Allow (operator authorization, SOW-22)."
  if ! launchctl bootstrap "$DOMAIN" "$DEST"; then REASON="bootstrap failed"; return 1; fi
  say "  bootstrapped: state=$(svc "$LABEL" state) pid=$(svc "$LABEL" pid)"
  health_new "$since_ns" "$skip" "$since" || return 1
  launchctl print "$DOMAIN/$LABEL" >"$RUN/after/$LABEL.print" 2>&1
  return 0
}
retire() { # <label> <sha>
  local l=$1 p=$LA/$1.plist
  if [ ! -e "$p" ] && ! loaded "$l"; then echo "RESULT retire $l ALREADY-RETIRED"; return 0; fi
  if loaded "$l"; then bootout_wait "$l" || { echo "RESULT retire $l BOOTOUT-FAILED"; return 1; }; fi
  mkdir -p -m 0700 "$ARCHIVE" && mv "$p" "$ARCHIVE/" || { echo "RESULT retire $l ARCHIVE-FAILED"; return 1; }
  [ "$(sha "$ARCHIVE/$l.plist")" = "$2" ] || say "  archived $l.plist with a sha256 other than $2"
  echo "RESULT retire $l ARCHIVED $ARCHIVE/$l.plist"
}

# slot_put <file> <sha>: atomic, verified replacement of the job's slot bytes.
slot_put() {
  cp "$1" "$SLOT.repin-tmp" && chmod 0700 "$SLOT.repin-tmp" \
    && [ "$(sha "$SLOT.repin-tmp")" = "$2" ] && codesign -v -R="$REQ" "$SLOT.repin-tmp" >/dev/null 2>&1 \
    && mv -f "$SLOT.repin-tmp" "$SLOT"
}
# restart_healthy <window>: kickstart -k the job and wait for the engine's
# health from the program now in its slot.
restart_healthy() {
  local skip since_ns since saved=$SERVER_WINDOW rc
  skip=$(lines_of "$STDOUT"); since_ns=$(now_ns); since=$(date +%s)
  launchctl kickstart -k "$DOMAIN/$LABEL" || { REASON="kickstart failed"; return 1; }
  SERVER_WINDOW=$1
  health_new "$since_ns" "$skip" "$since"; rc=$?
  SERVER_WINDOW=$saved
  return $rc
}
# hold_note: record a hold's reason and class in the log (R-29a clearing rule).
hold_note() {
  [ -n "$1" ] && [ -e "$1" ] || return 1
  say "  hold recorded: $1: $(cat "$1")"
  local held; held=$(grep -F 'zeo-ci HELD' "$STDOUT" 2>/dev/null | tail -1)
  [ -n "$held" ] && say "  $held"
  return 0
}
# keychain_proof: step 6a, on the org-repo server's job. 0: proof passed and
# this build restored healthy; 1: proof failed, this build restored healthy;
# 2: this build is not healthy after the restore.
keychain_proof() {
  local ok=0
  say "KEYCHAIN PROOF on $LABEL: a second signed build ($PROOF_COMMIT) in the same slot must read the App key with no dialog"
  printf '\a'
  say "SCREEN: for the next few minutes, answer no dialog. If one appears, leave it: the proof then fails on its own, and the last line says when to answer it."
  mkdir -p "$RUN/proof" && : >"$RUN/proof/in-slot"
  if ! slot_put "$PROOF_SIGNED" "$PROOF_SIGNED_SHA"; then
    PROOF_REASON="could not place the proof build in $SLOT"; ok=1
  elif restart_healthy "$PROOF_WINDOW" && [ "$(sha "$SLOT")" = "$PROOF_SIGNED_SHA" ]; then
    say "  KEYCHAIN PROOF PASSED: the second build (signed $PROOF_SIGNED_SHA) completed a clean cycle, which reads the App key, with no dialog"
  else
    PROOF_REASON=$REASON; ok=1
    say "  KEYCHAIN PROOF FAILED: $PROOF_REASON"
    hold_note "$HOLD"
  fi
  rm -f "$RUN/proof/in-slot"
  say "  restoring this build ($SIGNED_SHA) to $SLOT"
  if ! slot_put "$SIGNED" "$SIGNED_SHA"; then REASON="could not restore $SLOT"; return 2; fi
  if [ -e "$HOLD" ]; then
    # Held: restart anyway, so this build (not the proof build) is the one
    # left serving, held, until the hold is cleared.
    launchctl kickstart -k "$DOMAIN/$LABEL" >/dev/null 2>&1
    REASON="held after the proof"; return 2
  fi
  restart_healthy "$SERVER_WINDOW" || return 2
  say "  restored and healthy"
  return $ok
}
# next_line <exit code>: the one line that tells the operator what to do.
next_line() {
  [ -n "$NEXT_OVERRIDE" ] && { echo "NEXT: $NEXT_OVERRIDE"; return; }
  case "$1" in
    0) echo "NEXT: tell ZEO-RT \"re-pin 2 exit 0\"; it reads $LOG and files the result. Nothing else." ;;
    1) echo "NEXT: send ZEO-RT \"re-pin 2 exit 1\" and $LOG; every job is running on its new or previous version; do not rerun this script." ;;
    2) echo "NEXT: send ZEO-RT \"re-pin 2 exit 2\" and $LOG; no job was switched, so nothing else is needed." ;;
    *) echo "NEXT: send ZEO-RT \"re-pin 2 exit $1\" and $LOG now, and leave matormini as it is." ;;
  esac
}
NEXT_OVERRIDE=""
PROOF_REASON=""

main() {
  local rc
  run; rc=$?
  next_line "$rc"
  return $rc
}

run() {
  local j status=0 results="" all=1 orgrepo=0 proof=0
  say "repin-2-v5: run $STAMP, log $LOG"
  if ! preflight; then
    say "PREFLIGHT FAILED: nothing was changed"
    NEXT_OVERRIDE="send ZEO-RT \"re-pin 2 preflight failed\" and $LOG; nothing was changed."
    for j in $SWITCHED $ADDED; do job "$j"; say "RESULT $LABEL NOT-RUN"; done
    return 2
  fi
  say "PREFLIGHT PASSED"
  if [ "$PREFLIGHT_ONLY" = 1 ]; then
    say "preflight only: nothing was changed"
    NEXT_OVERRIDE="run the same command without --preflight-only, and stay at the screen for about 45 minutes."
    return 0
  fi

  if ! sign || ! setup; then
    say "SIGN or SETUP failed: no job was switched (installed files are inert until a job reads them)"
    for j in $SWITCHED $ADDED; do job "$j"; say "RESULT $LABEL NOT-RUN"; done
    return 2
  fi
  READMITTED=0
  if ! readmit_prepare; then
    say "READMIT refused: no job was switched"
    for j in $SWITCHED $ADDED; do job "$j"; say "RESULT $LABEL NOT-RUN"; done
    return 2
  fi

  local marker=0
  for j in $SWITCHED $ADDED; do
    job "$j"
    if [ "$status" != 0 ]; then results="$results
RESULT $LABEL NOT-RUN"; all=0; continue; fi
    # The six deploy slots all run this commit now. Record it as deployed
    # before deploy-watch starts, so its first pass does not rebuild it.
    if [ "$j" = deploy-watch ]; then
      mkdir -p "$SD/state/deployed" \
        && printf '{"commit":"%s","sha256":"%s","at":"%s"}' "$COMMIT" "$SIGNED_SHA" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" >"$SD/state/deployed/$COMMIT.json" \
        && marker=1 && say "deployed marker written: $SD/state/deployed/$COMMIT.json"
      # Self-deploy is switched on only after the keychain proof passed.
      if [ "$proof" != 1 ]; then
        results="$results
RESULT $LABEL NOT-RUN (keychain proof did not pass; self-deploy stays off)"; all=0; continue
      fi
    fi
    REASON=""
    if switch; then
      say "PASS $LABEL"
      results="$results
RESULT $LABEL PASS"
      if [ "$j" = org-repo-server ]; then
        orgrepo=1
        keychain_proof
        case $? in
          0) proof=1; results="$results
RESULT keychain-proof PASSED (second signed build $PROOF_COMMIT in $SLOT read the App key with no dialog)" ;;
          1) results="$results
RESULT keychain-proof FAILED ($PROOF_REASON)"
             NEXT_OVERRIDE="if a dialog is open, answer it now (keychain: Always Allow; removable volume: Allow), then send ZEO-RT \"re-pin 2 keychain proof failed\" and $LOG; self-deploy stays off." ;;
          *) results="$results
RESULT keychain-proof FAILED (${PROOF_REASON:-$REASON}); RESULT $LABEL NOT-HEALTHY-AFTER-RESTORE ($REASON)"
             NEXT_OVERRIDE="answer any open dialog (keychain: Always Allow; removable volume: Allow), then run  $SLOT ci server retry --runtime-root $R6 --policy org-repo-production-20260923-v1  and send ZEO-RT \"re-pin 2 keychain proof failed, org-repo held\" and $LOG." ;;
        esac
      fi
    elif [ "$NEW" = 1 ]; then
      all=0
      if remove_new; then results="$results
RESULT $LABEL REMOVED ($REASON)"; status=1
      else results="$results
RESULT $LABEL REMOVE-FAILED ($REASON)"; status=3
        NEXT_OVERRIDE="run  launchctl bootout $DOMAIN/$LABEL  then send ZEO-RT \"re-pin 2 exit 3\" and $LOG."
      fi
    elif rollback; then
      results="$results
RESULT $LABEL ROLLED-BACK ($REASON)"; status=1; all=0
    else
      results="$results
RESULT $LABEL ROLLBACK-FAILED ($REASON)"; status=3; all=0
      if hold_note "$OLD_HOLD"; then
        NEXT_OVERRIDE="run  $OLD_BIN ci server retry --runtime-root ${OLD_HOLD%/server-ci/held/*} --policy $(basename "$OLD_HOLD" .json)  (the hold's reason and class are recorded above), then send ZEO-RT \"re-pin 2 exit 3\" and $LOG."
      elif [ "${OLD_NOT_ENABLED:-0}" = 1 ]; then
        NEXT_OVERRIDE="send ZEO-RT \"re-pin 2 exit 3\" and $LOG now, and leave matormini as it is: $LABEL runs its previous version but is blocked ($(obs_reason))."
      else
        NEXT_OVERRIDE="send ZEO-RT \"re-pin 2 exit 3\" and $LOG now, and leave matormini as it is: $LABEL did not recover on its previous version."
      fi
    fi
  done
  [ "$proof" != 1 ] && [ "$status" = 0 ] && status=1
  # The DuckTyper worker was stopped in step 4a. If the run ended before its
  # switch, put it back under its previous plist and plan.
  job ducktyper-worker
  if [ "$READMITTED" = 1 ] && ! loaded "$LABEL"; then
    launchctl bootstrap "$DOMAIN" "$DEST"
    if loaded "$LABEL"; then results="$results
RESULT $LABEL RESTORED-TO-PREVIOUS (not switched; it claims the venue again under $PLAN_OLD)"
    else results="$results
RESULT $LABEL NOT-LOADED (restore failed)"; status=3; fi
  fi

  if [ "$orgrepo" = 1 ]; then
    say "RETIRE stale labels (the org-repo server now posts ci/zeo/org)"
    results="$results
$(retire org.zeroemployee.zeo.ci.server.org.20260914 6504668debf438133ccae38e527ca47b285c5225cfdee83b355a2161b73dd602)
$(retire org.zeroemployee.zeo.ci.worker.canary.20260914 15f0fb4e83958340a9a100878e9fa67c02b9069b93929671608c761a3af9652c)"
  else
    results="$results
RESULT retire stale-labels NOT-RUN (org-repo server not healthy)"
  fi

  if [ "$marker" = 1 ]; then
    results="$results
RESULT deployed-marker $COMMIT WRITTEN"
  else
    results="$results
RESULT deployed-marker $COMMIT NOT-WRITTEN (not every deploy slot runs it)"
  fi
  if [ -e "$SD/deploy.json" ]; then
    local g; g=$("$SIGNED" ci deploy record-grants --config "$SD/deploy.json" 2>&1 | tail -1)
    results="$results
RESULT grants $g"
  fi
  say "done"
  echo "$results" | grep -v '^$'
  return $status
}

mkdir -p "$RUN/before" "$RUN/after" || exit 2
main 2>&1 | tee -a "$LOG"
exit "${PIPESTATUS[0]}"
