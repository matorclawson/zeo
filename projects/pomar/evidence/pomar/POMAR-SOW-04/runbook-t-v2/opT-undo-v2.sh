#!/bin/bash
# POMAR runbook T, undo (v2): return eng-uk-0006 to the Tailscale app.
# Runs on the MacBook with sudo, over the LAN or at its keyboard. Only Rod runs it.
# It stops and archives tailscaled, then puts back what step A2 archived: the app,
# /Library/Tailscale and the CLI shim. If the archived app is missing, or fails its
# check, it installs Tailscale's signed package instead. Nothing is deleted.
# v2 (elders' note on runbook T, 2.1, 3): restores from the newest archive that holds
# the app or its state, and names it; checks the Team ID A2 read, not a typed constant;
# says what the undo cannot bring back after the console acts.
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ)
BASE=/private/var/pomar-tsd-archive
PKGURL=https://pkgs.tailscale.com/stable/Tailscale-1.102.4-macos.pkg
LOG=/Users/Shared/zeo-prep/pomar-tsd-undo-$TS.log
FAILED=0
say() { printf '%-5s %s\n' "$1" "$2" | tee -a "$LOG"; }
fail() { say FAIL "$1"; FAILED=1; }
[ "$(id -u)" = 0 ] || { echo "FAIL run it with sudo (as shown in the runbook)"; exit 1; }
say INFO "undo v2 start $TS on $(scutil --get LocalHostName)"
SRC=""
for d in "$BASE"/20*; do
    { [ -e "$d/app-Tailscale.app" ] || [ -e "$d/state-Library-Tailscale" ]; } && SRC=$d
done
[ -n "$SRC" ] && say INFO "restoring from $SRC (the newest archive holding the app or its state)" || say INFO "no archive holding the app or its state: the package is installed instead"
TEAM=W5364U7YZB
[ -n "$SRC" ] && [ -s "$SRC/app-team-id" ] && TEAM=$(cat "$SRC/app-team-id") && say INFO "Team ID read by A2: $TEAM"
OUTA=$BASE/undo-$TS
mkdir -p "$OUTA" && chmod 700 "$OUTA"
# 1. Stop tailscaled and move ONLY its pieces aside (safe to run twice: the app's own
#    state and CLI shim are recognised and left alone).
TSD=no
{ [ -e /usr/local/bin/tailscaled ] || [ -e /Library/LaunchDaemons/com.tailscale.tailscaled.plist ]; } && TSD=yes
say INFO "tailscaled installed at start: $TSD"
launchctl bootout system/com.tailscale.tailscaled >/dev/null 2>&1 && say OK "tailscaled stopped" || say INFO "tailscaled was not loaded"
# Explicit names: this volume is case-insensitive, so "Tailscale" and "tailscale" collide.
for pair in "/Library/LaunchDaemons/com.tailscale.tailscaled.plist tsd-plist" "/usr/local/bin/tailscaled tsd-tailscaled"; do
    p=${pair% *}
    n=${pair#* }
    [ -e "$p" ] && { mv "$p" "$OUTA/$n" && say OK "moved $p to $OUTA/$n" || fail "could not move $p"; }
done
if [ -e /usr/local/bin/tailscale ]; then
    if grep -q "Tailscale.app/Contents/MacOS" /usr/local/bin/tailscale 2>/dev/null; then
        say INFO "/usr/local/bin/tailscale is the app's CLI shim: left alone"
    else
        mv /usr/local/bin/tailscale "$OUTA/tsd-cli" && say OK "moved /usr/local/bin/tailscale to $OUTA/tsd-cli" || fail "could not move /usr/local/bin/tailscale"
    fi
fi
if [ -e /Library/Tailscale ]; then
    if { [ -e /Library/Tailscale/tailscaled.state ] || [ $TSD = yes ]; } && [ ! -e /Library/Tailscale/profile-data ]; then
        mv /Library/Tailscale "$OUTA/tsd-state-Library-Tailscale" && say OK "moved tailscaled's /Library/Tailscale to $OUTA/tsd-state-Library-Tailscale" || fail "could not move /Library/Tailscale"
    else
        say INFO "/Library/Tailscale is not tailscaled's (no tailscaled.state, or the app's profile-data): left alone"
    fi
fi
# 2. Put back what step A2 archived, never over something already there.
if [ -n "$SRC" ]; then
    if [ -e "$SRC/state-Library-Tailscale" ]; then
        [ -e /Library/Tailscale ] && fail "/Library/Tailscale is still present; not restoring over it" || { mv "$SRC/state-Library-Tailscale" /Library/Tailscale && say OK "restored /Library/Tailscale" || fail "could not restore /Library/Tailscale"; }
    fi
    if [ -e "$SRC/cli-shim" ]; then
        [ -e /usr/local/bin/tailscale ] && say INFO "a CLI is already at /usr/local/bin/tailscale; the shim stays in the archive" || { mv "$SRC/cli-shim" /usr/local/bin/tailscale && say OK "restored the CLI shim" || fail "could not restore the CLI shim"; }
    fi
    if [ -d "$SRC/app-Tailscale.app" ] && [ -e /Applications/Tailscale.app ]; then
        say INFO "/Applications/Tailscale.app is already present; the archived app stays in the archive"
    elif [ -d "$SRC/app-Tailscale.app" ]; then
        if codesign --verify --deep --strict "$SRC/app-Tailscale.app" 2>/dev/null && codesign -dv "$SRC/app-Tailscale.app" 2>&1 | grep -q "^TeamIdentifier=$TEAM$"; then
            mv "$SRC/app-Tailscale.app" /Applications/Tailscale.app && say OK "restored /Applications/Tailscale.app (signature and Team ID $TEAM checked)" || fail "could not restore the app"
        else
            fail "the archived app fails its signature or Team ID check; installing the package instead"
        fi
    fi
fi
# 3. No app back? Install Tailscale's signed package.
if [ ! -d /Applications/Tailscale.app ]; then
    P=$OUTA/Tailscale.pkg
    curl -fsSL -o "$P" "$PKGURL" && say OK "downloaded $PKGURL" || fail "download failed"
    if [ -s "$P" ] && pkgutil --check-signature "$P" | grep -q "($TEAM)"; then
        installer -pkg "$P" -target / 2>&1 | tail -1 | tee -a "$LOG"
        [ -d /Applications/Tailscale.app ] && say OK "installed the signed package" || fail "package install failed"
    else
        fail "package missing or not signed by Team ID $TEAM; not installed"
    fi
fi
say NEXT "at the MacBook's screen (or Screen Sharing over the LAN): open Tailscale from Applications, allow its system extension in System Settings if asked, and log in."
say NEXT "if step A6 had run: the old node was removed, and the restored state belonged to it, so the app registers as a NEW node. In the admin page: remove the node tailscaled registered; then, for the app's new node, rename it eng-uk-0006, set its IPv4 to 100.125.183.112, and disable key expiry."
say DONE "undo finished (failed=$FAILED). Log: $LOG"
exit $FAILED
