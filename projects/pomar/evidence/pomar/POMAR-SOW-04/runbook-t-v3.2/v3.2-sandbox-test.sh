#!/bin/bash
# Sandbox test of opT-v3.2.sh as an ordinary user. A copy is rewritten so every absolute
# path it touches lives under a scratch dir and the root check passes; system commands are
# stubs, a fake tailscale CLI answers status/up from a state file, and the stream's liveness
# is simulated (pidfile + ps). It walks the r21 route: cutover, copy placed, pause for the
# Finder drag, the reads after the drag, at most one restart, the stops; the reinstall guard;
# the leftover VPN configuration; the stream check (running, restartable, killed by
# Gatekeeper with a quarantine tag); the restart test and the undo.
set -u
D=$(cd "$(dirname "$0")" && pwd)
SB=$(mktemp -d "$D/sandbox32.XXXX")
mkdir -p "$SB/bin" "$SB/run"
sed -e "s#\[ \"\$(id -u)\" = 0 \]#true#" \
    -e "s#/Applications/#$SB/Applications/#g" \
    -e "s#/Library/Tailscale#$SB/Library/Tailscale#g" \
    -e "s#/Library/LaunchDaemons/#$SB/Library/LaunchDaemons/#g" \
    -e "s#/usr/local/bin/#$SB/usr/local/bin/#g" \
    -e "s#/private/var/pomar-tsd-archive#$SB/private/var/pomar-tsd-archive#g" \
    -e "s#^OUT=/Users/\$OPUSER/pomar-tsd/out#OUT=$SB/out#" \
    -e "s#/Users/Shared/zeo-prep/#$SB/zeo-prep/#g" \
    -e "s#/var/run/tailscaled.socket#$SB/var/run/tailscaled.socket#g" \
    -e "s#/Users/rodbot/zeo/run/pomar.pid#$SB/run/pomar.pid#g" \
    -e "s#/usr/bin/log show#log show#g" \
    "$D/opT-v3.2.sh" > "$SB/opT-v3.2.sh"
mkdir -p "$SB/Applications/Tailscale.app/Contents" "$SB/Library/Tailscale/profile-data" "$SB/Library/LaunchDaemons" "$SB/usr/local/bin" "$SB/private/var" "$SB/zeo-prep" "$SB/var/run"
echo app-binary > "$SB/Applications/Tailscale.app/Contents/marker"
echo live-state > "$SB/Library/Tailscale/profile-data/p"
printf '#!/bin/sh\n/Applications/Tailscale.app/Contents/MacOS/Tailscale "$@"\n' > "$SB/usr/local/bin/tailscale"
chmod +x "$SB/usr/local/bin/tailscale"
echo NoState > "$SB/ts-state"
cat > "$SB/fake-tailscale" <<'E'
#!/bin/bash
case "$1" in
  up) echo "To authenticate, visit: https://login.tailscale.com/a/FAKE" >&2; echo Running > "$SBX/ts-state"; echo "Success." ;;
  status)
    st=$(cat "$SBX/ts-state")
    if [ -f "$SBX/admin-done" ]; then dns=eng-uk-0006.tail29b7b0.ts.net.; ip=100.125.183.112; exp=null
    else dns=eng-uk-0006-1.tail29b7b0.ts.net.; ip=100.99.1.2; exp='"2027-03-01T00:00:00Z"'; fi
    printf '{"BackendState":"%s","Self":{"DNSName":"%s","TailscaleIPs":["%s"],"KeyExpiry":%s},"Peer":{"a":{"HostName":"rodimac","Online":true,"CurAddr":"10.136.146.105:41641"}}}\n' "$st" "$dns" "$ip" "$exp" ;;
esac
E
printf '#!/bin/sh\necho tailscaled-fake\n' > "$SB/fake-tailscaled"
chmod +x "$SB/fake-tailscale" "$SB/fake-tailscaled"
cat > "$SB/bin/sudo" <<'E'
#!/bin/bash
echo "sudo $*" >> "$SBX/stub.log"
if [ "$1" = -u ] && [ "$2" = riverar ]; then
  mkdir -p "$SBX/out"; cp "$SBX/fake-tailscaled" "$SBX/out/tailscaled"; cp "$SBX/fake-tailscale" "$SBX/out/tailscale"
  (cd "$SBX/out" && shasum -a 256 tailscaled tailscale > SHA256SUMS); echo "OK    (stub) built"; exit 0
