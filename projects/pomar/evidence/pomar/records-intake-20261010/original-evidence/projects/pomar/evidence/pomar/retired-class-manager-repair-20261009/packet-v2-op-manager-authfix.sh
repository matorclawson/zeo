#!/bin/bash
# Sealed operator repair: Go manager only, then original caller-v5 readbacks.
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C TZ=UTC
umask 077
[ "$(id -u)" = 0 ] && [ "${SUDO_USER:-}" = riverar ] || exit 1
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || exit 1
[ "$#" = 2 ] || exit 2
action=$1; expected=$2
case "$action" in inspect|repair|finish) ;; *) exit 2;; esac
[[ "$expected" =~ ^[a-f0-9]{64}$ ]] || exit 2
stage=$(cd "$(dirname "$0")" && pwd -P)
[ ! -L "$stage" ] && [ "$(stat -f '%u:%g %Lp' "$stage")" = '0:0 700' ] || exit 1
cd "$stage"
[ ! -L SHA256SUMS ] && [ "$(stat -f '%u %l %HT' SHA256SUMS)" = '0 1 Regular File' ] || exit 1
[ "$(shasum -a 256 SHA256SUMS | awk '{print $1}')" = "$expected" ] || exit 1
[ -z "$(find "$stage" ! -type f ! -type d -print)" ] || exit 1
shasum -a 256 -c SHA256SUMS
for f in op-manager-authfix.sh pomar check-state; do
 [ "$(stat -f '%u %l %HT' "$f")" = '0 1 Regular File' ] || exit 1
done
caller_stage=/private/var/tmp/pomar-caller-stage.EOOpXq
caller_manifest=5354fd044dd3101e424ade63ee9ccbf87cdb2fb65f5220ead2cf0eeff88b6301
[ ! -L "$caller_stage" ] && [ "$(stat -f '%u:%g %Lp' "$caller_stage")" = '0:0 700' ] || exit 1
[ ! -L "$caller_stage/SHA256SUMS" ] && [ "$(stat -f '%u %l %HT' "$caller_stage/SHA256SUMS")" = '0 1 Regular File' ] || exit 1
[ "$(shasum -a 256 "$caller_stage/SHA256SUMS" | awk '{print $1}')" = "$caller_manifest" ] || exit 1
(cd "$caller_stage" && shasum -a 256 -c SHA256SUMS)
for f in publication.sh guards.sh readback pomar-profrod-caller.sudoers list-request.json capacity-request.json key-request.json; do
 [ ! -L "$caller_stage/$f" ] && [ "$(stat -f '%u %l %HT' "$caller_stage/$f")" = '0 1 Regular File' ] || exit 1
done
source "$caller_stage/guards.sh"
source "$caller_stage/publication.sh"
for pair in 'rodbot:503' '_pomar:410' '_profrodci:65020'; do
 guard_equal "$(id -u "${pair%:*}")" "${pair#*:}" 'account UID'
