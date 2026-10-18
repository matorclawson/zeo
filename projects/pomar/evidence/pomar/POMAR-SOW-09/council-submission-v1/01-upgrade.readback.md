# Pomar council correction packet — part 1/7

Response to #764 comment 5969669866. New draft bytes from local records commit `11a94ec29574d01e95c300b676c4ef314e313b79`. No host execution or clearance. Target remains `72f4b4fe`; order remains review → corrected upgrade → CI-1 v5 → corrected CI-4 → publication.

Full corrected upgrade draft. Focused predecessor diff is part 4; synthetic failures and whole-path checks are parts 5–7.

### File: opP-v12.sh (57621 bytes; SHA-256 8544671b443f58a41fbbd72025b489dab6cdeaabec2f90dc5f142fa21103f109)

````bash
#!/bin/bash
# opP v12: runbook P, steps `keys`, `install` and `upgrade` (elders' ruling r26 section 2.1; POMAR-SOW-04 sections 19 and 22).
# v12 (council #764 5969669866): checked process/connection probes, manager
# identity guarded through the stop, missing-socket blind rollback recorded
# before stopping, and install-record metadata validated before replacement.
# Run with sudo by the operator, on the MacBook, as ONE script:
#   sudo bash opP.sh keys        makes _pomar's read-only deploy keys and prints the .pub files
#   sudo bash opP.sh keys-check  after Rod has added each key read-only: each reads, none may push
#   sudo bash opP.sh keys-undo   moves _pomar's .ssh aside (nothing deleted); Rod removes the keys on GitHub
#   sudo bash opP.sh install      the permanent daemon: group, directories, build at the pin, kernel, base,
#                                 LaunchDaemon; then the readbacks (check) and the concurrency measurement
#   sudo bash opP.sh check        the readbacks again (r22 section 6; the design's P-C tests)
#   sudo bash opP.sh measure      concurrency re-measured as _pomar, twice clean (r12)
#   sudo bash opP.sh reboot       fdesetup authrestart, then nobody logs in
#   sudo bash opP.sh after-reboot the readbacks after the reboot, read over the LAN
#   sudo bash opP.sh undo         stops the daemon; archives the plist, the binaries and the record (nothing deleted)
#   sudo bash opP.sh upgrade      the daemon to the reviewed build NEWPIN, keeping its key and the old build (for rollback);
#                                 then the readbacks in full and the concurrency re-measured at the new class size
#   sudo bash opP.sh rollback     back to the build before the upgrade, from its archive
#   v7 (ruling of 17:21Z): upgrade runs check in full first and stops on any FAIL before building; checks
#   again for live attempts just before the stop; every record write is read back; a build change clears
#   check_ok, reboot_ok and concurrency (check_ok names its pin); the class and budget are asserted;
#   /private/var/pomar goes to 0711.
#   v8 (external adviser, 18:19Z): the record is rewritten only whole and checked (line count, pin,
#   prev_pin, prev_archive, 0644); validation is cleared before the stop; a dead socket is a FAIL in
#   upgrade and a recorded blind rollback in rollback; the control socket is 0600 from the last idle
#   check to the stop; check asserts the class on the new build.
#   v9: v8 with NEWPIN moved to main after #34-#38 (the drain, the named source refusals and reach, the
#   log check, image load, the npm proxy); nothing else changes.
#   v10 (adviser, 2026-09-30 21:10Z §1): after the socket closes, settle waits CTL_SETTLE seconds and until
#   the manager runs no mirror sync, before the last idle check: a start already accepted is admitted and seen.
#   v11 (council, 2026-10-01 23:11Z §1): settle also requires that no connection is open on the control socket
#   (lsof on the manager's own files), so a request on a connection made before the chmod cannot follow the check.
#
# keys:
#   1. checks _pomar (uid 410) exists and has the home B2 gave it, /private/var/pomar/home (_pomar, 0700);
#   2. as _pomar, makes /private/var/pomar/home/.ssh (0700) and, for each private repository Pomar
#      mirrors, one ed25519 key (0600), born there and never copied or printed;
#   3. writes an ssh config with one Host alias per repository (IdentitiesOnly, strict host keys)
#      and pins GitHub's ed25519 host key, checked against both its published fingerprint and a
#      live scan;
#   4. prints each .pub and its fingerprint for Rod to add, read-only, as a deploy key.
# Safe to run again: a key this script made before is kept and reprinted, never replaced.
# Anything in the way that this script did not make stops it before it changes anything.
# Every FAIL counts in the final line and the exit status. Logged to /Users/Shared/zeo-prep/.
set -u
REPOS="zero-employee=rodriveracom/zero-employee zeoconnect=rodriveracom/zeoconnect"
HOMEDIR=/private/var/pomar/home
SSHDIR=$HOMEDIR/.ssh
ARCHBASE=/private/var/pomar-p-archive
GH_KEY='github.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl'
GH_FP='SHA256:+DiY3wvvV6TuJJhbpZisF/zLDA0zPMSvHdkr4UvCOqU'   # GitHub's published ed25519 fingerprint
TS=$(date -u +%Y%m%dT%H%M%SZ)
MODE=${1:-}
LOG=/Users/Shared/zeo-prep/pomar-opP-${MODE:-none}-$TS.log
mkdir -p /Users/Shared/zeo-prep
exec > >(tee -a "$LOG") 2>&1
FAILED=0
say() { printf '%-5s %s\n' "$1" "$2"; }
bad() { say FAIL "$1"; FAILED=1; }
finish() { say DONE "opP $MODE finished (failed=$FAILED). Log: $LOG. Say 'P $MODE done' in the chat, or 'stuck at P $MODE'."; exit $FAILED; }
as_pomar() { sudo -u _pomar -H "$@"; }

case "$MODE" in keys|keys-check|keys-undo|install|check|measure|reboot|after-reboot|undo|upgrade|rollback) ;; *) say FAIL "usage: sudo bash opP.sh keys | keys-check | keys-undo | install | check | measure | reboot | after-reboot | undo | upgrade | rollback"; exit 2 ;; esac
[ "$(id -u)" = 0 ] || { say FAIL "run it with sudo (as shown in the runbook)"; exit 1; }
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { say FAIL "this runs on the MacBook (ENG-UK-0006)"; exit 1; }
[ "$(id -u _pomar 2>/dev/null)" = 410 ] || { say FAIL "_pomar (uid 410) does not exist: B1 makes it; say stuck at P $MODE"; exit 1; }
[ "$(dscl . -read /Users/_pomar NFSHomeDirectory | awk '{print $2}')" = "$HOMEDIR" ] || { say FAIL "_pomar's home is not $HOMEDIR: B2 sets it; run B2 first; say stuck at P $MODE"; exit 1; }
[ "$(stat -f '%Su:%Sg %Lp' "$HOMEDIR" 2>/dev/null)" = "_pomar:_pomar 700" ] || { say FAIL "$HOMEDIR is not _pomar:_pomar 0700; say stuck at P $MODE"; exit 1; }
say INFO "opP $MODE $TS on macOS $(sw_vers -productVersion); $(id _pomar | cut -d' ' -f1-2)"

cfg() {
    for r in $REPOS; do
        n=${r%%=*}
        printf 'Host github-%s\n  HostName github.com\n  User git\n  IdentityFile %s/pomar_%s\n  IdentitiesOnly yes\n  StrictHostKeyChecking yes\n  UserKnownHostsFile %s/known_hosts\n  PasswordAuthentication no\n\n' "$n" "$SSHDIR" "$n" "$SSHDIR"
    done
}

