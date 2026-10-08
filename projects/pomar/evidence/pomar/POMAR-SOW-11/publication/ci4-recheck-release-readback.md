**Upgrade passed; CI-1 passed; CI-4 membership applied, verification pending corrected signing-key access probe.**

Following [the council's exact correction clearance](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5970924527), v6 changes only the version note and zero-byte opening probe. The operator's full transcript is preserved from comment 5970907355. No upgrade, account creation or membership undo is repeated. Codex has not executed an administrative host action.

<details>
<summary>Cleared operator recheck — run as riverar on ENG-UK-0006</summary>

This verifies all three retained companion files and runs **check**, changing no account or membership. If it passes, CI-4 closes and ZEO-RT proceeds to its first publication without another council approval. A nonzero result holds publication and retains the actual receipt.

```bash
/usr/bin/sudo /bin/bash --noprofile --norc -c '
  [ "${SUDO_USER:-}" = riverar ] || { echo "Run as riverar with sudo"; exit 1; }
  cd "/Users/rodbot/zeo/code/pomar-recovery-20261003/operator-ci4-recheck-20261003" || exit 1
  [ "$(/usr/bin/shasum -a 256 SHA256SUMS)" = "ad43ead3e8383c622cbb4be5f1a9f1b4b0119eca3dd3f0e59cf592fe1f37a823  SHA256SUMS" ] || exit 1
  /usr/bin/shasum -a 256 -c SHA256SUMS || exit 1
  /bin/bash --noprofile --norc ./opCI4-v6.sh check
'
```

</details>

<details>
<summary>Exact new hashes and actual native macOS tests — six passed</summary>

Manifest SHA-256: `ad43ead3e8383c622cbb4be5f1a9f1b4b0119eca3dd3f0e59cf592fe1f37a823`.

```text
92af549406208e0ce89ee7df4dde90bca857d686fa0270144a41d35c91863a95  opCI4-v6.sh
e08413b2a46d2abc565e881d0707aa63cd8f2e0361a024f58faae58fd198aadd  ci1-v5-readonly.sh
ecf1f61a1252194beb7c89c906e34e254568b972170f7d6e8ca4fc52d2cbfb64  zci1-account-v5.sh
PASS readable target is rejected as an access boundary
PASS actual macOS shell permission denial accepted
PASS readable open consumes and prints no bytes
PASS actual predecessor utility reproduces platform error
PASS missing target rejected
PASS unsupported utility rejected rather than counted as denial
DONE native macOS probe tests 6 passed
```

Tests extracted the actual v6 probe and `denied()` classifier, then ran `/bin/sh` against owned synthetic files as uid 503 on macOS. No actual signing key was opened. The readable file is rejected as proof of denial; mode-000 file produces the real Permission denied diagnostic. Missing-target and unsupported-command errors remain failures. All three release scripts and the run line pass `bash -n`. The initial test harness stopped at the expected nonzero open because it accidentally enabled errexit; its partial receipt is retained. The corrected harness matches CI-4's existing no-errexit classification and all six checks pass. Permanent and development managers both report live 0 after the completed measurement.

</details>

<details>
<summary>Exact v5 to v6 diff</summary>

```diff
--- operator-release-20261003/opCI4-v5.sh	2026-10-03 16:17:54
+++ operator-ci4-recheck-20261003/opCI4-v6.sh	2026-10-03 17:17:24
@@ -1,5 +1,7 @@
 #!/bin/bash
-# opCI4 v5: CI-4, POMAR's grant: zeo-ci (ZEO-RT's CI controller account, made
+# opCI4 v6: CI-4, POMAR's grant: zeo-ci (ZEO-RT's CI controller account, made
+# v6 (#764 5970924527): the cleared macOS-compatible signing-key probe opens
+# file descriptor 3 without reading or printing bytes; use check after v5 grant.
 # v5 (#764 5969669866): revalidate the complete cleared CI-1 v5 baseline,
 # including sudo/access policy, through the pinned read-only adapter. Supply
 # ci1-v5-readonly.sh and unchanged zci1-account-v5.sh beside this script.
@@ -136,10 +138,10 @@
     # Access, told apart from a probe that failed (the council's note of
     # 2026-10-02 05:57Z §2): each target exists, as root; commands do run as
     # zeo-ci; and only an exact "Permission denied" counts as no access. The
-    # key is opened for 0 bytes, so nothing of it is ever read.
+    # key is opened on descriptor 3 without reading or printing any bytes.
     as_ci /usr/bin/true || { bad "nothing runs as $U: the access readbacks below would prove nothing"; return 1; }
     denied "list the data root" /bin/ls "$DATA"
-    denied "open the signing key" /usr/bin/head -c 0 "$DATA/keys/result-signing.key"
+    denied "open the signing key" /bin/sh -c 'exec 3<"$1"' sh "$DATA/keys/result-signing.key"
     denied "list $P0" /bin/ls "$P0"
 }
 
```

</details>

<details>
<summary>Full corrected opCI4-v6.sh bytes</summary>

```bash
#!/bin/bash
# opCI4 v6: CI-4, POMAR's grant: zeo-ci (ZEO-RT's CI controller account, made
# v6 (#764 5970924527): the cleared macOS-compatible signing-key probe opens
# file descriptor 3 without reading or printing bytes; use check after v5 grant.
# v5 (#764 5969669866): revalidate the complete cleared CI-1 v5 baseline,
# including sudo/access policy, through the pinned read-only adapter. Supply
# ci1-v5-readonly.sh and unchanged zci1-account-v5.sh beside this script.
# by CI-1) joins pomarctl, the group of Pomar's control socket. Elders' notes
# r16 §3 and r26 §2.2; ruling of 2026-09-27 17:21Z §2 item 2 and §3 (the drain
# first); POMAR-SOW-04 §49.
# Run with sudo by the operator, on the MacBook, as ONE script:
#   sudo bash opCI4.sh grant   zeo-ci joins pomarctl, then the readbacks
#   sudo bash opCI4.sh check   the readbacks again, changing nothing
#   sudo bash opCI4.sh undo    zeo-ci leaves pomarctl, then the readbacks
#
# grant refuses, changing nothing, unless:
#   - zeo-ci passes the exact pinned CI-1 v5 account, home, group, sudo and
#     access checks; sensitive-group lookups additionally remain fail-closed;
#   - the permanent daemon runs the upgraded build (the install record's pin
#     is UPGRADED, check_ok names it) and its capacity reports a drain state:
#     the drain is a precondition of a second submitter;
#   - pomarctl's only member is rodbot.
# The readbacks, as zeo-ci, each told apart by its answer: it reaches the
# control socket (capacity) and ci-zero-employee's validation; in this
# single-class deployment another class answers "no job class" (the
# configuration, not caller-specific authorisation); drain and evict are
# unavailable through the control API (404); and it
# cannot reach the owner's socket, read the data root or the signing key, or
# list /private/var/pomar. Nothing here makes, reads or moves a key or a token.
# Every FAIL counts in the final line and the exit status. Logged to /Users/Shared/zeo-prep/.
# v4 (the council's note of 2026-10-02 05:57Z §2, on CI-1, applied here too): a
# failed probe is never read as absence or denial. Group membership is read
# from dsmemberutil's words, and a lookup that fails is a FAIL. Each "cannot"
# readback first checks its target exists and that commands run as zeo-ci, and
# counts only an exact "Permission denied".
set -u
UPGRADED=72f4b4fe4ea3a311ad6910bf97f0547e664bfe24   # the upgrade's NEWPIN (opP-v10; POMAR-SOW-04 §46, §54)
U=zeo-ci; ID=460; H=/private/var/zeo-ci
G=pomarctl
CLASS=ci-zero-employee   # the one class the upgraded daemon configures (opP-v9)
BIN=/usr/local/libexec/pomar
P0=/private/var/pomar
DATA=$P0/data
CTL=$P0/run/ctl.sock
RECORD=$P0/install-record
TS=$(date -u +%Y%m%dT%H%M%SZ)
MODE=${1:-}
HERE=$(cd "$(dirname "$0")" && pwd)
CI1_CHECK=$HERE/ci1-v5-readonly.sh
CI1_SOURCE=$HERE/zci1-account-v5.sh
LOG=/Users/Shared/zeo-prep/pomar-opCI4-${MODE:-none}-$TS.log
mkdir -p /Users/Shared/zeo-prep
exec > >(tee -a "$LOG") 2>&1
FAILED=0
say() { printf '%-5s %s\n' "$1" "$2"; }
bad() { say FAIL "$1"; FAILED=1; }
finish() { say DONE "opCI4 $MODE finished (failed=$FAILED). Log: $LOG. Say 'CI-4 $MODE done' in the chat, or 'stuck at CI-4 $MODE'."; exit $FAILED; }

case "$MODE" in grant|check|undo) ;; *) say FAIL "usage: sudo bash opCI4.sh grant | check | undo"; exit 2 ;; esac
[ "$(id -u)" = 0 ] || { say FAIL "run it with sudo (as shown in the runbook)"; exit 1; }
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { say FAIL "this runs on the MacBook (ENG-UK-0006)"; exit 1; }
cd /
say INFO "opCI4 $MODE $TS on macOS $(sw_vers -productVersion)"

rec() { grep -m1 "^$1=" "$RECORD" 2>/dev/null | cut -d= -f2-; }
attr() { dscl . -read "$1" "$2" 2>/dev/null | sed -nE "s/^(dsAttrTypeNative:)?$2: //p" | head -1; }
members() { dscl . -read /Groups/$G GroupMembership 2>/dev/null | cut -d: -f2 | xargs; }
# member USER GROUP: 0 a member, 1 not a member, 2 the probe failed. Told apart
# by dsmemberutil's words, never by an exit status alone, so a failed lookup is
# never read as "not a member" (the council's note of 2026-10-02 05:57Z §2).
member() {
    local out
    out=$(dsmemberutil checkmembership -U "$1" -G "$2" 2>&1)
    case "$out" in
        "user is a member of the group") return 0 ;;
        "user is not a member of the group") return 1 ;;
        *) say INFO "the membership of $1 in $2 could not be read: $(printf '%s' "$out" | tr '\n' ' ')"; return 2 ;;
    esac
}
# in_group USER GROUP: as member, but a failed probe is a FAIL and ends the run.
in_group() {
    member "$1" "$2"
    case $? in 0) return 0 ;; 1) return 1 ;; esac
    bad "could not tell whether $1 is in $2: nothing changed"; finish
}
as_ci() { (cd /private/tmp && sudo -u "$U" "$@"); }

# ci1_ok: zeo-ci is exactly as CI-1 makes it.
ci1_ok() {
    local b=""
    [ -f "$CI1_CHECK" ] && [ ! -L "$CI1_CHECK" ] || { bad "the read-only CI-1 v5 adapter is missing or not a regular file"; return 1; }
    /bin/bash "$CI1_CHECK" "$CI1_SOURCE" || { bad "$U failed the pinned CI-1 v5 read-only baseline: no membership changed"; return 1; }
    # These are additional qualified membership probes, not another definition
    # of CI-1's baseline. A missing/unreadable SSH access group still refuses.
    for g in admin staff wheel _developer com.apple.access_ssh; do member $U $g; case $? in 0) b="$b in-$g" ;; 2) b="$b unreadable-$g" ;; esac; done
    [ -z "$b" ] && say OK "$U passes CI-1 v5 and qualified sensitive-group probes" || { bad "$U failed the sensitive-group prerequisite:$b"; return 1; }
}

# daemon_ok: the upgraded build runs, and it has the drain.
daemon_ok() {
    local ck cap
    [ "$(rec pin)" = "$UPGRADED" ] || { bad "the daemon's record says pin $(rec pin), not the upgraded $UPGRADED: run the upgrade first"; return 1; }
    ck=$(rec check_ok)
    [ "${ck#* }" = "$UPGRADED" ] || { bad "the readbacks have not passed on $UPGRADED (check_ok: ${ck:-none}): run opP check first"; return 1; }
    cap=$(cd /private/tmp && sudo -u rodbot "$BIN/pomar" attempt capacity -socket "$CTL" 2>/dev/null)
    printf '%s' "$cap" | jq -e 'has("draining")' >/dev/null 2>&1 && say OK "the daemon runs $UPGRADED and reports its drain state (draining: $(printf '%s' "$cap" | jq -r .draining))" || { bad "the daemon's capacity has no drain state: it is not the upgraded build"; return 1; }
}

# readbacks: what zeo-ci can and cannot do; WANT is "member" or "not". Each
# refusal is told apart by its answer (the council's advice on CI-4, relayed
# at 20:36Z 2026-09-30): a permission failure is the socket refusing the
# connection; a 404 is the control socket having no such route; a 400 is a
# validation refusal after the class was accepted, or no such class.
readbacks() {
    local want=$1 m out
    dscacheutil -flushcache
    m=$(members)
    if [ "$want" = member ]; then
        [ "$m" = "rodbot $U" ] || [ "$m" = "$U rodbot" ] && say OK "$G's members are rodbot and $U" || bad "$G's members are: $m"
        as_ci "$BIN/pomar" attempt capacity -socket "$CTL" >/dev/null 2>&1 && say OK "$U reaches the control socket (capacity)" || bad "$U cannot reach the control socket"
        # The class: a start in ci-zero-employee gets as far as validation (an
        # invalid id, so nothing is created); a start in another class is refused.
        out=$(as_ci "$BIN/pomar" attempt start -socket "$CTL" -class "$CLASS" -id BAD_ID -- true 2>&1)
        case "$out" in *"400 Bad Request: manager: invalid attempt id"*) say OK "$U is admitted to $CLASS's validation (an invalid id: 400, nothing created)" ;; *) bad "a start in $CLASS as $U did not reach validation: $out" ;; esac
        out=$(as_ci "$BIN/pomar" attempt start -socket "$CTL" -class ci-other -id ci4-probe -- true 2>&1)
        case "$out" in *"400 Bad Request: manager: no job class"*) say OK "another class is not available to $U: this deployment configures one class (400 no job class). This shows the configuration, not caller-specific authorisation" ;; *) bad "a start in another class as $U was not refused as no such class: $out" ;; esac
        out=$(as_ci "$BIN/pomar" attempt drain -socket "$CTL" 2>&1)
        case "$out" in *"404 Not Found"*) say OK "drain is unavailable to $U through the control API (404)" ;; *) bad "a drain through the control socket as $U: $out" ;; esac
        out=$(as_ci "$BIN/pomar" attempt evict -socket "$CTL" 2>&1)
        case "$out" in *"404 Not Found"*) say OK "eviction is unavailable to $U through the control API (404)" ;; *) bad "an eviction through the control socket as $U: $out" ;; esac
    else
        [ "$m" = rodbot ] && say OK "$G's only member is rodbot" || bad "$G's members are: $m"
        out=$(as_ci "$BIN/pomar" attempt capacity -socket "$CTL" 2>&1)
        case "$out" in *"permission denied"*) say OK "$U cannot connect to the control socket (permission denied)" ;; *) bad "$U and the control socket: $out" ;; esac
    fi
    out=$(as_ci "$BIN/pomar" attempt list -root "$DATA" 2>&1)
    case "$out" in *"permission denied"*) say OK "$U cannot reach the owner's socket (permission denied)" ;; *) bad "$U and the owner's socket: $out" ;; esac
    # Access, told apart from a probe that failed (the council's note of
    # 2026-10-02 05:57Z §2): each target exists, as root; commands do run as
    # zeo-ci; and only an exact "Permission denied" counts as no access. The
    # key is opened on descriptor 3 without reading or printing any bytes.
    as_ci /usr/bin/true || { bad "nothing runs as $U: the access readbacks below would prove nothing"; return 1; }
    denied "list the data root" /bin/ls "$DATA"
    denied "open the signing key" /bin/sh -c 'exec 3<"$1"' sh "$DATA/keys/result-signing.key"
    denied "list $P0" /bin/ls "$P0"
}

# denied WHAT CMD TARGET: as zeo-ci, CMD on TARGET must fail with exactly
# "Permission denied"; TARGET must exist, checked as root first.
denied() {
    local what=$1 out
    shift
    [ -e "${@: -1}" ] || { bad "${@: -1} does not exist, so '$U cannot $what' would prove nothing"; return; }
    out=$(as_ci "$@" 2>&1 >/dev/null)
    case "$out" in
        *"Permission denied"*) say OK "$U cannot $what (Permission denied)" ;;
        "") bad "$U can $what" ;;
        *) bad "$U and '$what': not a permission refusal, so it proves nothing: $out" ;;
    esac
}

if [ "$MODE" = check ]; then
    if in_group $U $G; then readbacks member; else readbacks not; fi
    finish
fi

if [ "$MODE" = undo ]; then
    if in_group $U $G; then
        dseditgroup -o edit -d $U -t user $G && say OK "$U left $G" || bad "could not remove $U from $G"
    else
        say INFO "$U is not in $G: nothing to undo"
    fi
    readbacks not
    finish
fi

# grant
dscl . -read /Users/$U >/dev/null 2>&1 || { bad "$U does not exist: CI-1 makes it (ZEO-RT's step, after D-8)"; finish; }
ci1_ok || finish
daemon_ok || finish
if in_group $U $G; then
    say INFO "$U is already in $G: going straight to the readbacks"
else
    [ "$(members)" = rodbot ] || { bad "$G's members are '$(members)', not rodbot alone: it will not add to that"; finish; }
    dseditgroup -o edit -a $U -t user $G && say OK "$U joined $G" || { bad "could not add $U to $G"; finish; }
fi
readbacks member
finish
```

</details>

<details>
<summary>Complete native test source</summary>

```bash
#!/bin/bash
set -eu
cd "$(dirname "$0")"
umask 077
[ "$(id -u)" != 0 ] || { echo 'Refuse root: permission fixture needs ordinary ownership'; exit 1; }
mkdir fixtures-v2
cd fixtures-v2
# Like the operator script, classification must inspect the nonzero open result.
set +e
mkdir fixtures
printf 'synthetic fixture only\n' > fixtures/readable
cp fixtures/readable fixtures/denied
chmod 000 fixtures/denied
trap 'chmod 600 fixtures/denied' EXIT
# Extract the actual reviewed probe and denial classifier, without running CI-4.
sed -n '/^denied() {/,/^}/p' ../opCI4-v6.sh > fixtures/classifier.sh
printf '%s\n' 'as_ci() { "$@"; }' 'say() { printf "%s %s\n" "$1" "$2"; }' 'bad() { FAILED=1; say FAIL "$1"; }' >> fixtures/classifier.sh
sed -n '/^    denied "open the signing key"/p' ../opCI4-v6.sh > fixtures/probe.sh
cp fixtures/readable fixtures/result-signing.key
DATA=$PWD/fixtures
mkdir fixtures/keys
mv fixtures/result-signing.key fixtures/keys/
U=synthetic-current-user
source fixtures/classifier.sh
FAILED=0
source fixtures/probe.sh > fixtures/readable.out
[ "$FAILED" = 1 ] && rg -q '^FAIL .* can open the signing key$' fixtures/readable.out || exit 1
echo 'PASS readable target is rejected as an access boundary'
FAILED=0
chmod 000 fixtures/keys/result-signing.key
source fixtures/probe.sh > fixtures/denied.out
chmod 600 fixtures/keys/result-signing.key
[ "$FAILED" = 0 ] && rg -q '^OK .*Permission denied' fixtures/denied.out || exit 1
echo 'PASS actual macOS shell permission denial accepted'
/bin/sh -c 'exec 3<"$1"' sh fixtures/readable > fixtures/open.stdout 2> fixtures/open.stderr || exit 1
[ ! -s fixtures/open.stdout ] && [ ! -s fixtures/open.stderr ] || exit 1
echo 'PASS readable open consumes and prints no bytes'
if /usr/bin/head -c 0 fixtures/denied > fixtures/old.stdout 2> fixtures/old.stderr; then exit 1; fi
rg -q 'illegal byte count -- 0' fixtures/old.stderr || exit 1
echo 'PASS actual predecessor utility reproduces platform error'
rm fixtures/keys/result-signing.key
FAILED=0
source fixtures/probe.sh > fixtures/missing.out
[ "$FAILED" = 1 ] && rg -q 'does not exist' fixtures/missing.out || exit 1
echo 'PASS missing target rejected'
FAILED=0
denied 'open fixture with invalid utility' /usr/bin/head -c 0 "$PWD/fixtures/readable" > fixtures/invalid.out
[ "$FAILED" = 1 ] && rg -q 'not a permission refusal' fixtures/invalid.out || exit 1
echo 'PASS unsupported utility rejected rather than counted as denial'
echo 'DONE native macOS probe tests 6 passed'
```

</details>

<details>
<summary>Preserved completed host logs — upgrade passed, CI-4 failed</summary>

Private copies match the completed originals byte for byte. SHA-256:

- upgrade: `392c2b2148d13b5194cc68088ba3d6491d41609a5b1857cce9423dfc5d0453c6`
- failed grant: `d850a711bbc6d01b4ce70d9d7acf009e4f9bd8493838e02a29b9b2f4cd8fe8ae`

```text
INFO  opP upgrade 20261003T154253Z on macOS 27.0; uid=410(_pomar) gid=410(_pomar)
INFO  --- 0. the installed build, before anything changes: the readbacks in full
INFO  --- readbacks (the design's P-C tests; r22 section 6)
OK    pomar runs as _pomar: pomar 0.0.0-dev
OK    pomar-host runs as _pomar: pomar-host 0.0.0-dev containerization 0.45.0
OK    pomar sha256 matches the install record (ce7422b05796791ec912e9a612cee7474b746f7d97982872ca9776ee6f6e5fd0)
OK    pomar has no quarantine tag (read, not assumed)
OK    pomar-host sha256 matches the install record (4625980db49e4444b10a9a01f0b13cc5267d7091857c92dd72920b1adeeddace)
OK    pomar-host has no quarantine tag (read, not assumed)
OK    pomar-shim-linux-arm64 sha256 matches the install record (207b1f78d5ab42daac4745c602f1b2cae0488533bda08fd5395b1912364d6d61)
OK    pomar-shim-linux-arm64 has no quarantine tag (read, not assumed)
OK    pomar CDHash matches the install record (60ca59af8c23dea3f69fd04b34d081b7cfc25a5b)
OK    pomar-host CDHash matches the install record (605eb5766c1511abea72067a2906f53481c5b93f)
OK    the manager runs as _pomar (pid 601, the same pid 5 s apart)
OK    the control socket answers rodbot
OK    /private/var/pomar/run is _pomar:pomarctl 0750
OK    /private/var/pomar/run/ctl.sock is _pomar:pomarctl 0660
OK    /private/var/pomar/data is _pomar:_pomar 0700
OK    the signing key is _pomar 0600
OK    rodbot cannot read the data root
OK    rodbot cannot read the signing key
OK    rodbot cannot reach the owner's socket
OK    the control socket refuses eviction
OK    the manager's public key: id bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0
OK    the key is the one recorded at install (bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0)
INFO  no class assertion for the build 968e38314590ab6aeba08c640eeb1a45853071ae: its class is the one install wrote
INFO  --- a start through the control socket: zero-employee's gate (make verify), about 6 minutes
OK    started p-gate-154259 as rodbot (the manager synced zero-employee as _pomar over its deploy key)
INFO  p-gate-154259 ended: exited 0 
OK    the gate passed (exited 0, no host condition)
OK    the helper and the VM service ran as: _pomar 
INFO  --- the signed result
OK    fetched the result through the control socket
OK    the result names the manager's key
OK    the result verifies: result verify: ok (key bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0)
OK    a hand-edited copy (exit_code 0 to 1) fails to verify
OK    the control socket refuses a delete
OK    the record is still there
OK    no attempt is live (before the build)
INFO  --- 1. build from a clean clone at 72f4b4fe4ea3a311ad6910bf97f0547e664bfe24
OK    clean checkout at 72f4b4fe4ea3a311ad6910bf97f0547e664bfe24
OK    the shim is a static linux/arm64 binary
/private/var/tmp/pomar-p-20261003T154253Z/build/src/host/Package.swift: pomar-host-product: ld: warning: search path '/Library/Developer/CommandLineTools/Developer/Library/Frameworks' not found
[3268 / 3270] pomar-host-product
Build complete! (66.40 sec)
/private/var/tmp/pomar-p-20261003T154253Z/build/src/host/.build/out/Products/Debug/pomar-host: replacing existing signature
OK    pomar-host is signed with the Virtualization entitlement
INFO  --- 2. keep the old build: archived, and kept in the record (condition 2)
OK    the old build (968e38314590ab6aeba08c640eeb1a45853071ae) is archived in /private/var/pomar-p-archive/build-968e38314590ab6aeba08c640eeb1a45853071ae, its hashes checked
OK    the record keeps the old build: prev_pin=968e38314590ab6aeba08c640eeb1a45853071ae, each key read back
INFO  --- 3. replace: close the socket, stop the daemon, install the new build, write the plist, start it
OK    the control socket is 0600: pomarctl cannot open new connections; existing connections still require inspection
OK    no connection is open on the control socket: nothing can be admitted before the stop
OK    no start is mid-admission: 10 s passed, and no mirror sync is running
OK    no attempt is live (just before the daemon stops)
OK    check_ok, reboot_ok and concurrency cleared: the build is about to change
OK    daemon stopped
OK    /private/var/pomar is 0711: others pass through to run/, and cannot list it
OK    plist written and valid
OK    daemon loaded
OK    the control socket is up
INFO  --- 4. the base re-verify at the manager's start (#27)
OK    the base was re-verified at the manager's start: {"time":"2026-10-03T15:52:37.668412Z","detail":"ci-zero-employee"}
INFO  --- 5. the readbacks in full, with the class and budget asserted (condition 3), and the key kept (condition 1)
INFO  --- readbacks (the design's P-C tests; r22 section 6)
OK    pomar runs as _pomar: pomar 0.0.0-dev
OK    pomar-host runs as _pomar: pomar-host 0.0.0-dev containerization 0.45.0
OK    pomar sha256 matches the install record (919cf13c9cc3a994e149d7a2870bc0e0a270623b383925261534ab14980a6816)
OK    pomar has no quarantine tag (read, not assumed)
OK    pomar-host sha256 matches the install record (2c97c9d651f419a3625333672b4e6aa080098dec2968e09a8a49062d823961a5)
OK    pomar-host has no quarantine tag (read, not assumed)
OK    pomar-shim-linux-arm64 sha256 matches the install record (8ce0b50d23a3e9c8a2e4892f9d7c585619f8a3d63880306a4cf169254d782a39)
OK    pomar-shim-linux-arm64 has no quarantine tag (read, not assumed)
OK    pomar CDHash matches the install record (6fd29c9bf263ee7f5bad234288684b343111d562)
OK    pomar-host CDHash matches the install record (51d8d9d5dac69178495e7cf0772823ab65d64f62)
OK    the manager runs as _pomar (pid 96104, the same pid 5 s apart)
OK    the control socket answers rodbot
OK    /private/var/pomar/run is _pomar:pomarctl 0750
OK    /private/var/pomar/run/ctl.sock is _pomar:pomarctl 0660
OK    /private/var/pomar/data is _pomar:_pomar 0700
OK    the signing key is _pomar 0600
OK    rodbot cannot read the data root
OK    rodbot cannot read the signing key
OK    rodbot cannot reach the owner's socket
OK    the control socket refuses eviction
OK    the manager's public key: id bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0
OK    the key is the one recorded at install (bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0)
OK    the class and budget are as installed: {"class":"ci-zero-employee","vcpu":4,"memory_bytes":6442450944,"concurrency":3,"time_limit_s":1800,"budget_vcpu":12,"budget_memory_bytes":25769803776,"budget":true}
INFO  --- a start through the control socket: zero-employee's gate (make verify), about 6 minutes
OK    started p-gate-155244 as rodbot (the manager synced zero-employee as _pomar over its deploy key)
INFO  p-gate-155244 ended: exited 0 
OK    the gate passed (exited 0, no host condition)
OK    the helper and the VM service ran as: _pomar 
INFO  --- the signed result
OK    fetched the result through the control socket
OK    the result names the manager's key
OK    the result verifies: result verify: ok (key bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0)
OK    a hand-edited copy (exit_code 0 to 1) fails to verify
OK    the control socket refuses a delete
OK    the record is still there
OK    the key is unchanged across the upgrade (bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0) (condition 1)
INFO  --- concurrency, re-measured as _pomar: 3 gates at once, twice (r12 section 2); about 15 minutes
OK    run 1: the 4th start is refused: (class-concurrency): 4 attempts of class ci-zero-employee with this one, measured limit 3
OK    run 1: all 3 gates exited 0
OK    run 2: the 4th start is refused: (class-concurrency): 4 attempts of class ci-zero-employee with this one, measured limit 3
OK    run 2: all 3 gates exited 0
OK    concurrency 3 is clean twice as _pomar
DONE  opP upgrade finished (failed=0). Log: /Users/Shared/zeo-prep/pomar-opP-upgrade-20261003T154253Z.log. Say 'P upgrade done' in the chat, or 'stuck at P upgrade'.
INFO  opCI4 grant 20261003T160801Z on macOS 27.0
  as zeo-ci, sudo -n true: sudo: a password is required
fails (no passwordless sudo for this command)
  sudo policy for zeo-ci (sudo -l -U):
    User zeo-ci is not allowed to run sudo on ENG-UK-0006.
  as zeo-ci, list /Users/rodbot: denied (listing only; files beneath are not tested)
  as zeo-ci, list /Users/zeobuild: denied (listing only; files beneath are not tested)
  as zeo-ci, list /Users/riverar: denied (listing only; files beneath are not tested)
  as zeo-ci, list /Users/zeodev: denied (listing only; files beneath are not tested)
  as zeo-ci, list /private/var/pomar: denied (listing only; files beneath are not tested)
STEP CI-1 v5 READ-ONLY OK
OK    zeo-ci passes CI-1 v5 and qualified sensitive-group probes
OK    the daemon runs 72f4b4fe4ea3a311ad6910bf97f0547e664bfe24 and reports its drain state (draining: false)
OK    zeo-ci joined pomarctl
OK    pomarctl's members are rodbot and zeo-ci
OK    zeo-ci reaches the control socket (capacity)
OK    zeo-ci is admitted to ci-zero-employee's validation (an invalid id: 400, nothing created)
OK    another class is not available to zeo-ci: this deployment configures one class (400 no job class). This shows the configuration, not caller-specific authorisation
OK    drain is unavailable to zeo-ci through the control API (404)
OK    eviction is unavailable to zeo-ci through the control API (404)
OK    zeo-ci cannot reach the owner's socket (permission denied)
OK    zeo-ci cannot list the data root (Permission denied)
FAIL  zeo-ci and 'open the signing key': not a permission refusal, so it proves nothing: head: illegal byte count -- 0
OK    zeo-ci cannot list /private/var/pomar (Permission denied)
DONE  opCI4 grant finished (failed=1). Log: /Users/Shared/zeo-prep/pomar-opCI4-grant-20261003T160801Z.log. Say 'CI-4 grant done' in the chat, or 'stuck at CI-4 grant'.
```

The target remains 72f4b4fe4ea3a311ad6910bf97f0547e664bfe24; original key identity is retained. Both sets of three gates passed and their fourth submission was refused. CI-1's STEP CI-1 OK is present in Rod's full transcript. The failed grant already placed zeo-ci in pomarctl; the failure was the utility parsing its arguments, not permission evidence. The original release, failed receipt and existing backups remain intact. ZEO-RT retains publication and fixture ownership; ZEO-LEDGER retains record integration.

</details>