done
guard_equal "$(id -g _profrodci)" 65020 'build GID'
label=org.zeroemployee.pomar.manager
plist=/Library/LaunchDaemons/$label.plist
bin=/usr/local/libexec/pomar
run=/private/var/pomar/run
ctl=$run/ctl.sock
record=/private/var/pomar/install-record
owner=/private/var/pomar/data/manager/manager.sock
oldpin=15b2f3c98a2814d89f72dcf01e4c523502524ab8
newpin=007476b2062a0ebde5644502df3db00ff9e0cb11
oldsha=922a6bbb58f3160dab1088203ede4650bc7ea63a1ae209c41b76174b3e04f214
newsha=23bab93ccdb3c2ad62672c64fe0f40de699fda85ce35e1caf1fe30e4b50b123c
rec(){ awk -F= -v k="$1" '$1==k {sub(/^[^=]*=/,""); print}' "$record"; }
for d in /usr/local /usr/local/libexec "$bin" /private/etc/sudoers.d /Users/Shared/zeo-prep /Library/LaunchDaemons; do guard_directory "$d" 'root:wheel 755'; done
guard_directory /private/var/pomar 'root:wheel 711'
guard_directory /private/var/pomar/data '_pomar:_pomar 700'
guard_directory /private/var/pomar-profrod-ci/home '_profrodci:_profrodci 700'
[ ! -L "$run" ] && [ "$(stat -f '%Su:%Sg' "$run")" = '_pomar:pomarctl' ] || exit 1
case "$(stat -f '%Lp' "$run")" in 750|700) ;; *) exit 1;; esac
for f in "$record" "$plist"; do [ ! -L "$f" ] && [ "$(stat -f '%u:%g %Lp %HT' "$f")" = '0:0 644 Regular File' ] || exit 1; done
[ "$(/usr/libexec/PlistBuddy -c 'Print :UserName' "$plist")" = _pomar ] || exit 1
[ "$(shasum -a 256 /private/var/pomar/config/profrod-classes-v1.json | awk '{print $1}')" = cca90c2ee4763a774024a5deb69200bb8a57dec0783b9ba9036335343dbd3fe7 ] || exit 1
[ "$(rec key_id)" = bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0 ] || exit 1
for f in pomar pomar-host pomar-shim-linux-arm64; do
 [ ! -L "$bin/$f" ] && [ "$(stat -f '%u:%g %Lp %HT' "$bin/$f")" = '0:0 755 Regular File' ] || exit 1
 [ "$(shasum -a 256 "$bin/$f" | awk '{print $1}')" = "$(rec "sha256_$f")" ] || exit 1
done
[ "$(rec sha256_pomar-host)" = 9f81f5c39b4ad8591986dae1d7ec603ecf48f9f5ffe1f4aef1e8dd340180e50d ] || exit 1
[ "$(rec sha256_pomar-shim-linux-arm64)" = 246bd85fcabe81d986e1e90d6d53204b5189839f24104c48e866b4e745a06a5a ] || exit 1
caller=$bin/pomar-ci-caller
[ ! -L "$caller" ] && [ "$(stat -f '%u:%g %Lp %HT' "$caller")" = '0:0 755 Regular File' ] && cmp -s "$caller" "$caller_stage/pomar-ci-caller" || exit 1
policy=/usr/local/etc/pomar/callers/65020.json
[ ! -L "$policy" ] && [ "$(stat -f '%u:%g %Lp %HT' "$policy")" = '0:0 644 Regular File' ] && cmp -s "$policy" "$caller_stage/65020.json" || exit 1
grant=/private/etc/sudoers.d/pomar-profrod-caller
publication_check "$caller_stage/pomar-profrod-caller.sudoers" "$grant" 440 0:0
guard_directory /private/var/pomar-profrod-ci/home/caller-records '_profrodci:_profrodci 700'
public=/Users/Shared/zeo-prep/profrod-normal-caller-69ec212f
guard_optional_directory "$public" 'root:wheel 755'
if [ -e "$public/adoption.txt" ] || [ -L "$public/adoption.txt" ]; then
 [ ! -L "$public/adoption.txt" ] && [ "$(stat -f '%u:%g %Lp %HT' "$public/adoption.txt")" = '0:0 644 Regular File' ] || exit 1
 [ "$(awk -F= '$1=="root_stage" {print $2}' "$public/adoption.txt")" = "$stage" ] && [ "$(awk -F= '$1=="manifest_sha256" {print $2}' "$public/adoption.txt")" = "$expected" ] || { echo 'STOP: receipt from another operation; preserve it'; exit 1; }
