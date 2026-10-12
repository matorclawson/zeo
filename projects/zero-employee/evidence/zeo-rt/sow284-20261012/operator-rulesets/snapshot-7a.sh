#!/bin/bash
set -euo pipefail
umask 077
PACKET=$(cd -- "$(dirname -- "$0")" && pwd -P)
COMMON_SHA=761b6a4aa086e5103353bfb3795bf8eac6f30bfedc99fc5d94c3c713b2f2dd97
[ "$(/usr/bin/shasum -a256 "$PACKET/lib-ruleset-7a.sh" | /usr/bin/awk '{print $1}')" = "$COMMON_SHA" ] || { echo 'ruleset-7a: helper hash mismatch' >&2; exit 2; }
MODE=snapshot
source "$PACKET/lib-ruleset-7a.sh"
parse "$@"
snapshot_main