fi
if [ "$1" = -u ] && [ "$2" = rodbot ] && [ "$3" = -i ]; then
  # tmux starts a window or session; the stream then lives only if it can start
  [ -f "$SBX/stream-can-start" ] && { echo 4242 > "$SBX/run/pomar.pid"; touch "$SBX/stream-alive"; }
  exit 0
fi
[ "$1" = -u ] && [ "$2" = rodbot ] && { [ -f "$SBX/tmux-session" ] && exit 0 || exit 1; }   # has-session
exit 0
E
cat > "$SB/bin/ps" <<'E'
#!/bin/bash
# stream liveness: zclaude pid 4242 with a claude child 4243, only while stream-alive exists
if [ "$1" = -p ]; then
  [ -f "$SBX/stream-alive" ] && [ "$2" = "$(cat "$SBX/run/pomar.pid" 2>/dev/null)" ] && echo "/bin/sh /Users/rodbot/zeo/bin/zclaude pomar /Users/rodbot/zeo/code/pomar matorclawson --continue"
  exit 0
fi
[ -f "$SBX/stream-alive" ] && echo "4243 4242 claude"
echo "1 0 launchd"
E
cat > "$SB/bin/xattr" <<'E'
#!/bin/sh
[ "$1" = -p ] && [ -f "$SBX/quarantine" ] && { echo "0081;66f4c0de;Safari;"; exit 0; }
exit 1
E
cat > "$SB/bin/fdesetup" <<'E'
#!/bin/sh
case "$1" in supportsauthrestart) echo true;; list) echo "riverar,AAAA"; echo "zeobuild,BBBB";; authrestart) echo "fdesetup authrestart" >> "$SBX/stub.log";; esac
E
cat > "$SB/bin/codesign" <<'E'
#!/bin/sh
case "$1" in --verify) exit 0;; -dv) echo "TeamIdentifier=W5364U7YZB" >&2;; esac
E
cat > "$SB/bin/systemextensionsctl" <<'E'
#!/bin/sh
[ -f "$SBX/ext" ] && printf '*\t*\tW5364U7YZB\tio.tailscale.ipn.macsys.network-extension (1.102.4)\tTailscale Network Extension\t[%s]\n' "$(cat "$SBX/ext")"
exit 0
E
cat > "$SB/bin/scutil" <<'E'
#!/bin/sh
case "$1" in --get) echo ENG-UK-0006;; --nc) [ "$2" = list ] && [ -f "$SBX/vpn" ] && echo '* (Disconnected) 6632BB5F VPN (io.tailscale.ipn.macsys) "Tailscale" [VPN:io.tailscale.ipn.macsys]';; esac; exit 0
E
cat > "$SB/bin/sysctl" <<'E'
#!/bin/sh
echo "{ sec = $(cat "$SBX/boot"), usec = 123456 } Sat Sep 26 04:02:17 2026"
E
cat > "$SB/bin/launchctl" <<'E'
#!/bin/sh
case "$1" in
  bootstrap) touch "$SBX/Library/Tailscale/tailscaled.state"; (nc -lU "$SBX/var/run/tailscaled.socket" >/dev/null 2>&1 &); sleep 1; touch "$SBX/loaded";;
  print) [ -f "$SBX/loaded" ] || exit 1; echo "	runs = 1";;