fi
for f in pomar check-state; do chmod 0700 "$stage/$f"; done
pid=$(/bin/launchctl print system/$label | awk '$1=="pid"&&$2=="="{print $3}')
[[ "$pid" =~ ^[0-9]+$ ]] || exit 1
birth=$(ps -p "$pid" -o lstart= | xargs)
command=$(ps -p "$pid" -o command=)
same_manager(){
 [ "$(/bin/launchctl print system/$label 2>/dev/null | awk '$1=="pid"&&$2=="="{print $3}')" = "$pid" ] &&
 [ "$(ps -p "$pid" -o uid= | tr -d ' ')" = 410 ] && [ "$(ps -p "$pid" -o lstart= | xargs)" = "$birth" ] &&
 [ "$(ps -p "$pid" -o comm=)" = "$bin/pomar" ] && [ "$(ps -p "$pid" -o command=)" = "$command" ]
}
same_manager
if [ "$(rec pin)" = "$oldpin" ]; then
 [ "$(rec sha256_pomar)" = "$oldsha" ] && [ "$pid" = 25669 ] && [ "$birth" = 'Thu Oct 8 04:55:02 2026' ] || exit 1
 guard_directory "$run" '_pomar:pomarctl 750'
 guard_equal "$(stat -f '%Su:%Sg %Lp' "$ctl")" '_pomar:pomarctl 660' 'original control socket custody'
 [ "$action" != finish ] || { echo 'STOP: old manager still installed; finish cannot restart it'; exit 1; }
else
 [ "$(rec pin)" = "$newpin" ] && [ "$(rec sha256_pomar)" = "$newsha" ] || exit 1
 [ "$action" != repair ] || { echo 'STOP: repaired manager already installed; inspect then finish'; exit 1; }
fi
if [ "$action" = inspect ]; then echo "PASS inspection; manager pin=$(rec pin) pid=$pid; retained stage=$stage"; exit 0; fi
/usr/sbin/visudo -c
/usr/sbin/visudo -c -f "$caller_stage/pomar-profrod-caller.sudoers"
cd /
as_owner(){ /usr/bin/sudo -n -u _pomar -H "$bin/pomar" "$@"; }
stopped=no; fenced=no; archive=; locked=no
if [ "$action" = finish ]; then
archive=$(rec prev_archive)
 case "$archive" in /private/var/pomar-p-archive/authfix-20261009.??????) ;; *) echo 'STOP: repair archive binding differs'; exit 1;; esac
 guard_directory "$archive" 'root:wheel 700'
 [ ! -L "$archive/attempts-at-stop.json" ] && [ "$(stat -f '%u %l %HT' "$archive/attempts-at-stop.json")" = '0 1 Regular File' ] || exit 1
