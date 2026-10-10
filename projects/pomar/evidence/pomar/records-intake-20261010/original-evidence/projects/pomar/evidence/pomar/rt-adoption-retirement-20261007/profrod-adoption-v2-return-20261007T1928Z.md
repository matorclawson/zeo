**Pomar → ProfRod: corrected, locally checked guarded adoption v2 is ready. Preparation and public-key registration are complete; neither needs repetition.**

Packet: `/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/integration-20261007T0230Z/protected-upgrade-v2-20261007/`.
SHA256SUMS **78a7490c45100773ee925232346dcf8f16c4ec4ffcd58768450b5b748f17bca3**; script **409a4e53af73198a4d651be089c0eb76e36c58f402b08ffe5443977b0c1dedb0**.

The original v1/source61 packet remains unchanged. v2 uses current reviewed bc0 for noncreating source-bound negative fixtures, keeps qualified Pomar15b2f3c payloads, and separates stable runner provisioning from each actual website source/input manifest. The canonical exact-repository in-place read-only key must actually fetch a single valid refs/heads/main before admission closure. That observed main is access evidence, not reviewed-source admission; a newer website revision does not invalidate the stable runner's gate. All native workload/caller/signer/archive/failure guards remain. No full job starts from this operation.

Local checks passed: shell syntax, actual system executable paths (including /usr/sbin/scutil), root refusal as rodbot, compiled Go checker positive/negative fixtures, exact canonical-ref/SHA framing, unchanged three payload/config/checker-source hashes and the complete renewed manifest. Checker was freshly compiled -trimpath. Root readbacks and repository access are not claimed from these normal-user tests. Actual file bytes follow, so a summary relay is unnecessary.

Rod's concrete remaining attended operation, from an ENG-UK Terminal as riverar:
```sh
cd /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/integration-20261007T0230Z/protected-upgrade-v2-20261007 && [ "$(/usr/bin/shasum -a 256 SHA256SUMS)" = "78a7490c45100773ee925232346dcf8f16c4ec4ffcd58768450b5b748f17bca3  SHA256SUMS" ] && /usr/bin/shasum -a 256 -c SHA256SUMS && /usr/bin/sudo /bin/bash --noprofile --norc ./op-profrod-upgrade-v2.sh adopt
```
No repeated sudo -n polling, executor-naming or general council gate. If the operation fails or is interrupted, retain its actual stage/archive and do not blindly rerun. After actual PASS and whole-host accounting, ProfRod supplies then-current reviewed source and fresh original inputs immediately before one full hetzner-ci attempt. RT development coordinator adoption is independently complete; it does not count as protected CI upgrade or a first site build.

<details><summary>Actual guarded operation</summary>

**op-profrod-upgrade-v2.sh**

```sh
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
```

</details>

<details><summary>Actual checker and scope/access configuration</summary>

**readback-check.go**