# ---------------------------------------------------------------- keys-undo
if [ "$MODE" = keys-undo ]; then
    [ -d "$SSHDIR" ] || { say INFO "no $SSHDIR: nothing to undo"; finish; }
    A=$ARCHBASE/keys-undo-$TS
    mkdir -p "$A" && chown root:wheel "$ARCHBASE" && chmod 700 "$ARCHBASE" "$A" || { bad "cannot make $A"; finish; }
    mv "$SSHDIR" "$A/ssh" && say OK "moved $SSHDIR to $A/ssh (root-only, nothing deleted)" || bad "could not move $SSHDIR"
    say INFO "Rod: remove each Pomar deploy key on GitHub (Settings, Deploy keys) of: $(for r in $REPOS; do printf '%s ' "${r#*=}"; done)"
    finish
fi

# ---------------------------------------------------------------- keys-check
if [ "$MODE" = keys-check ]; then
    [ -f "$SSHDIR/config" ] || { bad "no $SSHDIR/config: run keys first"; finish; }
    T=$(as_pomar mktemp -d "$HOMEDIR/tmp.pcheck.XXXXXX") || { bad "no temp dir for _pomar"; finish; }
    as_pomar git -C "$T" init -q && as_pomar git -C "$T" -c user.name=pomar-probe -c user.email=probe@invalid commit -q --allow-empty -m probe || bad "cannot make the probe repository"
    for r in $REPOS; do
        n=${r%%=*}; slug=${r#*=}
        # From the probe directory: _pomar cannot read the cwd sudo leaves it in.
        head=$(as_pomar git -C "$T" ls-remote "git@github-$n:$slug.git" HEAD 2>&1)
        if printf '%s' "$head" | grep -qE '^[0-9a-f]{40}[[:space:]]+HEAD$'; then say OK "$slug: _pomar's key reads (HEAD ${head:0:12})"; else bad "$slug: _pomar's key cannot read: $(printf '%s' "$head" | tail -1)"; fi
        # A dry run negotiates with the server, which checks write access, and pushes nothing.
        push=$(as_pomar git -C "$T" push --dry-run "git@github-$n:$slug.git" HEAD:refs/heads/pomar-readonly-probe 2>&1); rc=$?
        if [ $rc -ne 0 ] && printf '%s' "$push" | grep -q 'marked as read only'; then say OK "$slug: a push is refused: the key is read-only ($(printf '%s' "$push" | grep -m1 'marked as read only' | sed 's/^ERROR: //'))"
        elif [ $rc -eq 0 ]; then bad "$slug: the key may WRITE (a dry-run push was accepted): Rod, untick 'Allow write access' on this deploy key"
        else bad "$slug: the dry-run push failed for another reason: $(printf '%s' "$push" | tail -1)"; fi
    done
    rm -rf "$T"
    finish
fi


# ================================================================ v3: the permanent daemon
# install, check, measure, reboot, after-reboot, undo (r26 section 2.2; POMAR-SOW-04 sections 19, 22, 27).
PIN=968e38314590ab6aeba08c640eeb1a45853071ae   # zeroemployeeorg/pomar main, merge of #26 (approved by Rod); make verify GREEN
REPO=https://github.com/zeroemployeeorg/pomar.git
KERNEL_SHA=fb2cfb79eb1ae19447a85d75682d7fa5cfec97e24beb2609a492b806e8072c8d
LABEL=org.zeroemployee.pomar.manager
PLIST=/Library/LaunchDaemons/$LABEL.plist
BIN=/usr/local/libexec/pomar
DATA=/private/var/pomar/data
RUN=/private/var/pomar/run
CTL=$RUN/ctl.sock
RECORD=/private/var/pomar/install-record
MLOG=$HOMEDIR/manager.log
CONC=7
MIRROR_ARGS="-mirror-url zero-employee=git@github-zero-employee:rodriveracom/zero-employee.git -mirror-url zeoconnect=git@github-zeoconnect:rodriveracom/zeoconnect.git"
W=/private/var/tmp/pomar-p-$TS          # this run's scratch (root-only), removed at the end
pe() { sudo -u _pomar -H env HOME="$HOMEDIR" TMPDIR="$HOMEDIR/tmp/" "$@"; }
as_p() { (cd "$HOMEDIR" && pe "$@"); }                  # as _pomar, from a directory it owns
as_r() { (cd /private/tmp && sudo -u rodbot -H "$@"); } # as rodbot, from a directory it can read
rec() { grep -m1 "^$1=" "$RECORD" 2>/dev/null | cut -d= -f2-; }
# recwrite KEY [VALUE]: rewrite the install record without KEY, then with
# KEY=VALUE if a value is given. Validate contents and root:wheel 0644 on a
# unique temporary file before replacement. Return 1 before replacement, or
# 2 if replacement occurred or its outcome is uncertain; never claim that a
# post-replacement verification failure left the old record unchanged.
recwrite() {
    local k=$1 n0 had n1 want kk tmp oldsum newsum got rc metadata
    RECWRITE_PHASE=before
    oldsum=$(cksum < "$RECORD") || return 1
    n0=$(wc -l < "$RECORD" 2>/dev/null | tr -d ' ') && [ -n "$n0" ] || return 1
    had=$(grep -c "^$k=" "$RECORD" 2>/dev/null)
    rc=$?; [ "$rc" -le 1 ] || return 1
    tmp=$(mktemp "$RECORD.new.XXXXXX") || return 1
    grep -v "^$k=" "$RECORD" > "$tmp" 2>/dev/null; rc=$?
    [ "$rc" -le 1 ] || { rm -f "$tmp"; return 1; }
    if [ $# = 2 ]; then
        printf '%s=%s\n' "$k" "$2" >> "$tmp" || { rm -f "$tmp"; return 1; }
        want=$((n0 - had + 1))
        [ "$(grep -c "^$k=" "$tmp")" = 1 ] && [ "$(grep -m1 "^$k=" "$tmp" | cut -d= -f2-)" = "$2" ] || { rm -f "$tmp"; return 1; }
    else want=$((n0 - had)); fi
    n1=$(wc -l < "$tmp" 2>/dev/null | tr -d ' ')
    [ "$n1" = "$want" ] || { rm -f "$tmp"; return 1; }
    for kk in pin prev_pin prev_archive; do
        [ "$kk" = "$k" ] && continue
        [ "$(grep -m1 "^$kk=" "$tmp" | cut -d= -f2-)" = "$(rec "$kk")" ] || { rm -f "$tmp"; return 1; }
    done
    chown root:wheel "$tmp" && chmod 644 "$tmp" || { rm -f "$tmp"; return 1; }
    metadata=$(stat -f '%Su:%Sg %Lp' "$tmp") && [ "$metadata" = 'root:wheel 644' ] || { rm -f "$tmp"; return 1; }
    newsum=$(cksum < "$tmp") || { rm -f "$tmp"; return 1; }
    got=$(cksum < "$RECORD") || { rm -f "$tmp"; return 1; }
    [ "$got" = "$oldsum" ] || { rm -f "$tmp"; return 1; }
    if ! mv "$tmp" "$RECORD"; then
        got=$(cksum < "$RECORD") || got=unreadable
        if [ -f "$tmp" ] && [ "$got" = "$oldsum" ]; then rm -f "$tmp"; return 1; fi
        RECWRITE_PHASE=uncertain
        rm -f "$tmp"
        return 2
    fi
    RECWRITE_PHASE=after
    got=$(cksum < "$RECORD") || return 2
    metadata=$(stat -f '%Su:%Sg %Lp' "$RECORD") || return 2
    [ "$got" = "$newsum" ] && [ "$metadata" = 'root:wheel 644' ] || return 2
}
# setrec KEY VALUE, clrrec KEY: callers stop on any failed write. The diagnostic
# distinguishes a refused replacement from a changed/uncertain record.
setrec() {
    recwrite "$1" "$2" 2>/dev/null
    if [ $? = 0 ] && [ "$(grep -c "^$1=" "$RECORD")" = 1 ] && [ "$(rec "$1")" = "$2" ]; then return 0; fi
    if [ "$RECWRITE_PHASE" = before ]; then bad "the install record did not take $1 (failed before replacement; no replacement performed)"
    else bad "the install record did not take $1 (failed $RECWRITE_PHASE replacement; the record may have changed)"; fi
    return 1
}
clrrec() {
    recwrite "$1" 2>/dev/null
    if [ $? = 0 ] && ! grep -q "^$1=" "$RECORD"; then return 0; fi
    if [ "$RECWRITE_PHASE" = before ]; then bad "the install record did not drop $1 (failed before replacement; no replacement performed)"
    else bad "the install record did not drop $1 (failed $RECWRITE_PHASE replacement; the record may have changed)"; fi
    return 1
}
cdhash() { codesign -dvvv "$1" 2>&1 | awk -F= '/^CDHash=/{print $2}'; }
list() { as_r "$BIN/pomar" attempt list -socket "$CTL" 2>/dev/null; }
state_of() { list | jq -r --arg id "$1" '.[] | select(.attempt == $id) | "\(.state) \(.exit_code // "none") \(.host_condition // "")"'; }
wait_end() { # id deadline_s: waits for a terminal state; prints it
    local t0=$SECONDS s
    while [ $((SECONDS - t0)) -lt "$2" ]; do
        s=$(state_of "$1")
        case "$s" in exited*|stopped*|failed*|lost*|timed-out*) echo "$s"; return 0 ;; esac
        sleep 5
    done
    echo "timeout"; return 1
}

daemon_pid() {
    local out p
    out=$(launchctl print "system/$LABEL" 2>/dev/null) || return 1
    p=$(printf '%s\n' "$out" | awk '/^[[:space:]]*pid = / { if (seen++) exit 1; print $3 }') || return 1
    case "$p" in ''|*[!0-9]*) return 1 ;; esac
    [ "$p" -gt 0 ] || return 1
    printf '%s\n' "$p"
}

# Retain PID and process start time, not merely the launchd label or socket.
# A disappearing/replaced manager invalidates every idle/settle assertion.
capture_manager() {
    local owner command
    STOP_PID=$(daemon_pid) || return 1
    STOP_START=$(ps -o lstart= -p "$STOP_PID") || return 1
    owner=$(ps -o user= -p "$STOP_PID") || return 1
    command=$(ps -o comm= -p "$STOP_PID") || return 1
    [ -n "$STOP_START" ] && [ "${owner//[[:space:]]/}" = _pomar ] && [ "$command" = "$BIN/pomar" ]
}
same_manager() {
    local p start owner command
    p=$(daemon_pid) || { bad "the inspected manager is missing or unreadable"; return 1; }
    start=$(ps -o lstart= -p "$p") || { bad "the inspected manager no longer exists"; return 1; }
    owner=$(ps -o user= -p "$p") && command=$(ps -o comm= -p "$p") || { bad "manager identity inspection failed"; return 1; }
    [ "$p" = "$STOP_PID" ] && [ -n "$start" ] && [ "$start" = "$STOP_START" ] && [ "${owner//[[:space:]]/}" = _pomar ] && [ "$command" = "$BIN/pomar" ] || { bad "the manager changed since inspection; no idle/admission assertion remains valid"; return 1; }
}

# r22 section 6 rules 1-3 for _pomar (SOW-05 section 6): the tools run as _pomar,
# their identity matches the record, and no quarantine tag is on them.
identity() {
    for b in pomar pomar-host; do
        out=$(as_p "$BIN/$b" version 2>&1) && say OK "$b runs as _pomar: $out" || bad "$b does not run as _pomar: $out"
    done
    for b in pomar pomar-host pomar-shim-linux-arm64; do
        s=$(shasum -a 256 "$BIN/$b" | cut -d' ' -f1)
        [ "$s" = "$(rec "sha256_$b")" ] && say OK "$b sha256 matches the install record ($s)" || bad "$b sha256 $s is not the recorded $(rec "sha256_$b")"
        xattr -p com.apple.quarantine "$BIN/$b" >/dev/null 2>&1 && bad "$b carries a quarantine tag" || say OK "$b has no quarantine tag (read, not assumed)"
    done
    for b in pomar pomar-host; do
        c=$(cdhash "$BIN/$b")
        [ -n "$c" ] && [ "$c" = "$(rec "cdhash_$b")" ] && say OK "$b CDHash matches the install record ($c)" || bad "$b CDHash $c is not the recorded $(rec "cdhash_$b")"
    done
}

# The daemon is alive as _pomar, twice a few seconds apart, and its control socket answers.
alive() {
    local p1 p2
    p1=$(daemon_pid); sleep 5; p2=$(daemon_pid)
    if [ -n "$p1" ] && [ "$p1" = "$p2" ] && [ "$(ps -o user= -p "$p2" | tr -d ' ')" = _pomar ]; then
        say OK "the manager runs as _pomar (pid $p2, the same pid 5 s apart)"
    else
        bad "the manager is not alive as _pomar (pids '$p1' '$p2'); last log lines: $(tail -3 "$MLOG" 2>/dev/null | tr '\n' '|')"; return 1
    fi
    as_r "$BIN/pomar" attempt capacity -socket "$CTL" >/dev/null 2>&1 && say OK "the control socket answers rodbot" || { bad "the control socket does not answer rodbot"; return 1; }
}

keyinfo() { # sets PUB and KID from the manager, through the control socket
    k=$(as_r "$BIN/pomar" attempt signing-key -socket "$CTL" 2>&1)
    PUB=$(printf '%s' "$k" | jq -r .public_key 2>/dev/null); KID=$(printf '%s' "$k" | jq -r .key_id 2>/dev/null)
    [ -n "$PUB" ] && [ "$PUB" != null ] && say OK "the manager's public key: id $KID" || { bad "no signing key from the manager: $k"; return 1; }
}

# The gate through the control socket, with its signed result verified and a
# hand-edited copy refused (the design's P-C tests). Used by check and after-reboot.
run_gate() {
    say INFO "--- a start through the control socket: zero-employee's gate (make verify), about 6 minutes"
    id=p-gate-$(date -u +%H%M%S)
    as_r "$BIN/pomar" attempt start -socket "$CTL" -id "$id" -mirror zero-employee -ref main -git -- make verify >/dev/null 2>"$W/start.err" \
        && say OK "started $id as rodbot (the manager synced zero-employee as _pomar over its deploy key)" || { bad "start refused: $(tail -1 "$W/start.err")"; return; }
    owners=""
    t0=$SECONDS
    while [ $((SECONDS - t0)) -lt 1500 ]; do
        o=$(ps -axo user=,args= | awk '/[p]omar-host helper|[c]om.apple.Virtualization.VirtualMachine/ {print $1}' | sort -u | tr '\n' ' ')
        [ -n "$o" ] && case " $owners " in *" $o "*) ;; *) owners="$owners $o" ;; esac
        s=$(state_of "$id"); case "$s" in exited*|stopped*|failed*|lost*|timed-out*) break ;; esac
        sleep 5
    done
    say INFO "$id ended: $s"
    [ "$s" = "exited 0 " ] && say OK "the gate passed (exited 0, no host condition)" || bad "the gate did not pass: $s"
    case "$owners" in *[a-z]*) case "$owners" in *root*|*rodbot*|*riverar*) bad "a helper or VM service ran as:$owners" ;; *) say OK "the helper and the VM service ran as:$owners" ;; esac ;; *) bad "no helper or VM service was seen" ;; esac

    say INFO "--- the signed result"
    as_r curl -sf --unix-socket "$CTL" "http://manager/v1/attempts/$id/result" > "$W/reply.json" && say OK "fetched the result through the control socket" || { bad "no result for $id"; return; }
    [ "$(jq -r .key_id "$W/reply.json")" = "$KID" ] && say OK "the result names the manager's key" || bad "the result names key $(jq -r .key_id "$W/reply.json")"
    v=$("$BIN/pomar" result verify -reply "$W/reply.json" -public-key "$PUB" 2>&1) && say OK "the result verifies: $v" || bad "the result does not verify: $v"
    sed 's/"exit_code":0/"exit_code":1/' "$W/reply.json" > "$W/edited.json"
    cmp -s "$W/reply.json" "$W/edited.json" && bad "the hand edit changed nothing" || {
        "$BIN/pomar" result verify -reply "$W/edited.json" -public-key "$PUB" >/dev/null 2>&1 && bad "a hand-edited result VERIFIED" || say OK "a hand-edited copy (exit_code 0 to 1) fails to verify"; }
    as_r "$BIN/pomar" attempt rm -socket "$CTL" -id "$id" >/dev/null 2>&1 && bad "rodbot deleted a record through the control socket" || say OK "the control socket refuses a delete"
    as_r curl -sf --unix-socket "$CTL" "http://manager/v1/attempts/$id/result" >/dev/null && say OK "the record is still there" || bad "the record is gone"
}

