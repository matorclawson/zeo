# Pomar council correction packet — part 4/7

Response to #764 comment 5969669866. New draft bytes from local records commit `11a94ec29574d01e95c300b676c4ef314e313b79`. No host execution or clearance. Target remains `72f4b4fe`; order remains review → corrected upgrade → CI-1 v5 → corrected CI-4 → publication.
# Pomar: focused correction packet for council comment 5969669866

Created 2026-10-03. Status: HELD for substantive review. Author: Codex as
rodbot, ENG-UK-0006, recovered continuation seat. This is a new packet;
the October 2 packets, SOW-07 and the sealed recovery backups retain their
original bytes and timestamps. The operator's “the elders have spoken” directs
this bounded response to [the ruling](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5969669866).

These are **draft operator scripts**, tested only with synthetic data and
stubbed host commands. No operative draft was run against real accounts,
services, sockets, deploy keys or the gateway. No permanent-service clearance,
CI activation, runtime admission or new product milestone is claimed.

## Corrections

1. **Upgrade v12.** `daemon_pid`, `capture_manager`, `same_manager` and
   `settle` require successful probes and an identified `_pomar` manager.
   PID, start time, executable and owner must remain the same through the
   final idle check and immediately before bootout. `pgrep` exit 1 is the
   sole no-match result; other failures abort. `lsof` must succeed and show
   exactly the listener before its output supports the admission assertion.
   A missing/replaced process or missing listener fails closed. The socket
   mode message now separates new-connection exclusion from inspection of
   pre-existing connections.
2. **Blind rollback.** A running manager with no socket pathname explicitly
   records `rolled_back_blind` successfully before any stop. An unavailable
   socket means unknown workload state. The adopted blind policy is retained,
   including the failed-new-manager case. An unverifiable existing PID aborts.
3. **Record replacement.** A unique temporary record is content checked,
   assigned root:wheel 0644 and verified before rename. Ownership/mode probe
   status is checked, including partial output with failure. The original
   checksum must still match before replacement. Failures before replacement
   say no replacement occurred; failures after or with an uncertain rename
   explicitly say the record may have changed. No post-rename chmod is needed.
4. **CI-4 v5.** The new `ci1-v5-readonly.sh` adapter copies and verifies the
   unchanged cleared CI-1 v5 SHA-256, then extracts its exact settings,
   baseline helpers, effective-group allowlist and final sudo/access probes.
   It requires both existing directory records and never reaches creation
   code. CI-4 calls it before membership changes, including repeated grants;
   its existing qualified sensitive-group checks remain, including failure
   for an unreadable/missing SSH access group. There is one baseline source.
5. **Inbox v2.** Required IDs must persist before sending. Generation is
   stored before the session token. Failed start-state storage retains the
   private start reply, request ID and admission; `start` can recover a valid
   retained reply without another SSH call. A conflicting held token blocks
   recovery. Required writes and cleanup are checked before success is
   reported. Unique temporary files and a state-directory mkdir lock exclude
   overlap; busy exit is 75. A stale lock is never reaped automatically:
   inspect its recorded PID and owner before any later manual release.
6. **Diagnostics.** The inbox emits only fixed error codes or a generic
   transport diagnostic. Raw SSH stderr remains private; no substring of it
   enters output or the log. The 380-byte prefix plus a 64-character token
   crossing the former 400-byte boundary is an explicit canary test.
7. **Gateway key v3.** Public bytes are captured as rodbot from a regular,
   non-symlink owned file with an accepted mode. An Ed25519 public key is
   validated through SSH-keygen stdin with checked status. Only the validated
   key fields and fingerprint print; comments and arbitrary bytes do not.
   The same validation covers show, make's readback, host-pin readback and
   retirement reporting. Private halves are never read. Retirement remains
   local; server revocation and session release remain separate owner acts.

## Exact artifacts

`operative-SHA256SUMS` binds all six files. The CI-1 file is unchanged;
ownership stays with ZEO-RT. CI-4 requires its adapter and that exact source
in the same directory. The four `.diff` files compare the council-reviewed
v11/v4/v2/v1 bytes with the revised v12/v5/v3/v2 bytes; the adapter is new.

## Verification

The actual draft functions or clients are exercised with account, process,
SSH, service and permission tools stubbed. Host paths are translated into
private fixtures. The broader upgrade suite uses only its own synthetic
sleep processes and a relative-path Unix socket listener; its cleanup stops
only children it created. Nothing reaches the installed daemon.

| Focused suite | Corrected draft | Reviewed predecessor |
|---|---:|---:|
| Upgrade, record and blind-rollback failures | 23 pass / 0 fail | v11: 7 pass / 16 fail |
| CI baseline and sensitive-group failures | 25 pass / 0 fail | v4: 11 pass / 14 fail |
| Inbox persistence, concurrency and boundary canary | 18 pass / 0 fail | v1: 8 pass / 10 fail |
| Gateway public-file and retirement handling | 18 pass / 0 fail | v2: 7 pass / 11 fail |

The predecessor runs are negative controls: their nonzero exits are expected
and reproduce the need for these corrections. Syntax is checked separately
for each of the ten operative/test files. The broader upgrade regression
receipt is `upgrade-integration-tests-v2.out`; it includes install/readbacks,
upgrade/rollback, cold-boot readback logic and failure recovery under stubs.

All first-run outputs are retained. `upgrade-integration-tests-v1.out` is a
fixture failure: macOS refused the recovery-directory absolute Unix socket
path. The fixture was changed to bind `ctl.sock` relative to its own run
directory, preserving storage beneath recovery/tmp. The first gateway
predecessor control required a fixture FIFO release and ended with a harness
parse error after that test file was revised while running. It is not counted;
the completed `gateway-public-tests-against-v2-run2.out` is the valid control.
No failed receipt is overwritten or described as passing.

## Gates retained

The target remains `72f4b4fe4ea3a311ad6910bf97f0547e664bfe24` and the order
remains **substantive review → corrected upgrade → CI-1 v5 → corrected CI-4
→ first real publication**. CI-1's source-review clearance is conditional on
the successful upgrade and its actual host-dependent policy probes. These
sandbox checks do not satisfy host execution or publication evidence.

The recovered development source remains clean at `f592f549`. The existing
Codex-owned development manager uses rodbot's development root/socket, not
the permanent service. The r25 receipt already resolves guest Python; no
new exception is sought. Native-addon acceptance remains with ZEO-RT's
published named fixture, locked lifecycle install, local-header compilation,
addon load and database operation. A base image/toolchain check is insufficient.
Forecasts, October 11 bridge choice, account separation, per-host capacity
plan and scoped DuckTyper Linux rendering permission are unchanged. ZEO-LEDGER
owns records integration; no push or merge is performed.

Please review these exact corrected bytes and failure receipts. The operator
has not been asked to execute a held draft. No permanent-service action follows
from this submission alone.

### File: operative-SHA256SUMS (483 bytes; SHA-256 26412f0515f8c4f9c544739fa7a648a9eeff27f64d8c3abcab616bc92c7f57eb)

