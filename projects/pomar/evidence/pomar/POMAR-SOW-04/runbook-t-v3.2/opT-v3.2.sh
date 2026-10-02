#!/bin/bash
# POMAR runbook T v3.2: move eng-uk-0006 from the Tailscale app to tailscaled, the
# background service that keeps the MacBook on the tailnet with nobody logged in.
# ONE script, run the SAME way every time; it works out where it is and does the next
# step, and says what comes next. Safe to run again at any point.
#
#   On the MacBook (from the iMac, over the LAN), as riverar with sudo:
#     sudo bash opT-v3.2.sh "$SSH_CONNECTION"   do the next step of the switch
#     sudo bash opT-v3.2.sh restart-test        the no-login restart, once the stream says go
#     sudo bash opT-v3.2.sh undo                back to the Tailscale app (only if asked)
#   On the iMac, no sudo:
#     bash opT-v3.2.sh probe [minutes]          watch the MacBook during the test
#
# It keeps every condition of the elders' ruling and note on runbook T: LAN-only
# cutover, FileVault authrestart checked first, nothing deleted (all archived under
# /private/var/pomar-tsd-archive), refuse rather than repeat, the extension's removal
# read rather than guessed, no restart loop, KeepAlive, output to the bounded system
# log, interactive login with no auth key, and an undo. Logs go to /Users/Shared/zeo-prep/.
#
# v3.2 (elders' note r21): the old extension is removed the supported way (a checked copy of
# the archived app placed in /Applications, dragged to the Trash in Finder by Rod), the "app is
# back" guard recognises that copy and only that copy, a leftover VPN configuration is reported
# before the install, and the stream is reported running only when claude is really alive.
set -u
TAG=v1.102.4
# v3.1: v1.102.4 is an annotated tag. 3caf7d9e is the TAG OBJECT (what the running app reports);
# the commit it points to is bbcd7d1f (read from GitHub's API). v3 compared HEAD with the tag
# object and stopped safely at the build. Both are checked now.
WANT_TAG=3caf7d9e7dcaba589cfc58beda596929733e4fea
WANT_COMMIT=bbcd7d1fc2054b9189ebc1531acf74bd880ca0c8
REPO=https://github.com/tailscale/tailscale.git
GO=/opt/homebrew/bin/go
OPUSER=riverar
HOSTNAME_WANT=ENG-UK-0006
NAME=eng-uk-0006.tail29b7b0.ts.net
ADDR=100.125.183.112
OUT=/Users/$OPUSER/pomar-tsd/out
BASE=/private/var/pomar-tsd-archive
PLIST=/Library/LaunchDaemons/com.tailscale.tailscaled.plist
LABEL=com.tailscale.tailscaled
SOCK=/var/run/tailscaled.socket
TSD=/usr/local/bin/tailscaled
TSC=/usr/local/bin/tailscale
PKGURL=https://pkgs.tailscale.com/stable/Tailscale-1.102.4-macos.pkg
TS=$(date -u +%Y%m%dT%H%M%SZ)
MODE=run
case "${1:-}" in probe|build|undo|restart-test) MODE=$1 ;; esac
FAILED=0
LOG=/Users/Shared/zeo-prep/pomar-tsd-v3-$MODE-$TS.log
say() { printf '%-5s %s\n' "$1" "$2" | tee -a "$LOG"; }
fail() { say FAIL "$1"; FAILED=1; }
stop() { say FAIL "$1"; say DONE "stopped here; nothing more was changed (failed=1). Log: $LOG"; exit 1; }
big() { printf '\n==> %s\n\n' "$1" | tee -a "$LOG"; }