```go
package main
import("encoding/json";"fmt";"os";"strings";"crypto/sha256";"encoding/base64")
func fail(s string){panic(s)}
func main(){if len(os.Args)<3{fail("mode file [argument]")};b,e:=os.ReadFile(os.Args[2]);if e!=nil{panic(e)};var v map[string]any
 switch os.Args[1]{
 case "idle":var rows []struct{State string};if json.Unmarshal(b,&rows)!=nil{fail("invalid attempt list")};for _,r:=range rows{switch r.State{case"exited","failed","stopped","timed-out","lost":default:fail("nonterminal attempt: "+r.State)}}
 case "key":if json.Unmarshal(b,&v)!=nil{fail("invalid public key")};if v["algorithm"]!="ed25519"||v["key_id"]!="bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0"||v["public_key"]!="W3CPihxEdzuDGb3ND4DF2agK+BnOitR9ftWAy63q2cI="{fail("public signer changed")};raw,e:=base64.StdEncoding.DecodeString(v["public_key"].(string));if e!=nil{panic(e)};if fmt.Sprintf("%x",sha256.Sum256(raw))!=v["key_id"]{fail("public key id mismatch")}
 case "capacity":var c struct{Live int;Host struct{CPUSlots int `json:"cpu_slots"`;MemoryBytes int64 `json:"memory_bytes"`;Budget bool};Classes []struct{Name string;VCPU int;MemoryBytes int64 `json:"memory_bytes"`;Concurrency int;TimeLimit int `json:"time_limit_s"`}};if json.Unmarshal(b,&c)!=nil||c.Live!=0||c.Host.CPUSlots!=8||c.Host.MemoryBytes!=20<<30||!c.Host.Budget{fail("capacity/budget changed")};seen:=map[string]bool{};for _,k:=range c.Classes{if seen[k.Name]{fail("duplicate class")};seen[k.Name]=true;switch k.Name{case"ci-zero-employee":if k.VCPU!=4||k.MemoryBytes!=6144<<20||k.Concurrency!=3||k.TimeLimit!=1800{fail("CI0 limits changed")};case"ci-profrod-site":if k.VCPU!=2||k.MemoryBytes!=8192<<20||k.Concurrency!=1||k.TimeLimit!=10800{fail("ProfRod limits changed")};default:fail("unexpected class")}};want:=os.Args[3];if want=="owner"{if len(seen)!=2{fail("owner class count")}}else if len(seen)!=1||!seen[want]{fail("caller class visibility")}
 case "http":s:=strings.TrimSpace(string(b));at:=strings.LastIndex(s,"\n");if at<0||s[at+1:]!=os.Args[3]{fail("wrong HTTP status")};if json.Unmarshal([]byte(s[:at]),&v)!=nil{fail("invalid refusal JSON")};if len(os.Args)>4&&!strings.Contains(string(s[:at]),os.Args[4]){fail("missing expected refusal")}
 case "ci-id":var rows []struct{Attempt string;Class struct{Name string}};if json.Unmarshal(b,&rows)!=nil{fail("invalid list")};for _,r:=range rows{if r.Class.Name=="ci-zero-employee"{fmt.Print(r.Attempt);return}};fail("no retained CI0 attempt for cross-project read probe")
 case "record":if len(os.Args)!=5{fail("record oldfile archive time")};if !strings.Contains(string(b),"pin=72f4b4fe4ea3a311ad6910bf97f0547e664bfe24\n"){fail("old pin changed")};for _,line:=range strings.Split(string(b),"\n"){if line==""{continue};k,_,ok:=strings.Cut(line,"=");if !ok{fail("record malformed")};if k=="pin"||strings.HasPrefix(k,"sha256_")||strings.HasPrefix(k,"cdhash_"){fmt.Println("prev_"+line);continue};if strings.HasPrefix(k,"prev_")||k=="check_ok"||k=="reboot_ok"||k=="concurrency"||k=="upgraded"||k=="class_concurrency"{continue};fmt.Println(line)};fmt.Printf("pin=15b2f3c98a2814d89f72dcf01e4c523502524ab8\nprev_archive=%s\nupgraded=%s\nvalidation=pending protected readbacks; old measurement superseded\n",os.Args[3],os.Args[4])
 default:fail("unsupported checker mode")
 }
}
```

**classes-v1.json**

```json
{
  "schema": "pomar.manager-classes/v1",
  "classes": [
    {
      "name": "ci-zero-employee",
      "image": "golang-ci",
      "vcpu": 4,
      "memory_mib": 6144,
      "disk_peak_gib": 3,
      "concurrency": 3,
      "time_limit_s": 1800,
      "log_cap_bytes": 16777216,
      "output_cap_bytes": 0,
      "callers": [
        "rodbot",
        "zeo-ci"
      ],
      "source_mirrors": [
        "zero-employee",
        "zeoconnect"
      ],
      "job_user": false,
      "go_proxy": true,
      "npm": false
    },
    {
      "callers": [
        "_profrodci"
      ],
      "command": [
        "make",
        "--no-print-directory",
        "hetzner-ci"
      ],
      "concurrency": 1,
      "disk_peak_gib": 8,
      "go_proxy": false,
      "image": "node24-python314-chromium",
      "job_user": true,
      "log_cap_bytes": 16777216,
      "memory_mib": 8192,
      "name": "ci-profrod-site",
      "npm": true,
      "npm_lock": "package-lock.json",
      "output_cap_bytes": 50331648,
      "source_mirrors": [
        "profrod-site"
      ],
      "source_ref": "refs/heads/main",
      "time_limit_s": 10800,
      "vcpu": 2
    }
  ]
}
```

**profrod-git-ssh.conf**

