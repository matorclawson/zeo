#!/bin/bash
# Sandbox test of runbook T's v2 root scripts (cutover, install, undo), run as an
# ordinary user. Copies of the scripts are rewritten so every absolute path they touch
# lives under a scratch directory, the root check is skipped, and system commands
# (fdesetup, codesign, systemextensionsctl, scutil, pkill, launchctl, install, chown,
# sysctl, curl, pkgutil, installer) are stubs. Nothing outside the scratch dir changes.
set -u
D=$(cd "$(dirname "$0")" && pwd)
SB=$(mktemp -d "$D/sandbox.XXXX")
mkdir -p "$SB/bin" "$SB/scripts"
for s in opT-cutover-v2.sh opT-install-v2.sh opT-undo-v2.sh; do
    sed -e "s#\[ \"\$(id -u)\" = 0 \]#true#" \
        -e "s#/Applications/#$SB/Applications/#g" \
        -e "s#/Library/Tailscale#$SB/Library/Tailscale#g" \
        -e "s#/Library/LaunchDaemons/#$SB/Library/LaunchDaemons/#g" \
        -e "s#/usr/local/bin/#$SB/usr/local/bin/#g" \
        -e "s#/private/var/pomar-tsd-archive#$SB/private/var/pomar-tsd-archive#g" \
        -e "s#/Users/riverar/pomar-tsd/out#$SB/out#g" \
        -e "s#/Users/Shared/zeo-prep/#$SB/zeo-prep/#g" \
        -e "s#/var/run/tailscaled.socket#$SB/var/run/tailscaled.socket#g" \
        "$D/$s" > "$SB/scripts/$s"