# ---------------------------------------------------------------- iMac: the probe
if [ $MODE = probe ]; then
    [ "$(scutil --get LocalHostName)" != "$HOSTNAME_WANT" ] || { echo "The probe runs on the iMac, not the MacBook."; exit 1; }
    MIN=${2:-60}
    D=$HOME/pomar-tsd; mkdir -p "$D"; PLOG=$D/pomar-tsd-probe-$TS.log
    start=$(date +%s); last_n=$start; last_a=$start; max_n=0; max_a=0; wrong=0; tick=0
    summary() {
        now=$(date +%s)
        [ $((now - last_n)) -gt $max_n ] && max_n=$((now - last_n))
        [ $((now - last_a)) -gt $max_a ] && max_a=$((now - last_a))
        echo "SUMMARY $(date -u +%FT%TZ) ran $((now - start))s: longest gap by name ${max_n}s, by address ${max_a}s; name resolved elsewhere ${wrong} time(s)" | tee -a "$PLOG"
        scp -4 -q "$PLOG" "$OPUSER@eng-uk-0006.local:/Users/Shared/zeo-prep/" && echo "PROBE LOG SENT to the MacBook" || echo "Could not send the probe log: say stuck at T probe"
    }
    trap 'summary; exit 0' INT TERM
    echo "START $(date -u +%FT%TZ) probing $NAME and $ADDR every 5 s for up to $MIN minutes (Ctrl-C to stop)" | tee -a "$PLOG"
    end=$((start + MIN * 60))
    while [ "$(date +%s)" -lt $end ]; do
        now=$(date +%s); t=$(date -u +%FT%TZ)
        res=$(dscacheutil -q host -a name "$NAME" 2>/dev/null | awk '/^ip_address/ {print $2; exit}')
        if nc -z -G 3 "$NAME" 22 >/dev/null 2>&1; then n=ok; [ $((now - last_n)) -gt $max_n ] && max_n=$((now - last_n)); last_n=$now; else n=FAIL; fi
        if nc -z -G 3 "$ADDR" 22 >/dev/null 2>&1; then a=ok; [ $((now - last_a)) -gt $max_a ] && max_a=$((now - last_a)); last_a=$now; else a=FAIL; fi
        [ -z "$res" ] || [ "$res" = "$ADDR" ] || wrong=$((wrong + 1))
        echo "$t name=$n addr=$a resolves=${res:-none}" >> "$PLOG"
        tick=$((tick + 1))
        [ $((tick % 12)) = 1 ] && echo "$t name=$n addr=$a (still watching; Ctrl-C when the stream says so)"
        sleep 5
    done
    summary
    exit 0
fi

# ---------------------------------------------------------------- MacBook: common checks
[ "$(scutil --get LocalHostName)" = "$HOSTNAME_WANT" ] || { echo "FAIL this runs on the MacBook ($HOSTNAME_WANT), not here"; exit 1; }

