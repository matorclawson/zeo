set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C TZ=UTC
cd /
[ "$(id -u)" = 0 ] && [ "$SUDO_USER" = riverar ] || exit 1
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || exit 1
umask 077
claim=/Users/Shared/zeo-prep/pomar-f32d-npm-hop-v2
report=/Users/Shared/zeo-prep/pomar-f32d-npm-hop-v2.json
[ ! -L /Users/Shared/zeo-prep ] && [ "$(stat -f '%u:%Lp' /Users/Shared/zeo-prep)" = 0:755 ] || exit 1
if [ -e "$claim" ] || [ -L "$claim" ] || [ -e "$report" ] || [ -L "$report" ]; then
  echo 'STOP: diagnostic already claimed or report exists. Inspect retained receipts; no second execution.'
  exit 1
fi
stage=$(mktemp -d /private/var/tmp/pomar-f32d-npm-hop-v2.XXXXXX)
echo "Retained root stage: $stage"
expected=95c4ebf3391b10f59858fa33622205d449961d7d30d2f3c8dd09b3752ad68d41
selected=no
for source in "/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/continuation-20261016/npm-production-diagnosis/operator-packet-v2/npm-f32d-trace-v2" "/Users/rodbot/zeo/code/pomar-recovery-20261003/npm-diagnosis-preservation-20261016T184703Z/operator-packet-v2/npm-f32d-trace-v2"; do
  [ -f "$source" ] && [ ! -L "$source" ] || continue
  install -o root -g wheel -m 0500 "$source" "$stage/reader"
  actual=$(shasum -a 256 "$stage/reader" | cut -d ' ' -f 1)
  if [ "$actual" = "$expected" ]; then selected=yes; break; fi
done
[ "$selected" = yes ] || { echo 'STOP: neither reader copy verifies; nothing executed.'; exit 1; }
mkdir -m 0700 "$claim"
printf '%s\n' "$expected" > "$claim/reader-sha256.txt"
printf '%s\n' "$stage" > "$claim/root-stage.txt"
if /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C TZ=UTC SUDO_USER=riverar "$stage/reader" > "$claim/aggregate.json" 2> "$claim/reader.stderr"; then reader_exit=0; else reader_exit=$?; fi
printf '%s\n' "$reader_exit" > "$claim/reader-exit.txt"
[ -s "$claim/aggregate.json" ] || printf '%s\n' '{"schema":"pomar.fixed-npm-original-trace/v1","state":"UNAVAILABLE","reason":"reader_exited_without_JSON_no_retry"}' > "$claim/aggregate.json"
public_tmp=$(mktemp /Users/Shared/zeo-prep/.pomar-f32d-npm-hop-v2.XXXXXX)
cat "$claim/aggregate.json" > "$public_tmp"
chmod 0444 "$public_tmp"
ln "$public_tmp" "$report"
rm "$public_tmp"
echo "Safe aggregate report: $report; reader_exit=$reader_exit"
shasum -a 256 "$report"
cat "$report"
exit "$reader_exit"
