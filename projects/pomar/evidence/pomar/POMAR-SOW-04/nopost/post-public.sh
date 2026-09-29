#!/bin/bash
# post-public.sh FILE... -- COMMAND ARGS...: scan every FILE against the
# hygiene deny-list and run COMMAND only if none has a hit. On a hit, it
# exits 1 and COMMAND is never started, so nothing is sent.
set -u
files=()
while [ $# -gt 0 ] && [ "$1" != -- ]; do files+=("$1"); shift; done
[ "${1:-}" = -- ] && [ ${#files[@]} -gt 0 ] && [ $# -gt 1 ] || { echo "usage: post-public.sh FILE... -- COMMAND ARGS..." >&2; exit 2; }
shift
"$(dirname "$0")/scan-denylist.sh" "${files[@]}" || { echo "post-public: NOT SENT: deny-list hit" >&2; exit 1; }
exec "$@"