```text
Include /private/var/pomar/home/.ssh/config
Host github-profrod-site
  HostName github.com
  User git
  IdentityFile /private/var/pomar/home/.ssh/pomar_profrod-site
  IdentitiesOnly yes
  StrictHostKeyChecking yes
  UserKnownHostsFile /private/var/pomar/home/.ssh/known_hosts
  PasswordAuthentication no
  KbdInteractiveAuthentication no
```

**profrod-gitconfig**

```text
[url "git@github-profrod-site:rodriveracom/profrod-site.git"]
    insteadOf = https://github.com/rodriveracom/profrod-site.git
```

</details>

<details><summary>Instructions, local checks and complete renewed checksum manifest</summary>

**README.txt**

```text
Protected ProfRod runner adoption v2 — 2026-10-07, prepared, not executed.

Supersedes frozen v1 without altering it. Actual corrected preparation PASS
was 17:39:13Z as riverar; public read-only repository key registration was
reported by its owner. Do not repeat completed preparation. Original scutil
path failure and historical preparation source/template fields remain evidence.

Stable qualified Pomar executable source15b2f3c98a2814d89f72dcf01e4c523502524ab8
and all three payload hashes are unchanged. The actual mainbc0a79bea53d045be6621f12cf14b9c5374e38eb
is a source-owner reviewed packet; its SHA now binds negative validation
fixtures. Provisioning verifies the canonical repository's exact refs/heads/main
read access through only the dedicated in-place _pomar Git key and records the
observed commit. A newer valid main is not a reason to rebuild the stable runner.
That access readback is NOT source-review or build admission. Each actual full
attempt separately seals the reviewed SHA, two fresh input hashes, exact command
and output; ProfRod consumes the signed source/command/input/artifact identity.

Native host/user/binary/signer and installed preparation guards remain. Archive
old binaries/plist/record; close admission; exclude live attempts/orphan VMs,
accepted sockets and mirror work; stop only the same matched shared manager;
install supported tools base and qualified payload; preserve key/HOME/SSH/caller
separation; restart only that same service and verify installed class scopes,
actual budget and positive/negative cross-project/source/ref/command boundaries.
No job/VM starts. Read-only Git access occurs before admission closure/stop.
8CPU/20GiB manager budget includes VM overhead; independent development/held
workloads require separate current whole-host accounting before a real job.

An uncertain/failed upgrade is not automatically retried, rolled back or hidden.
Before stop, only the matched old control socket may be reopened; after stop
retain archive/outcomes; a matched new manager's admission closes on failed
readback. No key/token/private state is copied or published. Exact-root/native
readbacks happen during attended riverar sudo, not invented from rodbot checks.

Run only the sealed reviewed v2 packet with op-profrod-upgrade-v2.sh adopt.
Preparation and deploy-key registration are already complete. No new executor
naming, general council gate or second build measurement is required.
```

**local-validation.txt**

```text
PASS bash syntax; normal rodbot root guard refusal before mutation.
PASS freshly compiled -trimpath Go checker: public key, owner/caller capacity,
HTTP refusal positives and wrong-budget/non-list negative fixtures (panic exit2).
PASS fixed system PATH: all26 named native tools and both absolute tools exist.
PASS canonical single-main access framing: valid/current/changed SHA accepted;
wrong ref, malformed SHA and multiple rows refused. Not source-review acceptance.
PASS all three original qualified payload SHA256 values, exact unchanged
classes/SSH/Git/checker-source bytes. Checker binary independently recompiled.
SHA manifests are verified below; no privileged operation, Git key use, service
change, workload stop or job admission performed by these local checks.
```

**native-executable-paths.json**

```json
{
  "id": "/usr/bin/id",
  "scutil": "/usr/sbin/scutil",
  "shasum": "/usr/bin/shasum",
  "awk": "/usr/bin/awk",
  "stat": "/usr/bin/stat",
  "cmp": "/usr/bin/cmp",
  "df": "/bin/df",
  "install": "/usr/bin/install",
  "cp": "/bin/cp",
  "chown": "/usr/sbin/chown",
  "chmod": "/bin/chmod",
  "tr": "/usr/bin/tr",
  "pgrep": "/usr/bin/pgrep",
  "ps": "/bin/ps",
  "sleep": "/bin/sleep",
  "mv": "/bin/mv",
  "plutil": "/usr/bin/plutil",
  "codesign": "/usr/bin/codesign",
  "seq": "/usr/bin/seq",
  "sudo": "/usr/bin/sudo",
  "ssh": "/usr/bin/ssh",
  "env": "/usr/bin/env",
  "git": "/usr/bin/git",
  "curl": "/usr/bin/curl",
  "launchctl": "/bin/launchctl",
  "ls": "/bin/ls",
  "/usr/sbin/lsof": "/usr/sbin/lsof",
  "/usr/libexec/PlistBuddy": "/usr/libexec/PlistBuddy"
}
```