run_check() {
    say INFO "--- readbacks (the design's P-C tests; r22 section 6)"
    identity
    alive || return
    [ "$(stat -f '%Su:%Sg %Lp' "$RUN")" = "_pomar:pomarctl 750" ] && say OK "$RUN is _pomar:pomarctl 0750" || bad "$RUN is $(stat -f '%Su:%Sg %Lp' "$RUN")"
    [ "$(stat -f '%Su:%Sg %Lp' "$CTL")" = "_pomar:pomarctl 660" ] && say OK "$CTL is _pomar:pomarctl 0660" || bad "$CTL is $(stat -f '%Su:%Sg %Lp' "$CTL")"
    [ "$(stat -f '%Su:%Sg %Lp' "$DATA")" = "_pomar:_pomar 700" ] && say OK "$DATA is _pomar:_pomar 0700" || bad "$DATA is $(stat -f '%Su:%Sg %Lp' "$DATA")"
    [ "$(stat -f '%Su %Lp' "$DATA/keys/result-signing.key" 2>/dev/null)" = "_pomar 600" ] && say OK "the signing key is _pomar 0600" || bad "the signing key is not _pomar 0600"
    as_r test -r "$DATA" && bad "rodbot can read the data root" || say OK "rodbot cannot read the data root"
    as_r test -r "$DATA/keys/result-signing.key" && bad "rodbot can read the signing key" || say OK "rodbot cannot read the signing key"
    as_r "$BIN/pomar" attempt list -root "$DATA" >/dev/null 2>&1 && bad "rodbot reached the owner's socket" || say OK "rodbot cannot reach the owner's socket"
    as_r "$BIN/pomar" attempt evict -socket "$CTL" >/dev/null 2>&1 && bad "rodbot evicted caches through the control socket" || say OK "the control socket refuses eviction"
    keyinfo || return
    [ -z "$(rec key_id)" ] && setrec key_id "$KID"
    [ "$KID" = "$(rec key_id)" ] && say OK "the key is the one recorded at install ($KID)" || bad "the key changed: $KID, recorded $(rec key_id)"

    if [ "$(rec pin)" = "$NEWPIN" ]; then check_class; else say INFO "no class assertion for the build $(rec pin): its class is the one install wrote"; fi
    run_gate || return
    [ $FAILED = 0 ] && setrec check_ok "$TS $(rec pin)"   # the build the readbacks passed on
}