````text
8544671b443f58a41fbbd72025b489dab6cdeaabec2f90dc5f142fa21103f109  opP-v12.sh
89bf2d53b215964dc996827b5d2be870c3fdf63b2c8c1c75965cbf75c8eb3e03  opCI4-v5.sh
e08413b2a46d2abc565e881d0707aa63cd8f2e0361a024f58faae58fd198aadd  ci1-v5-readonly.sh
a0afdfe1e8fea90f0a0fc27187c5f8b03d34c0e173fe4e389ca1caba6ea41bbc  opGK-v3.sh
c0d59f5857f3c87ec1760d1d0eba7f46cd65685d93c305a81c427436f35f349c  pomar-inbox-v2
ecf1f61a1252194beb7c89c906e34e254568b972170f7d6e8ca4fc52d2cbfb64  zci1-account-v5.sh

````

### File: opP-v11-to-v12.diff (17457 bytes; SHA-256 c57d2a8c9ff354cba9b398707066ab83ee099aee0902d86babfc1e8be2e40802)

````diff
--- opP-v11.sh
+++ opP-v12.sh
@@ -1,5 +1,8 @@
 #!/bin/bash
-# opP v11: runbook P, steps `keys`, `install` and `upgrade` (elders' ruling r26 section 2.1; POMAR-SOW-04 sections 19 and 22).
+# opP v12: runbook P, steps `keys`, `install` and `upgrade` (elders' ruling r26 section 2.1; POMAR-SOW-04 sections 19 and 22).
+# v12 (council #764 5969669866): checked process/connection probes, manager
+# identity guarded through the stop, missing-socket blind rollback recorded
+# before stopping, and install-record metadata validated before replacement.
 # Run with sudo by the operator, on the MacBook, as ONE script:
 #   sudo bash opP.sh keys        makes _pomar's read-only deploy keys and prints the .pub files
 #   sudo bash opP.sh keys-check  after Rod has added each key read-only: each reads, none may push
@@ -125,32 +128,63 @@
 as_r() { (cd /private/tmp && sudo -u rodbot -H "$@"); } # as rodbot, from a directory it can read
 rec() { grep -m1 "^$1=" "$RECORD" 2>/dev/null | cut -d= -f2-; }
 # recwrite KEY [VALUE]: rewrite the install record without KEY, then with
-# KEY=VALUE if a value is given. The record is left exactly as it was unless
-# the copy was read without error, has exactly the lines expected, keeps pin,
-# prev_pin and prev_archive (other than KEY) as they were, and lands at 0644
-# (external adviser's note of 18:19Z §1.1).
+# KEY=VALUE if a value is given. Validate contents and root:wheel 0644 on a
+# unique temporary file before replacement. Return 1 before replacement, or
+# 2 if replacement occurred or its outcome is uncertain; never claim that a
+# post-replacement verification failure left the old record unchanged.
 recwrite() {
-    local k=$1 n0 had n1 want kk
+    local k=$1 n0 had n1 want kk tmp oldsum newsum got rc metadata
+    RECWRITE_PHASE=before
+    oldsum=$(cksum < "$RECORD") || return 1
     n0=$(wc -l < "$RECORD" 2>/dev/null | tr -d ' ') && [ -n "$n0" ] || return 1
     had=$(grep -c "^$k=" "$RECORD" 2>/dev/null)
-    rm -f "$RECORD.new"
-    grep -v "^$k=" "$RECORD" > "$RECORD.new" 2>/dev/null; [ $? -le 1 ] && [ -f "$RECORD.new" ] || { rm -f "$RECORD.new"; return 1; }
-    if [ $# = 2 ]; then echo "$k=$2" >> "$RECORD.new" || { rm -f "$RECORD.new"; return 1; }; want=$((n0 - had + 1)); else want=$((n0 - had)); fi
-    n1=$(wc -l < "$RECORD.new" 2>/dev/null | tr -d ' ')
-    [ "$n1" = "$want" ] || { rm -f "$RECORD.new"; return 1; }
+    rc=$?; [ "$rc" -le 1 ] || return 1
+    tmp=$(mktemp "$RECORD.new.XXXXXX") || return 1
+    grep -v "^$k=" "$RECORD" > "$tmp" 2>/dev/null; rc=$?
+    [ "$rc" -le 1 ] || { rm -f "$tmp"; return 1; }
+    if [ $# = 2 ]; then
+        printf '%s=%s\n' "$k" "$2" >> "$tmp" || { rm -f "$tmp"; return 1; }
+        want=$((n0 - had + 1))
+        [ "$(grep -c "^$k=" "$tmp")" = 1 ] && [ "$(grep -m1 "^$k=" "$tmp" | cut -d= -f2-)" = "$2" ] || { rm -f "$tmp"; return 1; }
+    else want=$((n0 - had)); fi
+    n1=$(wc -l < "$tmp" 2>/dev/null | tr -d ' ')
+    [ "$n1" = "$want" ] || { rm -f "$tmp"; return 1; }
     for kk in pin prev_pin prev_archive; do
         [ "$kk" = "$k" ] && continue
-        [ "$(grep -m1 "^$kk=" "$RECORD.new" | cut -d= -f2-)" = "$(rec "$kk")" ] || { rm -f "$RECORD.new"; return 1; }
+        [ "$(grep -m1 "^$kk=" "$tmp" | cut -d= -f2-)" = "$(rec "$kk")" ] || { rm -f "$tmp"; return 1; }
     done
-    mv "$RECORD.new" "$RECORD" && chmod 644 "$RECORD" && [ "$(stat -f '%Lp' "$RECORD")" = 644 ]
-}
-# setrec KEY VALUE, clrrec KEY: a write that did not take is a FAIL, the record
-# is left as it was, and the caller stops (ruling of 17:21Z §2 item 3).
+    chown root:wheel "$tmp" && chmod 644 "$tmp" || { rm -f "$tmp"; return 1; }
+    metadata=$(stat -f '%Su:%Sg %Lp' "$tmp") && [ "$metadata" = 'root:wheel 644' ] || { rm -f "$tmp"; return 1; }
+    newsum=$(cksum < "$tmp") || { rm -f "$tmp"; return 1; }
+    got=$(cksum < "$RECORD") || { rm -f "$tmp"; return 1; }
+    [ "$got" = "$oldsum" ] || { rm -f "$tmp"; return 1; }
+    if ! mv "$tmp" "$RECORD"; then
+        got=$(cksum < "$RECORD") || got=unreadable
+        if [ -f "$tmp" ] && [ "$got" = "$oldsum" ]; then rm -f "$tmp"; return 1; fi
+        RECWRITE_PHASE=uncertain
+        rm -f "$tmp"
+        return 2
+    fi
+    RECWRITE_PHASE=after
+    got=$(cksum < "$RECORD") || return 2
+    metadata=$(stat -f '%Su:%Sg %Lp' "$RECORD") || return 2
+    [ "$got" = "$newsum" ] && [ "$metadata" = 'root:wheel 644' ] || return 2
+}
+# setrec KEY VALUE, clrrec KEY: callers stop on any failed write. The diagnostic
+# distinguishes a refused replacement from a changed/uncertain record.
 setrec() {
-    recwrite "$1" "$2" 2>/dev/null && [ "$(grep -c "^$1=" "$RECORD")" = 1 ] && [ "$(rec "$1")" = "$2" ] || { bad "the install record did not take $1 (it is left as it was)"; return 1; }
+    recwrite "$1" "$2" 2>/dev/null
+    if [ $? = 0 ] && [ "$(grep -c "^$1=" "$RECORD")" = 1 ] && [ "$(rec "$1")" = "$2" ]; then return 0; fi
+    if [ "$RECWRITE_PHASE" = before ]; then bad "the install record did not take $1 (failed before replacement; no replacement performed)"
+    else bad "the install record did not take $1 (failed $RECWRITE_PHASE replacement; the record may have changed)"; fi
+    return 1
 }
 clrrec() {
-    recwrite "$1" 2>/dev/null && ! grep -q "^$1=" "$RECORD" || { bad "the install record did not drop $1 (it is left as it was)"; return 1; }
+    recwrite "$1" 2>/dev/null
+    if [ $? = 0 ] && ! grep -q "^$1=" "$RECORD"; then return 0; fi
+    if [ "$RECWRITE_PHASE" = before ]; then bad "the install record did not drop $1 (failed before replacement; no replacement performed)"
+    else bad "the install record did not drop $1 (failed $RECWRITE_PHASE replacement; the record may have changed)"; fi
+    return 1
 }
 cdhash() { codesign -dvvv "$1" 2>&1 | awk -F= '/^CDHash=/{print $2}'; }
 list() { as_r "$BIN/pomar" attempt list -socket "$CTL" 2>/dev/null; }
@@ -165,8 +199,33 @@
     echo "timeout"; return 1
 }
 