# ---------------------------------------------------------------- build (as riverar, never root)
if [ $MODE = build ]; then
    [ "$(id -un)" = "$OPUSER" ] && [ "$(id -u)" != 0 ] || { echo "FAIL the build runs as $OPUSER without root"; exit 1; }
    B=""
    finish_build() {
        if [ -n "$B" ] && [ -d "$B" ]; then
            GOPATH=$B/gopath "$GO" clean -modcache >/dev/null 2>&1
            case "$B" in /private/var/tmp/pomar-tsd-build.*) rm -rf "$B" ;; esac
        fi
        exit $FAILED
    }
    say INFO "build start: tag $TAG, expected tag object $WANT_TAG, commit $WANT_COMMIT; $("$GO" version 2>/dev/null) at $(readlink -f "$GO")"
    [ -x "$GO" ] || { fail "Go is not at $GO"; finish_build; }
    B=$(mktemp -d /private/var/tmp/pomar-tsd-build.XXXXXX) || { fail "mktemp failed"; finish_build; }
    git -c advice.detachedHead=false clone -q --depth 1 --branch "$TAG" "$REPO" "$B/src" 2>&1 | grep -v "is not a commit" | tee -a "$LOG"
    [ -d "$B/src/.git" ] || { fail "clone of $TAG failed"; finish_build; }
    gtag=$(git -C "$B/src" rev-parse "refs/tags/$TAG" 2>/dev/null)
    gtype=$(git -C "$B/src" cat-file -t "refs/tags/$TAG" 2>/dev/null)
    gcommit=$(git -C "$B/src" rev-parse "$TAG^{commit}" 2>/dev/null)
    ghead=$(git -C "$B/src" rev-parse HEAD)
    [ "$gtag" = "$WANT_TAG" ] && [ "$gtype" = tag ] && say OK "tag $TAG is the tag object $gtag" || { fail "tag $TAG is $gtag ($gtype), expected tag object $WANT_TAG"; finish_build; }
    [ "$gcommit" = "$WANT_COMMIT" ] && [ "$ghead" = "$WANT_COMMIT" ] && say OK "it points to commit $gcommit, which is checked out" || { fail "tag points to $gcommit, HEAD is $ghead, expected $WANT_COMMIT"; finish_build; }
    [ -z "$(git -C "$B/src" status --porcelain)" ] && say OK "clean checkout" || { fail "checkout not clean"; finish_build; }
    cd "$B/src" || { fail "cd failed"; finish_build; }
    export GOTOOLCHAIN=local GOFLAGS=-mod=readonly GOPATH=$B/gopath GOCACHE=$B/gocache
    "$GO" mod download 2>&1 | tail -3 | tee -a "$LOG"
    v=$("$GO" mod verify 2>&1 | tail -1)
    [ "$v" = "all modules verified" ] && say OK "go mod verify: $v" || { fail "go mod verify: $v"; finish_build; }
    mkdir -p "$OUT" && chmod 700 "$(dirname "$OUT")" || { fail "cannot create $OUT"; finish_build; }
    rm -f "$OUT/tailscaled" "$OUT/tailscale" "$OUT/SHA256SUMS"
    for c in tailscaled tailscale; do
        say INFO "building $c (a few minutes)"
        "$GO" build -trimpath -o "$OUT/$c" "./cmd/$c" 2>&1 | tail -5 | tee -a "$LOG"
        [ -x "$OUT/$c" ] && say OK "built $c" || { fail "build of $c failed"; finish_build; }
    done
    (cd "$OUT" && shasum -a 256 tailscaled tailscale > SHA256SUMS)
    while read -r h f; do say INFO "sha256 $h $f"; done < "$OUT/SHA256SUMS"
    finish_build
fi

[ "$(id -u)" = 0 ] || { echo "FAIL run it with sudo, exactly as the runbook shows"; exit 1; }