run_measure() { # r12: the largest N that runs the class's real gate clean twice; start at 7 as measured by rodbot
    local conc=${MEASURE_CONC:-$(rec class_concurrency)}; conc=${conc:-$CONC}
    say INFO "--- concurrency, re-measured as _pomar: $conc gates at once, twice (r12 section 2); about 15 minutes"
    local clean=0 r i ids s bad_run
    for r in 1 2; do
        ids=""; bad_run=0
        for i in $(seq 1 $conc); do
            id=p-c$r-$i-$(date -u +%H%M%S)
            as_r "$BIN/pomar" attempt start -socket "$CTL" -id "$id" -mirror zero-employee -ref main -git -- make verify >/dev/null 2>"$W/start.err" \
                && ids="$ids $id" || { bad "run $r: start $i refused: $(tail -1 "$W/start.err")"; bad_run=1; }
            sleep 1.2
        done
        e=$(as_r "$BIN/pomar" attempt start -socket "$CTL" -id "p-c$r-extra-$(date -u +%H%M%S)" -mirror zero-employee -ref main -git -- make verify 2>&1 >/dev/null)
        case "$e" in *503*) say OK "run $r: the $((conc + 1))th start is refused: ${e##*refused }" ;; *) bad "run $r: the $((conc + 1))th start was not refused: $e"; bad_run=1 ;; esac
        for id in $ids; do
            s=$(wait_end "$id" 1800)
            [ "$s" = "exited 0 " ] || { bad "run $r: $id ended $s"; bad_run=1; }
        done
        [ $bad_run = 0 ] && { clean=$((clean + 1)); say OK "run $r: all $conc gates exited 0"; }
    done
    if [ $clean = 2 ]; then say OK "concurrency $conc is clean twice as _pomar"; setrec concurrency "$conc clean twice as _pomar, $TS"
    else bad "concurrency $conc was not clean twice as _pomar: the elders set the step down (r12)"; fi
}

# ================================================================ v5: upgrade and rollback
# The elders' ruling of 2026-09-27 §3 item 6 and note r31 §4's three conditions:
# the signing key is kept; the record keeps the old build and rollback returns
# to it; check passes in full after, and concurrency is re-measured because the
# class's resources change.
NEWPIN=72f4b4fe4ea3a311ad6910bf97f0547e664bfe24   # zeroemployeeorg/pomar main after #29-#38 (approved); make verify GREEN
UPGRADE_CLASS_ARGS="-class-name ci-zero-employee -class-vcpu 4 -class-memory-mib 6144 -class-concurrency 3 -class-time-limit 30m -budget-vcpu 12 -budget-memory-gib 24"
UPGRADE_CONC=3   # measured clean twice at 4 vCPU x 6 GiB (POMAR-SOW-04 §34)

# build_pin PIN: a clean clone at PIN, built and signed as install does, into $W/build.
build_pin() {
    B=$W/build; mkdir -p "$B/home" && cd "$B" || { bad "no build dir"; return 1; }
    git clone -q "$REPO" src && git -C src checkout -q "$1" && [ "$(git -C src rev-parse HEAD)" = "$1" ] && [ -z "$(git -C src status --porcelain)" ] && say OK "clean checkout at $1" || { bad "clone or checkout failed"; return 1; }
    export HOME="$B/home" GOCACHE="$B/gocache" GOPATH="$B/gopath" GOTOOLCHAIN=local GOFLAGS=-mod=readonly
    ( cd src && /opt/homebrew/bin/go build -trimpath -o "$B/pomar" ./cmd/pomar ) || { bad "go build failed"; return 1; }
    ( cd src && CGO_ENABLED=0 GOOS=linux GOARCH=arm64 /opt/homebrew/bin/go build -trimpath -ldflags=-s -o "$B/pomar-shim-linux-arm64" ./cmd/pomar-shim ) || { bad "shim build failed"; return 1; }
    file "$B/pomar-shim-linux-arm64" | grep -q "ARM aarch64.*statically linked" && say OK "the shim is a static linux/arm64 binary" || { bad "the shim is not static linux/arm64"; return 1; }
    ( cd src && set -o pipefail && swift build --package-path host --force-resolved-versions 2>&1 | tail -3 ) || { bad "swift build failed"; return 1; }
    HB="$(cd src && swift build --package-path host --show-bin-path)/pomar-host"
    codesign --force --sign - --entitlements src/host/pomar-host.entitlements "$HB" && codesign -d --entitlements - "$HB" 2>/dev/null | grep -q com.apple.security.virtualization && say OK "pomar-host is signed with the Virtualization entitlement" || { bad "signing failed"; return 1; }
    cp "$HB" "$B/pomar-host"
    cd /
}

# write_plist ARGS...: the daemon's plist, as install writes it, with ARGS
# after the fixed ones.
write_plist() {
    local args="" a
    for a in "$BIN/pomar" manager -root "$DATA" -host-bin "$BIN/pomar-host" -kernel-sha256 "$KERNEL_SHA" -shim-bin "$BIN/pomar-shim-linux-arm64" \
        -ctl-socket "$CTL" -sign-results $MIRROR_ARGS "$@"; do args="$args<string>$a</string>"; done
    cat > "$PLIST" <<PL
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>Label</key><string>$LABEL</string>
<key>UserName</key><string>_pomar</string>
<key>GroupName</key><string>_pomar</string>
<key>ProgramArguments</key><array>$args</array>
<key>EnvironmentVariables</key><dict>
<key>HOME</key><string>$HOMEDIR</string>
<key>TMPDIR</key><string>$HOMEDIR/tmp/</string>
<key>PATH</key><string>/usr/bin:/bin:/usr/sbin:/sbin</string>
</dict>
<key>WorkingDirectory</key><string>$HOMEDIR</string>
<key>StandardOutPath</key><string>$MLOG</string>
<key>StandardErrorPath</key><string>$MLOG</string>
<key>RunAtLoad</key><true/>
<key>KeepAlive</key><true/>
</dict></plist>
PL
    chown root:wheel "$PLIST" && chmod 0644 "$PLIST" && plutil -lint "$PLIST" >/dev/null && say OK "plist written and valid" || { bad "plist invalid"; return 1; }
}

# stop_daemon, start_daemon: bootout (or, if launchd no longer has the job
# loaded, nothing to boot out) and wait until no manager from $BIN is left;
# bootstrap and wait for the control socket.
stop_daemon() {
    local p left out rc
    if [ "${STOP_GUARD:-}" = running ]; then same_manager || return 1; fi
    if [ "${STOP_GUARD:-}" = absent ]; then
        if p=$(daemon_pid); then bad "a manager appeared after the rollback inspection; stop refused"; return 1; fi
    fi
    p=$(daemon_pid) || p=
    if out=$(launchctl print "system/$LABEL" 2>/dev/null); then
        if [ "${STOP_GUARD:-}" = running ]; then same_manager || return 1; fi
        if [ "${STOP_GUARD:-}" = absent ] && printf '%s\n' "$out" | grep -qE '^[[:space:]]*pid = '; then bad "a manager appeared before bootout; stop refused"; return 1; fi
        launchctl bootout "system/$LABEL" && say OK "daemon stopped" || { bad "bootout failed"; return 1; }
    else
        rc=$?
        [ "$rc" = 113 ] || { bad "launchd inspection failed (exit $rc); stopped state is unknown"; return 1; }
        [ "${STOP_GUARD:-}" != running ] || { bad "the inspected manager disappeared before bootout"; return 1; }
        say OK "the daemon is not loaded: already stopped"
    fi
    for i in $(seq 1 60); do
        out=$(pgrep -f "^$BIN/pomar manager" 2>/dev/null); rc=$?
        case "$rc" in 0) [ -n "$out" ] || { bad "pgrep returned an empty successful result"; return 1; } ;; 1) out= ;; *) bad "manager-process inspection failed (pgrep exit $rc)"; return 1 ;; esac
        left=$(printf '%s' "$out" | tr '\n' ' ')
        { [ -n "$p" ] && ps -p "$p" >/dev/null 2>&1; } || [ -n "$left" ] || break
        sleep 1
    done
    [ -n "$p" ] && ps -p "$p" >/dev/null 2>&1 && { bad "the manager (pid $p) is still running"; return 1; }
    [ -n "$left" ] && { bad "a manager from $BIN is still running (pid $left)"; return 1; }
    rm -f "$CTL"
    return 0
}
start_daemon() {
    launchctl bootstrap system "$PLIST" && say OK "daemon loaded" || { bad "launchctl bootstrap failed"; return 1; }
    for i in $(seq 1 90); do [ -S "$CTL" ] && break; sleep 1; done
    [ -S "$CTL" ] && say OK "the control socket is up" || { bad "no control socket after 90 s: $(tail -3 "$MLOG" | tr '\n' '|')"; return 1; }
}

