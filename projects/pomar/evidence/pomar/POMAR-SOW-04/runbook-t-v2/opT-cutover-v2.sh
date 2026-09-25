#!/bin/bash
# POMAR runbook T, step A2 (v2): take the Tailscale app out of service, keeping every piece.
# Runs on the MacBook with sudo, over the LAN (never over the tailnet) or at its keyboard.
# Argument 1: the caller's $SSH_CONNECTION (empty at the keyboard).
# Nothing is deleted: the app, /Library/Tailscale and the CLI shim are moved into
# /private/var/pomar-tsd-archive/<ts>/ (root, 0700), where the undo takes them back.
# v2 (elders' note on runbook T, 2.1, 2.2, 2.5, 3): refuses to run twice or after A4;
# checks FileVault's authrestart first; records the app's Team ID, the time and the
# extension's state, for A4 and the undo.
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ)
BASE=/private/var/pomar-tsd-archive
ARCH=$BASE/$TS
OUT=/Users/riverar/pomar-tsd/out
LOG=/Users/Shared/zeo-prep/pomar-tsd-A2-cutover-$TS.log
FAILED=0
say() { printf '%-5s %s\n' "$1" "$2" | tee -a "$LOG"; }
fail() { say FAIL "$1"; FAILED=1; }
stop() { say FAIL "$1"; say DONE "A2 cutover stopped, nothing changed (failed=1). Log: $LOG"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "FAIL run it with sudo (as shown in the runbook)"; exit 1; }
say INFO "A2 v2 start $TS on $(scutil --get LocalHostName)"
# 0. Refuse to run twice, or after A4.
[ -e /usr/local/bin/tailscaled ] && stop "/usr/local/bin/tailscaled exists: A4 has run; A2 must not run again"
[ -e /Library/LaunchDaemons/com.tailscale.tailscaled.plist ] && stop "the tailscaled LaunchDaemon exists: A4 has run; A2 must not run again"
[ -d /Applications/Tailscale.app ] || stop "/Applications/Tailscale.app is absent: A2 has already run, or the app was removed another way"
for d in "$BASE"/20*; do
    [ -d "$d" ] && [ -n "$(ls -A "$d" 2>/dev/null)" ] && stop "a non-empty archive already exists ($d): A2 has already run"
done
say OK "first run: app present, no tailscaled, no earlier archive"
# 1. The session must not ride the tailnet.
client=${1:-}
client=${client%% *}
case "$client" in
    "") say INFO "no SSH connection given: at the MacBook's keyboard" ;;
    100.*|fd7a:*) stop "this session comes over the tailnet ($client); it would be cut. Use the LAN (step 0)" ;;
    10.*|192.168.*|172.*) say OK "session comes over the LAN from $client" ;;
    *) stop "unrecognised client address $client" ;;
esac
# 2. A restart must not stop at the FileVault unlock screen.
ar=$(fdesetup supportsauthrestart 2>&1)
fvu=$(fdesetup list 2>&1 | cut -d, -f1 | tr '\n' ' ')
say INFO "fdesetup supportsauthrestart=$ar; FileVault users: $fvu"
[ "$ar" = true ] || stop "FileVault authrestart is not supported"
echo " $fvu " | grep -q " riverar " || stop "riverar is not a FileVault user, so authrestart cannot be used"
say OK "authrestart supported, riverar is a FileVault user"
# 3. The new binaries must already be built and intact.
(cd "$OUT" 2>/dev/null && shasum -a 256 -c SHA256SUMS >/dev/null 2>&1) || stop "no intact build in $OUT: run step A1 first"
say OK "built binaries present and intact"
# 4. Record what the undo will check against.
team=$(codesign -dv /Applications/Tailscale.app 2>&1 | sed -n 's/^TeamIdentifier=//p')
[ -n "$team" ] || stop "could not read the app's TeamIdentifier"
mkdir -p "$ARCH" && chmod 700 "$BASE" "$ARCH" || stop "cannot create $ARCH"
echo "$team" > "$ARCH/app-team-id"
date +%s > "$ARCH/cutover-epoch"
say OK "archive $ARCH; the app's TeamIdentifier=$team"
say INFO "before: extension $(systemextensionsctl list 2>/dev/null | grep io.tailscale | sed 's/.*\(\[[^]]*\]\).*/\1/' | tr '\n' ' '); VPN configurations: $(scutil --nc list | grep -c io.tailscale)"
# 5. Stop the tunnel and the app.
scutil --nc stop Tailscale >/dev/null 2>&1 && say OK "VPN stop requested" || say INFO "VPN stop: not connected or not found"
pkill -x Tailscale >/dev/null 2>&1 && say OK "Tailscale app stopped" || say INFO "Tailscale app was not running"
sleep 5
# 6. Move the app, the state directory and the CLI shim into the archive.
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
# 7. Read, don't guess, whether the extension needs a restart to go.
ext=$(systemextensionsctl list 2>/dev/null | grep io.tailscale)
if [ -n "$ext" ]; then
    st=$(echo "$ext" | sed 's/.*\(\[[^]]*\]\).*/\1/' | tr '\n' ' ')
    say INFO "extension still listed, state $st"
    say NEXT "REBOOT NEEDED (extension state $st): do step A3 (the restart), then step A4"
    echo "reboot-needed $st" > "$ARCH/next"
else
    say OK "no Tailscale system extension listed"
    say NEXT "NO REBOOT NEEDED: go straight to step A4"
    echo "install" > "$ARCH/next"
fi
say DONE "A2 cutover finished (failed=$FAILED). Log: $LOG"
exit $FAILED
