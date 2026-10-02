#!/bin/bash
# opB2 v2: the signing-key test as the role user _pomar, from a LaunchDaemon with no GUI
# session (elders' ruling r14 section 3.2; note r17 section 4; note r15 section 3.1).
# Run with sudo by the operator, from the iMac over the LAN, as ONE script:
#   sudo bash opB2-v3.sh       the test (safe to run again)
#   sudo bash opB2-v3.sh undo  gives _pomar back its old home (only if asked)
# The test:
#   1. checks _pomar exists (made by B1) and gives it a real, writable home,
#      /private/var/pomar/home (_pomar, 0700), recording the old one for the undo;
#   2. builds pomar and pomar-host from a clean clone of the public repo at a pinned,
#      reviewed merge commit, signs pomar-host, and installs both root-owned;
#   3. runs one transient LaunchDaemon as _pomar that:
#      a. runs `pomar-host key-probe`: a Secure Enclave key, a file key (mode 0600)
#         and a keychain item, each reported;
#      b. boots one smoke guest, while this script samples which user owns the
#         Virtualization VM service;
#   4. tears down the daemon, the binaries, the test data and the probe's test keys,
#      keeping _pomar, its new home and the logs; and reads back what is left.
# Every FAIL counts in the final line. Everything is logged to /Users/Shared/zeo-prep/.
set -u
PIN=d18a171fe0c90665390c8c877c7476140328b0f2   # zeroemployeeorg/pomar#17 merged (approved by Rod at 0214dd21)
REPO=https://github.com/zeroemployeeorg/pomar.git
KERNEL_SHA=fb2cfb79eb1ae19447a85d75682d7fa5cfec97e24beb2609a492b806e8072c8d
LABEL=org.zeroemployee.pomar.b2
PLIST=/Library/LaunchDaemons/$LABEL.plist
BIN=/usr/local/libexec/pomar
POMARDIR=/private/var/pomar
HOMEDIR=/private/var/pomar/home
PROBE=/private/var/pomar/home/b2-probe
DATA=/private/var/pomar-b2
ARCHBASE=/private/var/pomar-b2-archive
TS=$(date -u +%Y%m%dT%H%M%SZ)
BUILD=/private/var/tmp/pomar-build-b2-$TS
MODE=${1:-run}
LOG=/Users/Shared/zeo-prep/pomar-opB2-$MODE-$TS.log
DLOG=$HOMEDIR/b2-daemon.log
mkdir -p /Users/Shared/zeo-prep
exec > >(tee -a "$LOG") 2>&1
FAILED=0
say() { printf '%-5s %s\n' "$1" "$2"; }
bad() { say FAIL "$1"; FAILED=1; }

[ "$(id -u)" = 0 ] || { say FAIL "run it with sudo (as shown in the runbook)"; exit 1; }
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { say FAIL "this runs on the MacBook (ENG-UK-0006)"; exit 1; }
id _pomar >/dev/null 2>&1 || { say FAIL "_pomar does not exist: B1 creates it; say stuck at B2"; exit 1; }

# ---------------------------------------------------------------- undo
if [ "$MODE" = undo ]; then
    say INFO "opB2 undo $TS"
    OLD=$(ls -1d "$ARCHBASE"/20*/old-home 2>/dev/null | sort | head -1)
    [ -n "$OLD" ] || { say FAIL "no recorded old home: nothing to undo"; exit 1; }
    want=$(cat "$OLD")
    dscl . -create /Users/_pomar NFSHomeDirectory "$want" && say OK "_pomar's home set back to $want" || bad "could not set _pomar's home"
    if [ -d "$HOMEDIR" ]; then
        A=$ARCHBASE/undo-$TS; mkdir -p "$A" && chmod 700 "$ARCHBASE" "$A"
        mv "$HOMEDIR" "$A/home" && say OK "moved $HOMEDIR to $A/home (nothing deleted)" || bad "could not move $HOMEDIR"
    fi
    say DONE "opB2 undo finished (failed=$FAILED). Log: $LOG"
    exit $FAILED
fi

