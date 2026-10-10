#!/bin/bash
# One attended, guarded upgrade of the existing protected manager. No job starts.
set -euo pipefail
PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(id -u)" = 0 ] && [ "${SUDO_USER:-}" = riverar ] || { echo 'Use attended sudo from riverar'; exit 1; }
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] && [ "$(id -u rodbot)" = 503 ] && [ "$(id -u _pomar)" = 410 ] || exit 1
[ "${1:-}" = adopt ] || { echo 'usage: op-profrod-upgrade-v1.sh adopt'; exit 2; }
packet="$(cd "$(dirname "$0")" && pwd -P)"
cd "$packet"
shasum -a 256 -c SHA256SUMS
[ "$(id -u _profrodci)" = 65020 ] && [ "$(id -g _profrodci)" = 65020 ] || exit 1
[ "$(stat -f '%Su:%Sg %Lp' /private/var/pomar/config/profrod-preparation-v1.json)" = 'root:wheel 644' ] || exit 1
for f in classes-v1.json profrod-gitconfig profrod-git-ssh.conf; do
  installed="$f"; [ "$f" != classes-v1.json ] || installed=profrod-classes-v1.json
  cmp "$f" "/private/var/pomar/config/$installed"
done
[ "$(stat -f '%Su %Lp' /private/var/pomar/home/.ssh/pomar_profrod-site)" = '_pomar 600' ] || exit 1
[ "$(stat -f '%Su:%Sg %Lp' /private/var/pomar/data)" = '_pomar:_pomar 700' ] || exit 1
[ "$(stat -f '%Su:%Sg %Lp' /private/var/pomar/run)" = '_pomar:pomarctl 750' ] || exit 1
[ "$(stat -f '%Su:%Sg %Lp' /private/var/pomar/install-record)" = 'root:wheel 644' ] || exit 1
label=org.zeroemployee.pomar.manager
plist=/Library/LaunchDaemons/$label.plist
bin=/usr/local/libexec/pomar
data=/private/var/pomar/data
ctl=/private/var/pomar/run/ctl.sock
record=/private/var/pomar/install-record
owner_socket=$data/manager/manager.sock
oldpin=72f4b4fe4ea3a311ad6910bf97f0547e664bfe24
newpin=15b2f3c98a2814d89f72dcf01e4c523502524ab8
probesource=bc0a79bea53d045be6621f12cf14b9c5374e38eb
kernel=fb2cfb79eb1ae19447a85d75682d7fa5cfec97e24beb2609a492b806e8072c8d
arm=ab317bddf37bbc3bc03e5f51b40636512b9e2ef1266983791e8e439e24a4d7ae
rec(){ awk -F= -v k="$1" '$1==k {sub(/^[^=]*=/,""); print}' "$record"; }
for path in "$plist" "$record" "$data" "$ctl" "$bin/pomar" "$bin/pomar-host" "$bin/pomar-shim-linux-arm64"; do [ ! -L "$path" ] || exit 1; done
[ "$(rec pin)" = "$oldpin" ] || { echo 'Installed pin differs; inspect, do not replay'; exit 1; }
[ "$(rec key_id)" = bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0 ] || exit 1
for f in pomar pomar-host pomar-shim-linux-arm64; do
  [ "$(shasum -a 256 "$bin/$f" | awk '{print $1}')" = "$(rec "sha256_$f")" ] || exit 1
done
[ "$(stat -f '%Su:%Sg %Lp' "$plist")" = 'root:wheel 644' ] || exit 1
[ "$(/usr/libexec/PlistBuddy -c 'Print :UserName' "$plist")" = _pomar ] || exit 1
[ "$(df -k "$packet" | awk 'NR==2 {gsub(/%/,"",$5);print $5}')" -lt 85 ] || exit 1
[ "$(df -k "$packet" | awk 'NR==2 {print $4}')" -gt 70000000 ] || { echo 'Need at least70GB available before staging/base/full job'; exit 1; }

