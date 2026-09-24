#!/bin/bash
# prove-stable-grant-v3.sh: prepared by ZEO-RT for the operator. Run it from a
# fresh Terminal window in the desktop session (Screen Sharing), not inside
# tmux or ssh, while watching the screen. It refuses otherwise.
#
# v3 fixes the v2 run of 20260923T181238Z:
#   - v2's probe only stat'ed an empty directory, which never triggers the
#     macOS permission. v3's probe lists a proof store holding one real
#     request.json on /Volumes/ZeoWork, so it opens and reads a file, as the
#     DuckTyper server did when it hung.
#   - v2 read cdhashes with `codesign -dv`, which prints none; v3 uses -dvvv.
#   - v2's step 5 (a user-domain job) cannot be bootstrapped that way, and it
#     is dropped. Before login no gui-domain job runs at all, so signing
#     before login is not a case self-deploy meets. See the FINDING.
#
# Q1. Does a Removable Volumes grant survive a new build signed with the
#     stable identity "ZEO Runtime Code Signing" and a fixed identifier?
# Q2. Can self-deploy sign from a launchd job with no dialog?
#   step 1: build A at a fixed path P reads the proof store. A prompt is
#           EXPECTED: click Allow. TCC then records a row; its code
#           requirement is printed.
#   step 2: build B replaces A at the same path P. Expected: NO prompt, and the
#           TCC row unchanged. If one appears, click "Don't Allow" (FAIL).
#   step 3: build B at a different path P2 (informative: is the path part of
#           the grant?). If a prompt appears, click "Don't Allow".
#   step 4: a gui-domain launchd job, like deploy-watch, runs codesign with the
#           identity. Expected: NO dialog. If a keychain dialog appears, click
#           Deny (FAIL).
# Tools: bash, codesign, launchctl, plutil, shasum, security (read-only:
# find-identity), sqlite3 (read-only), xxd, csreq.
set -u
umask 077

CN="ZEO Runtime Code Signing"
IDENT=org.zeroemployee.zeo
S=/Volumes/ZeoWork/tmp/zeo-rt/signing
STAMP=$(date -u +%Y%m%dT%H%M%SZ)
RUN=$S/runs/$STAMP
LOGS=/Users/rodbot/Library/Logs/zeo/signing-proof/$STAMP
BINS=/Users/rodbot/.local/share/zeo/bin/signing-proof/$STAMP
P=$BINS/fixed/zeo-darwin-arm64
P2=$BINS/elsewhere/zeo-darwin-arm64
ROOT=$S/proof-root-v3
REQ=fed56864b152c904918acc2b158e3f84a1f64e1a9cc48ac8179fa1d30e64e821
UIDN=$(id -u)
TCC="$HOME/Library/Application Support/com.apple.TCC/TCC.db"

if [ "$(launchctl managername 2>/dev/null)" != Aqua ]; then
  echo "REFUSED: launchd session is '$(launchctl managername 2>/dev/null)', not Aqua."
  echo "Run from a fresh Terminal window in the desktop session (Screen Sharing), not tmux or ssh."
  exit 2
fi
mkdir -p "$RUN" "$LOGS" "$BINS/fixed" "$BINS/elsewhere" "$BINS/signed" "$BINS/deploy-sign"
exec > >(tee -a "$RUN/proof.log") 2>&1

say() { echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) $*"; }
sha() { shasum -a 256 "$1" | cut -d' ' -f1; }
tcc_row() { sqlite3 -readonly "$TCC" "select auth_value, last_modified from access where service='kTCCServiceSystemPolicyRemovableVolumes' and client='$1'" 2>/dev/null; }
tcc_req() {
  sqlite3 -readonly "$TCC" "select hex(csreq) from access where service='kTCCServiceSystemPolicyRemovableVolumes' and client='$1'" 2>/dev/null | xxd -r -p >"$RUN/csreq.bin"
  [ -s "$RUN/csreq.bin" ] && csreq -r "$RUN/csreq.bin" -t 2>/dev/null
}
dr() { codesign -d -r- "$1" 2>&1 | sed -n 's/^designated => //p'; }
cdhash() { codesign -dvvv "$1" 2>&1 | sed -n 's/^CDHash=//p'; }