fi
check_retained(){
 [ "$(shasum -a 256 /private/var/pomar/config/profrod-classes-v1.json | awk '{print $1}')" = cca90c2ee4763a774024a5deb69200bb8a57dec0783b9ba9036335343dbd3fe7 ] &&
 [ "$(shasum -a 256 "$bin/pomar-host" | awk '{print $1}')" = 9f81f5c39b4ad8591986dae1d7ec603ecf48f9f5ffe1f4aef1e8dd340180e50d ] &&
 [ "$(shasum -a 256 "$bin/pomar-shim-linux-arm64" | awk '{print $1}')" = 246bd85fcabe81d986e1e90d6d53204b5189839f24104c48e866b4e745a06a5a ] &&
 cmp -s "$plist" "$archive/plist"
}
lock=/private/var/pomar/authfix-007476b2.lock
on_exit(){
 rc=$?
 echo "Retained repair stage=$stage archive=${archive:-none}; original caller stage=$caller_stage" >&2
 if [ "$rc" -ne 0 ] && [ "$fenced" = yes ]; then
  if [ "$stopped" = no ] && [ "$(rec pin)" = "$oldpin" ] && same_manager; then chmod 0750 "$run"; echo 'Original manager retained; original admission restored' >&2
  else echo 'HOLD: admission remains closed; inspect before any restart/rollback/replay' >&2; fi
 fi
 if [ "$rc" -ne 0 ] && [ "$stopped" = yes ] && [ "$(rec pin)" = "$newpin" ] && same_manager; then
  chmod 0700 "$run"; echo 'Matched repaired manager admission held; use inspect/finish in this same stage' >&2
 fi
 if [ "$rc" -ne 0 ] && [ -f "$grant" ] && cmp -s "$grant" "$caller_stage/pomar-profrod-caller.sudoers"; then echo 'GRANT PRESENT; receipt may be incomplete. Do not infer installation absence.' >&2; fi
 if [ "$locked" = yes ] && [ "$(cat "$lock/owner.pid")" = "$$" ]; then
  [ ! -f "$lock/owner.birth" ] || rm "$lock/owner.birth"
  rm "$lock/owner.pid"; rmdir "$lock"
 fi
}
trap on_exit EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
trap 'exit 129' HUP
if ! mkdir "$lock"; then echo 'STOP: another or interrupted root repair owns the operation lock; inspect it, do not delete it blindly'; exit 1; fi
locked=yes; printf '%s\n' "$$" > "$lock/owner.pid"
ps -p "$$" -o lstart= > "$lock/owner.birth"
printf "Same-stage inspection/recovery: sudo /bin/bash %s/op-manager-authfix.sh inspect %s; then, only for an installed repaired manager held at 0700, sudo /bin/bash %s/op-manager-authfix.sh finish %s\n" "$stage" "$expected" "$stage" "$expected"
if [ "$action" = repair ]; then
 echo 'PHASE 1: verify idle owner, archive installed binaries and close admission'
 [ "$(df -Pk /private/var/pomar-p-archive | awk 'NR==2 {print $4}')" -gt 262144 ] || exit 1
 guard_directory /private/var/pomar-p-archive 'root:wheel 700'
 archive=$(mktemp -d /private/var/pomar-p-archive/authfix-20261009.XXXXXX)
 for f in pomar pomar-host pomar-shim-linux-arm64; do cp -p "$bin/$f" "$archive/$f"; [ "$(shasum -a 256 "$archive/$f" | awk '{print $1}')" = "$(rec "sha256_$f")" ] || exit 1; done
 cp -p "$record" "$archive/install-record"; cp -p "$plist" "$archive/plist"
 as_owner attempt signing-key -socket "$owner" > "$archive/key-before.json"
 "$stage/check-state" key "$archive/key-before.json"
 as_owner attempt list -socket "$owner" > "$archive/attempts-before.json"
 "$stage/check-state" idle "$archive/attempts-before.json"
 as_owner attempt vm-orphans -root /private/var/pomar/data > "$archive/orphans-before.json"
 [ "$(tr -d '[:space:]' < "$archive/orphans-before.json")" = '[]' ] || { echo 'STOP: unresolved VM orphan'; exit 1; }
 legacy=$("$stage/check-state" legacy-id "$archive/attempts-before.json")
 printf '%s\n' "$legacy" > "$stage/legacy-id.txt"
 same_manager
 chmod 0700 "$run"; fenced=yes
 sleep 10
 same_manager
 /usr/sbin/lsof -a -p "$pid" -U > "$archive/sockets-at-stop.txt"
 for listener in "$ctl" "$owner"; do
  [ "$(awk -v s="$listener" '$NF==s {n++} END{print n+0}' "$archive/sockets-at-stop.txt")" = 1 ] || { echo 'STOP: accepted connection remains'; exit 1; }
 done
 rc=0; pgrep -P "$pid" git > "$archive/mirror-children.txt" || rc=$?
 [ "$rc" = 1 ] || { echo 'STOP: mirror sync or incomplete process inspection'; exit 1; }
 as_owner attempt list -socket "$owner" > "$archive/attempts-at-stop.json"
 "$stage/check-state" idle "$archive/attempts-at-stop.json"
 same_manager
 echo 'PHASE 2: stop the matched idle manager, replace only its Go binary, preserve plist/helpers/images/config'
 /bin/launchctl bootout system/$label; stopped=yes
 if ps -p "$pid" -o pid= >/dev/null 2>&1 || /bin/launchctl print system/$label >/dev/null 2>&1; then echo 'STOP: manager departure unresolved'; exit 1; fi
 awk -F= '$1!="check_ok" && $1!="reboot_ok" && $1!="concurrency" && $1!="validation" {print} END{print "validation=authfix replacement in progress; prior build qualification invalidated"}' "$archive/install-record" > "$archive/invalidated-record"
 record_tmp=$(mktemp "$record.authfix.XXXXXX")
 install -o root -g wheel -m 0644 "$archive/invalidated-record" "$record_tmp"
 mv "$record_tmp" "$record"
 install -o root -g wheel -m 0755 "$stage/pomar" "$bin/pomar"
 [ "$(shasum -a 256 "$bin/pomar" | awk '{print $1}')" = "$newsha" ] || exit 1
 awk -F= '$1=="pin" || $1~/^sha256_/ || $1~/^cdhash_/ {print "prev_"$0;next} $1~/^prev_/ || $1=="check_ok" || $1=="reboot_ok" || $1=="concurrency" || $1=="validation" || $1=="upgraded" {next} {print}' "$archive/install-record" > "$archive/new-record"
 printf 'pin=%s\nprev_archive=%s\nupgraded=%s\nsha256_pomar=%s\nretained_host_pin=%s\nretained_shim_pin=%s\nvalidation=authfix Go-only update; caller readbacks pending; prior qualification invalidated\n' "$newpin" "$archive" "$(date -u +%Y%m%dT%H%M%SZ)" "$newsha" "$oldpin" "$oldpin" >> "$archive/new-record"
 for f in pomar-host pomar-shim-linux-arm64; do printf 'sha256_%s=%s\n' "$f" "$(shasum -a 256 "$bin/$f" | awk '{print $1}')" >> "$archive/new-record"; done
 record_tmp=$(mktemp "$record.authfix.XXXXXX")
 install -o root -g wheel -m 0644 "$archive/new-record" "$record_tmp"; mv "$record_tmp" "$record"
 check_retained || { echo 'STOP: retained helper/shim/config/supervisor changed'; exit 1; }
 /bin/launchctl bootstrap system "$plist"
 ready=no
 for n in $(seq 1 180); do
  if as_owner attempt signing-key -socket "$owner" > "$stage/key-after.json" 2> "$stage/readiness.err"; then ready=yes; break; fi
  if [ "$((n%10))" = 0 ]; then echo "Waiting for manager base verification: ${n}s"; fi
  sleep 1
 done
 [ "$ready" = yes ] || { echo 'STOP: readiness unresolved; admission held'; exit 1; }
 pid=$(/bin/launchctl print system/$label | awk '$1=="pid"&&$2=="="{print $3}')
 birth=$(ps -p "$pid" -o lstart= | xargs)
 same_manager