# Exact-repository access is checked before closing any admission or stopping.
identities=$(/usr/bin/sudo -u _pomar -H /usr/bin/ssh -G -F /private/var/pomar/config/profrod-git-ssh.conf -o IdentityAgent=none -o ForwardAgent=no -o BatchMode=yes github-profrod-site | awk '$1=="identityfile" {print $2}')
[ "$identities" = /private/var/pomar/home/.ssh/pomar_profrod-site ] || { echo 'Effective Git identity is not the sole dedicated repository key; no borrowing'; exit 1; }
remote=$(/usr/bin/sudo -u _pomar -H /usr/bin/env GIT_SSH_COMMAND='/usr/bin/ssh -F /private/var/pomar/config/profrod-git-ssh.conf -o IdentityAgent=none -o ForwardAgent=no -o BatchMode=yes' GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=include.path GIT_CONFIG_VALUE_0=/private/var/pomar/config/profrod-gitconfig /usr/bin/git ls-remote https://github.com/rodriveracom/profrod-site.git refs/heads/main)
accessmain=${remote%%$'\t'*}
[[ "$accessmain" =~ ^[0-9a-f]{40}$ ]] && [ "$remote" = "$accessmain"$'\trefs/heads/main' ] || { echo 'Exact-repository read-only main access not established; nothing stopped'; exit 1; }
# Provisioning is qualified independently of website revisions. This observed
# main is access evidence, not reviewed-source admission or a build request.
# The real attempt must independently bind the reviewed SHA and fresh inputs.

stamp=$(date -u +%Y%m%dT%H%M%SZ)
archive=/private/var/pomar-p-archive/profrod-adoption-$stamp
stage=/private/var/pomar-profrod-ci/upgrade-$stamp
[ ! -e "$archive" ] && [ ! -L "$archive" ] && [ ! -e "$stage" ] && [ ! -L "$stage" ] || exit 1
install -d -o root -g wheel -m 0700 "$archive"
install -d -o _pomar -g _pomar -m 0700 "$stage"
cp -p "$record" "$archive/install-record"
cp -p "$plist" "$archive/plist"
for f in pomar pomar-host pomar-shim-linux-arm64; do
  cp -p "$bin/$f" "$archive/$f"
  [ "$(shasum -a 256 "$archive/$f" | awk '{print $1}')" = "$(rec "sha256_$f")" ] || exit 1
  install -o _pomar -g _pomar -m 0700 "$packet/payload/$f" "$stage/$f"
done
cp "$packet/readback-check" "$stage/readback-check"
chown _pomar:_pomar "$stage/readback-check"; chmod 0700 "$stage/readback-check"
cp "$packet/payload.sha256" "$stage/payload.sha256"
(cd "$stage" && shasum -a 256 -c payload.sha256)
image_source=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/integration-20261007T0230Z/image-preparation/tools-layout-v5
cp -R "$image_source" "$stage/layout"
cp "$packet/image-layout.sha256" "$stage/layout/SHA256SUMS"
(cd "$stage/layout" && shasum -a 256 -c SHA256SUMS)
cp "$packet/runner-tools-image.files.sha256" "$stage/files.sha256"
chown -R _pomar:_pomar "$stage"
[ "$(df -k "$stage" | awk 'NR==2 {gsub(/%/,"",$5);print $5}')" -lt 85 ] || exit 1
as_p(){ (cd /private/var/pomar/home && /usr/bin/sudo -u _pomar -H /usr/bin/env TMPDIR=/private/var/pomar/home/tmp/ "$@"); }
# Public metadata only; no private key contents are read or backed up.
as_p "$bin/pomar" attempt signing-key -socket "$owner_socket" > "$archive/key-before.json"
"$packet/readback-check" key "$archive/key-before.json"
as_p "$bin/pomar" attempt list -socket "$owner_socket" > "$archive/attempts-before.json"
"$packet/readback-check" idle "$archive/attempts-before.json"
as_p "$bin/pomar" attempt vm-orphans -root "$data" > "$archive/vm-orphans-before.json"
[ "$(tr -d '[:space:]' < "$archive/vm-orphans-before.json")" = '[]' ] || { echo 'Unaccounted protected VM; preserve and inspect, do not stop it'; exit 1; }
oldpid=$(/bin/launchctl print system/$label | awk '$1=="pid"&&$2=="="{print $3}')
oldbirth=$(ps -p "$oldpid" -o lstart=)
oldcommand=$(ps -p "$oldpid" -o command=)
same_old(){ [ "$(ps -p "$oldpid" -o uid= | tr -d ' ')" = 410 ] && [ "$(ps -p "$oldpid" -o lstart=)" = "$oldbirth" ] && [ "$(ps -p "$oldpid" -o comm=)" = "$bin/pomar" ] && [ "$(ps -p "$oldpid" -o command=)" = "$oldcommand" ] && [ "$(/bin/launchctl print system/$label | awk '$1=="pid"&&$2=="="{print $3}')" = "$oldpid" ]; }
same_old
stopped=0
on_exit(){ result=$?; if [ "$result" != 0 ]; then
  if [ "$stopped" = 0 ] && same_old; then chmod 0660 "$ctl"; fi
  echo "FAIL preserved original archive=$archive stage=$stage; do not replay an uncertain operation."
  if [ "$stopped" = 1 ] && [ -n "${newpid:-}" ] && [ -n "${newbirth:-}" ] && [ "$(ps -p "$newpid" -o uid= | tr -d ' ')" = 410 ] && [ "$(ps -p "$newpid" -o lstart=)" = "$newbirth" ] && [ "$(/bin/launchctl print system/$label 2>/dev/null | awk '$1=="pid"&&$2=="="{print $3}')" = "$newpid" ] && [ -S "$ctl" ]; then chmod 0600 "$ctl"; echo 'Matched new manager admission closed after failure; no process signalled.'; fi
  [ "$stopped" = 0 ] || echo 'Original manager was stopped; no automatic restart/rollback or job replay. Inspect install record, plist and launchd identity first.'
fi; }
trap on_exit EXIT
chmod 0600 "$ctl"
[ "$(stat -f '%Lp' "$ctl")" = 600 ]
if /usr/bin/sudo -u rodbot -H "$bin/pomar" attempt list -socket "$ctl" >/dev/null 2>&1; then echo 'Admission closure failed'; exit 1; fi
sleep 10
same_old
# Inspect every remaining accepted control connection; failure holds.
/usr/sbin/lsof -a -p "$oldpid" -U > "$archive/sockets-before-stop.txt"
[ "$(awk -v s="$ctl" '$NF==s {n++} END{print n+0}' "$archive/sockets-before-stop.txt")" = 1 ] || { echo 'Existing control connection remains; nothing stopped'; exit 1; }
set +e
pgrep -P "$oldpid" git > "$archive/mirror-children-before-stop.txt"
probe_rc=$?
set -e
[ "$probe_rc" = 1 ] || { echo 'Mirror sync or incomplete inspection; nothing stopped'; exit 1; }
as_p "$bin/pomar" attempt list -socket "$owner_socket" > "$archive/attempts-at-stop.json"
"$packet/readback-check" idle "$archive/attempts-at-stop.json"
/usr/sbin/lsof -a -p "$oldpid" -U > "$archive/sockets-at-stop.txt"
for listener in "$ctl" "$owner_socket"; do
  [ "$(awk -v s="$listener" '$NF==s {n++} END{print n+0}' "$archive/sockets-at-stop.txt")" = 1 ] || { echo 'An accepted protected connection remains; nothing stopped'; exit 1; }
done
same_old
/bin/launchctl bootout system/$label
stopped=1
# PID disappearance alone is not a VM fence; no protected live attempt/orphan was present.
if ps -p "$oldpid" -o pid= >/dev/null 2>&1; then echo 'Original manager departure unresolved'; exit 1; fi
if /bin/launchctl print system/$label >/dev/null 2>&1; then echo 'Unexpected loaded service after stop'; exit 1; fi

# Supported image/base operations while the original manager is stopped.
as_p "$stage/pomar" image load -root "$data" -host-bin "$stage/pomar-host" -layout "$stage/layout" -catalogue node24-python314-chromium -files "$stage/files.sha256" -files-root / > "$archive/image-load.json"
as_p "$stage/pomar" base build -root "$data" -host-bin "$stage/pomar-host" -image node24-python314-chromium > "$archive/base-build.log"
basepath=$data/bases/$arm/rootfs.ext4
[ "$(stat -f '%Su %Lp %z' "$basepath")" = '_pomar 444 17179869184' ] || exit 1
[ "$(shasum -a 256 "$basepath" | awk '{print $1}')" = "$(cat "$data/bases/$arm/rootfs.sha256")" ] || exit 1
# Invalidate prior build qualification before the first installed binary changes.
awk -F= '$1!="check_ok" && $1!="reboot_ok" && $1!="concurrency"' "$archive/install-record" > "$archive/invalidated-install-record"
printf 'validation=pending protected upgrade %s\n' "$stamp" >> "$archive/invalidated-install-record"
install -o root -g wheel -m 0644 "$archive/invalidated-install-record" "$record.profrod-$stamp"
mv "$record.profrod-$stamp" "$record"
for f in pomar pomar-host pomar-shim-linux-arm64; do install -o root -g wheel -m 0755 "$stage/$f" "$bin/$f"; done
(cd "$bin" && shasum -a 256 -c "$packet/payload.sha256")
/usr/bin/codesign --verify --strict "$bin/pomar-host"
/usr/bin/codesign -d --entitlements - --xml "$bin/pomar-host" 2>/dev/null | grep -q com.apple.security.virtualization
# Preserve all unrelated existing plist properties, HOME and working directory.
cp -p "$archive/plist" "$archive/new.plist"
/usr/libexec/PlistBuddy -c 'Delete :ProgramArguments' "$archive/new.plist"
/usr/libexec/PlistBuddy -c 'Add :ProgramArguments array' "$archive/new.plist"
args=( "$bin/pomar" manager -root "$data" -host-bin "$bin/pomar-host" -kernel-sha256 "$kernel" -shim-bin "$bin/pomar-shim-linux-arm64" -ctl-socket "$ctl" -sign-results -mirror-url zero-employee=git@github-zero-employee:rodriveracom/zero-employee.git -mirror-url zeoconnect=git@github-zeoconnect:rodriveracom/zeoconnect.git -mirror-url profrod-site=https://github.com/rodriveracom/profrod-site.git -classes-file /private/var/pomar/config/profrod-classes-v1.json -budget-vcpu 8 -budget-memory-gib 20 )
index=0
for arg in "${args[@]}"; do /usr/libexec/PlistBuddy -c "Add :ProgramArguments:$index string $arg" "$archive/new.plist"; index=$((index+1)); done
/usr/libexec/PlistBuddy -c 'Add :EnvironmentVariables:GIT_SSH_COMMAND string /usr/bin/ssh -F /private/var/pomar/config/profrod-git-ssh.conf -o IdentityAgent=none -o ForwardAgent=no -o BatchMode=yes' "$archive/new.plist"
/usr/libexec/PlistBuddy -c 'Add :EnvironmentVariables:GIT_CONFIG_COUNT string 1' "$archive/new.plist"
/usr/libexec/PlistBuddy -c 'Add :EnvironmentVariables:GIT_CONFIG_KEY_0 string include.path' "$archive/new.plist"
/usr/libexec/PlistBuddy -c 'Add :EnvironmentVariables:GIT_CONFIG_VALUE_0 string /private/var/pomar/config/profrod-gitconfig' "$archive/new.plist"
plutil -lint "$archive/new.plist"
install -o root -g wheel -m 0644 "$archive/new.plist" "$plist"
"$packet/readback-check" record "$archive/install-record" "$archive" "$stamp" > "$archive/new-install-record"
for f in pomar pomar-host pomar-shim-linux-arm64; do printf 'sha256_%s=%s\n' "$f" "$(shasum -a 256 "$bin/$f" | awk '{print $1}')" >> "$archive/new-install-record"; done
for f in pomar pomar-host; do printf 'cdhash_%s=%s\n' "$f" "$(codesign -dv "$bin/$f" 2>&1 | awk -F= '/^CDHash=/{print $2}')" >> "$archive/new-install-record"; done
install -o root -g wheel -m 0644 "$archive/new-install-record" "$record.profrod-$stamp"
mv "$record.profrod-$stamp" "$record"
/bin/launchctl bootstrap system "$plist"
ready=0
for n in $(seq 1 60); do
  if as_p "$bin/pomar" attempt signing-key -socket "$owner_socket" > "$archive/key-startup-latest.json" 2> "$archive/key-startup-latest.err"; then ready=1; break; fi
  sleep 1
done
[ "$ready" = 1 ] || { echo 'New manager readiness unresolved; no caller admitted'; exit 1; }
mv "$archive/key-startup-latest.json" "$archive/key-after.json"
"$packet/readback-check" key "$archive/key-after.json"
newpid=$(/bin/launchctl print system/$label | awk '$1=="pid"&&$2=="="{print $3}')
newbirth=$(ps -p "$newpid" -o lstart=)
[ "$(ps -p "$newpid" -o uid= | tr -d ' ')" = 410 ] && [ "$(ps -p "$newpid" -o comm=)" = "$bin/pomar" ] || exit 1
expected_command="${args[*]}"
[ "$(ps -p "$newpid" -o command=)" = "$expected_command" ] || exit 1
sleep 5
[ "$(ps -p "$newpid" -o lstart=)" = "$newbirth" ] || exit 1
as_p "$bin/pomar" attempt capacity -socket "$owner_socket" > "$archive/capacity-owner.json"
"$packet/readback-check" capacity "$archive/capacity-owner.json" owner
# Admit the dedicated caller only after the scoped manager actually answers.
/usr/sbin/dseditgroup -o edit -a _profrodci -t user pomarctl
/usr/bin/sudo -u _profrodci -H "$bin/pomar" attempt capacity -socket "$ctl" > "$archive/capacity-profrod.json"
"$packet/readback-check" capacity "$archive/capacity-profrod.json" ci-profrod-site
/usr/bin/sudo -u zeo-ci -H "$bin/pomar" attempt capacity -socket "$ctl" > "$archive/capacity-zeoci.json"
"$packet/readback-check" capacity "$archive/capacity-zeoci.json" ci-zero-employee
probe(){ caller="$1"; name="$2"; want="$3"; needle="$4"; body="$5";
  /usr/bin/sudo -u "$caller" -H /usr/bin/curl --silent --show-error --max-time 15 --unix-socket "$ctl" -H 'Content-Type: application/json' -X POST --data-binary "$body" -w '\n%{http_code}\n' http://localhost/v1/attempts > "$archive/$name.json"
  "$packet/readback-check" http "$archive/$name.json" "$want" "$needle"
}
probe _profrodci own-class 400 'invalid attempt id' '{"id":"INVALID","class":"ci-profrod-site","command":["make","--no-print-directory","hetzner-ci"]}'
probe _profrodci cross-ci 403 class-not-allowed '{"id":"INVALID","class":"ci-zero-employee","command":["true"]}'
probe zeo-ci cross-profrod 403 class-not-allowed '{"id":"INVALID","class":"ci-profrod-site","command":["make","--no-print-directory","hetzner-ci"]}'
probe rodbot rodbot-cross-profrod 403 class-not-allowed '{"id":"INVALID","class":"ci-profrod-site","command":["make","--no-print-directory","hetzner-ci"]}'
probe _profrodci wrong-command 400 'command' '{"id":"profrod-probe-wrong-cmd","class":"ci-profrod-site","command":["true"],"source":{"mirror":"profrod-site","ref":"refs/heads/main","sha":"bc0a79bea53d045be6621f12cf14b9c5374e38eb"}}'
probe _profrodci wrong-source 400 'mirror' '{"id":"profrod-probe-wrong-source","class":"ci-profrod-site","command":["make","--no-print-directory","hetzner-ci"],"source":{"mirror":"zero-employee","ref":"refs/heads/main","sha":"bc0a79bea53d045be6621f12cf14b9c5374e38eb"}}'
probe _profrodci wrong-ref 400 'ref' '{"id":"profrod-probe-wrong-ref","class":"ci-profrod-site","command":["make","--no-print-directory","hetzner-ci"],"source":{"mirror":"profrod-site","ref":"refs/heads/other","sha":"bc0a79bea53d045be6621f12cf14b9c5374e38eb"}}'
oldci=$("$packet/readback-check" ci-id "$archive/attempts-before.json")
/usr/bin/sudo -u _profrodci -H /usr/bin/curl --silent --show-error --max-time 15 --unix-socket "$ctl" -w '\n%{http_code}\n' "http://localhost/v1/attempts/$oldci" > "$archive/cross-ci-read.json"
"$packet/readback-check" http "$archive/cross-ci-read.json" 403 class-not-allowed
for suffix in result pins log; do
 /usr/bin/sudo -u _profrodci -H /usr/bin/curl --silent --show-error --max-time 15 --unix-socket "$ctl" -w '\n%{http_code}\n' "http://localhost/v1/attempts/$oldci/$suffix" > "$archive/cross-ci-$suffix.json"
 "$packet/readback-check" http "$archive/cross-ci-$suffix.json" 403 class-not-allowed
done
/usr/bin/sudo -u _profrodci -H /usr/bin/curl --silent --show-error --max-time 15 --unix-socket "$ctl" -X POST -w '\n%{http_code}\n' "http://localhost/v1/attempts/$oldci/stop" > "$archive/cross-ci-stop.json"
"$packet/readback-check" http "$archive/cross-ci-stop.json" 403 class-not-allowed
if /usr/bin/sudo -u _profrodci -H "$bin/pomar" attempt list -socket "$owner_socket" >/dev/null 2>&1; then echo 'Caller reached owner socket'; exit 1; fi
if /usr/bin/sudo -u _profrodci -H /bin/ls "$data" >/dev/null 2>&1; then echo 'Caller listed owner data'; exit 1; fi
as_p "$bin/pomar" attempt list -socket "$owner_socket" > "$archive/attempts-after.json"
"$packet/readback-check" idle "$archive/attempts-after.json"
cmp "$archive/attempts-before.json" "$archive/attempts-after.json"
# Public-only provenance exported; private archive/owner data remain private.
public=/Users/Shared/zeo-prep/profrod-protected-adoption-$newpin
install -d -o root -g wheel -m 0755 "$public"
for f in key-after.json capacity-profrod.json capacity-zeoci.json image-load.json; do install -o root -g wheel -m 0644 "$archive/$f" "$public/$f"; done
install -o root -g wheel -m 0644 "$packet/payload.sha256" "$public/helper-binaries.sha256"
install -o root -g wheel -m 0644 "$data/bases/$arm/rootfs.sha256" "$public/base.sha256"
install -o root -g wheel -m 0644 "$packet/classes-v1.json" "$public/classes-v1.json"
printf 'host=ENG-UK-0006\nsource=%s\nprofrod_probe_source=%s\nprofrod_access_main=%s\nkernel_sha256=%s\narchive=%s\nmanager_pid=%s\nmanager_birth=%s\nfirst_full_attempt=not_admitted\n' "$newpin" "$probesource" "$accessmain" "$kernel" "$archive" "$newpid" "$newbirth" > "$public/adoption.txt"
chown root:wheel "$public/adoption.txt"; chmod 0644 "$public/adoption.txt"
echo "PASS scoped adoption only; public provenance=$public. No VM/job started; no deployment."
echo 'Next: recheck whole-host writers/reservations, obtain source-bound fresh input, seal request and admit one original full ProfRod attempt as the dedicated caller through attended administration.'
