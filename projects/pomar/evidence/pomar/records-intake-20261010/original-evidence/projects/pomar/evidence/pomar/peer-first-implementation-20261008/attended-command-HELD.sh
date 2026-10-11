/usr/bin/sudo /bin/bash --noprofile --norc -c '
  [ "${SUDO_USER:-}" = riverar ] || exit 1
  umask 077
  expected=31e17a0a8b85507cc5a3c09766d2f1d8ee684a3d72aad7e5bd7e3422ea7e6edb
  packet=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/integration-20261007T0230Z/normal-interfaces-20261008/operator-packet-v4-preparation
  stage=$(/usr/bin/mktemp -d /private/var/tmp/pomar-caller-stage.XXXXXX) || exit 1
  [ -d "$packet" ] && [ ! -L "$packet" ] || exit 1
  unexpected=$(/usr/bin/find "$packet" ! -type f ! -type d -print) || exit 1
  [ -z "$unexpected" ] || exit 1
  /bin/cp -RP "$packet/." "$stage/" || exit 1
  unexpected=$(/usr/bin/find "$stage" ! -type f ! -type d -print) || exit 1
  [ -z "$unexpected" ] || exit 1
  /usr/sbin/chown -R -P root:wheel "$stage" || exit 1
  /bin/chmod 0700 "$stage" || exit 1
  [ ! -L "$stage/SHA256SUMS" ] && [ -f "$stage/SHA256SUMS" ] || exit 1
  cd "$stage" || exit 1
  [ "$(/usr/bin/shasum -a 256 SHA256SUMS | /usr/bin/awk "{print \$1}")" = "$expected" ] || exit 1
  /usr/bin/shasum -a 256 -c SHA256SUMS || exit 1
  /bin/bash --noprofile --norc ./op-profrod-caller-v3.sh inspect "$expected" &&
  /bin/bash --noprofile --norc ./op-profrod-caller-v3.sh adopt "$expected"
'
