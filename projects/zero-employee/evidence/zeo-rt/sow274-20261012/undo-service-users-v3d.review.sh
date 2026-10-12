#!/bin/bash
# Before activation only. Operator supplies the two UIDs printed by create/readback.
set -euo pipefail
umask 077
[ "$(id -u)" = 0 ] || { echo 'Run with sudo.' >&2; exit 1; }
: "${MERGER_UID:?Enter the original printed merger UID}"
: "${COUNCIL_UID:?Enter the original printed council UID}"
names=(_zs-zeomerger _zs-zeocouncil)
uids=("$MERGER_UID" "$COUNCIL_UID")
# Pre-activation only: the operator must prevent concurrent bootstrap/startup.
# Do not use this undo after activation. These are the four current Part2 labels.
labels=(org.zeroemployee.zeo.merger org.zeroemployee.zeo.merger.keycheck ac.zeo.zeocouncil ac.zeo.zeocouncil.keycheck)
check_unactivated() {
 for i in 0 1; do
  name="${names[$i]}"; uid="${uids[$i]}"
  [[ "$uid" =~ ^4[5-9][0-9]$ ]] && [ "$(/usr/bin/id -u "$name")" = "$uid" ] || { echo 'UID/readback mismatch; no delete.' >&2; return 1; }
 done
 for label in "${labels[@]}"; do
  if /bin/launchctl print "system/$label" >/dev/null 2>&1; then
   echo "Service loaded: $label; pre-activation undo refused." >&2; return 1
  else
   query_exit=$?
   # 113 is the measured launchctl missing-service result. Other failures are unknown.
   [ "$query_exit" = 113 ] || { echo "Cannot prove label absent: $label (exit $query_exit); no delete." >&2; return 1; }
  fi
 done
 process_uids=$(/bin/ps -axo uid=) || { echo 'Cannot inspect process UIDs; no delete.' >&2; return 1; }
 if ! /usr/bin/awk -v merger="$MERGER_UID" -v council="$COUNCIL_UID" '
   NF != 1 || $1 !~ /^[0-9]+$/ { unknown=1 }
   $1 == merger || $1 == council { active=1 }
   END { exit (unknown || active) ? 1 : 0 }
 ' <<< "$process_uids"; then
  echo 'Role process present or invalid process observation; no delete.' >&2; return 1
 fi
}
check_unactivated
for i in 0 1; do
 name="${names[$i]}"; uid="${uids[$i]}"
 printf 'Would remove account %s (UID %s), keep home /private/var/db/zeo-service-users/%s, keep all service data and keys. Command: sysadminctl -deleteUser %s -keepHome\n' "$name" "$uid" "$name" "$name"
done
read -r -p 'Type DELETE THESE TWO UNACTIVATED ACCOUNTS to continue: ' response < /dev/tty
[ "$response" = 'DELETE THESE TWO UNACTIVATED ACCOUNTS' ] || { echo 'No accounts deleted.'; exit 1; }
check_unactivated # Recheck after the attended confirmation, before either deletion.
for name in "${names[@]}"; do /usr/sbin/sysadminctl -deleteUser "$name" -keepHome; done
echo 'Retain the printed UIDs and data for reconciliation; do not reuse them automatically.'
