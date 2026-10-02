#!/bin/bash
# opB1: the VZ-from-daemon test as a dedicated role user (elders' ruling
# r14 §3.1). Run with sudo by the operator. It:
#   1. creates the hidden role user _pomar (no password, no login shell,
#      home /var/empty, not an admin), if it does not exist;
#   2. builds pomar and pomar-host from a clean clone of the public repo at
#      a pinned, reviewed merge commit, signs pomar-host with the
#      Virtualization entitlement, and installs both root-owned;
#   3. runs one transient LaunchDaemon as _pomar that fetches the pinned
#      kernel and boots one smoke guest;
#   4. tears the daemon, the binaries and the test data down, keeping only
#      _pomar and the logs; and reads back that nothing else is left.
# Everything it does is logged to /Users/Shared/zeo-prep/.
set -u
PIN=9ca36631accb2c621183c0850a6e8dbd9e42bd2c   # zeroemployeeorg/pomar main after #14, make verify GREEN
REPO=https://github.com/zeroemployeeorg/pomar.git
KERNEL_SHA=fb2cfb79eb1ae19447a85d75682d7fa5cfec97e24beb2609a492b806e8072c8d
LABEL=org.zeroemployee.pomar.vztest
PLIST=/Library/LaunchDaemons/$LABEL.plist
BIN=/usr/local/libexec/pomar
DATA=/private/var/pomar-vztest
JOBHOME=/private/var/pomar-vztest-home
TS=$(date -u +%Y%m%dT%H%M%SZ)
BUILD=/private/var/tmp/pomar-build-$TS
LOG=/Users/Shared/zeo-prep/pomar-opB1-vztest-$TS.log
mkdir -p /Users/Shared/zeo-prep
exec > >(tee -a "$LOG") 2>&1
say(){ printf '%-5s %s\n' "$1" "$2"; }
die(){ say FAIL "$1"; say INFO "the teardown below still runs"; FAILED=1; }
FAILED=0

say INFO "opB1 start $TS on macOS $(sw_vers -productVersion) ($(sw_vers -buildVersion)); pin $PIN"
[ "$(id -u)" = 0 ] || { say FAIL "run it with sudo (as shown in the runbook)"; exit 1; }
[ -x /opt/homebrew/bin/go ] || { say FAIL "Go is not at /opt/homebrew/bin/go"; exit 1; }
say INFO "go: $(/opt/homebrew/bin/go version); swift: $(swift --version 2>&1 | head -1)"

teardown(){
    say INFO "--- teardown"
    if launchctl print system/$LABEL >/dev/null 2>&1; then launchctl bootout system/$LABEL && say OK "daemon booted out"; fi
    [ -e "$PLIST" ] && rm -f "$PLIST" && say OK "plist removed"
    # Keep the daemon's log beside this one before removing the test data.
    [ -f "$JOBHOME/vztest.log" ] && cp "$JOBHOME/vztest.log" "/Users/Shared/zeo-prep/pomar-opB1-daemon-$TS.log" && chmod 644 "/Users/Shared/zeo-prep/pomar-opB1-daemon-$TS.log"
    for d in "$DATA" "$JOBHOME" "$BUILD" "$BIN"; do
        case "$d" in /private/var/pomar-vztest|/private/var/pomar-vztest-home|/private/var/tmp/pomar-build-*|/usr/local/libexec/pomar) ;; *) say FAIL "refusing to remove $d"; continue ;; esac
        [ -e "$d" ] && rm -rf "$d" && say OK "removed $d"
    done
    say INFO "--- readback: nothing but _pomar should be left"
    launchctl print system/$LABEL >/dev/null 2>&1 && say FAIL "daemon still loaded" || say OK "no daemon loaded"
    [ -e "$PLIST" ] && say FAIL "plist still there" || say OK "no plist"
    for d in "$DATA" "$JOBHOME" "$BIN"; do [ -e "$d" ] && say FAIL "$d still there" || say OK "no $d"; done
    n=$(ps -axo user=,pid=,comm= | awk '$1=="_pomar"' | wc -l | tr -d ' ')
    [ "$n" = 0 ] && say OK "no process runs as _pomar" || { say FAIL "$n processes run as _pomar:"; ps -axo user=,pid=,comm= | awk '$1=="_pomar"'; }
    id _pomar >/dev/null 2>&1 && say INFO "_pomar kept (uid $(id -u _pomar)); the revert line removes it"
    say DONE "opB1 finished (failed=$FAILED). Log: $LOG. Say 'B1 done' in the chat, or 'stuck at B1'."
}
trap teardown EXIT

say INFO "--- 1. the role user"
if id _pomar >/dev/null 2>&1; then
    say OK "_pomar exists (uid $(id -u _pomar)); not changed"
else
    uid=410
    while dscl . -list /Users UniqueID | awk '{print $2}' | grep -qx "$uid" || dscl . -list /Groups PrimaryGroupID | awk '{print $2}' | grep -qx "$uid"; do uid=$((uid+1)); done
    dscl . -create /Groups/_pomar && dscl . -create /Groups/_pomar PrimaryGroupID "$uid" && dscl . -create /Groups/_pomar RealName "Pomar role user" \
    && dscl . -create /Users/_pomar && dscl . -create /Users/_pomar UniqueID "$uid" && dscl . -create /Users/_pomar PrimaryGroupID "$uid" \
    && dscl . -create /Users/_pomar UserShell /usr/bin/false && dscl . -create /Users/_pomar NFSHomeDirectory /var/empty \
    && dscl . -create /Users/_pomar RealName "Pomar role user" && dscl . -create /Users/_pomar IsHidden 1 && dscl . -create /Users/_pomar Password '*' \
    || { die "could not create _pomar"; exit 1; }
    say OK "created _pomar, uid/gid $uid"