# ---------------------------------------------------------------- the test
case "$PIN" in [0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f]*) ;; *) say FAIL "the pin is not set to a reviewed merge commit ($PIN): this script is not cleared to run"; exit 1 ;; esac
[ ${#PIN} = 40 ] || { say FAIL "the pin is not a full commit hash"; exit 1; }
[ -x /opt/homebrew/bin/go ] || { say FAIL "Go is not at /opt/homebrew/bin/go"; exit 1; }
say INFO "opB2 start $TS on macOS $(sw_vers -productVersion) ($(sw_vers -buildVersion)); pin $PIN"
say INFO "go: $(/opt/homebrew/bin/go version); swift: $(swift --version 2>&1 | head -1)"

teardown() {
    say INFO "--- teardown"
    if launchctl print system/$LABEL >/dev/null 2>&1; then launchctl bootout system/$LABEL && say OK "daemon booted out" || bad "bootout failed"; fi
    [ -e "$PLIST" ] && { rm -f "$PLIST" && say OK "plist removed" || bad "could not remove the plist"; }
    [ -f "$DLOG" ] && cp "$DLOG" "/Users/Shared/zeo-prep/pomar-opB2-daemon-$TS.log" && chmod 644 "/Users/Shared/zeo-prep/pomar-opB2-daemon-$TS.log" && rm -f "$DLOG"
    # v2 (the elders' pre-read, change 1): only what this run recorded creating is
    # removed. The probe's keys are test keys made by this run; removed, not archived.
    for d in $CREATED; do
        case "$d" in /private/var/pomar/home/b2-probe|/private/var/pomar-b2|/private/var/tmp/pomar-build-b2-*|/usr/local/libexec/pomar) ;; *) bad "refusing to remove $d"; continue ;; esac
        [ -e "$d" ] && { rm -rf "$d" && say OK "removed $d (created by this run)" || bad "could not remove $d"; }
    done
    say INFO "--- readback: _pomar and its home stay; nothing else of this run"
    launchctl print system/$LABEL >/dev/null 2>&1 && bad "daemon still loaded" || say OK "no daemon loaded"
    [ -e "$PLIST" ] && bad "plist still there" || say OK "no plist"
    for d in "$PROBE" "$DATA" "$BIN"; do [ -e "$d" ] && bad "$d still there" || say OK "no $d"; done
    [ "$(stat -f '%Su:%Sg %Lp' "$HOMEDIR" 2>/dev/null)" = "_pomar:_pomar 700" ] && say OK "$HOMEDIR is _pomar's, 0700" || bad "$HOMEDIR is not _pomar:_pomar 0700"
    # Note r17 section 3: fail on Pomar's own processes; report macOS's per-user agents by name.
    ours=$(ps -axo user=,pid=,args= | awk '$1=="_pomar"' | grep -E '/usr/local/libexec/pomar/|Virtualization\.VirtualMachine')
    [ -z "$ours" ] && say OK "no Pomar process or VM service runs as _pomar" || { bad "Pomar processes still run as _pomar:"; echo "$ours"; }
    agents=$(ps -axo user=,comm= | awk '$1=="_pomar" {n=split($2,p,"/"); print p[n]}' | sort -u | tr '\n' ' ')
    say INFO "macOS per-user agents running as _pomar (expected, cleared at reboot): ${agents:-none}"
    say INFO "_pomar's per-user temp dir: $(sudo -u _pomar getconf DARWIN_USER_TEMP_DIR 2>/dev/null)"
    say INFO "_pomar's launchd domain: $(launchctl print user/$(id -u _pomar) 2>/dev/null | grep -m1 -E 'type|name' | tr -s ' ')"
    say DONE "opB2 finished (failed=$FAILED). Log: $LOG. Say 'B2 done' in the chat, or 'stuck at B2'."
    # v2 (change 3): the exit status reports the failures.
    exit $FAILED
}

# v2 (change 1): never remove what this run did not create. Anything of a Pomar
# install or an earlier run already here stops the run before it changes anything.
CREATED=""
made() { CREATED="$CREATED $1"; }
for p in "$BIN" "$DATA" "$PROBE" "$BUILD"; do
    [ -e "$p" ] && { say FAIL "$p already exists: this run did not create it and will not touch it; say stuck at B2"; exit 1; }
done
for p in /Library/LaunchDaemons/org.zeroemployee.pomar*.plist; do
    [ -e "$p" ] && { say FAIL "$p already exists: a Pomar daemon is installed; this run will not touch it; say stuck at B2"; exit 1; }