else
 guard_directory "$run" '_pomar:pomarctl 700'
 fenced=yes; stopped=yes
fi
echo 'PHASE 3: verify the new manager, then repeat original caller-v5 readbacks'
[ "$(rec pin)" = "$newpin" ] && [ "$(shasum -a 256 "$bin/pomar" | awk '{print $1}')" = "$newsha" ] || exit 1
same_manager
as_owner attempt signing-key -socket "$owner" > "$stage/key-current.json"
"$stage/check-state" key "$stage/key-current.json"
as_owner attempt list -socket "$owner" > "$stage/owner-current.json"
"$stage/check-state" idle "$stage/owner-current.json"
if [ -n "$archive" ]; then "$stage/check-state" history-preserved "$archive/attempts-at-stop.json" "$stage/owner-current.json"; fi
legacy=$("$stage/check-state" legacy-id "$stage/owner-current.json")
guard_equal "$(stat -f '%Su:%Sg %Lp' "$ctl")" '_pomar:pomarctl 660' 'new control socket custody'
chmod 0750 "$run"; fenced=no
/usr/bin/sudo -n -u _profrodci -H /usr/bin/curl --silent --show-error --max-time 15 --unix-socket "$ctl" -w '\n%{http_code}\n' "http://control/v1/attempts/$legacy" > "$stage/legacy-denied.json"
"$stage/check-state" denied "$stage/legacy-denied.json"
parser=$(mktemp -d /private/var/tmp/pomar-caller-readback.XXXXXX)
install -o root -g wheel -m 0555 "$caller_stage/readback" "$parser/readback"
chmod 0755 "$parser"
history=$(mktemp "$caller_stage/authfix-history.XXXXXX")
capacity=$(mktemp "$caller_stage/authfix-capacity.XXXXXX")
key=$(mktemp "$caller_stage/authfix-key.XXXXXX")
readback=$(mktemp "$caller_stage/authfix-readback.XXXXXX")
/usr/bin/sudo -n -u _profrodci -H "$caller" < "$caller_stage/list-request.json" > "$history"
/usr/bin/sudo -n -u _profrodci -H "$parser/readback" list < "$history" > "$readback"
/usr/bin/sudo -n -u _profrodci -H "$caller" < "$caller_stage/capacity-request.json" > "$capacity"
/usr/bin/sudo -n -u _profrodci -H "$parser/readback" capacity < "$capacity" >> "$readback"
/usr/bin/sudo -n -u _profrodci -H "$caller" < "$caller_stage/key-request.json" > "$key"
/usr/bin/sudo -n -u _profrodci -H "$parser/readback" key < "$key" >> "$readback"
same_manager
check_retained
publish(){
 local src=$1 dst=$2 mode=$3 tmp
 publication_check "$src" "$dst" "$mode" 0:0
 if [ "$publication_partial" = yes ]; then publication_resume "$src" "$dst" "$mode" 0:0; fi
 if [ -e "$dst" ]; then return 0; fi
 tmp=$(mktemp "$(dirname "$dst")/.pomar-caller-pending.XXXXXX")
 install -o root -g wheel -m "$mode" "$src" "$tmp"
 cmp -s "$src" "$tmp"; ln "$tmp" "$dst"; rm "$tmp"
 publication_check "$src" "$dst" "$mode" 0:0
}
echo 'PHASE 4: install the original narrow grant last and retain the readback receipt'
created=no; if [ ! -e "$grant" ]; then created=yes; fi
publish "$caller_stage/pomar-profrod-caller.sudoers" "$grant" 440
if ! /usr/sbin/visudo -c; then
 if [ "$created" = yes ] && cmp -s "$grant" "$caller_stage/pomar-profrod-caller.sudoers"; then rm "$grant"; fi
 exit 1
fi
guard_optional_directory "$public" 'root:wheel 755'
if [ ! -e "$public" ]; then install -d -o root -g wheel -m 0755 "$public"; fi
printf 'source=69ec212f764ffc184eb3f9c01371dad629164694\nbinary_sha256=9cf9244fcf209c5df4f60c4f631e070fbb702ce401c7a535fced59373563ceea\ncaller_uid=65020\nmanager_pin=%s\nmanager_pid=%s\nmanager_birth=%s\nmanifest_sha256=%s\nroot_stage=%s\noriginal_caller_manifest_sha256=%s\noriginal_caller_stage=%s\njob_submitted=no\n' "$newpin" "$pid" "$birth" "$expected" "$stage" "$caller_manifest" "$caller_stage" > "$stage/adoption.txt"
publish "$stage/adoption.txt" "$public/adoption.txt" 644
publish "$readback" "$public/$(basename "$readback").txt" 644
cat "$readback"
echo "PASS manager authorization repaired and original fixed caller grant installed; no job submitted. Receipt: $public"