-daemon_pid() { launchctl print "system/$LABEL" 2>/dev/null | awk '/^[[:space:]]*pid = /{print $3; exit}'; }
+daemon_pid() {
+    local out p
+    out=$(launchctl print "system/$LABEL" 2>/dev/null) || return 1
+    p=$(printf '%s\n' "$out" | awk '/^[[:space:]]*pid = / { if (seen++) exit 1; print $3 }') || return 1
+    case "$p" in ''|*[!0-9]*) return 1 ;; esac
+    [ "$p" -gt 0 ] || return 1
+    printf '%s\n' "$p"
+}
 
+# Retain PID and process start time, not merely the launchd label or socket.
+# A disappearing/replaced manager invalidates every idle/settle assertion.
+capture_manager() {
+    local owner command
+    STOP_PID=$(daemon_pid) || return 1
+    STOP_START=$(ps -o lstart= -p "$STOP_PID") || return 1
+    owner=$(ps -o user= -p "$STOP_PID") || return 1
+    command=$(ps -o comm= -p "$STOP_PID") || return 1
+    [ -n "$STOP_START" ] && [ "${owner//[[:space:]]/}" = _pomar ] && [ "$command" = "$BIN/pomar" ]
+}
+same_manager() {
+    local p start owner command
+    p=$(daemon_pid) || { bad "the inspected manager is missing or unreadable"; return 1; }
+    start=$(ps -o lstart= -p "$p") || { bad "the inspected manager no longer exists"; return 1; }
+    owner=$(ps -o user= -p "$p") && command=$(ps -o comm= -p "$p") || { bad "manager identity inspection failed"; return 1; }
+    [ "$p" = "$STOP_PID" ] && [ -n "$start" ] && [ "$start" = "$STOP_START" ] && [ "${owner//[[:space:]]/}" = _pomar ] && [ "$command" = "$BIN/pomar" ] || { bad "the manager changed since inspection; no idle/admission assertion remains valid"; return 1; }
+}
+
 # r22 section 6 rules 1-3 for _pomar (SOW-05 section 6): the tools run as _pomar,
 # their identity matches the record, and no quarantine tag is on them.
 identity() {
@@ -334,14 +393,26 @@
 # loaded, nothing to boot out) and wait until no manager from $BIN is left;
 # bootstrap and wait for the control socket.
 stop_daemon() {
-    local p left; p=$(daemon_pid)
-    if launchctl print "system/$LABEL" >/dev/null 2>&1; then
+    local p left out rc
+    if [ "${STOP_GUARD:-}" = running ]; then same_manager || return 1; fi
+    if [ "${STOP_GUARD:-}" = absent ]; then
+        if p=$(daemon_pid); then bad "a manager appeared after the rollback inspection; stop refused"; return 1; fi
+    fi
+    p=$(daemon_pid) || p=
+    if out=$(launchctl print "system/$LABEL" 2>/dev/null); then
+        if [ "${STOP_GUARD:-}" = running ]; then same_manager || return 1; fi
+        if [ "${STOP_GUARD:-}" = absent ] && printf '%s\n' "$out" | grep -qE '^[[:space:]]*pid = '; then bad "a manager appeared before bootout; stop refused"; return 1; fi
         launchctl bootout "system/$LABEL" && say OK "daemon stopped" || { bad "bootout failed"; return 1; }
     else
+        rc=$?
+        [ "$rc" = 113 ] || { bad "launchd inspection failed (exit $rc); stopped state is unknown"; return 1; }
+        [ "${STOP_GUARD:-}" != running ] || { bad "the inspected manager disappeared before bootout"; return 1; }
         say OK "the daemon is not loaded: already stopped"
     fi
     for i in $(seq 1 60); do
-        left=$(pgrep -f "^$BIN/pomar manager" | tr '\n' ' ')
+        out=$(pgrep -f "^$BIN/pomar manager" 2>/dev/null); rc=$?
+        case "$rc" in 0) [ -n "$out" ] || { bad "pgrep returned an empty successful result"; return 1; } ;; 1) out= ;; *) bad "manager-process inspection failed (pgrep exit $rc)"; return 1 ;; esac
+        left=$(printf '%s' "$out" | tr '\n' ' ')
         { [ -n "$p" ] && ps -p "$p" >/dev/null 2>&1; } || [ -n "$left" ] || break
         sleep 1
     done
@@ -371,21 +442,22 @@
 # user that can connect while the socket is closed to pomarctl.
 idle() {
     local out live
-    if [ "${2:-}" = pomar ]; then out=$(as_p "$BIN/pomar" attempt list -socket "$CTL" 2>/dev/null); else out=$(list); fi
+    if [ "${2:-}" = pomar ]; then out=$(as_p "$BIN/pomar" attempt list -socket "$CTL" 2>/dev/null) || return 2; else out=$(list) || return 2; fi
     [ -n "$out" ] || { say INFO "the control socket does not answer ($1)"; return 2; }
     live=$(printf '%s' "$out" | jq --argjson t "$TERMINAL" '[.[] | select(.state as $s | $t | index($s) | not)] | length')
     [ "$live" = 0 ] && say OK "no attempt is live ($1)" || { bad "$live attempt(s) live ($1): wait until none are, then run this again"; return 1; }
 }
 
 # close_ctl, open_ctl: for the window from the last idle check to the stop,
