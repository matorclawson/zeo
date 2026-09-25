#!/bin/bash
# POMAR runbook T, step A4: install tailscaled as a root LaunchDaemon with KeepAlive.
# Runs on the MacBook with sudo, over the LAN or at its keyboard, after step A2 (and A3
# if A2 said a reboot was needed). Refuses if the app or its extension is still there.
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ)
OUT=/Users/riverar/pomar-tsd/out
PLIST=/Library/LaunchDaemons/com.tailscale.tailscaled.plist
LABEL=com.tailscale.tailscaled
SOCK=/var/run/tailscaled.socket
LOG=/Users/Shared/zeo-prep/pomar-tsd-A4-install-$TS.log
FAILED=0
say() { printf '%-5s %s\n' "$1" "$2" | tee -a "$LOG"; }
fail() { say FAIL "$1"; FAILED=1; }
[ "$(id -u)" = 0 ] || { echo "FAIL run it with sudo (as shown in the runbook)"; exit 1; }
say INFO "A4 start $TS on $(scutil --get LocalHostName)"
[ -e /Applications/Tailscale.app ] && { say FAIL "Tailscale.app is back in /Applications (reinstalled by MDM?): stop, say stuck at T step A4"; exit 1; }
say OK "no Tailscale.app"
ext=$(systemextensionsctl list 2>/dev/null | grep io.tailscale)
[ -z "$ext" ] && say OK "no Tailscale system extension listed" || { say FAIL "extension still listed: $ext; do step A3 (reboot) first"; exit 1; }
(cd "$OUT" && shasum -a 256 -c SHA256SUMS >/dev/null 2>&1) && say OK "binaries match step A1's SHA256SUMS" || { say FAIL "no intact build in $OUT, or it changed since step A1"; exit 1; }
install -o root -g wheel -m 0755 "$OUT/tailscaled" /usr/local/bin/tailscaled && install -o root -g wheel -m 0755 "$OUT/tailscale" /usr/local/bin/tailscale && say OK "installed /usr/local/bin/tailscaled and tailscale, root:wheel 0755" || { fail "install failed"; exit 1; }
say INFO "sha256: $(shasum -a 256 /usr/local/bin/tailscaled /usr/local/bin/tailscale | awk '{printf "%s %s; ", $1, $2}')"
mkdir -p /Library/Tailscale && chown root:wheel /Library/Tailscale && chmod 700 /Library/Tailscale && say OK "state dir /Library/Tailscale root 0700"
cat > "$PLIST" <<'PLIST_END'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.tailscale.tailscaled</string>
    <key>ProgramArguments</key>
    <array>
        <string>/usr/local/bin/tailscaled</string>
        <string>--state=/Library/Tailscale/tailscaled.state</string>
        <string>--socket=/var/run/tailscaled.socket</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
    <key>StandardOutPath</key>
    <string>/Library/Tailscale/tailscaled.log</string>
    <key>StandardErrorPath</key>
    <string>/Library/Tailscale/tailscaled.log</string>
</dict>
</plist>
PLIST_END
chown root:wheel "$PLIST" && chmod 644 "$PLIST"
plutil -lint "$PLIST" | tee -a "$LOG" | grep -q ": OK$" && say OK "plist written and lints OK" || { fail "plist lint failed"; exit 1; }
launchctl bootout system/$LABEL >/dev/null 2>&1
launchctl bootstrap system "$PLIST" && say OK "daemon loaded" || { fail "launchctl bootstrap failed"; exit 1; }
for i in $(seq 1 30); do [ -S "$SOCK" ] && break; sleep 1; done
[ -S "$SOCK" ] && say OK "socket $SOCK up after ${i}s" || fail "no socket after 30s"
say INFO "state: $(/usr/local/bin/tailscale status 2>&1 | head -1)"
say NEXT "step A5: log in with sudo tailscale up"
say DONE "A4 install finished (failed=$FAILED). Log: $LOG"
exit $FAILED
