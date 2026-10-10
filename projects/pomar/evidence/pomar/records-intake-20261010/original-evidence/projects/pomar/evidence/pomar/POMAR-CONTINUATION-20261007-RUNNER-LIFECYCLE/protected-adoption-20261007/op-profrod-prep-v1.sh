#!/bin/bash
# Attended ProfRod caller/fetch preparation. No daemon or guest is changed.
set -euo pipefail
PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(/usr/bin/id -u)" = 0 ] || { echo "Run with sudo as riverar"; exit 1; }
[ "${SUDO_USER:-}" = riverar ] || { echo "Use the existing riverar administrator"; exit 1; }
[ "$(/usr/bin/scutil --get LocalHostName)" = ENG-UK-0006 ] || exit 1
[ "$(/usr/bin/id -u rodbot)" = 503 ] && [ "$(/usr/bin/id -u _pomar)" = 410 ] || exit 1
case "${1:-}" in prepare) ;; *) echo "usage: op-profrod-prep-v1.sh prepare"; exit 2 ;; esac
task_packet="$(cd "$(dirname "$0")" && pwd -P)"
cd "$task_packet"
/usr/bin/shasum -a 256 -c SHA256SUMS
task_receipts=/private/var/pomar/config
task_home=/private/var/pomar-profrod-ci/home
task_key=/private/var/pomar/home/.ssh/pomar_profrod-site
task_receipt="$task_receipts/profrod-preparation-v1.json"
[ "$(/usr/bin/stat -f '%Su:%Sg %Lp' /private/var/pomar/home)" = "_pomar:_pomar 700" ] || exit 1
[ "$(/usr/bin/stat -f '%Su:%Sg %Lp' /private/var/pomar/home/.ssh)" = "_pomar:_pomar 700" ] || exit 1
[ -f /private/var/pomar/home/.ssh/config ] && [ -f /private/var/pomar/home/.ssh/known_hosts ] || exit 1

if [ -e "$task_receipt" ]; then
  [ "$(/usr/bin/stat -f '%Su:%Sg %Lp' "$task_receipt")" = "root:wheel 644" ] || exit 1
  [ "$(/usr/bin/id -u _profrodci)" = 65020 ] && [ "$(/usr/bin/id -g _profrodci)" = 65020 ] || exit 1
  [ "$(/usr/bin/stat -f '%Su %Lp' "$task_key")" = "_pomar 600" ] || exit 1
  [ -f "$task_key.pub" ] || exit 1
  echo "Existing sealed preparation retained; no key/account recreated."
else
  if /usr/bin/id -u _profrodci >/dev/null 2>&1 || [ -e "$task_key" ] || [ -e "$task_home" ]; then
    echo "Unsealed existing/partial preparation: inspect the original, do not overwrite it."; exit 1
  fi
  [ -z "$(/usr/bin/dscl . -search /Users UniqueID 65020)" ] || exit 1
  [ -z "$(/usr/bin/dscl . -search /Groups PrimaryGroupID 65020)" ] || exit 1
  if /usr/bin/dscl . -read /Groups/_profrodci >/dev/null 2>&1; then
    echo "Existing unrelated group name: preparation refused"; exit 1
  fi
  /usr/sbin/dseditgroup -o create -i 65020 -r "ProfRod Pomar CI caller" _profrodci
  /usr/bin/dscl . -create /Users/_profrodci
  /usr/bin/dscl . -create /Users/_profrodci Password '*'
  /usr/bin/dscl . -create /Users/_profrodci UserShell /usr/bin/false
  /usr/bin/dscl . -create /Users/_profrodci RealName "ProfRod Pomar CI caller"
  /usr/bin/dscl . -create /Users/_profrodci UniqueID 65020
  /usr/bin/dscl . -create /Users/_profrodci PrimaryGroupID 65020
  /usr/bin/dscl . -create /Users/_profrodci NFSHomeDirectory "$task_home"
  /usr/bin/dscl . -create /Users/_profrodci IsHidden 1
  /usr/bin/install -d -o root -g wheel -m 0711 /private/var/pomar-profrod-ci
  /usr/bin/install -d -o _profrodci -g _profrodci -m 0700 "$task_home"
  # This account gets NO control-socket group until the scoped manager is installed.
  /usr/bin/sudo -u _pomar -H /usr/bin/ssh-keygen -q -t ed25519 -N '' -C 'Pomar read-only profrod-site mirror' -f "$task_key"
  [ "$(/usr/bin/stat -f '%Su %Lp' "$task_key")" = "_pomar 600" ] || exit 1
  /usr/bin/install -d -o root -g wheel -m 0755 "$task_receipts"
  /usr/bin/install -o root -g wheel -m 0644 "$task_packet/profrod-git-ssh.conf" "$task_receipts/profrod-git-ssh.conf"
  /usr/bin/install -o root -g wheel -m 0644 "$task_packet/profrod-gitconfig" "$task_receipts/profrod-gitconfig"
  /usr/bin/install -o root -g wheel -m 0644 "$task_packet/classes-v1.json" "$task_receipts/profrod-classes-v1.json"
  /usr/bin/install -o root -g wheel -m 0644 "$task_packet/preparation-receipt-template.json" "$task_receipt"
fi
[ "$(/usr/bin/id -u _profrodci)" = 65020 ] && [ "$(/usr/bin/id -g _profrodci)" = 65020 ] || exit 1
[ "$(/usr/bin/stat -f '%Su:%Sg %Lp' "$task_home")" = "_profrodci:_profrodci 700" ] || exit 1
if /usr/sbin/dseditgroup -o checkmember -m _profrodci pomarctl | /usr/bin/grep -q '^yes'; then
  echo "Unexpected control-group admission before scoped installation"; exit 1
fi
/usr/bin/install -d -o root -g wheel -m 0755 /Users/Shared/zeo-prep
/usr/bin/install -o root -g wheel -m 0644 "$task_key.pub" /Users/Shared/zeo-prep/profrod-pomar-ci-public-key.pub
/usr/bin/ssh-keygen -lf "$task_key.pub"
/bin/cat "$task_key.pub"
echo "PASS preparation only. ProfRod source owner registers this PUBLIC key read-only on profrod-site."
echo "No daemon upgraded; no caller admitted; no private key/token/password exported."