done
mkdir -p "$SB/Applications/Tailscale.app/Contents" "$SB/Library/Tailscale/profile-data" "$SB/Library/LaunchDaemons" "$SB/usr/local/bin" "$SB/private/var" "$SB/out" "$SB/zeo-prep" "$SB/var/run"
echo live-state > "$SB/Library/Tailscale/profile-data/p"
printf '#!/bin/sh\n/Applications/Tailscale.app/Contents/MacOS/Tailscale "$@"\n' > "$SB/usr/local/bin/tailscale"
printf '#!/bin/sh\necho tailscaled-fake\n' > "$SB/out/tailscaled"
printf '#!/bin/sh\necho "Logged out."\n' > "$SB/out/tailscale"
chmod +x "$SB/out/"* "$SB/usr/local/bin/tailscale"
(cd "$SB/out" && shasum -a 256 tailscaled tailscale > SHA256SUMS)
cat > "$SB/bin/fdesetup" <<'E'
#!/bin/sh
case "$1" in supportsauthrestart) echo "${FV_AR:-true}";; list) echo "riverar,AAAA-BBBB"; echo "zeobuild,CCCC-DDDD";; esac
E
cat > "$SB/bin/codesign" <<'E'
#!/bin/sh
case "$1" in --verify) exit 0;; -dv) echo "Identifier=io.tailscale.ipn.macsys" >&2; echo "TeamIdentifier=W5364U7YZB" >&2;; esac
E
cat > "$SB/bin/systemextensionsctl" <<'E'
#!/bin/sh
[ -f "$SBX/ext" ] && printf '*\t*\tW5364U7YZB\tio.tailscale.ipn.macsys.network-extension (1.102.4/101.102.4)\tTailscale Network Extension\t[%s]\n' "$(cat "$SBX/ext")"
exit 0
E
cat > "$SB/bin/scutil" <<'E'
#!/bin/sh
case "$1" in --get) echo ENG-UK-0006;; --nc) [ "$2" = list ] && echo '* (Connected) X VPN (io.tailscale.ipn.macsys) "Tailscale"'; exit 0;; esac
E
cat > "$SB/bin/sysctl" <<'E'
#!/bin/sh
echo "{ sec = ${BOOT:-1000}, usec = 0 } Thu Jan  1 00:00:00 1970"
E
cat > "$SB/bin/launchctl" <<'E'
#!/bin/sh
echo "launchctl $*" >> "$SBX/launchctl.log"
case "$1" in bootstrap) touch "$SBX/Library/Tailscale/tailscaled.state"; (nc -lU "$SBX/var/run/tailscaled.socket" >/dev/null 2>&1 &) ; sleep 1;; print) echo "	pid = 4242"; echo "	runs = 1";; esac
exit 0
E
cat > "$SB/bin/install" <<'E'
#!/bin/sh
while [ $# -gt 2 ]; do shift; done
cp "$1" "$2" && chmod 755 "$2"
E
for c in pkill chown curl installer; do printf '#!/bin/sh\necho "%s $*" >> "$SBX/stub.log"\nexit 0\n' $c > "$SB/bin/$c"; done
printf '#!/bin/sh\necho "  (Tailscale Inc. (W5364U7YZB))"\n' > "$SB/bin/pkgutil"
chmod +x "$SB/bin/"*
run() { # script args...
    local s=$1; shift
    env -i PATH="$SB/bin:/usr/bin:/bin:/usr/sbin:/sbin" HOME="$SB" SBX="$SB" BOOT="${BOOT:-1000}" FV_AR="${FV_AR:-true}" /bin/bash "$SB/scripts/$s" "$@" 2>&1 | grep -E "^(OK|FAIL|NEXT|DONE|INFO  (step A2|restoring|Team))" | sed "s#$SB#SB#g"
}
lsarch() { (cd "$SB/private/var/pomar-tsd-archive" 2>/dev/null && find . -maxdepth 2 | sort | sed 's/^/    /'); }
echo "### 1. A2 from the tailnet: refused, nothing changed"
run opT-cutover-v2.sh "100.97.168.76 50000 100.125.183.112 22"; lsarch
echo "### 2. A2 with FileVault authrestart unsupported: refused"
FV_AR=false run opT-cutover-v2.sh "10.136.146.105 50000 10.136.146.108 22"; lsarch
echo "### 3. A2 over the LAN, extension still listed after the move: REBOOT NEEDED"
echo "activated enabled" > "$SB/ext"
run opT-cutover-v2.sh "10.136.146.105 50000 10.136.146.108 22"; lsarch
echo "### 4. A2 again: refused (app absent / archive exists)"
run opT-cutover-v2.sh "10.136.146.105 50000 10.136.146.108 22"
echo "### 5. A4 before any restart, extension listed: do A3 first"
BOOT=1000 run opT-install-v2.sh
echo "### 6. A4 after a restart that did NOT remove the extension: stuck, no loop"
BOOT=9999999999 run opT-install-v2.sh
echo "### 7. A4 after a restart that removed it: installs"
rm -f "$SB/ext"
BOOT=9999999999 run opT-install-v2.sh; plutil -lint "$SB/Library/LaunchDaemons/com.tailscale.tailscaled.plist" | sed "s#$SB#SB#"
echo "### 8. A2 after A4: refused"
run opT-cutover-v2.sh "10.136.146.105 50000 10.136.146.108 22"; lsarch
echo "### 9. undo: restores from A2's archive, names it, checks the Team ID A2 read"
run opT-undo-v2.sh
echo "    after undo: app=$([ -d "$SB/Applications/Tailscale.app" ] && echo back || echo missing) state=$(cat "$SB/Library/Tailscale/profile-data/p" 2>/dev/null || echo missing) shim=$(head -c 30 "$SB/usr/local/bin/tailscale" | tail -c 9 2>/dev/null) tailscaled=$([ -e "$SB/usr/local/bin/tailscaled" ] && echo STILL || echo gone) plist=$([ -e "$SB/Library/LaunchDaemons/com.tailscale.tailscaled.plist" ] && echo STILL || echo gone)"
lsarch
echo "### 10. undo run twice: nothing left to restore, nothing lost"
run opT-undo-v2.sh
echo "    after 2nd undo: app=$([ -d "$SB/Applications/Tailscale.app" ] && echo back || echo missing) state=$(cat "$SB/Library/Tailscale/profile-data/p" 2>/dev/null || echo missing)"