app_present() { [ -d /Applications/Tailscale.app ]; }
tsd_present() { [ -e "$TSD" ] || [ -e "$PLIST" ]; }
# v3.2: the copy of the archived app placed in /Applications for the Finder removal (r21 section 3.1),
# recognised by the inode recorded when it was placed. Anything else there is a real reinstall.
placed_copy() {
    [ -n "${A:-}" ] && [ -f "$A/placed-copy-inode" ] && app_present && [ "$(stat -f %i /Applications/Tailscale.app)" = "$(cat "$A/placed-copy-inode")" ]
}
app_live() { app_present && ! placed_copy; }
ext_line() { systemextensionsctl list 2>/dev/null | grep io.tailscale; }
ext_state() { ext_line | sed 's/.*\(\[[^]]*\]\).*/\1/' | tr '\n' ' '; }
archive() { A=""; for d in "$BASE"/20*; do [ -f "$d/cutover-epoch" ] && A=$d; done; echo "$A"; }
boot_epoch() { sysctl -n kern.boottime | sed -n 's/^{ sec = \([0-9]*\),.*/\1/p'; }
build_ok() { (cd "$OUT" 2>/dev/null && shasum -a 256 -c SHA256SUMS >/dev/null 2>&1); }
tsjson() { "$TSC" status --json 2>/dev/null; }
fv_check() {
    ar=$(fdesetup supportsauthrestart 2>&1)
    fvu=$(fdesetup list 2>&1 | cut -d, -f1 | tr '\n' ' ')
    say INFO "FileVault: supportsauthrestart=$ar; users: $fvu"
    [ "$ar" = true ] || stop "FileVault authrestart is not supported, so a restart would stop at the unlock screen"
    echo " $fvu " | grep -q " $OPUSER " || stop "$OPUSER is not a FileVault user, so authrestart cannot be used"
    say OK "the MacBook can restart without stopping at the unlock screen"
}
restart_now() { # reason
    big "$1"
    echo "The MacBook will restart now. It asks for YOUR MacBook password. This window then closes."
    echo "Wait 3 minutes, then paste the RUN-AGAIN line from the runbook. The script carries on from here."
    printf 'Press Enter to restart (or Ctrl-C to stop): '; read -r _ || stop "no keyboard input, so no restart: run it again from the runbook line"
    say INFO "authrestart requested: $1"
    fdesetup authrestart
    exit 0
}
# v3.2: the stream counts as running only if zclaude (from its pidfile) is alive AND has a live
# claude child, twice, 6 s apart. v3.1 printed OK once tmux had started, while Gatekeeper had
# killed claude (2026-09-26 03:03Z). A quarantine tag on the claude binary is reported, never removed.
stream_alive() {
    local p
    p=$(cat /Users/rodbot/zeo/run/pomar.pid 2>/dev/null)
    [ -n "$p" ] || return 1
    ps -p "$p" -o command= 2>/dev/null | grep -q "zclaude pomar" || return 1
    ps -axo pid=,ppid=,comm= | awk -v p="$p" '$2 == p && $3 ~ /(^|\/)claude$/ {found=1} END {exit !found}' || return 1
    STREAM_PID=$p
}
ensure_stream() { # after a restart, bring the stream back, and say whether it really runs
    local T=/opt/homebrew/bin/tmux Z="/Users/rodbot/zeo/bin/zclaude pomar /Users/rodbot/zeo/code/pomar matorclawson --continue" CB q i
    CB=$(readlink -f /opt/homebrew/bin/claude 2>/dev/null)
    q=$(xattr -p com.apple.quarantine "$CB" 2>/dev/null)
    [ -n "$q" ] && say WARN "the Claude binary $CB carries a Gatekeeper quarantine tag ($q); macOS may kill the stream when it starts. This script does not remove it: tell the stream (or the elders) what this line says"
    if stream_alive; then say OK "the stream is running (zclaude pid $STREAM_PID, with claude)"; return 0; fi
    if sudo -u rodbot $T has-session -t pomar 2>/dev/null; then
        sudo -u rodbot -i $T new-window -t pomar "$Z" >/dev/null 2>&1
    else
        sudo -u rodbot -i $T new-session -d -s pomar "$Z" >/dev/null 2>&1
    fi
    for i in 1 2 3 4 5 6 7 8 9 10; do sleep 3; stream_alive && break; done
    sleep 6
    if stream_alive; then
        say OK "the stream was started again and is running (zclaude pid $STREAM_PID, with claude; checked twice, 6 s apart)"
    else
        say WARN "the stream is NOT running: tmux is there, but zclaude and claude are not both alive after 36 s. The switch carries on; open the stream's window with line 3 and tell the stream what it shows"
    fi
}
copy_log() { # tailscaled's output from the unified log, without login links
    /usr/bin/log show --last 6h --style compact --predicate 'process == "logger"' 2>/dev/null | grep -v 'login.tailscale.com/a/' > "/Users/Shared/zeo-prep/pomar-tsd-tailscaled-$TS.log"
    chown "$OPUSER" "/Users/Shared/zeo-prep/pomar-tsd-tailscaled-$TS.log" 2>/dev/null
}

