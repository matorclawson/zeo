#!/bin/bash
# Sandbox test of opB2-v3.sh as an ordinary user. A copy is rewritten so every absolute path
# it touches lives under a scratch dir and the root check passes. System and build commands
# are stubs; a fake daemon writes the log the real one would, and a fake VM service shows
# as _pomar while the "guest" runs. Nothing outside the scratch dir changes.
set -u
D=$(cd "$(dirname "$0")" && pwd)
SB=$(mktemp -d "$D/sandboxb2v3.XXXX")
PIN=d18a171fe0c90665390c8c877c7476140328b0f2
mkdir -p "$SB/bin" "$SB/private/var/tmp" "$SB/usr/local/libexec" "$SB/Library/LaunchDaemons" "$SB/zeo-prep"
mk() { sed -e "s#\[ \"\$(id -u)\" = 0 \]#true#" \
    -e "s#/private/var/#$SB/private/var/#g" \
    -e "s#/usr/local/libexec/pomar#$SB/usr/local/libexec/pomar#g" \
    -e "s#/Library/LaunchDaemons/#$SB/Library/LaunchDaemons/#g" \
    -e "s#/Users/Shared/zeo-prep#$SB/zeo-prep#g" \
    -e "s#/opt/homebrew/bin/go build#go build#; s#\[ -x /opt/homebrew/bin/go \]#true#; s#\$(/opt/homebrew/bin/go version)#go-stub#" \
    -e "$1" "$D/opB2-v3.sh" > "$SB/opB2-v3.sh"; }
echo "/var/empty" > "$SB/home"; echo "root:wheel 755" > "$SB/homeowner"
cat > "$SB/bin/id" <<'E'
#!/bin/sh
case "$*" in "_pomar") [ -f "$SBX/pomar-exists" ] && echo "uid=410(_pomar) gid=410(_pomar)" || exit 1;; "-u _pomar") echo 410;; *) /usr/bin/id "$@";; esac
E
cat > "$SB/bin/dscl" <<'E'
#!/bin/sh
case "$*" in
  *"-read /Users/_pomar NFSHomeDirectory"*) echo "NFSHomeDirectory: $(cat "$SBX/home")";;
  *"-create /Users/_pomar NFSHomeDirectory"*) echo "$5" > "$SBX/home";;
  *"UserShell"*) echo "UserShell: /usr/bin/false";; *"Password"*) echo "Password: *";; *"IsHidden"*) echo "IsHidden: 1";;
esac
E
cat > "$SB/bin/stat" <<'E'
#!/bin/sh
case "$*" in *"/pomar/home") cat "$SBX/homeowner";; *) /usr/bin/stat "$@";; esac
E
cat > "$SB/bin/chown" <<'E'
#!/bin/sh
case "$*" in "_pomar:_pomar "*"/pomar/home") echo "_pomar:_pomar 700" > "$SBX/homeowner";; esac; exit 0
E
cat > "$SB/bin/git" <<'E'
#!/bin/sh
case "$*" in
  "clone -q "*) d=$(eval echo \${$#}); mkdir -p "$d/host"; echo ent > "$d/host/pomar-host.entitlements";;
  *"rev-parse HEAD") echo "$FAKEPIN";; *"status --porcelain") :;; *) :;;
esac
E
cat > "$SB/bin/go" <<'E'
#!/bin/sh
while [ $# -gt 0 ]; do [ "$1" = -o ] && { echo go-bin > "$2"; chmod +x "$2"; }; shift; done
E
cat > "$SB/bin/swift" <<'E'
#!/bin/sh
case "$*" in
  *--show-bin-path*) echo "$SBX/hostbin";;
  *--version*) echo "swift-stub";;
  *) [ -n "${SWIFTFAIL:-}" ] && { echo "error: build failed"; exit 1; }; mkdir -p "$SBX/hostbin"; printf '#!/bin/sh\necho "usage: pomar-host key-probe --dir DIR"\nexit 2\n' > "$SBX/hostbin/pomar-host"; chmod +x "$SBX/hostbin/pomar-host"; echo "Build complete!";;
