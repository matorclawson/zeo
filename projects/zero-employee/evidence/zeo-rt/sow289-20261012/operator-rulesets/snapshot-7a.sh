#!/bin/bash
set -euo pipefail
umask 077
PACKET=$(cd -- "$(dirname -- "$0")" && pwd -P)
COMMON_SHA=65b88be81c86380efa58f67f42d880f276921b14d0f85e76b5ac5ba4085fc5b4
[ "$(/usr/bin/shasum -a256 "$PACKET/lib-ruleset-7a.sh" | /usr/bin/awk '{print $1}')" = "$COMMON_SHA" ] || { echo 'ruleset-7a: helper hash mismatch' >&2; exit 2; }
MODE=snapshot
source "$PACKET/lib-ruleset-7a.sh"
parse "$@"
snapshot_main
