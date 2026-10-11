#!/bin/bash
# Run only a root-private staged copy whose manifest has an independent pin.
# No daemon upgrade, service install, account change, or job submission.
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C TZ=UTC
umask 077
[ "$(id -u)" = 0 ] && [ "${SUDO_USER:-}" = riverar ] || { echo 'Run as riverar with attended sudo'; exit 1; }
[ "$#" = 2 ] || exit 2
action=$1
expected=$2
case "$action" in inspect|adopt|resume) ;; *) exit 2;; esac
[[ "$expected" =~ ^[a-f0-9]{64}$ ]] || exit 2
stage="$(cd "$(dirname "$0")" && pwd -P)"
[ "$(stat -f '%u:%g %Lp' "$stage")" = '0:0 700' ] || { echo 'A root-private stage is required'; exit 1; }
cd "$stage"
[ ! -L SHA256SUMS ] && [ "$(stat -f '%u %l %HT' SHA256SUMS)" = '0 1 Regular File' ] || exit 1
[ "$(shasum -a 256 SHA256SUMS | awk '{print $1}')" = "$expected" ] || { echo 'Independent staged-manifest pin differs'; exit 1; }
unexpected=$(find "$stage" ! -type f ! -type d -print) || exit 1
[ -z "$unexpected" ] || { echo 'Non-regular staged input refused'; exit 1; }
# The independently anchored manifest includes BOTH the installer and readback.
[ "$(grep -c '  op-profrod-caller-v4.sh$' SHA256SUMS)" = 1 ]
[ "$(grep -c '  readback$' SHA256SUMS)" = 1 ]
[ "$(grep -c '  publication.sh$' SHA256SUMS)" = 1 ] || exit 1
[ "$(grep -c '  guards.sh$' SHA256SUMS)" = 1 ] || exit 1
shasum -a 256 -c SHA256SUMS
for f in op-profrod-caller-v4.sh publication.sh guards.sh readback pomar-ci-caller 65020.json pomar-profrod-caller.sudoers build-info.txt list-request.json capacity-request.json key-request.json; do
 [ "$(stat -f '%u %l %HT' "$f")" = '0 1 Regular File' ] || exit 1
done
source "$stage/publication.sh"
source "$stage/guards.sh"
source_pin=$(awk -F= '$1=="source" {print $2}' build-info.txt)
[[ "$source_pin" =~ ^[a-f0-9]{40}$ ]] || exit 1
binary_sha=$(grep '  pomar-ci-caller$' SHA256SUMS | awk '{print $1}')
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ]
guard_equal "$(id -u rodbot)" 503 "rodbot UID"
guard_equal "$(id -u _profrodci)" 65020 "build UID"
guard_equal "$(id -g _profrodci)" 65020 "build GID"
guard_equal "$(id -u _pomar)" 410 "manager UID"
[ "$(awk -F= '$1=="pin" {print $2}' /private/var/pomar/install-record)" = 15b2f3c98a2814d89f72dcf01e4c523502524ab8 ]
[ "$(shasum -a 256 /private/var/pomar/config/profrod-classes-v1.json | awk '{print $1}')" = cca90c2ee4763a774024a5deb69200bb8a57dec0783b9ba9036335343dbd3fe7 ]
check_manager() {
 [ "$(ps -p 25669 -o uid= | tr -d ' ')" = 410 ] && [ "$(ps -p 25669 -o lstart= | xargs)" = 'Thu Oct 8 04:55:02 2026' ] || { echo 'Manager identity changed; inspect, do not replay adoption'; return 1; }
 guard_equal "$(stat -f '%Su:%Sg %Lp' /private/var/pomar/run)" '_pomar:pomarctl 750' "manager run custody"
 guard_equal "$(stat -f '%Su:%Sg %Lp' /private/var/pomar/run/ctl.sock)" '_pomar:pomarctl 660' "manager socket custody"
}
check_manager
[ "$(stat -f '%Su:%Sg %Lp' /private/var/pomar-profrod-ci/home)" = '_profrodci:_profrodci 700' ]
binary=/usr/local/libexec/pomar/pomar-ci-caller
policy=/usr/local/etc/pomar/callers/65020.json
grant=/private/etc/sudoers.d/pomar-profrod-caller
records=/private/var/pomar-profrod-ci/home/caller-records
public=/Users/Shared/zeo-prep/profrod-normal-caller-${source_pin:0:8}
# Errors after a matching grant exists must not be reported as "not installed".
receipt_complete=no
report_exit() {
 local rc=$?
 echo "Retained root stage: $stage" >&2
 if [ "$rc" -ne 0 ] && [ "$receipt_complete" = no ]; then
  if [ -f "$grant" ] && [ ! -L "$grant" ] && cmp -s "$stage/pomar-profrod-caller.sudoers" "$grant"; then
   echo 'GRANT INSTALLED, RECEIPT INCOMPLETE: preserve stage; inspect existing grant before resume' >&2
  else
   echo 'INSTALL INCOMPLETE: inspect grant and retained stage; do not infer nothing was installed' >&2
  fi
 fi
}
trap report_exit EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
trap 'exit 129' HUP
check_file() {
 local src=$1 dst=$2 mode=$3
 publication_check "$src" "$dst" "$mode" 0:0
}
check_file "$stage/pomar-ci-caller" "$binary" 755
check_file "$stage/65020.json" "$policy" 644
check_file "$stage/pomar-profrod-caller.sudoers" "$grant" 440
if [ -e "$records" ] || [ -L "$records" ]; then
 [ ! -L "$records" ] && [ "$(stat -f '%Su:%Sg %Lp' "$records")" = '_profrodci:_profrodci 700' ] || { echo 'CONFLICT caller records custody'; exit 1; }
 echo 'MATCH existing caller records; contents untouched'
