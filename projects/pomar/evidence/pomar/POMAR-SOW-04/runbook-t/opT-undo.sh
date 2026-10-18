#!/bin/bash
# POMAR runbook T, undo: return eng-uk-0006 to the Tailscale app.
# Runs on the MacBook with sudo, over the LAN or at its keyboard. Only Rod runs it.
# It stops and archives tailscaled, then puts back what step A2 archived: the app,
# /Library/Tailscale and the CLI shim. If the archived app is missing, it installs
# Tailscale's signed package instead. Nothing is deleted.
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ)
BASE=/private/var/pomar-tsd-archive
PKGURL=https://pkgs.tailscale.com/stable/Tailscale-1.102.4-macos.pkg
LOG=/Users/Shared/zeo-prep/pomar-tsd-undo-$TS.log
FAILED=0
say() { printf '%-5s %s\n' "$1" "$2" | tee -a "$LOG"; }
fail() { say FAIL "$1"; FAILED=1; }
[ "$(id -u)" = 0 ] || { echo "FAIL run it with sudo (as shown in the runbook)"; exit 1; }
say INFO "undo start $TS on $(scutil --get LocalHostName)"
SRC=$(ls -1d "$BASE"/20* 2>/dev/null | sort | tail -1)
[ -n "$SRC" ] && say INFO "restoring from $SRC" || say INFO "no archive from step A2 found"
OUTA=$BASE/undo-$TS
mkdir -p "$OUTA" && chmod 700 "$OUTA"
# 1. Stop tailscaled and move its pieces aside.
launchctl bootout system/com.tailscale.tailscaled >/dev/null 2>&1 && say OK "tailscaled stopped" || say INFO "tailscaled was not loaded"
# Explicit names: this volume is case-insensitive, so "Tailscale" and "tailscale" collide.
for pair in "/Library/LaunchDaemons/com.tailscale.tailscaled.plist tsd-plist" "/usr/local/bin/tailscaled tsd-tailscaled" "/usr/local/bin/tailscale tsd-cli" "/Library/Tailscale tsd-state-Library-Tailscale"; do
    p=${pair% *}
    n=${pair#* }
    [ -e "$p" ] && { mv "$p" "$OUTA/$n" && say OK "moved $p to $OUTA/$n" || fail "could not move $p"; }
done
# 2. Put back what step A2 archived.
if [ -n "$SRC" ]; then
    [ -e "$SRC/state-Library-Tailscale" ] && { mv "$SRC/state-Library-Tailscale" /Library/Tailscale && say OK "restored /Library/Tailscale" || fail "could not restore /Library/Tailscale"; }
    [ -e "$SRC/cli-shim" ] && { mv "$SRC/cli-shim" /usr/local/bin/tailscale && say OK "restored the CLI shim" || fail "could not restore the CLI shim"; }
    if [ -d "$SRC/app-Tailscale.app" ]; then
        if codesign --verify --deep --strict "$SRC/app-Tailscale.app" 2>/dev/null && codesign -dv "$SRC/app-Tailscale.app" 2>&1 | grep -q "TeamIdentifier=W5364U7YZB"; then
            mv "$SRC/app-Tailscale.app" /Applications/Tailscale.app && say OK "restored /Applications/Tailscale.app (signature and team checked)" || fail "could not restore the app"
        else
            fail "the archived app fails its signature check; installing the package instead"
        fi
    fi
fi
# 3. No app back? Install Tailscale's signed package.
if [ ! -d /Applications/Tailscale.app ]; then
    P=$OUTA/Tailscale.pkg
    curl -fsSL -o "$P" "$PKGURL" && say OK "downloaded $PKGURL" || { fail "download failed"; }
    if [ -s "$P" ] && pkgutil --check-signature "$P" | grep -q "Tailscale Inc. (W5364U7YZB)"; then
        installer -pkg "$P" -target / 2>&1 | tail -1 | tee -a "$LOG"
        [ -d /Applications/Tailscale.app ] && say OK "installed the signed package" || fail "package install failed"
    else
        fail "package missing or not signed by Tailscale Inc. (W5364U7YZB); not installed"
    fi
fi
say NEXT "at the MacBook's screen (or Screen Sharing over the LAN): open Tailscale from Applications, allow its system extension in System Settings if asked, and log in. In the admin console, remove the node tailscaled registered."
say DONE "undo finished (failed=$FAILED). Log: $LOG"
exit $FAILED