done
say OK "no Pomar install, daemon or earlier B2 run is present"
trap teardown EXIT

say INFO "--- 1. _pomar and its home (note r17 section 4)"
say INFO "_pomar: $(id _pomar); admin member: $(dseditgroup -o checkmember -m _pomar admin 2>&1 | head -1)"
cur=$(dscl . -read /Users/_pomar NFSHomeDirectory | awk '{print $2}')
if [ "$cur" != "$HOMEDIR" ]; then
    A=$ARCHBASE/$TS; mkdir -p "$A" && chmod 700 "$ARCHBASE" "$A" && echo "$cur" > "$A/old-home" || { bad "cannot record the old home"; exit 1; }
    mkdir -p "$POMARDIR" && chown root:wheel "$POMARDIR" && chmod 755 "$POMARDIR" || { bad "cannot make $POMARDIR"; exit 1; }
    mkdir -p "$HOMEDIR" && chown _pomar:_pomar "$HOMEDIR" && chmod 700 "$HOMEDIR" || { bad "cannot make $HOMEDIR"; exit 1; }
    dscl . -create /Users/_pomar NFSHomeDirectory "$HOMEDIR" || { bad "cannot set _pomar's home"; exit 1; }
    say OK "_pomar's home is now $HOMEDIR (was $cur, recorded for the undo)"
else
    [ "$(stat -f '%Su:%Sg %Lp' "$HOMEDIR" 2>/dev/null)" = "_pomar:_pomar 700" ] || { bad "$HOMEDIR exists but is not _pomar:_pomar 0700"; exit 1; }
    say OK "_pomar's home is already $HOMEDIR"
fi
say INFO "_pomar: shell $(dscl . -read /Users/_pomar UserShell | awk '{print $2}'), password $(dscl . -read /Users/_pomar Password | awk '{print $2}'), hidden $(dscl . -read /Users/_pomar IsHidden 2>/dev/null | awk '{print $2}')"

say INFO "--- 2. build from a clean clone at the pin, install root-owned"
mkdir -p "$BUILD" && made "$BUILD" && cd "$BUILD" || { bad "no build dir"; exit 1; }
git clone -q "$REPO" src && git -C src checkout -q "$PIN" || { bad "clone or checkout of $PIN failed"; exit 1; }
[ "$(git -C src rev-parse HEAD)" = "$PIN" ] && [ -z "$(git -C src status --porcelain)" ] && say OK "clean checkout at $PIN" || { bad "checkout is not clean at the pin"; exit 1; }
export HOME="$BUILD/home" GOCACHE="$BUILD/gocache" GOPATH="$BUILD/gopath" GOTOOLCHAIN=local GOFLAGS=-mod=readonly
mkdir -p "$HOME"
( cd src && /opt/homebrew/bin/go build -trimpath -o "$BUILD/pomar" ./cmd/pomar ) || { bad "go build failed"; exit 1; }
# v2 (change 2): the build's own exit status counts, not tail's.
( cd src && set -o pipefail && swift build --package-path host --force-resolved-versions 2>&1 | tail -3 ) || { bad "swift build failed"; exit 1; }
HB="$(cd src && swift build --package-path host --show-bin-path)/pomar-host"
codesign --force --sign - --entitlements src/host/pomar-host.entitlements "$HB" || { bad "codesign failed"; exit 1; }
codesign -d --entitlements - "$HB" 2>/dev/null | grep -q 'com.apple.security.virtualization' && say OK "pomar-host carries the Virtualization entitlement" || { bad "entitlement missing (or codesign printed it in a form this check does not read)"; exit 1; }
"$HB" 2>&1 | grep -q "key-probe --dir" && say OK "this build has key-probe" || { bad "this build of pomar-host has no key-probe: the pin is not #17's merge"; exit 1; }
mkdir -p "$BIN" && made "$BIN" && install -o root -g wheel -m 0755 "$BUILD/pomar" "$HB" "$BIN/" || { bad "install failed"; exit 1; }
say INFO "sha256: $(shasum -a 256 $BIN/pomar $BIN/pomar-host | awk '{print $1, $2}' | tr '\n' ';')"

