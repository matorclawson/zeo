#!/bin/bash
# Sandbox test of opT-v3.1.sh as an ordinary user. A copy is rewritten so every absolute
# path it touches lives under a scratch dir and the root check passes; system commands
# are stubs, and a fake tailscale CLI answers status/up from a state file. It walks the
# whole switch (build, cutover, restart, install, login, admin clicks), the refusals,
# the restart test and the undo. Nothing outside the scratch dir changes.
set -u
D=$(cd "$(dirname "$0")" && pwd)
SB=$(mktemp -d "$D/sandbox31.XXXX")
mkdir -p "$SB/bin"
sed -e "s#\[ \"\$(id -u)\" = 0 \]#true#" \
    -e "s#/Applications/#$SB/Applications/#g" \
    -e "s#/Library/Tailscale#$SB/Library/Tailscale#g" \
    -e "s#/Library/LaunchDaemons/#$SB/Library/LaunchDaemons/#g" \
    -e "s#/usr/local/bin/#$SB/usr/local/bin/#g" \
    -e "s#/private/var/pomar-tsd-archive#$SB/private/var/pomar-tsd-archive#g" \
    -e "s#^OUT=/Users/\$OPUSER/pomar-tsd/out#OUT=$SB/out#" \
    -e "s#/Users/Shared/zeo-prep/#$SB/zeo-prep/#g" \
    -e "s#/var/run/tailscaled.socket#$SB/var/run/tailscaled.socket#g" \
    -e "s#/usr/bin/log show#log show#g" \
    "$D/opT-v3.1.sh" > "$SB/opT-v3.1.sh"
mkdir -p "$SB/Applications/Tailscale.app/Contents" "$SB/Library/Tailscale/profile-data" "$SB/Library/LaunchDaemons" "$SB/usr/local/bin" "$SB/private/var" "$SB/zeo-prep" "$SB/var/run"
echo live-state > "$SB/Library/Tailscale/profile-data/p"
printf '#!/bin/sh\n/Applications/Tailscale.app/Contents/MacOS/Tailscale "$@"\n' > "$SB/usr/local/bin/tailscale"
chmod +x "$SB/usr/local/bin/tailscale"
echo NoState > "$SB/ts-state"; echo 0 > "$SB/ts-calls"
# The fake tailscaled CLI (installed by the script as $SB/usr/local/bin/tailscale).
cat > "$SB/fake-tailscale" <<'E'
#!/bin/bash
case "$1" in
  up) echo "To authenticate, visit: https://login.tailscale.com/a/FAKE" >&2; echo Running > "$SBX/ts-state"; echo "Success." ;;
  status)
    n=$(( $(cat "$SBX/ts-calls") + 1 )); echo $n > "$SBX/ts-calls"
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
[ "$1" = -u ] && [ "$2" = rodbot ] && [ "$3" != -i ] && exit 1   # tmux has-session: no session
exit 0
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
case "$1" in --get) echo ENG-UK-0006;; esac; exit 0
E
cat > "$SB/bin/sysctl" <<'E'
#!/bin/sh
echo "{ sec = $(cat "$SBX/boot"), usec = 123456 } Thu Jan  1 00:00:00 1970"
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
printf '#!/bin/sh\necho "$(cat "$SBX/console")"\n' > "$SB/bin/stat"
printf '#!/bin/sh\necho "log line"\n' > "$SB/bin/log"
for c in pkill chown curl installer; do printf '#!/bin/sh\necho "%s $*" >> "$SBX/stub.log"\nexit 0\n' $c > "$SB/bin/$c"; done
printf '#!/bin/sh\necho "  (W5364U7YZB)"\n' > "$SB/bin/pkgutil"
chmod +x "$SB/bin/"*
echo 1000 > "$SB/boot"; echo zeobuild > "$SB/console"
run() { # stdin-text args... (a leading "SLOW:" feeds one Enter, waits 8 s, then the rest)
    local in=$1; shift
    { case "$in" in SLOW:*) printf "\n"; sleep 8; printf "%b" "${in#SLOW:}";; *) printf "%b" "$in";; esac; } | env -i PATH="$SB/bin:/usr/bin:/bin:/usr/sbin:/sbin" HOME="$SB" SBX="$SB" /bin/bash "$SB/opT-v3.1.sh" "$@" 2>&1 | grep -E "^(OK|FAIL|NEXT|DONE|INFO  (now|restoring|service runs|old ext|Team))|^==>|  [1-4]\. " | sed "s#$SB#SB#g"
    grep -h "fdesetup authrestart\|sudo -u" "$SB/stub.log" 2>/dev/null | sed 's/^/    stub: /' | sort -u; : > "$SB/stub.log"
}
LAN="10.136.146.105 50000 10.136.146.108 22"
echo "### 1. from the tailnet, before anything: builds first, then refuses the cutover"
run "" "100.97.168.76 50000 100.125.183.112 22"
echo "### 2. over the LAN: cutover; the extension is still listed, so it restarts (Enter pressed)"
echo "activated enabled" > "$SB/ext"
run "\n" "$LAN"
echo "### 3. run again with no restart yet: asks for the restart again (not a loop: no restart has happened)"
run "\n" "$LAN"
echo "### 4. run again after a restart that did NOT remove the extension: stops"
echo 9999999999 > "$SB/boot"
run "\n" "$LAN"
echo "### 5. run again after a restart that removed it: install, login, admin clicks (wrong once, then right)"
rm -f "$SB/ext"
( sleep 6; touch "$SB/admin-done" ) &
run "SLOW:\n\n" "$LAN"
echo "### 6. run again once all is done: nothing changes, all checks pass"
run "" "$LAN"
echo "### 7. restart-test with someone at the screen: refused"
run "" restart-test
echo "### 8. restart-test with nobody at the screen: restarts (Enter pressed)"
echo root > "$SB/console"
run "\n" restart-test
echo "### 9. undo: back to the app"
run "" undo
echo "    after undo: app=$([ -d "$SB/Applications/Tailscale.app" ] && echo back || echo missing) state=$(cat "$SB/Library/Tailscale/profile-data/p" 2>/dev/null || echo missing) tailscaled=$([ -e "$SB/usr/local/bin/tailscaled" ] && echo STILL || echo gone)"
echo "### 10. undo again: the app's state stays"
run "" undo
echo "    after 2nd undo: app=$([ -d "$SB/Applications/Tailscale.app" ] && echo back || echo missing) state=$(cat "$SB/Library/Tailscale/profile-data/p" 2>/dev/null || echo missing)"
echo "### 11. run after the undo, archive present and app back: stops (both, or app back after a started switch)"
run "" "$LAN"
