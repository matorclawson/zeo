set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C TZ=UTC
cd /
die() { echo "STOP: $1"; exit 1; }
assert_dir() {
  [ ! -L "$1" ] && [ -d "$1" ] || die directory_type_refused
  [ "$(stat -f '%u:%p' "$1")" = "$2" ] || die directory_owner_mode_refused
  listing=$(/bin/ls -leOd "$1") || die directory_acl_flags_unavailable
  printf '%s\n' "$listing" | /usr/bin/awk 'NR==1 {if ($1 ~ /\+$/ || $5 != "-") bad=1} NR>1 {bad=1} END {exit (NR!=1 || bad)}' || die directory_acl_or_flags_refused
}
[ "$#" -eq 0 ] || die no_arguments_allowed
[ "$(id -u)" = 0 ] && [ "$SUDO_USER" = riverar ] && [ "$SUDO_UID" = 502 ] || die attended_riverar_root_required
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || die wrong_local_host_name
case "$(/bin/hostname)" in ENG-UK-0006|ENG-UK-0006.local) ;; *) die wrong_kernel_host_name;; esac
umask 077
assert_dir /private/var/tmp 0:41777
assert_dir /Users/Shared 0:41777
assert_dir /Users/Shared/zeo-prep 0:40755
assert_dir "$(/usr/bin/dirname "$0")" 0:40700
# Keep v2's ORIGINAL shared once-claim/report. Version changes never reset the original's one run.
claim=/Users/Shared/zeo-prep/pomar-f32d-npm-hop-v2
report=/Users/Shared/zeo-prep/pomar-f32d-npm-hop-v2.json
if [ -e "$claim" ] || [ -L "$claim" ] || [ -e "$report" ] || [ -L "$report" ]; then
 die original_diagnostic_already_claimed_no_retry
fi
stage=$(mktemp -d /private/var/tmp/pomar-f32d-npm-hop-v3.XXXXXX)
assert_dir "$stage" 0:40700
echo "Retained root stage: $stage"
expected=5dc0833bf6d9811251c4878007500f7c09d7662c8ac3079e8016fd50e1e65d28
selected=no
for source in "/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/continuation-20261016/npm-production-diagnosis/operator-packet-v3/npm-f32d-trace-v3" "/Users/rodbot/zeo/code/pomar-recovery-20261003/npm-diagnosis-preservation-20261016T184703Z/operator-packet-v3/npm-f32d-trace-v3"; do
 [ -f "$source" ] && [ ! -L "$source" ] || continue
 if ! install -o root -g wheel -m 0500 "$source" "$stage/reader"; then echo 'Copy refused; trying preserved fallback.'; continue; fi
 actual=$(shasum -a 256 "$stage/reader" | cut -d ' ' -f 1)
 if [ "$actual" = "$expected" ]; then selected=yes; break; fi
done
[ "$selected" = yes ] || die no_reviewed_binary_copy_verifies
# This mode opens/fstats/closes the fixed chain/leaves. It never reads any content or claims the trace.
if /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C TZ=UTC SUDO_USER=riverar SUDO_UID=502 "$stage/reader" --preflight > "$stage/preflight.json" 2> "$stage/preflight.stderr"; then
 /usr/bin/plutil -convert xml1 -o /dev/null "$stage/preflight.json" >/dev/null 2>&1 || die invalid_preflight_JSON_no_claim
 cat "$stage/preflight.json"
else
 if /usr/bin/plutil -convert xml1 -o /dev/null "$stage/preflight.json" >/dev/null 2>&1; then cat "$stage/preflight.json"; fi
 die metadata_preflight_refused_NO_TRACE_CLAIMED
fi
# Hash, host, directory ACL/flags and exact metadata checks all precede this atomic claim.
mkdir -m 0700 "$claim"
assert_dir "$claim" 0:40700
printf '%s\n' "$expected" > "$claim/reader-sha256.txt"
printf '%s\n' "$stage" > "$claim/root-stage.txt"
if /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C TZ=UTC SUDO_USER=riverar SUDO_UID=502 "$stage/reader" > "$claim/aggregate.json" 2> "$claim/reader.stderr"; then reader_exit=0; else reader_exit=$?; fi
printf '%s\n' "$reader_exit" > "$claim/reader-exit.txt"
publish="$claim/aggregate.json"
if ! /usr/bin/plutil -convert xml1 -o /dev/null "$publish" >/dev/null 2>&1; then
 publish="$claim/public-report.json"
 printf '%s\n' '{"schema":"pomar.fixed-npm-original-trace/v1","state":"UNAVAILABLE","reason":"invalid_or_partial_reader_JSON_no_retry"}' > "$publish"
 reader_exit=2
fi
public_tmp=$(mktemp /Users/Shared/zeo-prep/.pomar-f32d-npm-hop-v3.XXXXXX)
cat "$publish" > "$public_tmp"
chmod 0444 "$public_tmp"
ln "$public_tmp" "$report"
rm "$public_tmp"
echo "Safe aggregate report: $report; reader_exit=$reader_exit"
shasum -a 256 "$report"
cat "$report"
exit "$reader_exit"