-# the control socket is 0600, so no pomarctl member can connect and nothing new
-# is admitted (a Unix socket needs write permission to connect). The new
+# the control socket is 0600, so no pomarctl member can open a new connection
+# (a Unix socket needs write permission to connect). Existing connections and
+# mirror syncs must still be inspected by settle before an idle assertion. The new
 # manager makes its socket afresh at 0660; open_ctl puts 0660 back when a step
 # stops before the daemon does (external adviser's note of 18:19Z §1.4).
 close_ctl() {
     chmod 600 "$CTL" && [ "$(stat -f '%Lp' "$CTL")" = 600 ] || { bad "cannot close the control socket to pomarctl"; open_ctl; return 1; }
     as_r "$BIN/pomar" attempt list -socket "$CTL" >/dev/null 2>&1 && { bad "rodbot still reaches the control socket at 0600"; open_ctl; return 1; }
-    say OK "the control socket is 0600 for the window: pomarctl members cannot connect, so nothing new is admitted"
+    say OK "the control socket is 0600: pomarctl cannot open new connections; existing connections still require inspection"
 }
 open_ctl() {
     [ -S "$CTL" ] && chmod 660 "$CTL" && [ "$(stat -f '%Lp' "$CTL")" = 660 ] && say INFO "the control socket is 0660 again: this step stopped before the daemon did"
@@ -399,26 +471,37 @@
 # for at most 10 minutes.
 CTL_SETTLE=10
 settle() {
-    local p i
-    p=$(daemon_pid)
+    local i children rc files n busy=1
+    capture_manager || { bad "no manager was successfully identified for admission inspection"; return 1; }
+    STOP_GUARD=running
     sleep "$CTL_SETTLE"
-    for i in $(seq 1 120); do [ -z "$p" ] || [ -z "$(pgrep -P "$p" git)" ] && break; sleep 5; done
-    if [ -n "$p" ] && [ -n "$(pgrep -P "$p" git)" ]; then bad "the manager is still syncing a mirror 10 minutes after the socket closed"; return 1; fi
+    for i in $(seq 1 120); do
+        same_manager || return 1
+        children=$(pgrep -P "$STOP_PID" git 2>/dev/null); rc=$?
+        case "$rc" in
+            0) [ -n "$children" ] || { bad "pgrep returned an empty successful mirror-sync probe"; return 1; } ;;
+            1) busy=0; break ;;
+            *) bad "mirror-sync inspection failed (pgrep exit $rc)"; return 1 ;;
+        esac
+        sleep 5
+    done
+    [ "$busy" = 0 ] || { bad "the manager is still syncing a mirror 10 minutes after the socket closed"; return 1; }
     # No connection may still be open on the control socket. Its mode is
     # checked only when a client connects, so a connection made before the
     # chmod could carry a request after this check. On macOS each accepted
     # connection lists the socket's path in the manager's own files, so the
     # path must appear once, for the listener, and no more (the council's note
     # of 2026-10-01 23:11Z §1).
-    local n=1
-    if [ -n "$p" ]; then
-        for i in $(seq 1 30); do
-            n=$(lsof -a -p "$p" -U 2>/dev/null | awk -v s="$CTL" '$NF == s' | wc -l | tr -d ' ')
-            [ "$n" = 1 ] && break
-            sleep 1
-        done
-    fi
+    for i in $(seq 1 30); do
+        same_manager || return 1
+        files=$(lsof -a -p "$STOP_PID" -U 2>/dev/null) || { bad "control-connection inspection failed (lsof); partial output proves nothing"; return 1; }
+        n=$(printf '%s\n' "$files" | awk -v s="$CTL" '$NF == s { n++ } END { print n+0 }') || return 1
+        [ "$n" -gt 0 ] || { bad "the inspected manager has no control listener; admission state is unknown"; return 1; }
+        [ "$n" = 1 ] && break
+        sleep 1
+    done
     [ "$n" = 1 ] || { bad "the control socket still has $((n - 1)) open connection(s) after 30 s: a request on one could be admitted after this check"; return 1; }
+    same_manager || return 1
     say OK "no connection is open on the control socket: nothing can be admitted before the stop"
     say OK "no start is mid-admission: ${CTL_SETTLE} s passed, and no mirror sync is running"
 }
@@ -463,7 +546,9 @@
     say INFO "--- 3. replace: close the socket, stop the daemon, install the new build, write the plist, start it"
     close_ctl || return
     settle || { open_ctl; return; }
+    same_manager || { open_ctl; return; }
     idle "just before the daemon stops" pomar; case $? in 0) ;; 2) bad "the control socket does not answer: the upgrade stops before the daemon does"; open_ctl; return ;; *) open_ctl; return ;; esac
+    same_manager || { open_ctl; return; }
     clear_validation || { open_ctl; return; }
     UP_T=$(date -u +%Y-%m-%dT%H:%M:%S)
     stop_daemon || { open_ctl; return; }
@@ -492,15 +577,35 @@
     say INFO "--- rollback to $(rec prev_pin), from $A"
     for b in pomar pomar-host pomar-shim-linux-arm64; do [ "$(shasum -a 256 "$A/$b" | cut -d' ' -f1)" = "$(rec "prev_sha256_$b")" ] || { bad "the archived $b does not match the recorded earlier build"; return; }; done
     [ $FAILED = 0 ] || return
-    if [ -n "$(daemon_pid)" ] && [ -S "$CTL" ]; then
-        close_ctl || return
-        settle || { open_ctl; return; }
-        idle "before the rollback stops the daemon" pomar
-        case $? in
-            1) open_ctl; return ;;
-            2) say INFO "the manager runs but its socket does not answer: nothing can be submitted or listed, and the rollback goes ahead (rolled_back_blind)"
-               setrec rolled_back_blind "$TS" || { open_ctl; return; } ;;
-        esac
+    local job rc
+    STOP_GUARD=absent
+    job=$(launchctl print "system/$LABEL" 2>/dev/null); rc=$?
+    case "$rc" in 0|113) ;; *) bad "launchd inspection failed; rollback stopped before any daemon stop"; return ;; esac
+    if [ "$rc" = 0 ]; then
+        if capture_manager; then
+            STOP_GUARD=running
+            if [ -S "$CTL" ]; then
+                close_ctl || return
+                settle || { open_ctl; return; }
+                same_manager || { open_ctl; return; }
+                idle "before the rollback stops the daemon" pomar
+                case $? in
+                    1) open_ctl; return ;;
+                    2) say INFO "control socket unavailable: workload state is unknown; adopted blind rollback goes ahead only after its record is durable"
+                       setrec rolled_back_blind "$TS" || { open_ctl; return; } ;;
+                esac
+                same_manager || { open_ctl; return; }
+            else
+                say INFO "manager runs but control socket pathname is absent: workload state is unknown, not evidence of no work (rolled_back_blind)"
+                setrec rolled_back_blind "$TS" || return
+            fi
+        else
+            # A loaded job with no PID can be the failed new build. A PID we
+            # could not identify safely is not treated as a stopped manager.
+            printf '%s\n' "$job" | grep -qE '^[[:space:]]*pid = ' && { bad "rollback manager identity could not be verified"; return; }
+            say INFO "loaded job has no manager PID: workload state cannot be listed (rolled_back_blind)"
+            setrec rolled_back_blind "$TS" || return
+        fi
     fi
     clear_validation || { open_ctl; return; }
     stop_daemon || { open_ctl; return; }

````

### File: opCI4-v4-to-v5.diff (3200 bytes; SHA-256 a45ef3d0d2d5e1f9e32784de206122b6660ba4561dc87b8d5032bf41ee6366f4)

````diff
--- opCI4-v4.sh
+++ opCI4-v5.sh
@@ -1,5 +1,8 @@
 #!/bin/bash
-# opCI4 v4: CI-4, POMAR's grant: zeo-ci (ZEO-RT's CI controller account, made
+# opCI4 v5: CI-4, POMAR's grant: zeo-ci (ZEO-RT's CI controller account, made
+# v5 (#764 5969669866): revalidate the complete cleared CI-1 v5 baseline,
+# including sudo/access policy, through the pinned read-only adapter. Supply
+# ci1-v5-readonly.sh and unchanged zci1-account-v5.sh beside this script.
 # by CI-1) joins pomarctl, the group of Pomar's control socket. Elders' notes
 # r16 §3 and r26 §2.2; ruling of 2026-09-27 17:21Z §2 item 2 and §3 (the drain
 # first); POMAR-SOW-04 §49.
