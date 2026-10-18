#!/bin/bash
# PREPARED v2 ONLY. Architect reviews and releases the attended administrator act.
# No seat has run this script as root.
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C TZ=UTC
cd /
[ "$(id -u)" = 0 ] && [ "${SUDO_USER:-}" = riverar ] && [ "${SUDO_UID:-}" = 502 ] || {
  echo 'STOP: run with sudo as riverar on ENG-UK.'; exit 1;
}
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || {
  echo 'STOP: wrong host.'; exit 1;
}
umask 077
payload=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/continuation-20261013/eng-uk-6e13-controlled-payload
manifest_sha=ccdf093ce7d558b0f94666ef01d0323f0f82eaed10d1fb221303ece467681122
cli_sha=1bd1a22100f70d8ff8294b7d000e81c29667fabba40ac701e8d4b6d7e316e402
baseline_sha=0d88e3a8c446d8d98d425f2b6eb5c9a6508510b639a35b2366f55780326729e7
hash() { shasum -a 256 "$1" | awk '{print $1}'; }
[ -d "$payload" ] && [ ! -L "$payload" ] || exit 1
for name in upgrade.json pomar pomar-host pomar-host.entitlements; do
  [ -f "$payload/$name" ] && [ ! -L "$payload/$name" ] || exit 1
done
[ "$(hash "$payload/upgrade.json")" = "$manifest_sha" ] || exit 1
[ "$(hash /usr/local/libexec/pomar/pomar)" = "$baseline_sha" ] || {
  echo 'STOP: baseline changed. Request fresh reconciliation; do not replay.'; exit 1;
}

# Bootstrap only a private root-owned copy. The old installed2195 CLI has no
# upgrade verb. The source directory remains seat-writable and is NEVER executed.
bootstrap=$(mktemp -d /private/var/tmp/pomar-upgrade-cli.XXXXXXXX)
printf 'Retain administrator bootstrap: %s\n' "$bootstrap"
[ "$(stat -f '%u:%g:%Lp' "$bootstrap")" = 0:0:700 ] || exit 1
install -o root -g wheel -m 0755 "$payload/pomar" "$bootstrap/pomar"
[ "$(stat -f '%u:%g:%Lp' "$bootstrap/pomar")" = 0:0:755 ] || exit 1
[ "$(stat -f '%z' "$bootstrap/pomar")" = 8417616 ] || exit 1
[ "$(hash "$bootstrap/pomar")" = "$cli_sha" ] || exit 1
codesign --verify --strict -R '=identifier "ac.zeo.pomar.pomar" and certificate leaf = H"093e02c58091461dddc1320ec7f163b9854590b9"' "$bootstrap/pomar"
codesign --display --entitlements :- "$bootstrap/pomar" > "$bootstrap/cli-entitlements.plist" 2> "$bootstrap/cli-signature.txt"
[ ! -s "$bootstrap/cli-entitlements.plist" ] || {
  echo 'STOP: unexpected CLI entitlements.'; exit 1;
}
"$bootstrap/pomar" help upgrade > "$bootstrap/upgrade-help.txt"

# The frozen CLI revalidates every payload and its signature while staging.
# Stage writes only a private root-owned payload; it does not alter the service.
"$bootstrap/pomar" upgrade stage -bundle "$payload" -manifest-sha256 "$manifest_sha" > "$bootstrap/stage.json"
cat "$bootstrap/stage.json"
[ "$(plutil -extract schema raw -o - "$bootstrap/stage.json")" = pomar.service-upgrade-stage/v1 ] || exit 1
[ "$(plutil -extract manifest_sha256 raw -o - "$bootstrap/stage.json")" = "$manifest_sha" ] || exit 1
stage=$(plutil -extract stage raw -o - "$bootstrap/stage.json")
case "$stage" in /private/var/tmp/pomar-upgrade-*) ;; *) exit 1;; esac
suffix=${stage#/private/var/tmp/pomar-upgrade-}
case "$suffix" in ''|*[!a-zA-Z0-9_-]*) exit 1;; esac
[ -d "$stage" ] && [ ! -L "$stage" ] && [ "$(stat -f '%u:%g:%Lp' "$stage")" = 0:0:700 ] || exit 1
printf 'Retain controlled payload stage: %s\n' "$stage"

# Required fresh privileged check includes the root0440 grant, baseline,
# retained files, idle manager identity/history/key and actual caller UID.
"$bootstrap/pomar" upgrade check -bundle "$stage" -manifest-sha256 "$manifest_sha" > "$bootstrap/check.json"
cat "$bootstrap/check.json"
# Apply repeats checks; a refusal is not permission to stop a job or change pins.
if "$bootstrap/pomar" upgrade apply -bundle "$stage" -manifest-sha256 "$manifest_sha" > "$bootstrap/apply.json" 2> "$bootstrap/apply.stderr"; then
  cat "$bootstrap/apply.json"
  cat "$bootstrap/apply.stderr"
else
  cat "$bootstrap/apply.json"
  cat "$bootstrap/apply.stderr"
  echo 'Apply refused or incomplete. Never replay apply. Checking whether exact automatic rollback is safe.'
  [ "$(plutil -extract schema raw -o - "$bootstrap/apply.json" 2>/dev/null)" = pomar.service-upgrade-journal/v1 ] &&
  [ "$(plutil -extract manifest_sha256 raw -o - "$bootstrap/apply.json" 2>/dev/null)" = "$manifest_sha" ] &&
  [ "$(plutil -extract signing_policy raw -o - "$bootstrap/apply.json" 2>/dev/null)" = internal_certificate ] || {
    echo 'STOP: no bound transaction journal. Keep all stages; administrator inspection required.'; exit 1;
  }
  archive=$(plutil -extract archive raw -o - "$bootstrap/apply.json")
  case "$archive" in /private/var/pomar-p-archive/product-*) ;; *)
    echo 'STOP: archive binding unavailable. Preserve stages for owner inspection.'; exit 1;; esac
  suffix=${archive#/private/var/pomar-p-archive/product-}
  case "$suffix" in ''|*[!a-zA-Z0-9_-]*) exit 1;; esac
  [ -d "$archive" ] && [ ! -L "$archive" ] && [ "$(stat -f '%u:%g:%Lp' "$archive")" = 0:0:700 ] || exit 1
  # The product verifies original manifest/journal/observation and both archived
  # binary hashes, plus current matched idle/absent state, before any rollback.
  if ! "$bootstrap/pomar" upgrade check -bundle "$stage" -manifest-sha256 "$manifest_sha" -archive "$archive" > "$bootstrap/recovery-check.json" 2> "$bootstrap/recovery-check.stderr"; then
    cat "$bootstrap/recovery-check.stderr"
    echo 'STOP: safe automatic undo refused. No foreign work is stopped. Keep stages/archive/journal.'; exit 1
  fi
  cat "$bootstrap/recovery-check.json"
  if ! "$bootstrap/pomar" upgrade rollback -bundle "$stage" -manifest-sha256 "$manifest_sha" -archive "$archive" > "$bootstrap/rollback.json" 2> "$bootstrap/rollback.stderr"; then
    cat "$bootstrap/rollback.json"
    cat "$bootstrap/rollback.stderr"
    echo 'STOP: rollback incomplete. Keep all records for attended owner recovery; do not replay apply.'; exit 1
  fi
  cat "$bootstrap/rollback.json"
  echo 'Original build restored through verified rollback. Upgrade did not succeed; all records retained.'
  exit 1
fi
printf 'Keep bootstrap %s and payload %s plus the apply archive/journal. Do not replay after an incomplete transaction.\n' "$bootstrap" "$stage"