# install_bins DIR: the three binaries from DIR, root-owned, and their hashes in the record.
install_bins() {
    install -d -o root -g wheel -m 0755 "$BIN" && install -o root -g wheel -m 0755 "$1/pomar" "$1/pomar-host" "$1/pomar-shim-linux-arm64" "$BIN/" || { bad "install failed"; return 1; }
    for b in pomar pomar-host pomar-shim-linux-arm64; do setrec "sha256_$b" "$(shasum -a 256 "$BIN/$b" | cut -d' ' -f1)" || return 1; done
    for b in pomar pomar-host; do setrec "cdhash_$b" "$(cdhash "$BIN/$b")" || return 1; done
}

RECKEYS="pin sha256_pomar sha256_pomar-host sha256_pomar-shim-linux-arm64 cdhash_pomar cdhash_pomar-host"
TERMINAL='["exited","stopped","failed","lost","timed-out"]'   # an attempt is live unless its state is one of these (ruling of 15:54Z §2.2)

# idle WHEN [pomar]: OK if no attempt is live. Returns 1 if any is, 2 if the
# control socket does not answer. With "pomar", it lists as _pomar, the only
# user that can connect while the socket is closed to pomarctl.
idle() {
    local out live
    if [ "${2:-}" = pomar ]; then out=$(as_p "$BIN/pomar" attempt list -socket "$CTL" 2>/dev/null) || return 2; else out=$(list) || return 2; fi
    [ -n "$out" ] || { say INFO "the control socket does not answer ($1)"; return 2; }
    live=$(printf '%s' "$out" | jq --argjson t "$TERMINAL" '[.[] | select(.state as $s | $t | index($s) | not)] | length')
    [ "$live" = 0 ] && say OK "no attempt is live ($1)" || { bad "$live attempt(s) live ($1): wait until none are, then run this again"; return 1; }
}

# close_ctl, open_ctl: for the window from the last idle check to the stop,
# the control socket is 0600, so no pomarctl member can open a new connection
# (a Unix socket needs write permission to connect). Existing connections and
# mirror syncs must still be inspected by settle before an idle assertion. The new
# manager makes its socket afresh at 0660; open_ctl puts 0660 back when a step
# stops before the daemon does (external adviser's note of 18:19Z §1.4).
close_ctl() {
    chmod 600 "$CTL" && [ "$(stat -f '%Lp' "$CTL")" = 600 ] || { bad "cannot close the control socket to pomarctl"; open_ctl; return 1; }
    as_r "$BIN/pomar" attempt list -socket "$CTL" >/dev/null 2>&1 && { bad "rodbot still reaches the control socket at 0600"; open_ctl; return 1; }
    say OK "the control socket is 0600: pomarctl cannot open new connections; existing connections still require inspection"
}
open_ctl() {
    [ -S "$CTL" ] && chmod 660 "$CTL" && [ "$(stat -f '%Lp' "$CTL")" = 660 ] && say INFO "the control socket is 0660 again: this step stopped before the daemon did"
}

# settle: after the socket closes, let a start already accepted on a connection
# finish being admitted before the last idle check (the adviser's note of
# 2026-09-30 21:10Z §1). The old manager syncs a start's mirror before it takes
# the admission lock, so a flat wait is not enough: it waits at least
# CTL_SETTLE seconds, and until the manager has no git process (a sync) running,
# for at most 10 minutes.
CTL_SETTLE=10
settle() {
    local i children rc files n busy=1
    capture_manager || { bad "no manager was successfully identified for admission inspection"; return 1; }
    STOP_GUARD=running
    sleep "$CTL_SETTLE"
    for i in $(seq 1 120); do
        same_manager || return 1
        children=$(pgrep -P "$STOP_PID" git 2>/dev/null); rc=$?
        case "$rc" in
            0) [ -n "$children" ] || { bad "pgrep returned an empty successful mirror-sync probe"; return 1; } ;;
            1) busy=0; break ;;
            *) bad "mirror-sync inspection failed (pgrep exit $rc)"; return 1 ;;
        esac
        sleep 5
    done
    [ "$busy" = 0 ] || { bad "the manager is still syncing a mirror 10 minutes after the socket closed"; return 1; }
    # No connection may still be open on the control socket. Its mode is
    # checked only when a client connects, so a connection made before the
    # chmod could carry a request after this check. On macOS each accepted
    # connection lists the socket's path in the manager's own files, so the
    # path must appear once, for the listener, and no more (the council's note
    # of 2026-10-01 23:11Z §1).
    for i in $(seq 1 30); do
        same_manager || return 1
        files=$(lsof -a -p "$STOP_PID" -U 2>/dev/null) || { bad "control-connection inspection failed (lsof); partial output proves nothing"; return 1; }
        n=$(printf '%s\n' "$files" | awk -v s="$CTL" '$NF == s { n++ } END { print n+0 }') || return 1
        [ "$n" -gt 0 ] || { bad "the inspected manager has no control listener; admission state is unknown"; return 1; }
        [ "$n" = 1 ] && break
        sleep 1
    done
    [ "$n" = 1 ] || { bad "the control socket still has $((n - 1)) open connection(s) after 30 s: a request on one could be admitted after this check"; return 1; }
    same_manager || return 1
    say OK "no connection is open on the control socket: nothing can be admitted before the stop"
    say OK "no start is mid-admission: ${CTL_SETTLE} s passed, and no mirror sync is running"
}

# clear_validation: the binaries are about to change, so no earlier readback,
# reboot or measurement speaks for them (ruling of 17:21Z §2 item 4). It runs
# before the first binary is replaced (external adviser's note §1.2).
clear_validation() {
    for k in check_ok reboot_ok concurrency; do clrrec "$k" || return 1; done
    say OK "check_ok, reboot_ok and concurrency cleared: the build is about to change"
}

# check_class: the class and budget the manager reports must be the ones this
# step installs (ruling of 17:21Z §2 item 5). run_check calls it on NEWPIN.
check_class() {
    local cap got
    cap=$(as_r "$BIN/pomar" attempt capacity -socket "$CTL" 2>/dev/null)
    got=$(printf '%s' "$cap" | jq -c '{class:.class.name,vcpu:.class.vcpu,memory_bytes:.class.memory_bytes,concurrency:.class.concurrency,time_limit_s:.class.time_limit_s,budget_vcpu:.host.cpu_slots,budget_memory_bytes:.host.memory_bytes,budget:.host.budget}' 2>/dev/null)
    [ "$got" = "$UPGRADE_CLASS_WANT" ] && say OK "the class and budget are as installed: $got" || bad "the class or budget is not as installed: got ${got:-nothing}, want $UPGRADE_CLASS_WANT"
}
UPGRADE_CLASS_WANT='{"class":"ci-zero-employee","vcpu":4,"memory_bytes":6442450944,"concurrency":3,"time_limit_s":1800,"budget_vcpu":12,"budget_memory_bytes":25769803776,"budget":true}'