@@ -9,9 +12,8 @@
 #   sudo bash opCI4.sh undo    zeo-ci leaves pomarctl, then the readbacks
 #
 # grant refuses, changing nothing, unless:
-#   - zeo-ci is exactly as CI-1 makes it: uid and gid 460, shell /usr/bin/false,
-#     home /private/var/zeo-ci (zeo-ci 0700), hidden, and in no group that
-#     gives rights (admin, staff, wheel, _developer, com.apple.access_ssh);
+#   - zeo-ci passes the exact pinned CI-1 v5 account, home, group, sudo and
+#     access checks; sensitive-group lookups additionally remain fail-closed;
 #   - the permanent daemon runs the upgraded build (the install record's pin
 #     is UPGRADED, check_ok names it) and its capacity reports a drain state:
 #     the drain is a precondition of a second submitter;
@@ -41,6 +43,9 @@
 RECORD=$P0/install-record
 TS=$(date -u +%Y%m%dT%H%M%SZ)
 MODE=${1:-}
+HERE=$(cd "$(dirname "$0")" && pwd)
+CI1_CHECK=$HERE/ci1-v5-readonly.sh
+CI1_SOURCE=$HERE/zci1-account-v5.sh
 LOG=/Users/Shared/zeo-prep/pomar-opCI4-${MODE:-none}-$TS.log
 mkdir -p /Users/Shared/zeo-prep
 exec > >(tee -a "$LOG") 2>&1
@@ -81,14 +86,12 @@
 # ci1_ok: zeo-ci is exactly as CI-1 makes it.
 ci1_ok() {
     local b=""
-    [ "$(attr /Users/$U UniqueID)" = $ID ] || b="$b uid"
-    [ "$(attr /Users/$U PrimaryGroupID)" = $ID ] || b="$b gid"
-    [ "$(attr /Users/$U UserShell)" = /usr/bin/false ] || b="$b shell"
-    [ "$(attr /Users/$U NFSHomeDirectory)" = $H ] || b="$b home-path"
-    [ "$(attr /Users/$U IsHidden)" = 1 ] || b="$b not-hidden"
-    [ "$(stat -f '%Su:%Sg %Lp' $H 2>/dev/null)" = "$U:$U 700" ] || b="$b home"
+    [ -f "$CI1_CHECK" ] && [ ! -L "$CI1_CHECK" ] || { bad "the read-only CI-1 v5 adapter is missing or not a regular file"; return 1; }
+    /bin/bash "$CI1_CHECK" "$CI1_SOURCE" || { bad "$U failed the pinned CI-1 v5 read-only baseline: no membership changed"; return 1; }
+    # These are additional qualified membership probes, not another definition
+    # of CI-1's baseline. A missing/unreadable SSH access group still refuses.
     for g in admin staff wheel _developer com.apple.access_ssh; do member $U $g; case $? in 0) b="$b in-$g" ;; 2) b="$b unreadable-$g" ;; esac; done
-    [ -z "$b" ] && say OK "$U is as CI-1 makes it (uid/gid $ID, /usr/bin/false, $H 0700, hidden, in no group that gives rights)" || { bad "$U is not as CI-1 makes it:$b"; return 1; }
+    [ -z "$b" ] && say OK "$U passes CI-1 v5 and qualified sensitive-group probes" || { bad "$U failed the sensitive-group prerequisite:$b"; return 1; }
 }
 
 # daemon_ok: the upgraded build runs, and it has the drain.

````

### File: opGK-v2-to-v3.diff (4865 bytes; SHA-256 34b031f967d1215010e890341167c48530f64dccf0cd4f2d7bedc40755a00020)

````diff
--- opGK-v2.sh
+++ opGK-v3.sh
@@ -1,5 +1,8 @@
 #!/bin/bash
-# opGK v2 (DRAFT, for the elders' read): the gateway key POMAR's seat uses for
+# opGK v3 (DRAFT, for the elders' read): the gateway key POMAR's seat uses for
+# v3 (#764 5969669866): public-file reads run as rodbot, require a regular
+# non-symlink file, validate an ed25519 public key, and report only validated
+# key fields/fingerprints. Untrusted comments and arbitrary bytes never print.
 # the cross-host inbox (POMAR-SOW-04 §44; the council's ruling of 2026-10-01
 # 23:11Z §7). Key generation and binding are Rod's acts: the stream never
 # makes, copies, moves or reads a key.
@@ -64,6 +67,47 @@
 # the fingerprint field of the first key in a public-key or known-hosts file
 fpr() { ssh-keygen -l -E sha256 -f "$1" 2>/dev/null | awk 'NR == 1 { print $2 }'; }
 
+# public_fields PATH key|host: exactly two validated output lines, produced
+# wholly as rodbot. Validation uses the captured public bytes on stdin so a
+# later pathname substitution cannot change what is validated or reported.
+public_fields() {
+    as_u /bin/sh -c '
+        path=$1 kind=$2
+        [ -f "$path" ] && [ ! -L "$path" ] || exit 1
+        om=$(stat -f "%u %Lp" "$path") || exit 1
+        uid=$(id -u) || exit 1
+        case "$om" in "$uid 600"|"$uid 644") ;; *) exit 1 ;; esac
+        [ "$kind" != host ] || [ "$om" = "$uid 600" ] || exit 1
+        content=$(cat "$path") || exit 1
+        nl="
+"
+        case "$content" in ""|*"$nl"*) exit 1 ;; esac
+        set -f
+        set -- $content
+        if [ "$kind" = key ]; then
+            [ $# -ge 2 ] || exit 1
+            type=$1 blob=$2
+        elif [ "$kind" = host ]; then
+            [ $# = 3 ] || exit 1
+            host=$1 type=$2 blob=$3
+            case "$host" in ""|*[!a-z0-9.-]*) exit 1 ;; esac
+            [ "${#host}" -le 253 ] || exit 1
+        else exit 1; fi
+        [ "$type" = ssh-ed25519 ] && [ "${#blob}" = 68 ] || exit 1
+        case "$blob" in *[!A-Za-z0-9+/=]*) exit 1 ;; esac
+        fpout=$(printf "%s %s\n" "$type" "$blob" | ssh-keygen -l -E sha256 -f /dev/stdin 2>/dev/null) || exit 1
+        set -- $fpout
+        [ $# -ge 4 ] && [ "$1" = 256 ] || exit 1
+        fp=$2
+        [ "${#fp}" = 50 ] || exit 1
+        case "$fp" in SHA256:*) ;; *) exit 1 ;; esac
+        tail=${fp#SHA256:}
+        case "$tail" in *[!A-Za-z0-9+/]*) exit 1 ;; esac
+        if [ "$kind" = key ]; then printf "%s %s\n%s\n" "$type" "$blob" "$fp"
+        else printf "%s\n%s\n" "$host" "$fp"; fi
+    ' sh "$1" "$2"
+}
+
 # sshdir_ok: rodbot's ~/.ssh exists, is rodbot's and 0700; made so if absent.
 sshdir_ok() {
     if [ ! -e "$SSHD" ]; then
@@ -75,20 +119,21 @@
 }
 
 show() {
+    local public
     if [ -e "$KEY" ]; then
         [ "$(om "$KEY")" = "$U 600" ] && say OK "the private half is $U's, 0600 (not read, not printed)" || bad "the private half is $(om "$KEY"), want '$U 600'"
     else
         say INFO "no key yet"
     fi
-    if [ -e "$KEY.pub" ]; then
-        [ "$(om "$KEY.pub")" = "$U 600" ] || [ "$(om "$KEY.pub")" = "$U 644" ] || bad "the public half is $(om "$KEY.pub")"
-        say INFO "public half: $(cat "$KEY.pub")"
-        say INFO "key fingerprint: $(fpr "$KEY.pub")"
+    if [ -e "$KEY.pub" ] || [ -L "$KEY.pub" ]; then
+        public=$(public_fields "$KEY.pub" key) || { bad "the public half is not a validated regular non-symlink ed25519 public file readable as $U"; return 1; }
+        say INFO "public half: ${public%%$'\n'*}"
+        say INFO "key fingerprint: ${public#*$'\n'}"
     fi
-    if [ -e "$KH" ]; then
-        [ "$(om "$KH")" = "$U 600" ] && say OK "the host pin is $U's, 0600" || bad "the host pin is $(om "$KH"), want '$U 600'"
-        [ "$(grep -c . "$KH")" = 1 ] || bad "the host pin holds $(grep -c . "$KH") lines, want 1"
-        say INFO "pinned host: $(awk '{ print $1 }' "$KH") $(fpr "$KH")"
+    if [ -e "$KH" ] || [ -L "$KH" ]; then
+        public=$(public_fields "$KH" host) || { bad "the host pin is not a validated regular non-symlink 0600 public file readable as $U"; return 1; }
+        say OK "the host pin is $U's, 0600"
+        say INFO "pinned host: ${public%%$'\n'*} ${public#*$'\n'}"
     else
         say INFO "no host pinned yet"
     fi
@@ -134,7 +179,11 @@
 retire)
     sshdir_ok || finish
     [ -e "$KEY" ] || [ -e "$KEY.pub" ] || { bad "no key at $KEY: nothing to retire"; finish; }