# ---------------------------------------------------------------- undo
if [ $MODE = undo ]; then
    say INFO "undo start $TS"
    SRC=""
    for d in "$BASE"/20*; do { [ -e "$d/app-Tailscale.app" ] || [ -e "$d/state-Library-Tailscale" ]; } && SRC=$d; done
    [ -n "$SRC" ] && say INFO "restoring from $SRC" || say INFO "no archive holding the app or its state: the signed package is installed instead"
    TEAM=W5364U7YZB
    [ -n "$SRC" ] && [ -s "$SRC/app-team-id" ] && TEAM=$(cat "$SRC/app-team-id") && say INFO "Team ID read at the cutover: $TEAM"
    OUTA=$BASE/undo-$TS; mkdir -p "$OUTA" && chmod 700 "$OUTA"
    WAS=no; tsd_present && WAS=yes
    launchctl bootout system/$LABEL >/dev/null 2>&1 && say OK "tailscaled stopped" || say INFO "tailscaled was not loaded"
    for pair in "$PLIST tsd-plist" "$TSD tsd-tailscaled"; do
        p=${pair% *}; n=${pair#* }
        [ -e "$p" ] && { mv "$p" "$OUTA/$n" && say OK "moved $p aside" || fail "could not move $p"; }
    done
    if [ -e "$TSC" ] && ! grep -q "Tailscale.app/Contents/MacOS" "$TSC" 2>/dev/null; then
        mv "$TSC" "$OUTA/tsd-cli" && say OK "moved tailscaled's CLI aside" || fail "could not move $TSC"
    fi
    if [ -e /Library/Tailscale ] && { [ -e /Library/Tailscale/tailscaled.state ] || [ $WAS = yes ]; } && [ ! -e /Library/Tailscale/profile-data ]; then
        mv /Library/Tailscale "$OUTA/tsd-state-Library-Tailscale" && say OK "moved tailscaled's state aside" || fail "could not move /Library/Tailscale"
    fi
    if [ -n "$SRC" ]; then
        [ -e "$SRC/state-Library-Tailscale" ] && { [ -e /Library/Tailscale ] && fail "/Library/Tailscale still present; not restoring over it" || { mv "$SRC/state-Library-Tailscale" /Library/Tailscale && say OK "restored the app's state"; }; }
        [ -e "$SRC/cli-shim" ] && { [ -e "$TSC" ] && say INFO "a CLI is already in place" || { mv "$SRC/cli-shim" "$TSC" && say OK "restored the app's CLI"; }; }
        if [ -d "$SRC/app-Tailscale.app" ] && ! app_present; then
            if codesign --verify --deep --strict "$SRC/app-Tailscale.app" 2>/dev/null && codesign -dv "$SRC/app-Tailscale.app" 2>&1 | grep -q "^TeamIdentifier=$TEAM$"; then
                mv "$SRC/app-Tailscale.app" /Applications/Tailscale.app && say OK "restored Tailscale.app (signature and Team ID $TEAM checked)"
            else
                fail "the archived app fails its signature or Team ID check; installing the package instead"
            fi
        fi
    fi
    if ! app_present; then
        P=$OUTA/Tailscale.pkg
        curl -fsSL -o "$P" "$PKGURL" && say OK "downloaded Tailscale's package" || fail "download failed"
        if [ -s "$P" ] && pkgutil --check-signature "$P" | grep -q "($TEAM)"; then
            installer -pkg "$P" -target / 2>&1 | tail -1 | tee -a "$LOG"
            app_present && say OK "installed Tailscale's signed package" || fail "package install failed"
        else
            fail "package missing or not signed by Team ID $TEAM; not installed"
        fi
    fi
    big "Undo done. Now, at the MacBook's screen: open Tailscale from Applications, allow its system extension if asked, and log in."
    say NEXT "if the admin-page clicks had been done: remove the machine tailscaled registered; rename the app's new machine eng-uk-0006, set its IPv4 to $ADDR, disable key expiry"
    say DONE "undo finished (failed=$FAILED). Log: $LOG"
    exit $FAILED
fi

# ---------------------------------------------------------------- restart-test (step B)
if [ $MODE = restart-test ]; then
    say INFO "restart-test start $TS"
    tsd_present || stop "tailscaled is not installed yet: finish the switch first"
    j=$(tsjson)
    [ "$(echo "$j" | /usr/bin/jq -r .BackendState)" = Running ] || stop "tailscaled is not running and logged in"
    echo "$j" | /usr/bin/jq -r '.Self.TailscaleIPs[]' | grep -qx "$ADDR" || stop "the address is not $ADDR yet"
    who=$(stat -f %Su /dev/console)
    [ "$who" = root ] || stop "someone is still logged in at the MacBook's screen ($who): log them out first (Apple menu, Log Out)"
    say OK "nobody is logged in at the screen; tailscaled is up at $ADDR"
    fv_check
    say INFO "runs since boot before the test: $(launchctl print system/$LABEL 2>/dev/null | sed -n 's/^[[:space:]]*runs = //p')"
    copy_log
    restart_now "The no-login restart test: after it, do NOT log in at the MacBook. Watch the probe window on the iMac."
fi

# ---------------------------------------------------------------- run: the next step of the switch
say INFO "run start $TS; this script does the next step, and is safe to run again"
ensure_stream
A=$(archive)

# Anything unexpected: stop and say so.
if app_present && tsd_present && ! placed_copy; then stop "both the Tailscale app and tailscaled are present: say stuck at T"; fi
if app_present && [ -n "$A" ] && ! placed_copy; then stop "the Tailscale app is back although the switch has started ($A), and it is not the copy placed for the Finder removal: say stuck at T"; fi

# Step 1: build (as riverar), unless an intact build is already there.
if app_live && ! build_ok; then
    big "Step 1 of 5: building Tailscale's background service from its source (5 to 15 minutes, no action needed)"
    sudo -u "$OPUSER" -H /bin/bash "$0" build || stop "the build failed: say stuck at T build"
    build_ok || stop "the build left no intact binaries: say stuck at T build"
    say OK "build done"
fi

# Step 2: the cutover (only over the LAN or at the keyboard).
if app_live; then
    big "Step 2 of 5: taking the Tailscale app out of service (nothing is deleted; all is archived)"
    client=${1:-}; client=${client%% *}
    case "$client" in
        "") say INFO "no SSH connection given: at the MacBook's keyboard" ;;
        100.*|fd7a:*) stop "this session comes over Tailscale ($client); it would be cut. Use the runbook's LAN line" ;;
        10.*|192.168.*|172.*|fe80:*) say OK "this session comes over the LAN from $client" ;;
        *) stop "unrecognised client address $client" ;;
    esac
    fv_check
    for d in "$BASE"/20*; do [ -d "$d" ] && [ -n "$(ls -A "$d" 2>/dev/null)" ] && stop "an archive already exists ($d): say stuck at T"; done
    team=$(codesign -dv /Applications/Tailscale.app 2>&1 | sed -n 's/^TeamIdentifier=//p')
    [ -n "$team" ] || stop "could not read the app's TeamIdentifier"
    ARCH=$BASE/$TS
    mkdir -p "$ARCH" && chmod 700 "$BASE" "$ARCH" || stop "cannot create $ARCH"
    echo "$team" > "$ARCH/app-team-id"; date +%s > "$ARCH/cutover-epoch"
    say OK "archive $ARCH; the app's Team ID $team; extension before: $(ext_state)"
    scutil --nc stop Tailscale >/dev/null 2>&1 && say OK "Tailscale connection stopped" || say INFO "Tailscale connection was not up"
    pkill -x Tailscale >/dev/null 2>&1 && say OK "Tailscale app quit" || say INFO "Tailscale app was not running"
    sleep 5
    for pair in "/Applications/Tailscale.app app-Tailscale.app" "/Library/Tailscale state-Library-Tailscale" "$TSC cli-shim"; do
        p=${pair% *}; n=${pair#* }
        if [ -e "$p" ]; then mv "$p" "$ARCH/$n" && say OK "archived $p" || fail "could not move $p"; else say INFO "$p absent"; fi
    done
    [ $FAILED = 0 ] || stop "the cutover could not archive everything: say stuck at T"
    sleep 10
    A=$ARCH
fi

# Step 3 (v3.2, elders' note r21 section 3): moving the app with mv does not deactivate its extension, and a
# restart does not remove it (read on 2026-09-26: still [activated enabled] after authrestart).
# It is removed Apple's supported way: a checked copy of the archived app is placed in
# /Applications (the original stays archived for the undo), Rod drags it to the Trash in Finder,
# and macOS asks to remove the extension. Each run reads the state. A restart happens only for
# [terminated waiting to uninstall on reboot] with no restart since the removal; anything else stops.
if [ -n "$(ext_line)" ]; then
    st=$(ext_state); boot=$(boot_epoch)
    case "$boot" in ''|*[!0-9]*) stop "could not read the boot time: say stuck at T" ;; esac
    { [ -n "$A" ] && [ -d "$A/app-Tailscale.app" ]; } || stop "the old extension is listed but there is no archived app to place: say stuck at T"
    if [ ! -f "$A/removal-epoch" ]; then
        big "Step 3 of 5: removing the old Tailscale extension the way Apple supports it (the app goes to the Trash in Finder)"
        team=$(cat "$A/app-team-id" 2>/dev/null)
        [ -n "$team" ] || stop "no Team ID was recorded at the cutover: say stuck at T"
        { codesign --verify --deep --strict "$A/app-Tailscale.app" 2>/dev/null && codesign -dv "$A/app-Tailscale.app" 2>&1 | grep -q "^TeamIdentifier=$team$"; } || stop "the archived app fails its signature or Team ID check: say stuck at T"
        app_present && stop "something is already at /Applications/Tailscale.app: say stuck at T"
        ditto "$A/app-Tailscale.app" /Applications/Tailscale.app || stop "could not place the copy: say stuck at T"
        { codesign --verify --deep --strict /Applications/Tailscale.app 2>/dev/null && codesign -dv /Applications/Tailscale.app 2>&1 | grep -q "^TeamIdentifier=$team$"; } || stop "the placed copy fails its signature or Team ID check: say stuck at T"
        stat -f %i /Applications/Tailscale.app > "$A/placed-copy-inode"
        date +%s > "$A/removal-epoch"
        say OK "a checked copy of the app is in /Applications (Team ID $team); the archived original stays for the undo"
    fi
    rem=$(cat "$A/removal-epoch")
    if placed_copy; then
        big "Your turn, at the MacBook's screen (or Screen Sharing: on the iMac, Finder > Go > Connect to Server > vnc://eng-uk-0006.local)"
        echo "  1. Open Finder > Applications. Do NOT open Tailscale."
        echo "  2. Drag Tailscale to the Trash. When macOS asks to remove its extension, type the admin (riverar) name and password."
        echo "  3. Do NOT empty the Trash."
        echo "  4. Then paste the RUN-AGAIN line (line 2) on the iMac."
        say INFO "waiting for the drag to the Trash; extension state now $st"
        say DONE "paused for the Finder step (failed=0). Log: $LOG"
        exit 0
    fi
    app_present && stop "an app is at /Applications/Tailscale.app that is not the placed copy: say stuck at T"
    case "$st" in
        *"terminated waiting to uninstall on reboot"*)
            [ "$boot" -gt "$rem" ] && stop "the old Tailscale extension is still listed after the restart that should remove it (state $st): say stuck at T"
            fv_check
            restart_now "Step 3 of 5: macOS removes the old extension (state $st) at this one restart" ;;
        *)
            stop "the old Tailscale extension is still listed after the Trash step (state $st): say stuck at T" ;;
    esac
