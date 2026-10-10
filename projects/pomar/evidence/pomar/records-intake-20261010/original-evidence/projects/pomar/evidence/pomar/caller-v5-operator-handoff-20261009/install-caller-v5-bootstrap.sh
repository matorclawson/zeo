#!/bin/bash
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C TZ=UTC
umask 077
cd /
[ "$(id -u)" = 0 ] && [ "${SUDO_USER:-}" = riverar ] || {
  echo 'STOP: run this as riverar with sudo.'; exit 1;
}
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || {
  echo 'STOP: this is not ENG-UK-0006.'; exit 1;
}
expected=5354fd044dd3101e424ade63ee9ccbf87cdb2fb65f5220ead2cf0eeff88b6301
base=/Users/rodbot/zeo/code/pomar-recovery-20261003
stage=
trap 'rc=$?; [ -z "$stage" ] || printf "Retained root stage: %s\n" "$stage"; exit "$rc"' EXIT

# Reuse a previously receipted stage so a repeat preserves its original receipt.
receipt=/Users/Shared/zeo-prep/profrod-normal-caller-69ec212f/adoption.txt
if [ -e "$receipt" ] || [ -L "$receipt" ]; then
  [ ! -L "$receipt" ] && [ "$(stat -f '%u:%g %Lp %HT' "$receipt")" = '0:0 644 Regular File' ] || {
    echo 'STOP: unexpected adoption receipt custody.'; exit 1;
  }
  [ "$(awk -F= '$1=="manifest_sha256" {print $2}' "$receipt")" = "$expected" ] || {
    echo 'STOP: the existing adoption receipt belongs to another packet.'; exit 1;
  }
  stage=$(awk -F= '$1=="root_stage" {print $2}' "$receipt")
  case "$stage" in /private/var/tmp/pomar-caller-stage.??????) ;; *) echo 'STOP: unexpected retained stage path.'; exit 1;; esac
  action=resume
else
  packet=
  for candidate in \
    "$base/continuation/tmp/peer-elders-followthrough-20261009T032550Z/operator-packet-v5-preparation" \
    "$base/peer-elders-preservation-20261009T032550Z/operator-packet-v5-preparation"
  do
    [ -d "$candidate" ] && [ ! -L "$candidate" ] || continue
    [ -z "$(find "$candidate" ! -type f ! -type d -print)" ] || continue
    [ -f "$candidate/SHA256SUMS" ] && [ ! -L "$candidate/SHA256SUMS" ] || continue
    [ "$(shasum -a 256 "$candidate/SHA256SUMS" | awk '{print $1}')" = "$expected" ] || continue
    if (cd "$candidate" && shasum -a 256 -c SHA256SUMS >/dev/null); then packet=$candidate; break; fi
  done
  [ -n "$packet" ] || { echo 'STOP: neither original nor preserved packet verifies.'; exit 1; }
  [ "$(df -Pk /private/var/tmp | awk 'NR==2 {print $4}')" -ge 65536 ] || {
    echo 'STOP: less than 64 MiB is available for staging.'; exit 1;
  }
  stage=$(mktemp -d /private/var/tmp/pomar-caller-stage.XXXXXX)
  # Copy only the independently pinned manifest and its sixteen regular files.
  install -o root -g wheel -m 0600 "$packet/SHA256SUMS" "$stage/SHA256SUMS"
  [ "$(shasum -a 256 "$stage/SHA256SUMS" | awk '{print $1}')" = "$expected" ] || {
    echo 'STOP: packet changed while staging its manifest.'; exit 1;
  }
  while read -r digest name; do
    case "$name" in ''|*[!a-zA-Z0-9._-]*|.*) echo 'STOP: unexpected manifest filename.'; exit 1;; esac
    [ -f "$packet/$name" ] && [ ! -L "$packet/$name" ] || exit 1
    install -o root -g wheel -m 0600 "$packet/$name" "$stage/$name"
  done < "$stage/SHA256SUMS"
  action=adopt
fi

[ ! -L "$stage" ] && [ "$(stat -f '%u:%g %Lp' "$stage")" = '0:0 700' ] || {
  echo 'STOP: retained stage is missing or has unexpected custody.'; exit 1;
}
cd "$stage"
[ -f SHA256SUMS ] && [ ! -L SHA256SUMS ] && [ "$(stat -f '%u %l %HT' SHA256SUMS)" = '0 1 Regular File' ] || exit 1
[ "$(shasum -a 256 SHA256SUMS | awk '{print $1}')" = "$expected" ] || exit 1
shasum -a 256 -c SHA256SUMS
echo "Using verified root stage: $stage"
printf "If interrupted, retain this stage. Recovery command:\n/usr/bin/sudo /bin/bash --noprofile --norc -c 'cd /; /bin/bash %s/op-profrod-caller-v4.sh inspect %s && /bin/bash %s/op-profrod-caller-v4.sh resume %s'\n" "$stage" "$expected" "$stage" "$expected"
/bin/bash --noprofile --norc ./op-profrod-caller-v4.sh inspect "$expected" 2>&1 | tee inspect.log
if grep -q '^PARTIAL complete matching destination' inspect.log; then action=resume; fi
# v5 is the packet version; its pinned installer is intentionally named v4.
/bin/bash --noprofile --norc ./op-profrod-caller-v4.sh "$action" "$expected" 2>&1 | tee install.log