-    [ -f "$KEY.pub" ] && WAS=$(fpr "$KEY.pub") || WAS="(no public half)"
+    WAS="(no public half)"
+    if [ -e "$KEY.pub" ] || [ -L "$KEY.pub" ]; then
+        public=$(public_fields "$KEY.pub" key) || { bad "the public half failed validation: nothing retired"; finish; }
+        WAS=${public#*$'\n'}
+    fi
     R=$KEY.retired-$TS
     # mv -n never overwrites; each move is checked by the result, not trusted.
     for f in "$KEY" "$KEY.pub"; do

````

### File: pomar-inbox-v1-to-v2.diff (17154 bytes; SHA-256 aa5ce8cd601f5d625676bf3b749d384086b31b456cc9da916a924d6061f6ec2d)

````diff
--- pomar-inbox-v1
+++ pomar-inbox-v2
@@ -1,34 +1,15 @@
 #!/bin/bash
-# pomar-inbox v1 (DRAFT, for the elders' read): POMAR's side of the cross-host
-# inbox, the five gateway verbs of ZEO-RT's forced command (#197 at 34b731a4;
-# ZEO-LEDGER-SOW-41 §12 and rev d; POMAR-SOW-04 §44; the council's ruling of
-# 2026-10-01 23:11Z §7). It runs as rodbot, for the pomar seat only:
-#   pomar-inbox start              session start (a new request id, or the
-#                                  unfinished one again)
-#   pomar-inbox inbox              the seat's waiting messages, to stdout
-#   pomar-inbox ack MESSAGE_ID     acknowledge one message
-#   pomar-inbox answer IN_REPLY_TO OPERATION_LABEL BODY_FILE
-#                                  answer one message with the file's bytes
-#   pomar-inbox end                session end
-#   pomar-inbox admit              Rod's act after an Operator revoke: keeps
-#                                  the one-time admission code, typed unechoed
-#
-# Secrets. The request id, the token and an admission code travel only as the
-# first line of ssh's stdin: one JSON object, then a blank line, then the body
-# (#197's ReadGatewaySecrets). They are never an argument of any process
-# (printf is a shell builtin), never logged, and kept only in 0600 files in a
-# 0700 directory made under umask 077. A body that holds the token or the
-# request id is refused before anything is sent.
-# Retries. Only a transport failure (ssh's own exit 255) is retried, at most
-# twice, with the same request id or operation id, so a retry after a dropped
-# response creates nothing new (#197: Start is idempotent per request id). Any
-# answer from the gateway is final. A refused token, a stale generation, a
-# lapsed lease or a required admission means: stop and tell Rod (exit 3). It
-# is never retried and no new session is started to get round it.
-# The host. ssh trusts only the key opGK pinned: StrictHostKeyChecking=yes,
-# that one known-hosts file, no global one, the gateway key alone, no agent,
-# no forwarding, no tty.
+# pomar-inbox v2, review correction for #764 5969669866; still a draft.
+# Same five gateway verbs/seat and pinned SSH boundary as v1. This client
+# does not install a wake-up or grant a session/actor permission.
+# IDs must be stored before sending. A successful start reply stays private
+# until generation/token storage and admission cleanup succeed; start recovers
+# that reply without another SSH call. A mkdir lock excludes overlapping calls
+# (busy exit 75); a stale lock needs owner/process inspection, never auto-reaping.
+# Transport diagnostics contain only fixed validated codes, never remote text.
+# All secrets travel only on SSH stdin and remain in 0600 state files.
 set -u
+set -o pipefail
 umask 077
 S=${POMAR_INBOX_STATE:-$HOME/zeo/tmp/pomar/inbox}
 KEY=${POMAR_INBOX_KEY:-$HOME/.ssh/pomar-gateway_ed25519}
@@ -36,26 +17,26 @@
 SEAT=pomar
 BACKOFF=${POMAR_INBOX_BACKOFF:-5}
 LOG=$S/log
+CURRENT_UID=$(id -u) || exit 1
+LOCK_HELD=0
 say() { printf '%s\n' "pomar-inbox: $*" >&2; }
-log() { printf '%s %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$*" >>"$LOG"; }
-die() { say "$1"; log "FAIL $1"; exit "${2:-1}"; }
-
 hex() { od -An -tx1 -N "$1" /dev/urandom | tr -d ' \n'; }
 is_hex() { [ "${#1}" = "$2" ] && [ -z "${1//[0-9a-f]/}" ]; }
 is_word() { [ -n "$1" ] && [ "${#1}" -le 128 ] && [ -z "${1//[A-Za-z0-9._:-]/}" ]; }
-# put NAME VALUE: a 0600 file, written whole or not at all
-put() { printf '%s' "$2" >"$S/.$1.new" && mv "$S/.$1.new" "$S/$1"; }
-get() { [ -f "$S/$1" ] && cat "$S/$1"; }
+exists() { [ -e "$S/$1" ] || [ -L "$S/$1" ]; }
+state_file_ok() { [ -f "$S/$1" ] && [ ! -L "$S/$1" ] && [ "$(stat -f '%u %Lp' "$S/$1")" = "$CURRENT_UID 600" ]; }
+get() { state_file_ok "$1" && cat "$S/$1"; }
 
-# The state directory: 0700 and ours, made so if absent.
-[ -d "$S" ] || mkdir -p -m 0700 "$S" || die "cannot make $S"
-[ "$(stat -f '%u %Lp' "$S")" = "$(id -u) 700" ] || die "$S is not 0700 and ours: refusing"
-[ -f "$KEY" ] || die "no gateway key at $KEY: it is Rod's act (opGK make)"
-[ -s "$KH" ] || die "no pinned gateway host at $KH: it is Rod's act (opGK pin)"
-HOST=$(awk 'NR == 1 { print $1 }' "$KH")
-is_word "$HOST" || die "the pinned host name is not plain"
-
-# redact TEXT: the text with any secret we hold replaced, by the shell alone.
+# No value is passed to an external program. Only a verified whole temporary
+# file is renamed; no success is returned after a failed required write.
+put() {
+    local tmp
+    if exists "$1"; then state_file_ok "$1" || return 1; fi
+    tmp=$(mktemp "$S/.$1.XXXXXX") || return 1
+    if ! printf '%s' "$2" > "$tmp" || [ "$(stat -f '%u %Lp' "$tmp")" != "$CURRENT_UID 600" ]; then rm -f "$tmp"; return 1; fi
+    mv "$tmp" "$S/$1" || { rm -f "$tmp"; return 1; }
+    state_file_ok "$1"
+}
 redact() {
     local t=$1 v
     for v in "$(get token)" "$(get request_id)" "$(get admission)"; do
@@ -63,13 +44,53 @@
     done
     printf '%s' "$t"
 }
+log() {
+    local entry
+    entry=$(redact "$*") || return 1
+    printf '%s %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$entry" >> "$LOG"
+}
+die() { say "$1"; [ "$LOCK_HELD" = 0 ] || log "FAIL $1"; exit "${2:-1}"; }
+release_lock() {
+    if [ "$LOCK_HELD" = 1 ]; then rm -f "$S/.lock/pid"; rmdir "$S/.lock"; fi
+}
 
-# send VERB SECRETS_JSON BODY_FILE FLAG...: one ssh call, retried only on a
-# transport failure. The reply is left in $S/reply (0600); exit 0, or the
-# gateway's status, or 3 for "stop and tell Rod".
+[ -d "$S" ] || mkdir -p -m 0700 "$S" || die "cannot make the state directory"
+[ ! -L "$S" ] && [ "$(stat -f '%u %Lp' "$S")" = "$CURRENT_UID 700" ] || die "state directory is not a plain 0700 directory owned by us"
+mkdir -m 0700 "$S/.lock" 2>/dev/null || die "state is in use or its lock cannot be acquired; inspect its owner/process before removing a stale lock" 75
+LOCK_HELD=1
+trap release_lock EXIT
+trap 'exit 130' INT
+trap 'exit 143' TERM
+trap 'exit 129' HUP
+printf '%s\n' "$$" > "$S/.lock/pid" || die "cannot record lock ownership"
+if exists log; then state_file_ok log || die "state log is not a regular private file"; fi
+[ -f "$KEY" ] || die "no gateway key: it is Rod's act (opGK make)"
+[ -s "$KH" ] || die "no pinned gateway host: it is Rod's act (opGK pin)"
+HOST=$(awk 'NR == 1 { print $1 }' "$KH") || die "cannot read the pinned host"
+is_word "$HOST" || die "the pinned host name is not plain"
+case "$BACKOFF" in ''|*[!0-9]*) die "backoff is not a nonnegative integer" ;; esac
+
+# Only fixed codes are emitted. Remote stderr is retained privately as evidence
+# but neither truncated nor interpolated into stdout, stderr or the log.
+error_code() {
+    local text
+    text=$(cat "$1") || { printf '%s' local.stderr_unreadable; return; }
+    case "$text" in
+        *message.session_token_invalid*) printf '%s' message.session_token_invalid ;;
+        *actor.generation_stale*) printf '%s' actor.generation_stale ;;
+        *message.session_release_required*) printf '%s' message.session_release_required ;;
+        *message.session_admission_required*) printf '%s' message.session_admission_required ;;
+        *message.session_live*) printf '%s' message.session_live ;;
+        *gateway.*) printf '%s' gateway.refused ;;
+        *) printf '%s' transport.or.command_failed ;;
+    esac
+}
 send() {
-    local verb=$1 secrets=$2 body=$3 rc=255 try err
+    local verb=$1 secrets=$2 body=$3 rc=255 try err reply_name=reply error_name=reply.err
     shift 3
+    if [ "$verb" = 'session start' ]; then reply_name=start.reply; error_name=start.err; fi
+    if exists "$reply_name"; then state_file_ok "$reply_name" || return 1; fi
+    if exists "$error_name"; then state_file_ok "$error_name" || return 1; fi
     for try in 1 2 3; do
         {
             printf '%s\n\n' "$secrets"
@@ -79,95 +100,120 @@
             -o StrictHostKeyChecking=yes -o UserKnownHostsFile="$KH" -o GlobalKnownHostsFile=/dev/null \
             -o UpdateHostKeys=no -o CheckHostIP=no -o ForwardAgent=no -o ForwardX11=no -o ClearAllForwardings=yes \
             -o ConnectTimeout=10 -o ServerAliveInterval=10 -o ServerAliveCountMax=3 -o LogLevel=ERROR \
-            "zeo-gateway@$HOST" $verb "$@" >"$S/reply" 2>"$S/reply.err"
+            "zeo-gateway@$HOST" $verb "$@" > "$S/$reply_name" 2> "$S/$error_name"
         rc=$?
-        err=$(redact "$(head -c 400 "$S/reply.err")")
-        log "$verb ${*:-} try=$try rc=$rc ${err:+err=$err}"
+        err=$(error_code "$S/$error_name")
+        log "$verb ${*:-} try=$try rc=$rc code=$err" || { say "cannot record transport result; reply and IDs retained"; return 1; }
+        case "$err" in
+            message.*|actor.generation_stale|gateway.refused)
+                say "the gateway refused $verb ($err). Stop and tell Rod; nothing is retried"
+                return 3 ;;
+        esac
         [ "$rc" = 255 ] || break
         [ "$try" = 3 ] || sleep $((try * BACKOFF))
     done
-    case "$err" in
-        *message.session_token_invalid*|*actor.generation_stale*|*message.session_release_required*|*message.session_admission_required*|*message.session_live*|*gateway.*)
-            say "the gateway refused $verb: $err. Stop and tell Rod; nothing is retried"
-            return 3 ;;
-    esac
     [ "$rc" = 255 ] && say "$verb: no answer from the gateway after 3 tries (the same ids each time)"