fi
say OK "no old Tailscale extension listed"

# Step 4: install and start tailscaled.
if ! tsd_present; then
    big "Step 4 of 5: installing Tailscale's background service"
    build_ok || stop "the build is missing or changed: say stuck at T"
    # v3.2 (r21 section 3.4): a Tailscale VPN configuration left after the extension is gone is reported, not removed.
    if scutil --nc list 2>/dev/null | grep -q io.tailscale; then
        stop "the old Tailscale VPN configuration is still listed ($(scutil --nc list | grep io.tailscale | tr -s ' ' | cut -c1-100)): say stuck at T"
    fi
    install -o root -g wheel -m 0755 "$OUT/tailscaled" "$TSD" && install -o root -g wheel -m 0755 "$OUT/tailscale" "$TSC" || stop "install failed"
    say OK "installed: $(shasum -a 256 "$TSD" "$TSC" | awk '{printf "%s %s; ", $1, $2}')"
    mkdir -p /Library/Tailscale && chown root:wheel /Library/Tailscale && chmod 700 /Library/Tailscale
    cat > "$PLIST" <<'PLIST_END'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.tailscale.tailscaled</string>
    <key>ProgramArguments</key>
    <array>
        <string>/bin/bash</string>
        <string>-c</string>
        <string>exec /usr/local/bin/tailscaled --state=/Library/Tailscale/tailscaled.state --socket=/var/run/tailscaled.socket &gt; &gt;(exec /usr/bin/logger -t tailscaled) 2&gt;&amp;1</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