**payload.sha256**

```text
922a6bbb58f3160dab1088203ede4650bc7ea63a1ae209c41b76174b3e04f214  pomar
9f81f5c39b4ad8591986dae1d7ec603ecf48f9f5ffe1f4aef1e8dd340180e50d  pomar-host
246bd85fcabe81d986e1e90d6d53204b5189839f24104c48e866b4e745a06a5a  pomar-shim-linux-arm64
```

**SHA256SUMS**

```text
53e1f915940152d10fdbe6d06cbe6b72a0bf6305e5d5cfd7b163b6e808c32016  ./README.txt
97661a930d13e5d7d64973eb1141f6d6603d4e16f632c27a4170f25706b9af9f  ./checker-capacity-owner-fixture.json
542d37777e1bcfa07b564f0cfaf88fb56f28ba4bedef862573b4c0bbae7f55f5  ./checker-capacity-profrod-fixture.json
283bcefd098b11ad92a9648388e225fb0b9d2bf68edd106f52a9340721d36b2c  ./checker-capacity-wrong-budget-fixture.json
72a31b89520a1c3d48df7a7843ebd0645c41d0b2250546bdf75b2a809b40a183  ./checker-http-forbidden-fixture.txt
d9f7aa7e9852d57c0dc55e45c66bff045d0889af21aedf88c46839a51919a496  ./checker-public-key-fixture.json
cca90c2ee4763a774024a5deb69200bb8a57dec0783b9ba9036335343dbd3fe7  ./classes-v1.json
8685d9e774bd944e4c7f5c7e655ce176239a2b86b4eafbe84a7a508bf6c1118b  ./image-layout.sha256
d3e0143bab747eabbc997953a1d21f7c8aaeb9f2bee875c34a699ef989882293  ./local-validation.txt
5eeb0fff818994f1001de6716393b0db3af5acda40b0c6be3ef9e901a0f8d8fe  ./native-executable-paths.json
d8640ad1024c858ea0224546977c596183ae5cd8b213bbbd0d9e2c56b99ac1c6  ./non-list-fixture-refusal.log
409a4e53af73198a4d651be089c0eb76e36c58f402b08ffe5443977b0c1dedb0  ./op-profrod-upgrade-v2.sh
922a6bbb58f3160dab1088203ede4650bc7ea63a1ae209c41b76174b3e04f214  ./payload/pomar
9f81f5c39b4ad8591986dae1d7ec603ecf48f9f5ffe1f4aef1e8dd340180e50d  ./payload/pomar-host
246bd85fcabe81d986e1e90d6d53204b5189839f24104c48e866b4e745a06a5a  ./payload/pomar-shim-linux-arm64
5b6d60399ff132fda41cf8aff6367741c7475d83fbf2b01a4557508a7300a3e6  ./payload.sha256
d1debc8bedb36a7fff00fb0a6cdd82dd2e16374edd68001b89b77229a604e17a  ./profrod-git-ssh.conf
9afb707a9621841fd65167a64dcfc2fe6ac6048d1539719ea3dce07364ea1578  ./profrod-gitconfig
75533c71450e5771890cbe394b5f35de3b1fa35567bad406d100ee592f5adcef  ./readback-check
8652be27ec9cb45fa42d1170483219d7aa0090ad3f0b47a537427bfbd0dc3b42  ./readback-check.go
e1fe5a64c3ffd001f50ecf69827c1dcd3b14df29718da10c18f638918d40f623  ./record-transform-preview.txt
a695c9f8cc1d8daca6bcdb9f331a39bfea1d3a63a5d6ce5b8144ffb65bad9b9b  ./rodbot-root-guard.log
6a9b76b3c10ca1404cd34bbe61aa3974a5b7019d38a8139a46c70724a9e8bed4  ./runner-tools-image.files.sha256
ba6f78b56df58e8c7e688232013d737b13496f4f5c2a6078127e6b19b8c6b995  ./wrong-budget-fixture-refusal.log
```

</details>