# run_job <label> <window> <args...>: runs one command once as a gui-domain
# launchd job; prints its exit code, or "timeout".
run_job() {
  local label=$1 window=$2 plist=$RUN/$1.plist i=0 code args=""
  shift 2
  for a in "$@"; do args="$args\"$a\","; done
  plutil -create xml1 "$plist"
  plutil -insert Label -string "$label" "$plist"
  plutil -insert ProgramArguments -json "[${args%,}]" "$plist"
  plutil -insert RunAtLoad -bool true "$plist"
  plutil -insert StandardOutPath -string "$LOGS/$label.out" "$plist"
  plutil -insert StandardErrorPath -string "$LOGS/$label.err" "$plist"
  launchctl bootstrap "gui/$UIDN" "$plist" || { echo "bootstrap-failed"; return; }
  while [ $i -lt "$window" ]; do
    code=$(launchctl print "gui/$UIDN/$label" 2>/dev/null | sed -n 's/^	last exit code = //p')
    if [ -n "$code" ] && [ "$code" != "(never exited)" ]; then
      launchctl bootout "gui/$UIDN/$label" 2>/dev/null
      echo "$code"; return
    fi
    sleep 1; i=$((i + 1))
  done
  launchctl bootout "gui/$UIDN/$label" 2>/dev/null
  echo "timeout"
}
# read_ok <label>: the probe really read the request file on ZeoWork.
read_ok() { grep -q "$REQ" "$LOGS/$1.out" 2>/dev/null; }

say "prove-stable-grant-v3: run $STAMP, log $RUN/proof.log"
if ! security find-identity -v -p codesigning | grep -q "\"$CN\""; then
  say "RESULT PRECONDITION-FAILED: no valid code-signing identity \"$CN\""; exit 2
fi
[ -f "$ROOT/local-ci/requests/$REQ/request.json" ] || { say "RESULT PRECONDITION-FAILED: proof store missing at $ROOT"; exit 2; }

for b in A B; do
  cp "$S/build-$b/zeo-darwin-arm64" "$BINS/signed/zeo-$b"
  codesign --force --sign "$CN" --identifier "$IDENT" --timestamp=none "$BINS/signed/zeo-$b" 2>/dev/null || { say "RESULT SIGNING-FAILED ($b)"; exit 2; }
  say "build $b: sha256 $(sha "$BINS/signed/zeo-$b" | cut -c1-16) cdhash $(cdhash "$BINS/signed/zeo-$b")"
done
DRA=$(dr "$BINS/signed/zeo-A"); DRB=$(dr "$BINS/signed/zeo-B")
say "designated requirement A: $DRA"
say "designated requirement B: $DRB"
if [ -n "$DRA" ] && [ "$DRA" = "$DRB" ] && [ -n "$(cdhash "$BINS/signed/zeo-A")" ] \
   && [ "$(cdhash "$BINS/signed/zeo-A")" != "$(cdhash "$BINS/signed/zeo-B")" ] \
   && codesign -v -R="$DRA" "$BINS/signed/zeo-B" 2>/dev/null; then
  STATIC=PASS; say "static: different cdhashes, one designated requirement, and B satisfies A's"
else
  STATIC=FAIL; say "static: FAILED"
fi

# Step 1: A at P reads the proof store. Expect a prompt: click Allow.
cp "$BINS/signed/zeo-A" "$P.tmp" && mv "$P.tmp" "$P"
say "STEP 1: build A at $P. Watch the screen: a prompt is expected, click Allow."
T=$(date +%s); C1=$(run_job org.zeroemployee.zeo.signing-proof.step1 300 "$P" ci local list --runtime-root "$ROOT"); D1=$(( $(date +%s) - T ))
ROW1=$(tcc_row "$P"); REQ1=$(tcc_req "$P")
say "  exit=$C1 after ${D1}s; read the file: $(read_ok org.zeroemployee.zeo.signing-proof.step1 && echo yes || echo no); TCC row: ${ROW1:-none}"
say "  TCC stored requirement: ${REQ1:-none}"
case "$ROW1" in 2\|*) STEP1=GRANTED ;; *) STEP1=NO-GRANT ;; esac

