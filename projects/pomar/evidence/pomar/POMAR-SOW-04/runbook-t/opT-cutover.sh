#!/bin/bash
# POMAR runbook T, step A2: take the Tailscale app out of service, keeping every piece.
# Runs on the MacBook with sudo, over the LAN (never over the tailnet) or at its keyboard.
# Argument 1: the caller's $SSH_CONNECTION (empty at the keyboard).
# Nothing is deleted: the app, /Library/Tailscale and the CLI shim are moved into
# /private/var/pomar-tsd-archive/<ts>/ (root, 0700), where the undo takes them back.
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ)
ARCH=/private/var/pomar-tsd-archive/$TS
OUT=/Users/riverar/pomar-tsd/out
LOG=/Users/Shared/zeo-prep/pomar-tsd-A2-cutover-$TS.log
FAILED=0
say() { printf '%-5s %s\n' "$1" "$2" | tee -a "$LOG"; }
fail() { say FAIL "$1"; FAILED=1; }
[ "$(id -u)" = 0 ] || { echo "FAIL run it with sudo (as shown in the runbook)"; exit 1; }
say INFO "A2 start $TS on $(scutil --get LocalHostName)"
client=${1:-}
client=${client%% *}
case "$client" in
    "") say INFO "no SSH connection given: at the MacBook's keyboard" ;;
    100.*|fd7a:*) say FAIL "this session comes over the tailnet ($client); it would be cut. Use the LAN (step 0)"; exit 1 ;;
    10.*|192.168.*|172.*) say OK "session comes over the LAN from $client" ;;
    *) say FAIL "unrecognised client address $client; stop"; exit 1 ;;
esac
# The new binaries must already be built and intact.
(cd "$OUT" 2>/dev/null && shasum -a 256 -c SHA256SUMS >/dev/null 2>&1) && say OK "built binaries present and intact" || { say FAIL "no intact build in $OUT: run step A1 first"; exit 1; }
say INFO "before: $(systemextensionsctl list 2>/dev/null | grep -c io.tailscale) Tailscale system extension line(s); VPN: $(scutil --nc list | grep -c io.tailscale) configuration(s)"
mkdir -p "$ARCH" && chmod 700 /private/var/pomar-tsd-archive "$ARCH" || { fail "cannot create $ARCH"; exit 1; }
say OK "archive $ARCH"
# 1. Stop the tunnel and the app.
scutil --nc stop Tailscale >/dev/null 2>&1 && say OK "VPN stop requested" || say INFO "VPN stop: not connected or not found"
pkill -x Tailscale >/dev/null 2>&1 && say OK "Tailscale app stopped" || say INFO "Tailscale app was not running"
sleep 5
# 2. Move the app, the state directory and the CLI shim into the archive.
# Explicit names: this volume is case-insensitive, so "Tailscale" and "tailscale" collide.
for pair in "/Applications/Tailscale.app app-Tailscale.app" "/Library/Tailscale state-Library-Tailscale" "/usr/local/bin/tailscale cli-shim"; do
    p=${pair% *}
    n=${pair#* }
    if [ -e "$p" ]; then
        mv "$p" "$ARCH/$n" && say OK "moved $p to $ARCH/$n" || fail "could not move $p"
    else
        say INFO "$p absent"
    fi
done
sleep 10
# 3. Read, don't guess, whether the extension needs a reboot to go.
ext=$(systemextensionsctl list 2>/dev/null | grep io.tailscale)
if [ -n "$ext" ]; then
    say INFO "extension still listed: $(echo "$ext" | sed 's/.*\[/[/')"
    say NEXT "REBOOT NEEDED: do step A3 (the reboot), then step A4"
    echo "reboot-needed" > "$ARCH/next"
else
    say OK "no Tailscale system extension listed"
    say NEXT "NO REBOOT NEEDED: go straight to step A4"
    echo "install" > "$ARCH/next"
fi
say DONE "A2 cutover finished (failed=$FAILED). Log: $LOG"
exit $FAILED