run_upgrade() {
    [ "$(rec pin)" = "$PIN" ] || { bad "upgrade expects the installed build $PIN; the record says $(rec pin)"; return; }
    say INFO "--- 0. the installed build, before anything changes: the readbacks in full"
    run_check
    [ $FAILED = 0 ] || { say INFO "the installed build did not pass its readbacks: nothing was built or changed"; return; }
    KID0=$KID
    idle "before the build"; case $? in 0) ;; 2) bad "the control socket does not answer: the upgrade stops, nothing changed"; return ;; *) return ;; esac
    say INFO "--- 1. build from a clean clone at $NEWPIN"
    build_pin "$NEWPIN" || return
    say INFO "--- 2. keep the old build: archived, and kept in the record (condition 2)"
    A=$ARCHBASE/build-$PIN
    if [ ! -d "$A" ]; then
        mkdir -p "$A" && chown root:wheel "$ARCHBASE" && chmod 700 "$ARCHBASE" "$A" && cp -p "$BIN/pomar" "$BIN/pomar-host" "$BIN/pomar-shim-linux-arm64" "$A/" && cp -p "$PLIST" "$A/plist" || { bad "cannot archive the old build in $A"; return; }
    fi
    for b in pomar pomar-host pomar-shim-linux-arm64; do [ "$(shasum -a 256 "$A/$b" | cut -d' ' -f1)" = "$(rec "sha256_$b")" ] || { bad "the archived $b is not the recorded build"; return; }; done
    say OK "the old build ($PIN) is archived in $A, its hashes checked"
    for k in $RECKEYS; do setrec "prev_$k" "$(rec "$k")" || return; done
    setrec prev_archive "$A" || return
    say OK "the record keeps the old build: prev_pin=$(rec prev_pin), each key read back"
    say INFO "--- 3. replace: close the socket, stop the daemon, install the new build, write the plist, start it"
    close_ctl || return
    settle || { open_ctl; return; }
    same_manager || { open_ctl; return; }
    idle "just before the daemon stops" pomar; case $? in 0) ;; 2) bad "the control socket does not answer: the upgrade stops before the daemon does"; open_ctl; return ;; *) open_ctl; return ;; esac
    same_manager || { open_ctl; return; }
    clear_validation || { open_ctl; return; }
    UP_T=$(date -u +%Y-%m-%dT%H:%M:%S)
    stop_daemon || { open_ctl; return; }
    install_bins "$W/build" || { say INFO "the record is not what was installed: run rollback"; return; }
    { setrec pin "$NEWPIN" && setrec upgraded "$TS" && setrec class_concurrency "$UPGRADE_CONC"; } || { say INFO "the record is not what was installed: run rollback"; return; }
    P0=$(dirname "$DATA")
    chmod 711 "$P0" && [ "$(stat -f '%Lp' "$P0")" = 711 ] && say OK "$P0 is 0711: others pass through to run/, and cannot list it" || bad "$P0 is $(stat -f '%Lp' "$P0"), not 0711"
    write_plist $UPGRADE_CLASS_ARGS || return
    start_daemon || { say INFO "the new build did not start: the old build is archived and recorded; run rollback"; return; }
    say INFO "--- 4. the base re-verify at the manager's start (#27)"
    bv=$(grep '"event":"base-verified"' "$DATA/manager/events.jsonl" 2>/dev/null | tail -1)
    if [ -n "$bv" ] && [ ! "$(printf '%s' "$bv" | jq -r .time | cut -c1-19)" \< "$UP_T" ]; then
        say OK "the base was re-verified at the manager's start: $(printf '%s' "$bv" | jq -c '{time,detail}')"
    else
        bad "no base-verified event since the upgrade's start ($UP_T): $(grep '"event":"base-verify-failed"' "$DATA/manager/events.jsonl" 2>/dev/null | tail -1 | jq -c '{time,detail}' 2>/dev/null)"
    fi
    say INFO "--- 5. the readbacks in full, with the class and budget asserted (condition 3), and the key kept (condition 1)"
    run_check
    [ "$KID" = "$KID0" ] && say OK "the key is unchanged across the upgrade ($KID0) (condition 1)" || bad "the key changed across the upgrade: $KID, before $KID0"
    [ $FAILED = 0 ] && { MEASURE_CONC=$UPGRADE_CONC; run_measure; } || say INFO "the measurement is skipped until the readbacks pass; rollback returns to $PIN"
}

run_rollback() {
    A=$(rec prev_archive)
    [ -n "$(rec prev_pin)" ] && [ -d "$A" ] || { bad "nothing to roll back to: the record has no earlier build"; return; }
    say INFO "--- rollback to $(rec prev_pin), from $A"
    for b in pomar pomar-host pomar-shim-linux-arm64; do [ "$(shasum -a 256 "$A/$b" | cut -d' ' -f1)" = "$(rec "prev_sha256_$b")" ] || { bad "the archived $b does not match the recorded earlier build"; return; }; done
    [ $FAILED = 0 ] || return
    local job rc
    STOP_GUARD=absent
    job=$(launchctl print "system/$LABEL" 2>/dev/null); rc=$?
    case "$rc" in 0|113) ;; *) bad "launchd inspection failed; rollback stopped before any daemon stop"; return ;; esac
    if [ "$rc" = 0 ]; then
        if capture_manager; then
            STOP_GUARD=running
            if [ -S "$CTL" ]; then
                close_ctl || return
                settle || { open_ctl; return; }
                same_manager || { open_ctl; return; }
                idle "before the rollback stops the daemon" pomar
                case $? in
                    1) open_ctl; return ;;
                    2) say INFO "control socket unavailable: workload state is unknown; adopted blind rollback goes ahead only after its record is durable"
                       setrec rolled_back_blind "$TS" || { open_ctl; return; } ;;
                esac
                same_manager || { open_ctl; return; }
            else
                say INFO "manager runs but control socket pathname is absent: workload state is unknown, not evidence of no work (rolled_back_blind)"
                setrec rolled_back_blind "$TS" || return
            fi
        else
            # A loaded job with no PID can be the failed new build. A PID we
            # could not identify safely is not treated as a stopped manager.
            printf '%s\n' "$job" | grep -qE '^[[:space:]]*pid = ' && { bad "rollback manager identity could not be verified"; return; }
            say INFO "loaded job has no manager PID: workload state cannot be listed (rolled_back_blind)"
            setrec rolled_back_blind "$TS" || return
        fi
    fi
    clear_validation || { open_ctl; return; }
    stop_daemon || { open_ctl; return; }
    install -o root -g wheel -m 0755 "$A/pomar" "$A/pomar-host" "$A/pomar-shim-linux-arm64" "$BIN/" || { bad "install failed"; return; }
    cp -p "$A/plist" "$PLIST" && chown root:wheel "$PLIST" && chmod 0644 "$PLIST" || { bad "cannot restore the plist"; return; }
    for k in $RECKEYS; do setrec "$k" "$(rec "prev_$k")" || return; done
    { setrec class_concurrency "$CONC" && setrec rolled_back "$TS"; } || return
    start_daemon || { say INFO "the earlier build did not start: its log is $MLOG; tell the elders"; return; }
    identity; alive; keyinfo && { [ "$KID" = "$(rec key_id)" ] && say OK "the key is unchanged ($KID)" || bad "the key changed"; }
    say INFO "--- the readbacks in full on the earlier build"
    run_check
}

v3_main() {
if [ "$MODE" = undo ]; then
    A=$ARCHBASE/undo-$TS
    mkdir -p "$A" && chown root:wheel "$ARCHBASE" && chmod 700 "$ARCHBASE" "$A" || { bad "cannot make $A"; finish; }
    if launchctl print "system/$LABEL" >/dev/null 2>&1; then launchctl bootout "system/$LABEL" && say OK "daemon stopped" || bad "bootout failed"; fi
    [ -e "$PLIST" ] && { mv "$PLIST" "$A/" && say OK "plist moved to $A" || bad "could not move the plist"; }
    [ -e "$BIN" ] && { mv "$BIN" "$A/bin" && say OK "binaries moved to $A/bin" || bad "could not move $BIN"; }
    [ -e "$RECORD" ] && { mv "$RECORD" "$A/" && say OK "install record moved to $A" || bad "could not move the record"; }
    say INFO "kept, for the elders to rule on (nothing deleted): $DATA (with the signing key), $RUN, the group pomarctl, _pomar's keys"
    finish
fi

[ -d "$SSHDIR" ] && [ -f "$SSHDIR/config" ] || { bad "_pomar has no deploy keys: run keys and keys-check first"; finish; }
command -v jq >/dev/null || { bad "jq is missing (/usr/bin/jq)"; finish; }
mkdir -p "$W" && chmod 700 "$W" || { bad "no scratch dir"; finish; }
trap 'rm -rf "$W"' EXIT

if [ "$MODE" = upgrade ]; then run_upgrade; finish; fi
if [ "$MODE" = rollback ]; then run_rollback; finish; fi

if [ "$MODE" = check ] || [ "$MODE" = measure ]; then
    case "$(rec pin)" in "$PIN"|"$NEWPIN") ;; *) bad "nothing installed at $PIN or $NEWPIN: run install"; finish ;; esac
    if [ "$MODE" = check ]; then run_check; else run_measure; fi
    finish