# Step 2: B replaces A at the same path. Expect no prompt.
cp "$BINS/signed/zeo-B" "$P.tmp" && mv "$P.tmp" "$P"
say "STEP 2: build B at the same path $P. Expected: NO prompt. If one appears, click Don't Allow."
T=$(date +%s); C2=$(run_job org.zeroemployee.zeo.signing-proof.step2 60 "$P" ci local list --runtime-root "$ROOT"); D2=$(( $(date +%s) - T ))
ROW2=$(tcc_row "$P")
say "  exit=$C2 after ${D2}s; read the file: $(read_ok org.zeroemployee.zeo.signing-proof.step2 && echo yes || echo no); TCC row: ${ROW2:-none}"
if [ "$STEP1" = GRANTED ] && [ "$C2" = "0" ] && read_ok org.zeroemployee.zeo.signing-proof.step2 && [ "$ROW2" = "$ROW1" ]; then STEP2=PASS; else STEP2=FAIL; fi

# Step 3 (informative): B at a different path.
cp "$BINS/signed/zeo-B" "$P2"
say "STEP 3: build B at a different path $P2 (informative). If a prompt appears, click Don't Allow."
T=$(date +%s); C3=$(run_job org.zeroemployee.zeo.signing-proof.step3 60 "$P2" ci local list --runtime-root "$ROOT"); D3=$(( $(date +%s) - T ))
ROW3=$(tcc_row "$P2")
say "  exit=$C3 after ${D3}s; read the file: $(read_ok org.zeroemployee.zeo.signing-proof.step3 && echo yes || echo no); TCC row for P2: ${ROW3:-none}"
if [ "$C3" = "0" ] && read_ok org.zeroemployee.zeo.signing-proof.step3 && [ -z "$ROW3" ]; then STEP3=NO-PROMPT-PATH-FREE
elif [ "$C3" = "0" ] && read_ok org.zeroemployee.zeo.signing-proof.step3; then STEP3=READ-WITH-NEW-ROW
else STEP3=PROMPTED-OR-DENIED; fi

# Step 4: self-deploy signing from a gui-domain launchd job. Expect no dialog.
cp "$S/build-B/zeo-darwin-arm64" "$BINS/deploy-sign/zeo-gui"
say "STEP 4: codesign from a gui-domain launchd job. Expected: NO dialog. If a keychain dialog appears, click Deny."
T=$(date +%s); C4=$(run_job org.zeroemployee.zeo.signing-proof.step4 60 /usr/bin/codesign --force --sign "$CN" --identifier "$IDENT" --timestamp=none "$BINS/deploy-sign/zeo-gui"); D4=$(( $(date +%s) - T ))
if [ "$C4" = "0" ] && [ "$(dr "$BINS/deploy-sign/zeo-gui")" = "$DRA" ]; then STEP4=PASS; else STEP4=FAIL; fi
say "  exit=$C4 after ${D4}s"

echo
say "RESULT static $STATIC"
say "RESULT step1 $STEP1 (exit=$C1, ${D1}s, requirement stored: ${REQ1:-none})"
say "RESULT step2 $STEP2 (same path, new build: exit=$C2, ${D2}s, TCC row unchanged=$([ "$ROW2" = "$ROW1" ] && echo yes || echo no))"
say "RESULT step3 $STEP3 (different path: exit=$C3, ${D3}s)"
say "RESULT step4 $STEP4 (codesign from a gui launchd job: exit=$C4, ${D4}s)"
say "Tell ZEO-RT the run stamp, and whether any dialog appeared in step 2, 3 or 4: $STAMP"
