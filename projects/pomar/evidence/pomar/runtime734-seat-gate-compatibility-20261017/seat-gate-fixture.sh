#!/bin/bash
set -eu
export PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C
/bin/stty -echo
fixture_deadline=$((SECONDS+2700))
printf 'POMAR_GATE_FIXTURE_READY data-only v1\n'
while [ "$SECONDS" -lt "$fixture_deadline" ]; do
  fixture_remaining=$((fixture_deadline-SECONDS))
  if IFS= read -r -t "$fixture_remaining" fixture_line; then
    printf 'FIXTURE_INPUT_SHA256 '
    printf '%s' "$fixture_line" | /usr/bin/shasum -a 256
    printf 'FIXTURE_INPUT_BYTES %s\n' "$(printf '%s' "$fixture_line" | /usr/bin/wc -c | /usr/bin/tr -d ' ')"
    if [ "$fixture_line" = POMAR_FIXTURE_FINISH_20261017 ]; then
      printf 'POMAR_GATE_FIXTURE_DONE\n'
      exit 0
    fi
  else
    break
  fi
done
printf 'POMAR_GATE_FIXTURE_EXPIRED\n'
