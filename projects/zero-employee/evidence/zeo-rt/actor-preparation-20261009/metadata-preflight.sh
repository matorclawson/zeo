#!/bin/bash
# Read-only preparation; deliberately uses macOS tools, not Python.
set -u
export LC_ALL=C
PATH=/usr/bin:/bin:/usr/sbin:/sbin
export PATH
account=za-architect
printf 'UTC: %s\nHOST: %s\nOS: %s\nUSER: %s\nUID: %s\nGID: %s\n' \
  "$(/bin/date -u +%Y-%m-%dT%H:%M:%SZ)" "$(/bin/hostname)" \
  "$(/usr/bin/uname -s)" "$(/usr/bin/id -un)" "$(/usr/bin/id -u)" "$(/usr/bin/id -g)"
printf '%s\n' 'SCOPE: metadata only; no credential reads, account changes, install or launch.'
if [ "$(/usr/bin/uname -s)" != Darwin ]; then
  printf '%s\n' 'REFUSED: expected macOS on matormini.' >&2
  exit 2
fi
case "$(/bin/hostname)" in
  Mac-mini|Mac-mini.local|matormini|matormini.local) ;;
  *) printf '%s\n' 'REFUSED: unexpected host; name check is orientation, not host attestation.' >&2; exit 2 ;;
esac
query() {
  label=$1
  shift
  printf '\n%s\n' "$label"
  "$@"
  result=$?
  printf 'QUERY EXIT: %s\n' "$result"
  # Absence and query failure remain distinct, visible observations.
  return 0
}
range() {
  kind=$1
  attribute=$2
  printf '\nOCCUPIED HISTORICAL ACTOR %s 600-699:\n' "$attribute"
  rows=$(/usr/bin/dscl . -list "$kind" "$attribute")
  result=$?
  if [ "$result" -ne 0 ]; then
    printf 'UNKNOWN: Directory Services query exit %s\n' "$result"
    return
  fi
  printf '%s\n' "$rows" | /usr/bin/awk '
    NF == 2 && $2 ~ /^[0-9]+$/ && $2 >= 600 && $2 <= 699 { print; found=1 }
    END { if (!found) print "NONE REPORTED (not proof of never-used IDs)" }
  '
}
range /Users UniqueID
range /Groups PrimaryGroupID
query 'ACCOUNT ATTRIBUTES (non-secret allowlist):' /usr/bin/dscl . -read "/Users/$account" \
  UniqueID PrimaryGroupID NFSHomeDirectory UserShell IsHidden
query 'ADMIN MEMBERSHIP:' /usr/bin/dsmemberutil checkmembership -U "$account" -G admin
query 'STAFF MEMBERSHIP:' /usr/bin/dsmemberutil checkmembership -U "$account" -G staff
for path in "/Users/$account" /usr/local/libexec/zeo/zeo-provision \
  "/Library/LaunchDaemons/org.zeroemployee.actor.$account.plist"; do
  printf '\nPATH: %s\n' "$path"
  if [ -e "$path" ] || [ -L "$path" ]; then
    query 'LSTAT METADATA:' /usr/bin/stat -f 'uid=%u gid=%g mode=%OLp type=%HT bytes=%z' "$path"
  else
    printf '%s\n' 'NOT OBSERVED: absent or ancestor not searchable; no contents read.'
  fi
done
printf '\n%s\n' \
  'STATE: PREPARATION ONLY. No supported create/retire artifact is established by this diagnostic.' \
  'LIMIT: no UID allocation; no Password/AuthenticationAuthority, key file, Keychain or plist contents read.' \
  'LIMIT: metadata absence does not prove never-used identity; account retirement is not data deletion.' \
  'NEXT: qualify source and adopt lifecycle policy before an artifact-bound attended create/retire packet.'