fi
say INFO "_pomar: $(id _pomar); admin member: $(dseditgroup -o checkmember -m _pomar admin 2>&1 | head -1)"

say INFO "--- 2. build from a clean clone at the pin, install root-owned"
mkdir -p "$BUILD" && cd "$BUILD" || { die "no build dir"; exit 1; }
git clone -q "$REPO" src && git -C src checkout -q "$PIN" || { die "clone or checkout of $PIN failed"; exit 1; }
[ "$(git -C src rev-parse HEAD)" = "$PIN" ] && [ -z "$(git -C src status --porcelain)" ] && say OK "clean checkout at $PIN" || { die "checkout is not clean at the pin"; exit 1; }
export HOME="$BUILD/home" GOCACHE="$BUILD/gocache" GOPATH="$BUILD/gopath" GOTOOLCHAIN=local GOFLAGS=-mod=readonly
mkdir -p "$HOME"
( cd src && /opt/homebrew/bin/go build -trimpath -o "$BUILD/pomar" ./cmd/pomar ) || { die "go build failed"; exit 1; }
( cd src && swift build --package-path host --force-resolved-versions 2>&1 | tail -3 ) || { die "swift build failed"; exit 1; }
HB="$(cd src && swift build --package-path host --show-bin-path)/pomar-host"
codesign --force --sign - --entitlements src/host/pomar-host.entitlements "$HB" || { die "codesign failed"; exit 1; }
codesign -d --entitlements - --xml "$HB" 2>/dev/null | grep -q 'com.apple.security.virtualization</key><true/>' && say OK "pomar-host carries the Virtualization entitlement" || { die "entitlement missing"; exit 1; }
mkdir -p "$BIN" && install -o root -g wheel -m 0755 "$BUILD/pomar" "$HB" "$BIN/" || { die "install failed"; exit 1; }
say OK "installed: $(ls -l $BIN | tail -n +2 | awk '{print $1, $3":"$4, $NF}' | tr '\n' ';')"
say INFO "sha256: $(shasum -a 256 $BIN/pomar $BIN/pomar-host | awk '{print $1, $2}' | tr '\n' ';')"

say INFO "--- 3. the transient daemon as _pomar"
mkdir -p "$DATA" "$JOBHOME/tmp" && chown -R _pomar:_pomar "$DATA" "$JOBHOME" && chmod 0700 "$DATA" "$JOBHOME" || { die "test dirs"; exit 1; }
cat > "$PLIST" <<PL
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>Label</key><string>$LABEL</string>
<key>UserName</key><string>_pomar</string>
<key>GroupName</key><string>_pomar</string>
<key>ProgramArguments</key><array>
<string>/bin/sh</string><string>-c</string>
<string>echo "whoami=\$(id -un) uid=\$(id -u) session=\$(launchctl managername 2>&amp;1)"; $BIN/pomar venue init -root $DATA &amp;&amp; $BIN/pomar smoke fetch-kernel -root $DATA -host-bin $BIN/pomar-host &amp;&amp; $BIN/pomar smoke boot -root $DATA -host-bin $BIN/pomar-host -kernel-sha256 $KERNEL_SHA -id vztest-1; rc=\$?; echo "VZTEST-DONE exit=\$rc"; $BIN/pomar venue status -root $DATA</string>
</array>
<key>EnvironmentVariables</key><dict>
<key>HOME</key><string>$JOBHOME</string>
<key>TMPDIR</key><string>$JOBHOME/tmp/</string>
<key>POMAR_DATA_ROOT</key><string>$DATA</string>
</dict>
<key>StandardOutPath</key><string>$JOBHOME/vztest.log</string>
<key>StandardErrorPath</key><string>$JOBHOME/vztest.log</string>
<key>RunAtLoad</key><true/>
</dict></plist>
PL
chown root:wheel "$PLIST" && chmod 0644 "$PLIST" && plutil -lint "$PLIST" >/dev/null || { die "plist invalid"; exit 1; }
launchctl bootstrap system "$PLIST" && say OK "daemon loaded" || { die "launchctl bootstrap failed"; exit 1; }
say INFO "waiting for the smoke boot (kernel download and image pull first; up to 25 minutes)"
for i in $(seq 1 150); do
    grep -q "VZTEST-DONE" "$JOBHOME/vztest.log" 2>/dev/null && break
    [ $((i % 6)) = 0 ] && say INFO "still waiting ($((i*10)) s): $(tail -1 "$JOBHOME/vztest.log" 2>/dev/null | cut -c1-120)"
    sleep 10
done
say INFO "--- the daemon's log"
cat "$JOBHOME/vztest.log" 2>/dev/null
if grep -q "VZTEST-DONE exit=0" "$JOBHOME/vztest.log" 2>/dev/null; then
    say OK "VZ booted a guest from a LaunchDaemon running as _pomar"
else
    die "no successful boot (see the daemon's log above)"
fi
say INFO "VM services now: $(ps -axo user=,pid=,args= | grep -c '[c]om.apple.Virtualization.VirtualMachine')"
exit 0