-    [ "$rc" = 0 ] || say "$verb failed (exit $rc): $err"
+    [ "$rc" = 0 ] || say "$verb failed (exit $rc; $err)"
     return "$rc"
 }
-
 token_json() {
     local t
-    t=$(get token) || die "no session: run pomar-inbox start"
-    is_hex "$t" 64 || die "the stored token is not 64 hex characters: refusing"
+    t=$(get token) || { say "no readable session: run pomar-inbox start"; return 1; }
+    is_hex "$t" 64 || { say "the stored token is not 64 hex characters: refusing"; return 1; }
     printf '{"token":"%s"}' "$t"
 }
+complete_start() {
+    local tok gen held
+    tok=$(jq -er '.token' "$S/start.reply" 2>/dev/null) && is_hex "$tok" 64 || die "start reply lacks a valid token; reply, request ID and admission retained"
+    gen=$(jq -er '.generation | select(type == "number" and . >= 0 and . == floor)' "$S/start.reply" 2>/dev/null) || die "start reply lacks a valid generation; evidence retained"
+    if exists token; then
+        held=$(get token) && [ "$held" = "$tok" ] || die "retained start reply conflicts with the held token; evidence retained, nothing sent"
+    fi
+    # Generation is staged first; token is the local session's commit point.
+    put generation "$gen" || die "cannot store generation; start reply, request ID and admission retained"
+    put token "$tok" || die "cannot store token; start reply, request ID and admission retained"
+    if exists admission; then rm -f "$S/admission" || die "session stored but admission cleanup failed; start reply retained"; fi
+    rm -f "$S/start.reply" "$S/start.err" || die "session stored but start-reply cleanup failed"
+    log "session start ok generation=$gen" || die "session stored but success log failed"
+    say "session generation $gen"
+}
 
 VERB=${1:-}
 case "$VERB" in
 admit)