esac
E
cat > "$SB/bin/codesign" <<'E'
#!/bin/sh
case "$*" in *"-d --entitlements"*) echo "[Key] com.apple.security.virtualization";; esac; exit 0
E
cat > "$SB/bin/install" <<'E'
#!/bin/sh
shift 6; dest=$(eval echo \${$#}); while [ $# -gt 1 ]; do cp "$1" "$dest"; shift; done
E
cat > "$SB/bin/launchctl" <<'E'
#!/bin/sh
case "$1" in
  print) case "$2" in system/*) [ -f "$SBX/loaded" ]; exit $?;; user/*) echo "	type = user";; esac ;;
  bootout) rm -f "$SBX/loaded";;
  bootstrap)
    touch "$SBX/loaded"
    L="$SBX/private/var/pomar/home/b2-daemon.log"
    ( echo "whoami=_pomar uid=410 home=$SBX/private/var/pomar/home session=System"
      cat "$SBX/probe-lines"; echo "KEYPROBE-DONE exit=0"
      sleep 2; touch "$SBX/vm-running"; sleep 2; rm -f "$SBX/vm-running"
      cat "$SBX/boot-lines" ) > "$L" 2>&1 & ;;
esac; exit 0
E
cat > "$SB/bin/ps" <<'E'
#!/bin/sh
[ -f "$SBX/vm-running" ] && echo "_pomar 999 /System/Library/Frameworks/Virtualization.framework/Versions/A/XPCServices/com.apple.Virtualization.VirtualMachine.xpc/Contents/MacOS/com.apple.Virtualization.VirtualMachine"
case "$*" in *comm=*) echo "_pomar /usr/libexec/trustd"; echo "_pomar /usr/libexec/secd";; *) echo "_pomar 500 /usr/libexec/trustd --agent";; esac
echo "root 1 /sbin/launchd"
E
cat > "$SB/bin/sudo" <<'E'
#!/bin/sh
echo "/var/folders/xx/_pomar_tmp/T/"
E
printf '#!/bin/sh\ncase "$1" in -productVersion) echo 27.0;; -buildVersion) echo 26A428;; esac\n' > "$SB/bin/sw_vers"
printf '#!/bin/sh\necho ENG-UK-0006\n' > "$SB/bin/scutil"
printf '#!/bin/sh\necho "Group membership: no"\n' > "$SB/bin/dseditgroup"
chmod +x "$SB/bin/"*
printf 'se_available=true\nse_sign_verify=true\nse_reload_verify=true\nfile_key_mode=600\nfile_key_reload_verify=true\nkeychain_add=-25308 (User interaction is not allowed.)\nprobe_ok=true\n' > "$SB/probe-lines"
run() { env -i PATH="$SB/bin:/usr/bin:/bin:/usr/sbin:/sbin" HOME="$SB" SBX="$SB" FAKEPIN="$PIN" SWIFTFAIL="${SWIFTFAIL:-}" /bin/bash "$SB/opB2-v3.sh" "$@" > "$SB/out.txt" 2>&1; echo "    (exit status $?)"; cat "$SB/out.txt" | grep -E "^(OK|FAIL|DONE|INFO  (result|the VM|macOS per-user|_pomar's))" | sed "s#$SB#SB#g"; }
printf "boot lines\nB2-BOOT-DONE exit=0\n" > "$SB/boot-lines"
echo "### 1. (v3: the pin is set) a first full run"
mk ""; touch "$SB/pomar-exists"; run
echo "### 2. pin set, _pomar missing: refuses"
mk "s#^PIN=PENDING-MERGE-OF-PR-17#PIN=$PIN#"; rm -f "$SB/pomar-exists"; run
echo "### 3. the full test: home set, build, key probe, boot, the VM service seen as _pomar, teardown"
touch "$SB/pomar-exists"; printf 'boot lines\nB2-BOOT-DONE exit=0\n' > "$SB/boot-lines"; run
echo "    home now: $(cat "$SB/home"); archive: $(ls "$SB"/private/var/pomar-b2-archive/*/ 2>/dev/null | tr '\n' ' '); probe dir left: $([ -e "$SB/private/var/pomar/home/b2-probe" ] && echo YES || echo no)"
echo "### 4. run again: the home is already set; the test repeats"
run | grep -E "home|DONE"
echo "### 5. the boot fails: counted in the final line"
printf 'boot lines\nB2-BOOT-DONE exit=1\n' > "$SB/boot-lines"; run | grep -E "FAIL|DONE|exit status"
echo "### 6. undo: _pomar's home back to /var/empty; the home archived, not deleted"
run undo
echo "    home now: $(cat "$SB/home"); home dir: $([ -e "$SB/private/var/pomar/home" ] && echo STILL || echo moved)"
echo "### 7. a Pomar install is already at /usr/local/libexec/pomar: refuses, and leaves it untouched"
printf 'boot lines\nB2-BOOT-DONE exit=0\n' > "$SB/boot-lines"
mkdir -p "$SB/usr/local/libexec/pomar"; echo installed > "$SB/usr/local/libexec/pomar/pomar"
run | grep -E "FAIL|DONE|OK    no Pomar"
echo "    still there: $(cat "$SB/usr/local/libexec/pomar/pomar" 2>/dev/null || echo GONE)"
rm -rf "$SB/usr/local/libexec/pomar"
echo "### 8. a Pomar daemon's plist is installed: refuses"
echo plist > "$SB/Library/LaunchDaemons/org.zeroemployee.pomar.manager.plist"
run | grep -E "FAIL|DONE|exit status"
echo "    still there: $(cat "$SB/Library/LaunchDaemons/org.zeroemployee.pomar.manager.plist" 2>/dev/null || echo GONE)"
rm -f "$SB/Library/LaunchDaemons/org.zeroemployee.pomar.manager.plist"
echo "### 9. the Swift build fails: counted by the build step itself, and the exit status is 1"
SWIFTFAIL=1 run | grep -E "swift build failed|FAIL|DONE|exit status"
echo "### 10. a clean run again: exit status 0"
run | grep -E "DONE|exit status"