fi

if [ "$MODE" = reboot ]; then
    ck=$(rec check_ok); [ -n "$ck" ] && [ "${ck#* }" = "$(rec pin)" ] || { bad "the readbacks have not passed on the installed build $(rec pin) (check_ok: ${ck:-none}): run check first"; finish; }
    setrec reboot_requested "$(date -u +%s)"
    say INFO "the MacBook restarts now without asking for the FileVault password at boot (fdesetup authrestart)."
    say INFO "nobody logs in. Wait 3 minutes, then paste the after-reboot line on your iMac."
    fdesetup authrestart && say OK "restarting" || bad "fdesetup authrestart failed (FileVault must be on; the password asked is riverar's)"
    finish
fi

if [ "$MODE" = after-reboot ]; then
    req=$(rec reboot_requested); boot=$(sysctl -n kern.boottime | sed 's/^{ sec = \([0-9]*\),.*/\1/')
    [ -n "$req" ] && [ "$boot" -gt "$req" ] && say OK "the Mac rebooted after the request ($(date -r "$boot"))" || { bad "no reboot since the request (boot $boot, request $req)"; finish; }
    [ "$(stat -f %Su /dev/console)" = root ] && say OK "nobody is logged in at the console" || say INFO "someone is logged in at the console: $(stat -f %Su /dev/console) (the test wants nobody)"
    identity; alive; keyinfo && { [ "$KID" = "$(rec key_id)" ] && say OK "the key is unchanged across the reboot ($KID)" || bad "the key changed across the reboot"; }
    say INFO "the daemon's launchd run count: $(launchctl print "system/$LABEL" 2>/dev/null | awk '/^[[:space:]]*runs = /{print $3; exit}') (1 means it started once, at boot, and never restarted)"
    bv=$(grep '"event":"base-verified"' "$DATA/manager/events.jsonl" 2>/dev/null | tail -1)
    if [ -n "$bv" ] && [ "$(printf '%s' "$bv" | jq -r '.time' | cut -c1-19 | tr 'T' ' ')" \> "$(date -u -r "$boot" '+%Y-%m-%d %H:%M:%S')" ]; then
        say OK "the base was re-verified at the manager's start after the boot: $(printf '%s' "$bv" | jq -c '{time,detail}')"
    else
        say INFO "no base re-verify at the manager's start: that is #27, merged on main after the installed build ($PIN); the installed build verifies a base on its first use after a boot"
    fi
    say INFO "--- a gate through the control socket after the reboot, with nobody logged in"
    run_gate
    say INFO "R-39 section 5, the SSH line after the cold boot (sshd's effective settings):"
    for u in rodbot riverar; do say SSH "$u: $(sshd -T -C "user=$u,host=eng-uk-0006.local,addr=127.0.0.1" 2>/dev/null | grep -E '^(passwordauthentication|kbdinteractiveauthentication|authenticationmethods) ' | tr '\n' ' ')"; done
    say INFO "the tailnet comes back only after someone logs in (r24 section 3.3): this was read over the LAN"
    [ $FAILED = 0 ] && setrec reboot_ok "$TS"
    finish
fi

# ---------------------------------------------------------------- install
if [ -n "$(rec pin)" ]; then
    [ "$(rec pin)" = "$PIN" ] || { bad "a different build ($(rec pin)) is installed: upgrading is not in this version"; finish; }
    say OK "already installed at $PIN: going straight to the readbacks and the measurement"
