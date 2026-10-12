#!/bin/bash
# Before activation only. Operator supplies the two UIDs printed by create/readback.
set -euo pipefail
umask 077
[ "$(id -u)" = 0 ] || { echo 'Run with sudo.' >&2; exit 1; }
: "${MERGER_UID:?Enter the original printed merger UID}"
: "${COUNCIL_UID:?Enter the original printed council UID}"
names=(_zs-zeomerger _zs-zeocouncil)
uids=("$MERGER_UID" "$COUNCIL_UID")
for i in 0 1; do
 name="${names[$i]}"; uid="${uids[$i]}"
 [[ "$uid" =~ ^4[5-9][0-9]$ ]] && [ "$(id -u "$name")" = "$uid" ] || { echo 'UID/readback mismatch; no delete.' >&2; exit 1; }
 ! /bin/launchctl print "system/org.zeroemployee.zeo.${name#_zs-zeo}" >/dev/null 2>&1 || { echo 'A service is loaded; this pre-activation undo does not apply.' >&2; exit 1; }
 printf 'Would remove account %s (UID %s), keep home /private/var/db/zeo-service-users/%s, keep all service data and keys. Command: sysadminctl -deleteUser %s -keepHome\n' "$name" "$uid" "$name" "$name"
done
read -r -p 'Type DELETE THESE TWO UNACTIVATED ACCOUNTS to continue: ' response < /dev/tty
[ "$response" = 'DELETE THESE TWO UNACTIVATED ACCOUNTS' ] || { echo 'No accounts deleted.'; exit 1; }
for name in "${names[@]}"; do /usr/sbin/sysadminctl -deleteUser "$name" -keepHome; done
echo 'Retain the printed UIDs and data for reconciliation; do not reuse them automatically.'
