#!/bin/bash
# POMAR runbook T, step A4 (v2): install tailscaled as a root LaunchDaemon with KeepAlive.
# Runs on the MacBook with sudo, over the LAN or at its keyboard, after step A2 (and A3
# if A2 said a restart was needed). Refuses if the app or its extension is still there.
# v2 (elders' note on runbook T, 2.5, 2.6):
#  - if the extension is still listed after a restart, it stops for the elders, with no loop;
#  - tailscaled's output goes to the system log through logger, which macOS keeps bounded,
#    instead of a file: newsyslog cannot rotate a file launchd holds open (no copy-truncate).
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ)
BASE=/private/var/pomar-tsd-archive
OUT=/Users/riverar/pomar-tsd/out
PLIST=/Library/LaunchDaemons/com.tailscale.tailscaled.plist
LABEL=com.tailscale.tailscaled
SOCK=/var/run/tailscaled.socket
LOG=/Users/Shared/zeo-prep/pomar-tsd-A4-install-$TS.log
FAILED=0
say() { printf '%-5s %s\n' "$1" "$2" | tee -a "$LOG"; }
fail() { say FAIL "$1"; FAILED=1; }
stop() { say FAIL "$1"; say DONE "A4 install stopped (failed=1). Log: $LOG"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "FAIL run it with sudo (as shown in the runbook)"; exit 1; }
say INFO "A4 v2 start $TS on $(scutil --get LocalHostName)"
A=""
for d in "$BASE"/20*; do [ -f "$d/cutover-epoch" ] && A=$d; done
[ -n "$A" ] || stop "no archive from step A2 found: run A2 first"
say INFO "step A2's archive: $A"
[ -e /Applications/Tailscale.app ] && stop "Tailscale.app is back in /Applications (reinstalled by MDM?): say stuck at T step A4"
say OK "no Tailscale.app"
ext=$(systemextensionsctl list 2>/dev/null | grep io.tailscale)
if [ -n "$ext" ]; then
    st=$(echo "$ext" | sed 's/.*\(\[[^]]*\]\).*/\1/' | tr '\n' ' ')
    boot=$(sysctl -n kern.boottime | sed -n 's/^{ sec = \([0-9]*\),.*/\1/p')
    case "$boot" in ''|*[!0-9]*) stop "could not read the boot time: say stuck at T step A4" ;; esac
    cut=$(cat "$A/cutover-epoch")
    if [ "$boot" -gt "$cut" ]; then
        stop "extension still listed after a restart (state $st; boot $boot > cutover $cut): say stuck at T step A4"
    fi
    stop "extension still listed (state $st) and no restart since A2: do step A3 first"
fi
say OK "no Tailscale system extension listed"
(cd "$OUT" 2>/dev/null && shasum -a 256 -c SHA256SUMS >/dev/null 2>&1) || stop "no intact build in $OUT, or it changed since step A1"
say OK "binaries match step A1's SHA256SUMS"
install -o root -g wheel -m 0755 "$OUT/tailscaled" /usr/local/bin/tailscaled && install -o root -g wheel -m 0755 "$OUT/tailscale" /usr/local/bin/tailscale && say OK "installed /usr/local/bin/tailscaled and tailscale, root:wheel 0755" || stop "install failed"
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
plutil -lint "$PLIST" | tee -a "$LOG" | grep -q ": OK$" && say OK "plist written and lints OK" || stop "plist lint failed"
launchctl bootout system/$LABEL >/dev/null 2>&1
launchctl bootstrap system "$PLIST" && say OK "daemon loaded" || stop "launchctl bootstrap failed"
for i in $(seq 1 30); do [ -S "$SOCK" ] && break; sleep 1; done
[ -S "$SOCK" ] && say OK "socket $SOCK up after ${i}s" || fail "no socket after 30s"
say INFO "main process: $(launchctl print system/$LABEL 2>/dev/null | grep -E '^\s*(pid|runs) =' | tr -s ' \n' ' ')"
say INFO "state: $(/usr/local/bin/tailscale status 2>&1 | head -1)"
say NEXT "step A5: log in with sudo tailscale up"
say DONE "A4 install finished (failed=$FAILED). Log: $LOG"
exit $FAILED