-    # Rod's act, at his own terminal as rodbot: the one-time code an Operator
-    # revoke printed (#197, condition E) goes from his keyboard to a 0600
-    # file, unechoed, and never through the chat. The next start sends it.
     [ $# = 1 ] && [ -r /dev/tty ] || die "usage: pomar-inbox admit (at a terminal)" 2
-    IFS= read -rs -p "admission code (not shown): " adm </dev/tty; echo >&2
+    IFS= read -rs -p "admission code (not shown): " adm </dev/tty || die "admission read failed: nothing kept"
+    echo >&2
     is_hex "$adm" 32 || die "an admission code is 32 hex characters: nothing kept"
-    put admission "$adm"
-    log "admission code kept for the next start"
+    put admission "$adm" || die "cannot store admission: nothing sent"
+    log "admission code kept for the next start" || die "admission kept but log failed"
     ;;
 start)
     [ $# = 1 ] || die "usage: pomar-inbox start" 2
-    [ -f "$S/token" ] && die "a session is already held here: pomar-inbox end first"
-    # An unfinished start keeps its request id, so its retry creates nothing new.
-    rid=$(get request_id) || { rid=$(hex 32); put request_id "$rid"; }
-    is_hex "$rid" 64 || die "the stored request id is not 64 hex characters: refusing"
+    # Recovery precedes any new send, including when token storage succeeded
+    # but a later cleanup failed. An incomplete reply keeps the old request ID.
+    if exists start.reply; then
+        state_file_ok start.reply || die "start reply is not a regular private file"
+        if jq -e '(.token | type == "string" and test("^[0-9a-f]{64}$")) and (.generation | type == "number" and . >= 0 and . == floor)' "$S/start.reply" >/dev/null 2>&1; then
+            complete_start
+            exit 0
+        fi
+    fi
+    exists token && die "a session is already held here: pomar-inbox end first"
+    if exists request_id; then rid=$(get request_id) || die "cannot read the existing request ID: nothing sent"
+    else
+        rid=$(hex 32) || die "cannot generate a request ID: nothing sent"
+        is_hex "$rid" 64 || die "generated request ID is invalid: nothing sent"
+        put request_id "$rid" || die "cannot store request ID: nothing sent"
+    fi
+    is_hex "$rid" 64 || die "the stored request ID is not 64 hex characters: refusing"
     secrets=$(printf '{"request_id":"%s"}' "$rid")
-    if adm=$(get admission); then
+    if exists admission; then
+        adm=$(get admission) || die "cannot read admission: nothing sent"
         is_hex "$adm" 32 || die "the stored admission code is not 32 hex characters: refusing"
         secrets=$(printf '{"request_id":"%s","admission":"%s"}' "$rid" "$adm")
     fi
-    send "session start" "$secrets" "" --seat "$SEAT" || exit $?
-    tok=$(jq -er '.token' "$S/reply" 2>/dev/null) && is_hex "$tok" 64 || die "session start answered without a 64-hex token"
-    gen=$(jq -er '.generation' "$S/reply" 2>/dev/null) || gen=?
-    put token "$tok"; put generation "$gen"
-    : >"$S/reply"
-    [ -f "$S/admission" ] && rm -f "$S/admission"
-    log "session start ok generation=$gen"
-    say "session generation $gen"
+    send 'session start' "$secrets" '' --seat "$SEAT" || exit $?
+    complete_start
     ;;
 inbox)
     [ $# = 1 ] || die "usage: pomar-inbox inbox" 2
     tj=$(token_json) || exit $?
-    send inbox "$tj" "" || exit $?
+    send inbox "$tj" '' || exit $?
     redact "$(cat "$S/reply")"; echo
     ;;
 ack)
     [ $# = 2 ] && is_word "$2" || die "usage: pomar-inbox ack MESSAGE_ID" 2
     tj=$(token_json) || exit $?
-    send ack "$tj" "" --message-id "$2" || exit $?
-    log "ack $2 ok"
+    send ack "$tj" '' --message-id "$2" || exit $?
+    log "ack $2 ok" || die "ack answered but log failed"
     ;;
 answer)
     [ $# = 4 ] && is_word "$2" && is_word "$3" && [ -f "$4" ] || die "usage: pomar-inbox answer IN_REPLY_TO OPERATION_LABEL BODY_FILE" 2
-    for v in "$(get token)" "$(get request_id)"; do
-        [ -n "$v" ] && grep -qF -f <(printf '%s\n' "$v") -- "$4" && die "the body holds a secret: nothing sent"
+    for v in "$(get token)" "$(get request_id)" "$(get admission)"; do
+        if [ -n "$v" ]; then
+            grep -qF -f <(printf '%s\n' "$v") -- "$4"; rc=$?
+            case "$rc" in 0) die "the body holds a secret: nothing sent" ;; 1) ;; *) die "body inspection failed: nothing sent" ;; esac
+        fi
     done
-    # The operation id is kept per label before the first send, so a retry or
-    # a second run for the same answer reuses it.
-    op=$(get "op.$3") || { op=$(hex 16); put "op.$3" "$op"; }
+    if exists "op.$3"; then op=$(get "op.$3") || die "cannot read the operation ID: nothing sent"
+    else
+        op=$(hex 16) || die "cannot generate an operation ID: nothing sent"
+        is_hex "$op" 32 || die "generated operation ID is invalid: nothing sent"
+        put "op.$3" "$op" || die "cannot store operation ID: nothing sent"
+    fi
+    is_hex "$op" 32 || die "stored operation ID is invalid: nothing sent"
     tj=$(token_json) || exit $?
     send answer "$tj" "$4" --in-reply-to "$2" --operation-id "$op" || exit $?
-    log "answer $2 op=$op ok"
+    log "answer $2 op=$op ok" || die "answer returned but log failed"
     ;;
 end)
     [ $# = 1 ] || die "usage: pomar-inbox end" 2
     tj=$(token_json) || exit $?
-    send "session end" "$tj" "" || exit $?
-    rm -f "$S/token" "$S/request_id" "$S/generation"
-    : >"$S/reply"
-    log "session end ok"
+    send 'session end' "$tj" '' || exit $?
+    rm -f "$S/token" "$S/request_id" "$S/generation" "$S/start.reply" "$S/start.err" || die "session ended remotely but local state cleanup failed"
+    : > "$S/reply" || die "session ended but reply cleanup failed"
+    log "session end ok" || die "session ended but log failed"
     ;;
-*)
-    die "usage: pomar-inbox start | inbox | ack ID | answer ID LABEL FILE | end | admit" 2
-    ;;
+*) die "usage: pomar-inbox start | inbox | ack ID | answer ID LABEL FILE | end | admit" 2 ;;
 esac

````