else echo 'ABSENT caller records'; fi
# Validate every existing destination directory before ANY publication/mkdir.
for d in /usr/local /usr/local/libexec /usr/local/libexec/pomar /private/etc/sudoers.d /Users/Shared/zeo-prep; do
 guard_directory "$d" 'root:wheel 755'
done
for d in /usr/local/etc /usr/local/etc/pomar /usr/local/etc/pomar/callers "$public"; do
 guard_optional_directory "$d" 'root:wheel 755'
done
if [ "$action" = inspect ]; then echo "INSPECT only; no readback was run. Retained stage=$stage; use this anchored stage with adopt or resume. manifest=$expected"; exit 0; fi
for d in /usr/local /usr/local/libexec /usr/local/libexec/pomar /private/etc/sudoers.d /Users/Shared/zeo-prep; do
 guard_directory "$d" 'root:wheel 755'
done
/usr/sbin/visudo -c
/usr/sbin/visudo -c -f "$stage/pomar-profrod-caller.sudoers"
for d in /usr/local/etc /usr/local/etc/pomar /usr/local/etc/pomar/callers; do
 if [ ! -e "$d" ] && [ ! -L "$d" ]; then install -d -o root -g wheel -m 0755 "$d"; fi
 guard_directory "$d" 'root:wheel 755'
done
if [ ! -e "$records" ] && [ ! -L "$records" ]; then install -d -o _profrodci -g _profrodci -m 0700 "$records"; fi
# Exclusive publication prevents blind replacement. A failed/interrupted
# publication leaves matching output or a private temp; inspect/resume keeps it.
created=no
publish_missing() {
 local src=$1 dst=$2 mode=$3 tmp
 created=no
 check_file "$src" "$dst" "$mode"
 if [ "$publication_partial" = yes ]; then
  [ "$action" = resume ] || { echo 'Interrupted publication requires explicit resume'; return 1; }
  publication_resume "$src" "$dst" "$mode" 0:0
 fi
 if [ -e "$dst" ]; then return 0; fi
 tmp=$(mktemp "$(dirname "$dst")/.pomar-caller-pending.XXXXXX")
 cp "$src" "$tmp"
 chown root:wheel "$tmp"; chmod "$mode" "$tmp"
 cmp -s "$src" "$tmp"
 ln "$tmp" "$dst"
 rm "$tmp"
 created=yes
 check_file "$src" "$dst" "$mode"
}
publish_missing "$stage/pomar-ci-caller" "$binary" 755
publish_missing "$stage/65020.json" "$policy" 644
# Do not inherit the caller-writable/private recovery cwd across the UID switch.
cd /
history=$(mktemp "$stage/history.XXXXXX")
capacity=$(mktemp "$stage/capacity.XXXXXX")
key=$(mktemp "$stage/key.XXXXXX")
readback=$(mktemp "$stage/readback.XXXXXX")
# A root-owned public-code-only stage allows the parser to execute as the
# response-producing account; input/output are inherited descriptors only.
parser_stage=$(mktemp -d /private/var/tmp/pomar-caller-readback.XXXXXX)
cp "$stage/readback" "$parser_stage/readback"
chown root:wheel "$parser_stage/readback"
chmod 0555 "$parser_stage/readback"
cmp -s "$stage/readback" "$parser_stage/readback" || exit 1
chmod 0755 "$parser_stage"
/usr/bin/sudo -n -u _profrodci -H "$binary" < "$stage/list-request.json" > "$history"
/usr/bin/sudo -n -u _profrodci -H "$parser_stage/readback" list < "$history" > "$readback"
/usr/bin/sudo -n -u _profrodci -H "$binary" < "$stage/capacity-request.json" > "$capacity"
/usr/bin/sudo -n -u _profrodci -H "$parser_stage/readback" capacity < "$capacity" >> "$readback"
/usr/bin/sudo -n -u _profrodci -H "$binary" < "$stage/key-request.json" > "$key"
/usr/bin/sudo -n -u _profrodci -H "$parser_stage/readback" key < "$key" >> "$readback"
check_manager
# Grant LAST; a failure only withdraws the grant created by THIS invocation.
publish_missing "$stage/pomar-profrod-caller.sudoers" "$grant" 440
grant_created=$created
if ! /usr/sbin/visudo -c; then
 if [ "$grant_created" = yes ] && cmp -s "$stage/pomar-profrod-caller.sudoers" "$grant"; then rm "$grant"; fi
 echo 'Sudoers validation failed; retain stage and inspect'; exit 1
fi
if [ ! -e "$public" ] && [ ! -L "$public" ]; then install -d -o root -g wheel -m 0755 "$public"; fi
guard_directory "$public" 'root:wheel 755'
printf 'source=%s\nbinary_sha256=%s\ncaller_uid=65020\nmanager_pin=15b2f3c98a2814d89f72dcf01e4c523502524ab8\nmanifest_sha256=%s\nroot_stage=%s\njob_submitted=no\n' "$source_pin" "$binary_sha" "$expected" "$stage" > "$stage/adoption.txt"
publish_missing "$stage/adoption.txt" "$public/adoption.txt" 644
# Readback is an observation: append a new public file, never overwrite one.
readback_name=$(basename "$readback")
publish_missing "$readback" "$public/$readback_name.txt" 644
receipt_complete=yes
cat "$readback"
echo "PASS fixed caller installed; no job/service/account change. Receipt: $public"