</dict>
</plist>
PLIST_END
    chown root:wheel "$PLIST" && chmod 644 "$PLIST"
    plutil -lint "$PLIST" | grep -q ": OK$" && say OK "service definition written and valid" || stop "plist lint failed"
    launchctl bootstrap system "$PLIST" && say OK "service started" || stop "launchctl bootstrap failed"
fi
launchctl print system/$LABEL >/dev/null 2>&1 || { launchctl bootstrap system "$PLIST" && say OK "service started again"; }
for i in $(seq 1 30); do [ -S "$SOCK" ] && break; sleep 1; done
[ -S "$SOCK" ] || stop "the service did not come up: say stuck at T"

# Step 5: log in (interactive; you approve it in the browser).
state=$(tsjson | /usr/bin/jq -r .BackendState)
if [ "$state" != Running ]; then
    big "Step 5 of 5: log the MacBook in. A link appears below: hold Cmd and double-click it, log in as the same user who owns the old eng-uk-0006, and approve the machine."
    # In the foreground, so the link shows here and it waits for the approval; the link is never logged.
    "$TSC" up --accept-routes --timeout=15m
    [ "$(tsjson | /usr/bin/jq -r .BackendState)" = Running ] || stop "not logged in after 15 minutes: run this again to get a new link"
    say OK "logged in"