esac; exit 0
E
cat > "$SB/bin/install" <<'E'
#!/bin/sh
while [ $# -gt 2 ]; do shift; done; cp "$1" "$2" && chmod 755 "$2"
E
cat > "$SB/bin/ditto" <<'E'
#!/bin/sh
cp -R "$1" "$2"
E
cat > "$SB/bin/stat" <<'E'
#!/bin/sh
case "$*" in *"/dev/console"*) cat "$SBX/console";; *) /usr/bin/stat "$@";; esac
E
printf '#!/bin/sh\necho "log line"\n' > "$SB/bin/log"
for c in pkill chown curl installer; do printf '#!/bin/sh\necho "%s $*" >> "$SBX/stub.log"\nexit 0\n' $c > "$SB/bin/$c"; done
printf '#!/bin/sh\necho "  (W5364U7YZB)"\n' > "$SB/bin/pkgutil"
chmod +x "$SB/bin/"*
echo 1000 > "$SB/boot"; echo zeobuild > "$SB/console"; touch "$SB/vpn" "$SB/tmux-session" "$SB/stream-alive"; echo 4242 > "$SB/run/pomar.pid"
run() { # stdin-text args...
    local in=$1; shift
    { case "$in" in SLOW:*) printf "\n"; sleep 8; printf "%b" "${in#SLOW:}";; *) printf "%b" "$in";; esac; } | env -i PATH="$SB/bin:/usr/bin:/bin:/usr/sbin:/sbin" HOME="$SB" SBX="$SB" /bin/bash "$SB/opT-v3.2.sh" "$@" 2>&1 | grep -E "^(OK|FAIL|WARN|NEXT|DONE|INFO  (now|restoring|service runs|old ext|waiting))|^==>|^  [1-4]\. " | sed "s#$SB#SB#g"
    grep -h "fdesetup authrestart" "$SB/stub.log" 2>/dev/null | sed 's/^/    stub: /' | sort -u; : > "$SB/stub.log"
}
app() { [ -d "$SB/Applications/Tailscale.app" ] && echo "present (inode $(/usr/bin/stat -f %i "$SB/Applications/Tailscale.app"))" || echo absent; }
LAN="10.136.146.105 50000 10.136.146.108 22"
echo "### 1. fresh run over the LAN: build, cutover, the extension stays listed, a checked copy is placed, pause for the Finder drag"
echo "activated enabled" > "$SB/ext"
run "" "$LAN"; echo "    app: $(app); archive: $(ls "$SB"/private/var/pomar-tsd-archive/20*/ | tr '\n' ' ')"
echo "### 2. run again before the drag: pauses again, no second copy, no restart"
run "" "$LAN"; echo "    app: $(app)"
echo "### 3. a real reinstall instead of the placed copy (new inode): stops"
mv "$SB/Applications/Tailscale.app" "$SB/placed-copy-aside"; mkdir -p "$SB/Applications/Tailscale.app"
run "" "$LAN"
rm -rf "$SB/Applications/Tailscale.app"; mv "$SB/placed-copy-aside" "$SB/Applications/Tailscale.app"
echo "### 4. the drag is done, but the extension is still [activated enabled]: stops"
rm -rf "$SB/Applications/Tailscale.app"
run "" "$LAN"
echo "### 5. the drag is done, state [terminated waiting to uninstall on reboot], no restart since: one restart (Enter)"
echo "terminated waiting to uninstall on reboot" > "$SB/ext"
run "\n" "$LAN"
echo "### 6. after that restart, still listed: stops (no loop)"
echo 9999999999 > "$SB/boot"
run "" "$LAN"
echo "### 7. extension gone, but the VPN configuration is still listed: stops before the install"
rm -f "$SB/ext"
run "" "$LAN"
echo "### 8. VPN configuration gone: install, login, the admin clicks (wrong once, then right)"
rm -f "$SB/vpn"
( sleep 6; touch "$SB/admin-done" ) &
run "SLOW:\n\n" "$LAN"
echo "### 9. the stream not running but able to start: started again, checked alive twice"
rm -f "$SB/stream-alive"; touch "$SB/stream-can-start"
run "" "$LAN"
echo "### 10. the stream killed at start (Gatekeeper), quarantine tag on claude: WARN, not OK; the switch still reports"
rm -f "$SB/stream-alive" "$SB/stream-can-start"; touch "$SB/quarantine"
run "" "$LAN"
echo "### 11. restart-test with nobody at the screen: restarts (Enter)"
rm -f "$SB/quarantine"; touch "$SB/stream-alive"; echo root > "$SB/console"
run "\n" restart-test
echo "### 12. undo: back to the app"
run "" undo
echo "    after undo: app: $(app); state=$(cat "$SB/Library/Tailscale/profile-data/p" 2>/dev/null || echo missing); tailscaled=$([ -e "$SB/usr/local/bin/tailscaled" ] && echo STILL || echo gone)"