say INFO "--- 3. the transient daemon as _pomar"
mkdir -p "$DATA" "$HOMEDIR/tmp" && made "$DATA" && chown _pomar:_pomar "$DATA" "$HOMEDIR/tmp" && chmod 0700 "$DATA" "$HOMEDIR/tmp" || { bad "test dirs"; exit 1; }
rm -f "$DLOG"
cat > "$PLIST" <<PL
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>Label</key><string>$LABEL</string>
<key>UserName</key><string>_pomar</string>
<key>GroupName</key><string>_pomar</string>
<key>ProgramArguments</key><array>
<string>/bin/sh</string><string>-c</string>
<string>echo "whoami=\$(id -un) uid=\$(id -u) home=\$HOME session=\$(launchctl managername 2>&amp;1)"; $BIN/pomar-host key-probe --dir $PROBE; echo "KEYPROBE-DONE exit=\$?"; $BIN/pomar venue init -root $DATA &amp;&amp; $BIN/pomar smoke fetch-kernel -root $DATA -host-bin $BIN/pomar-host &amp;&amp; $BIN/pomar smoke boot -root $DATA -host-bin $BIN/pomar-host -kernel-sha256 $KERNEL_SHA -id b2-1; rc=\$?; echo "B2-BOOT-DONE exit=\$rc"</string>
</array>
<key>EnvironmentVariables</key><dict>
<key>HOME</key><string>$HOMEDIR</string>
<key>TMPDIR</key><string>$HOMEDIR/tmp/</string>
<key>POMAR_DATA_ROOT</key><string>$DATA</string>
</dict>
<key>StandardOutPath</key><string>$DLOG</string>
<key>StandardErrorPath</key><string>$DLOG</string>
<key>RunAtLoad</key><true/>
</dict></plist>
PL
chown root:wheel "$PLIST" && chmod 0644 "$PLIST" && plutil -lint "$PLIST" >/dev/null || { bad "plist invalid"; exit 1; }
made "$PROBE" # the daemon's key-probe creates it; it did not exist at the start
launchctl bootstrap system "$PLIST" && say OK "daemon loaded" || { bad "launchctl bootstrap failed"; exit 1; }
say INFO "waiting for the key probe, then the smoke boot (kernel download and image pull first; up to 25 minutes)"
owners=""
for i in $(seq 1 3000); do
    grep -q "B2-BOOT-DONE" "$DLOG" 2>/dev/null && break
    # Note r15 section 3.1: which user owns the Virtualization VM service while the guest runs.
    o=$(ps -axo user=,args= | grep '[c]om.apple.Virtualization.VirtualMachine' | awk '{print $1}' | sort -u | tr '\n' ' ')
    [ -n "$o" ] && case " $owners " in *" $o "*) ;; *) owners="$owners $o" ;; esac
    [ $((i % 120)) = 0 ] && say INFO "still waiting ($((i/2)) s): $(tail -1 "$DLOG" 2>/dev/null | cut -c1-120)"
    sleep 0.5
done
say INFO "--- the daemon's log"
cat "$DLOG" 2>/dev/null
grep -q "^whoami=_pomar " "$DLOG" 2>/dev/null && say OK "the daemon ran as _pomar, with HOME $HOMEDIR" || bad "the daemon did not report whoami=_pomar"
grep -q "KEYPROBE-DONE exit=0" "$DLOG" 2>/dev/null && say OK "key-probe finished" || bad "key-probe did not finish cleanly"
for k in se_available se_sign_verify se_reload_verify file_key_mode file_key_reload_verify keychain_add; do
    say INFO "result $k: $(grep -m1 "^$k=" "$DLOG" 2>/dev/null | cut -d= -f2-)"
done
if grep -q "B2-BOOT-DONE exit=0" "$DLOG" 2>/dev/null; then say OK "a guest booted from the daemon as _pomar"; else bad "no successful boot (see the daemon's log above)"; fi
if [ -n "$owners" ]; then
    say INFO "the VM service was seen running as:$owners"
    case "$owners" in *_pomar*) say OK "the guest's VM service ran as _pomar" ;; *) bad "the guest's VM service ran as$owners, not _pomar" ;; esac
else
    say INFO "the VM service was not caught by the 0.5 s sampling (the guest runs for well under a second): inconclusive, not a failure"
fi
exit 0