else
    for p in "$BIN" "$PLIST"; do [ -e "$p" ] && { bad "$p exists but this script did not install it: it will not touch it"; finish; }; done
    case "$PIN" in [0-9a-f]*) [ ${#PIN} = 40 ] || { bad "the pin is not a full commit"; finish; } ;; *) bad "no pin"; finish ;; esac
    [ -x /opt/homebrew/bin/go ] || { bad "Go is not at /opt/homebrew/bin/go"; finish; }
    say INFO "--- 1. the group pomarctl (gid in 410-419), with rodbot its only member"
    gid=$(dscl . -read /Groups/pomarctl PrimaryGroupID 2>/dev/null | awk '{print $2}')
    if [ -z "$gid" ]; then
        for g in 411 412 413 414 415 416 417 418 419; do
            [ -z "$(dscl . -search /Groups PrimaryGroupID $g 2>/dev/null)" ] && [ -z "$(dscl . -search /Users UniqueID $g 2>/dev/null)" ] && { gid=$g; break; }
        done
        [ -n "$gid" ] || { bad "no free id in 411-419"; finish; }
        dseditgroup -o create -i "$gid" -r "Pomar control socket" pomarctl && say OK "made the group pomarctl, gid $gid" || { bad "could not make pomarctl"; finish; }
    fi
    [ "$gid" -ge 410 ] && [ "$gid" -le 419 ] || { bad "pomarctl has gid $gid, outside 410-419"; finish; }
    dseditgroup -o checkmember -m rodbot pomarctl >/dev/null 2>&1 || { dseditgroup -o edit -a rodbot -t user pomarctl && say OK "rodbot added to pomarctl" || { bad "could not add rodbot"; finish; }; }
    members=$(dscl . -read /Groups/pomarctl GroupMembership 2>/dev/null | cut -d: -f2 | xargs)
    [ "$members" = rodbot ] && say OK "pomarctl's only member is rodbot" || { bad "pomarctl's members are: $members"; finish; }
    dscacheutil -flushcache
    say INFO "--- 2. the data root and the socket directory"
    for d in "$DATA:_pomar:_pomar:700" "$RUN:_pomar:pomarctl:750" "$HOMEDIR/tmp:_pomar:_pomar:700"; do
        p=${d%%:*}; want=$(echo "${d#*:}" | awk -F: '{print $1":"$2" "$3}')
        if [ -e "$p" ]; then [ "$(stat -f '%Su:%Sg %Lp' "$p")" = "$want" ] || { bad "$p exists as $(stat -f '%Su:%Sg %Lp' "$p"), not $want"; finish; }
        else install -d -o "$(echo "$want" | cut -d: -f1)" -g "$(echo "$want" | cut -d: -f2 | cut -d' ' -f1)" -m "${want##* }" "$p" || { bad "cannot make $p"; finish; }; fi
        say OK "$p is $want"
    done
    say INFO "--- 3. build from a clean clone at $PIN, install root-owned"
    B=$W/build; mkdir -p "$B/home" && cd "$B" || { bad "no build dir"; finish; }
    git clone -q "$REPO" src && git -C src checkout -q "$PIN" && [ "$(git -C src rev-parse HEAD)" = "$PIN" ] && [ -z "$(git -C src status --porcelain)" ] && say OK "clean checkout at $PIN" || { bad "clone or checkout failed"; finish; }
    export HOME="$B/home" GOCACHE="$B/gocache" GOPATH="$B/gopath" GOTOOLCHAIN=local GOFLAGS=-mod=readonly
    ( cd src && /opt/homebrew/bin/go build -trimpath -o "$B/pomar" ./cmd/pomar ) || { bad "go build failed"; finish; }
    ( cd src && CGO_ENABLED=0 GOOS=linux GOARCH=arm64 /opt/homebrew/bin/go build -trimpath -ldflags=-s -o "$B/pomar-shim-linux-arm64" ./cmd/pomar-shim ) || { bad "shim build failed"; finish; }
    file "$B/pomar-shim-linux-arm64" | grep -q "ARM aarch64.*statically linked" && say OK "the shim is a static linux/arm64 binary" || { bad "the shim is not static linux/arm64"; finish; }
    ( cd src && set -o pipefail && swift build --package-path host --force-resolved-versions 2>&1 | tail -3 ) || { bad "swift build failed"; finish; }
    HB="$(cd src && swift build --package-path host --show-bin-path)/pomar-host"
    codesign --force --sign - --entitlements src/host/pomar-host.entitlements "$HB" && codesign -d --entitlements - "$HB" 2>/dev/null | grep -q com.apple.security.virtualization && say OK "pomar-host is signed with the Virtualization entitlement" || { bad "signing failed"; finish; }
    install -d -o root -g wheel -m 0755 "$BIN" && install -o root -g wheel -m 0755 "$B/pomar" "$HB" "$B/pomar-shim-linux-arm64" "$BIN/" || { bad "install failed"; finish; }
    : > "$RECORD" && chmod 644 "$RECORD"
    setrec pin "$PIN"; setrec installed "$TS"
    for b in pomar pomar-host pomar-shim-linux-arm64; do setrec "sha256_$b" "$(shasum -a 256 "$BIN/$b" | cut -d' ' -f1)" || finish; done
    for b in pomar pomar-host; do setrec "cdhash_$b" "$(cdhash "$BIN/$b")" || finish; done
    say INFO "install record: $(tr '\n' ' ' < "$RECORD")"
    cd /
    say INFO "--- 4. as _pomar: the data root, the pinned kernel, the base (the base takes a few minutes)"
    as_p "$BIN/pomar" venue init -root "$DATA" >/dev/null && say OK "venue init" || { bad "venue init failed"; finish; }
    k=$(as_p "$BIN/pomar" smoke fetch-kernel -root "$DATA" -host-bin "$BIN/pomar-host" 2>&1)
    printf '%s\n' "$k" | grep -q "kernel_sha256=$KERNEL_SHA" && say OK "the kernel matches its pin" || { bad "the kernel does not match its pin: $(printf '%s' "$k" | tail -2)"; finish; }
    as_p "$BIN/pomar" base build -root "$DATA" -host-bin "$BIN/pomar-host" > "$W/base.log" 2>&1 && say OK "the base is built: $(tail -1 "$W/base.log")" || { bad "base build failed: $(tail -2 "$W/base.log")"; finish; }
    say INFO "--- 5. the LaunchDaemon $LABEL as _pomar"
    args=""
    for a in "$BIN/pomar" manager -root "$DATA" -host-bin "$BIN/pomar-host" -kernel-sha256 "$KERNEL_SHA" -shim-bin "$BIN/pomar-shim-linux-arm64" \
        -class-concurrency "$CONC" -ctl-socket "$CTL" -sign-results $MIRROR_ARGS; do args="$args<string>$a</string>"; done
    cat > "$PLIST" <<PL
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>Label</key><string>$LABEL</string>
<key>UserName</key><string>_pomar</string>
<key>GroupName</key><string>_pomar</string>
<key>ProgramArguments</key><array>$args</array>
<key>EnvironmentVariables</key><dict>
<key>HOME</key><string>$HOMEDIR</string>
<key>TMPDIR</key><string>$HOMEDIR/tmp/</string>
<key>PATH</key><string>/usr/bin:/bin:/usr/sbin:/sbin</string>
</dict>
<key>WorkingDirectory</key><string>$HOMEDIR</string>
<key>StandardOutPath</key><string>$MLOG</string>
<key>StandardErrorPath</key><string>$MLOG</string>
<key>RunAtLoad</key><true/>
<key>KeepAlive</key><true/>
</dict></plist>
PL
    chown root:wheel "$PLIST" && chmod 0644 "$PLIST" && plutil -lint "$PLIST" >/dev/null && say OK "plist written and valid" || { bad "plist invalid"; finish; }
    launchctl bootstrap system "$PLIST" && say OK "daemon loaded" || { bad "launchctl bootstrap failed"; finish; }
    for i in $(seq 1 60); do [ -S "$CTL" ] && break; sleep 1; done
    [ -S "$CTL" ] && say OK "the control socket is up" || { bad "no control socket after 60 s: $(tail -3 "$MLOG" | tr '\n' '|')"; finish; }
fi
run_check
[ $FAILED = 0 ] && run_measure || say INFO "the measurement is skipped until the readbacks pass"
finish
}

[ "$MODE" = keys ] || v3_main

# ---------------------------------------------------------------- keys
# GitHub's host key, pinned: the literal above must carry the published
# fingerprint, and a live scan must show the same key.
pinfp=$(printf '%s\n' "$GH_KEY" | ssh-keygen -lf - 2>/dev/null | awk '{print $2}')
[ "$pinfp" = "$GH_FP" ] && say OK "the pinned GitHub host key has the published fingerprint $GH_FP" || { bad "the pinned GitHub host key's fingerprint is $pinfp, not $GH_FP"; finish; }
live=$(ssh-keyscan -t ed25519 github.com 2>/dev/null | grep -v '^#' | head -1)
[ "$live" = "$GH_KEY" ] && say OK "a live scan of github.com shows the pinned key" || { bad "a live scan of github.com does not show the pinned key: [$live]"; finish; }

# Anything already in .ssh must be what this script makes; otherwise stop before changing anything.
if [ -e "$SSHDIR" ]; then
    [ "$(stat -f '%Su:%Sg %Lp' "$SSHDIR")" = "_pomar:_pomar 700" ] || { bad "$SSHDIR exists and is not _pomar:_pomar 0700; this run will not touch it"; finish; }
    for f in "$SSHDIR"/* "$SSHDIR"/.[!.]*; do
        [ -e "$f" ] || continue
        b=${f##*/}; ok=no
        [ "$b" = config ] || [ "$b" = known_hosts ] && ok=yes
        for r in $REPOS; do n=${r%%=*}; [ "$b" = "pomar_$n" ] || [ "$b" = "pomar_$n.pub" ] && ok=yes; done
        [ $ok = yes ] || { bad "$f is not one of this script's files; this run will not touch $SSHDIR"; finish; }
    done
    if [ -e "$SSHDIR/config" ] && [ "$(cat "$SSHDIR/config")" != "$(cfg)" ]; then bad "$SSHDIR/config differs from what this script writes; this run will not touch it"; finish; fi
    if [ -e "$SSHDIR/known_hosts" ] && [ "$(cat "$SSHDIR/known_hosts")" != "$GH_KEY" ]; then bad "$SSHDIR/known_hosts differs from the pinned key; this run will not touch it"; finish; fi
    say OK "$SSHDIR holds only this script's files"
else
    as_pomar mkdir -m 700 "$SSHDIR" && say OK "made $SSHDIR (_pomar, 0700)" || { bad "cannot make $SSHDIR"; finish; }
fi

if [ ! -e "$SSHDIR/known_hosts" ]; then
    printf '%s\n' "$GH_KEY" | as_pomar tee "$SSHDIR/known_hosts" >/dev/null && chmod 644 "$SSHDIR/known_hosts" && say OK "pinned GitHub's host key in known_hosts" || bad "cannot write known_hosts"
fi
if [ ! -e "$SSHDIR/config" ]; then
    cfg | as_pomar tee "$SSHDIR/config" >/dev/null && chmod 600 "$SSHDIR/config" && say OK "wrote the ssh config: one Host alias per repository" || bad "cannot write the ssh config"
fi

for r in $REPOS; do
    n=${r%%=*}; slug=${r#*=}; k=$SSHDIR/pomar_$n
    if [ -e "$k" ]; then
        [ -e "$k.pub" ] && [ "$(stat -f '%Su %Lp' "$k")" = "_pomar 600" ] || { bad "$k exists without its .pub, or is not _pomar 0600"; continue; }
        [ "$(as_pomar ssh-keygen -y -f "$k" | cut -d' ' -f1-2)" = "$(cut -d' ' -f1-2 "$k.pub")" ] || { bad "$k.pub does not match $k"; continue; }
        say OK "$slug: kept the key made by an earlier run"
    else
        as_pomar ssh-keygen -q -t ed25519 -N '' -C "pomar _pomar read-only mirror of $slug" -f "$k" && say OK "$slug: made its key as _pomar" || { bad "$slug: ssh-keygen failed"; continue; }
    fi
done

say INFO "--- readback"
[ "$(stat -f '%Su:%Sg %Lp' "$SSHDIR")" = "_pomar:_pomar 700" ] && say OK "$SSHDIR is _pomar:_pomar 0700" || bad "$SSHDIR mode or owner is wrong"
for r in $REPOS; do
    n=${r%%=*}; k=$SSHDIR/pomar_$n
    [ "$(stat -f '%Su %Lp' "$k" 2>/dev/null)" = "_pomar 600" ] && say OK "pomar_$n is _pomar 0600" || bad "pomar_$n is not _pomar 0600"
done
sudo -u rodbot test -r "$SSHDIR/pomar_zero-employee" 2>/dev/null && bad "rodbot can read a private key" || say OK "rodbot cannot read the private keys"

say INFO "--- Rod's act: add each key below on GitHub, READ-ONLY"
say INFO "For each: the repository's Settings, Deploy keys, Add deploy key. Title 'pomar _pomar'. Paste the key line. Leave 'Allow write access' UNTICKED."
for r in $REPOS; do
    n=${r%%=*}; slug=${r#*=}
    echo
    say KEY "https://github.com/$slug/settings/keys/new"
    say FP "$(ssh-keygen -lf "$SSHDIR/pomar_$n.pub" | awk '{print $2}')"
    cat "$SSHDIR/pomar_$n.pub"
done
echo
say INFO "Then run: sudo bash opP.sh keys-check"
finish

````