fi

# The admin-page clicks, checked until they are right.
while :; do
    j=$(tsjson)
    dns=$(echo "$j" | /usr/bin/jq -r .Self.DNSName)
    ip=$(echo "$j" | /usr/bin/jq -r '.Self.TailscaleIPs[0]')
    exp=$(echo "$j" | /usr/bin/jq -r '.Self.KeyExpiry // "off"')
    okn=no; oki=no; oke=no
    [ "$dns" = "$NAME." ] && okn=yes
    [ "$ip" = "$ADDR" ] && oki=yes
    [ "$exp" = off ] && oke=yes
    say INFO "now: name $dns, address $ip, key expiry $exp"
    [ $okn$oki$oke = yesyesyes ] && break
    big "Four clicks in Tailscale's admin page (https://login.tailscale.com/admin/machines):"
    echo "  1. the OLD eng-uk-0006 (offline): ... menu > Remove"
    echo "  2. this new machine ($dns): ... > Edit machine name > turn off Auto-generate > eng-uk-0006 > Save   [$okn]"
    echo "  3. this new machine: ... > Edit machine IPv4 > $ADDR > Save   [$oki]"
    echo "     If it refuses that address, do NOT pick another: press Ctrl-C and say stuck at T admin"
    echo "  4. this new machine: ... > Disable key expiry   [$oke]"
    printf 'When done, press Enter to check again: '; read -r _ || stop "no keyboard input: run it again from the runbook line"
done
say OK "name $NAME, address $ADDR, key expiry off"
say INFO "service runs since boot: $(launchctl print system/$LABEL 2>/dev/null | sed -n 's/^[[:space:]]*runs = //p'); peers: $(tsjson | /usr/bin/jq -r '[.Peer[] | select(.Online) | "\(.HostName)=\(if .CurAddr != "" then "direct" else "relay" end)"] | join(" ")')"
say INFO "old extension: $( [ -n "$(ext_line)" ] && echo "STILL LISTED" || echo none ); Tailscale.app: $(app_present && echo PRESENT || echo none)"
copy_log
big "The switch is done. Tell the stream: T switch done. It checks everything and tells you when the logout-and-restart test can start."
say DONE "run finished (failed=$FAILED). Log: $LOG"
exit $FAILED
