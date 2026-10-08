#!/bin/bash
# Read-only adapter for the cleared ZEO-RT CI-1 v5 baseline, #764 5969669866.
# The reviewed CI-1 file is unchanged. Copy and hash it before extracting its
# exact helpers and final policy/access probes; never run its creation branch.
# Usage, alongside CI-4: sudo bash ci1-v5-readonly.sh zci1-account-v5.sh
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
EXPECTED=ecf1f61a1252194beb7c89c906e34e254568b972170f7d6e8ca4fc52d2cbfb64
[ $# = 1 ] || { echo 'STOP: read-only CI-1 v5 check needs its pinned source'; exit 2; }
[ "$(id -u)" = 0 ] && [ "${SUDO_USER:-}" = riverar ] || { echo 'STOP: run the read-only check as riverar with sudo'; exit 1; }
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { echo 'STOP: wrong host'; exit 1; }
[ -f "$1" ] && [ ! -L "$1" ] || { echo 'STOP: CI-1 source must be a regular non-symlink file'; exit 1; }
work=$(mktemp -d /private/tmp/pomar-ci1check.XXXXXX) || exit 1
trap 'rm -f "$work/source" "$work/helpers" "$work/probes"; rmdir "$work"' EXIT
cp "$1" "$work/source" || exit 1
digest=$(shasum -a 256 "$work/source") || exit 1
[ "${digest%% *}" = "$EXPECTED" ] || { echo 'STOP: CI-1 v5 source hash differs; no account probe or mutation performed'; exit 1; }

# The settings, helpers and ALLOWED list come from those exact source bytes.
awk '
  /^U=zeo-ci; ID=460; H=/ { print; settings++ }
  /^attr\(\) / { copying=1 }
  /^u=\$\(record \/Users\/\$U\)/ { copying=0; end++ }
  copying { print }
  END { if (settings != 1 || end != 1) exit 1 }
' "$work/source" > "$work/helpers" || exit 1
awk '
  /^b="\$\(baseline\)"$/ { copying=1; begin++ }
  /^if \[ -z "\$b" \]; then$/ { copying=0; end++ }
  copying { print }
  END { if (begin != 1 || end != 1) exit 1 }
' "$work/source" > "$work/probes" || exit 1
. "$work/helpers"
u=$(record /Users/$U) || exit 1
g=$(record /Groups/$U) || exit 1
[ "$u$g" = yesyes ] || { echo 'STOP: complete CI-1 user and primary-group records are required; nothing created'; exit 1; }
. "$work/probes"
if [ -z "$b" ]; then
    echo 'STEP CI-1 v5 READ-ONLY OK'
else
    echo "STEP CI-1 v5 READ-ONLY NOT OK:$b"
    exit 1
fi
