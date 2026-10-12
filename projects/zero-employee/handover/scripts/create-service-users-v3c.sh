#!/bin/bash
# Operator-attended only. Prepared for review, not executed by RT.
set -euo pipefail
umask 077
export LC_ALL=C
[ "$(/usr/bin/id -u)" = 0 ] || { echo 'Run through sudo in the attended operator session.' >&2; exit 1; }
[ "$(/usr/sbin/sysadminctl -h 2>&1 | /usr/bin/sed -n '/Role accounts require/p')" != '' ] || { echo 'Role-account capability was not established.' >&2; exit 1; }
base=/private/var/db/zeo-service-users
names=(_zs-zeomerger _zs-zeocouncil)
free_name() {
  local result rc
  set +e
  result=$(/usr/bin/dscl . -read "/Users/$1" UniqueID 2>&1); rc=$?
  set -e
  [ "$rc" = 56 ] && [[ "$result" == *'eDSRecordNotFound'* ]] || {
    echo "Refuse: $1 exists or its absence is not established." >&2; return 1;
  }
}
for name in "${names[@]}"; do
  free_name "$name"
  [ ! -e "$base/$name" ] && [ ! -L "$base/$name" ] || { echo "Refuse existing home: $base/$name" >&2; exit 1; }
done
uids=$(/usr/bin/dscl . -list /Users UniqueID)
gid=$(/usr/bin/dscl . -read /Groups/staff PrimaryGroupID | /usr/bin/awk '$1=="PrimaryGroupID:" && NF==2 {print $2}')
[[ "$gid" =~ ^[0-9]+$ ]] || { echo 'No unambiguous staff primary GID.' >&2; exit 1; }
chosen=()
for ((candidate=450; candidate<=499; candidate++)); do
  if ! /usr/bin/awk -v id="$candidate" '$NF==id {found=1} END {exit !found}' <<< "$uids"; then
    chosen+=("$candidate")
    [ "${#chosen[@]}" -lt 2 ] || break
  fi
done
[ "${#chosen[@]}" = 2 ] || { echo 'Fewer than two free role-account UIDs (450-499).' >&2; exit 1; }
printf 'Host: %s\n' "$(/usr/sbin/scutil --get LocalHostName)"
printf '%s UID=%s GID=%s home=%s shell=/usr/bin/false\n' "${names[0]}" "${chosen[0]}" "$gid" "$base/${names[0]}" "${names[1]}" "${chosen[1]}" "$gid" "$base/${names[1]}"
echo 'The displayed UIDs are a current pre-check, not a historic reservation. Do not run another account setup concurrently.'
# Only the operator enters this phrase at the terminal; no model or mailbox approval substitutes for it.
read -r -p 'Type CREATE TWO ROLE ACCOUNTS to create these accounts: ' confirmation < /dev/tty
[ "$confirmation" = 'CREATE TWO ROLE ACCOUNTS' ] || { echo 'No accounts created.'; exit 1; }
if [ -e "$base" ] || [ -L "$base" ]; then
  [ -d "$base" ] && [ ! -L "$base" ] && [ "$(/usr/bin/stat -f '%u:%Lp' "$base")" = '0:755' ] || { echo 'Refuse unsafe service-home parent.' >&2; exit 1; }
else
  /usr/bin/install -d -o root -g wheel -m 0755 "$base"
fi
check_member() {
  local answer
  answer=$(/usr/bin/dsmemberutil checkmembership -U "$1" -G "$2" 2>&1)
  [[ "$answer" == 'user is not a member of the group'* ]] || { echo "Refuse: $1 is a member of $2, or membership is unknown." >&2; return 1; }
}
readback() {
  local name="$1" uid="$2" home="$base/$1" hidden token
  /usr/bin/dscl . -read "/Users/$name" UniqueID PrimaryGroupID UserShell NFSHomeDirectory IsHidden
  [ "$(/usr/bin/id -u "$name")" = "$uid" ]
  [ "$(/usr/bin/id -g "$name")" = "$gid" ]
  [ "$(/usr/bin/dscl . -read "/Users/$name" UserShell)" = 'UserShell: /usr/bin/false' ]
  [ "$(/usr/bin/dscl . -read "/Users/$name" NFSHomeDirectory)" = "NFSHomeDirectory: $home" ]
  [ "$(/usr/bin/dscl . -read "/Users/$name" IsHidden)" = 'IsHidden: 1' ]
  [ ! -L "$home" ] && [ "$(/usr/bin/stat -f '%u:%g:%Lp' "$home")" = "$uid:$gid:700" ]
  [ "$(/usr/bin/dscl . -read "/Users/$name" Password)" = 'Password: *' ]
  printf '%s Password=* (no usable password)\n' "$name"
  /usr/bin/id "$name"
  [ "$(/usr/bin/sudo -n -u "$name" -H /usr/bin/id -u)" = "$uid" ]
  [ "$(/usr/bin/sudo -n -u "$name" -H /usr/bin/id -g)" = "$gid" ]
  /usr/bin/sudo -n -u "$name" -H /usr/bin/id
  for group in admin com.apple.access_ssh com.apple.access_screensharing; do
    if /usr/bin/dscl . -read "/Groups/$group" PrimaryGroupID >/dev/null 2>&1; then
      check_member "$name" "$group"
    else
      echo "$group: no local access-control group; service startup remains held until host remote-login access policy is checked."
    fi
  done
  token=$(/usr/sbin/sysadminctl -secureTokenStatus "$name" 2>&1)
  [[ "$token" == *'DISABLED'* ]] || { echo "Refuse unknown/enabled SecureToken for $name." >&2; return 1; }
  printf '%s SecureToken=DISABLED home_mode=0700\n' "$name"
}
created=()
trap 'rc=$?; if [ "$rc" -ne 0 ]; then printf "Setup stopped: exit=%s; completed names: %s. No automatic delete or retry.\n" "$rc" "${created[*]-none}" >&2; fi' EXIT
for index in 0 1; do
  name="${names[$index]}"; uid="${chosen[$index]}"; home="$base/$name"
  free_name "$name"
  current=$(/usr/bin/dscl . -list /Users UniqueID)
  if /usr/bin/awk -v id="$uid" '$NF==id {found=1} END {exit !found}' <<< "$current"; then
    echo "UID $uid became occupied; stop without choosing a new UID." >&2; exit 1
  fi
  /usr/sbin/sysadminctl -addUser "$name" -fullName "$name" -UID "$uid" -GID "$gid" -home "$home" -shell /usr/bin/false -roleAccount
  # Never pass -admin or a password; never enable SecureToken or autologin.
  [ "$(/usr/bin/id -u "$name")" = "$uid" ] || { echo 'Account creation did not produce the planned UID.' >&2; exit 1; }
  created+=("$name")
  [ ! -L "$home" ] || { echo 'Refuse home symlink.' >&2; exit 1; }
  /usr/bin/install -d -o "$name" -g "$gid" -m 0700 "$home"
  /usr/bin/dscl . -create "/Users/$name" IsHidden 1
  /usr/bin/dscl . -create "/Users/$name" Password "*"
  readback "$name" "$uid"
done
echo 'Two accounts created and basic native readbacks passed. No Keychain, key, service or ruleset was changed.'
