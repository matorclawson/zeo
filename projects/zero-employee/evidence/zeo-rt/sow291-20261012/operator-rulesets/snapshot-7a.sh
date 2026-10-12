#!/bin/bash
set -euo pipefail
umask 077
PACKET=$(cd -- "$(dirname -- "$0")" && pwd -P)
COMMON_SHA=9f80bd16ad4a22b3340f41658959aacdda29cbbda4874fa3e0d373ccf0601de7
[ "$(/usr/bin/shasum -a256 "$PACKET/lib-ruleset-7a.sh" | /usr/bin/awk '{print $1}')" = "$COMMON_SHA" ] || { echo 'ruleset-7a: helper hash mismatch' >&2; exit 2; }
MODE=snapshot
source "$PACKET/lib-ruleset-7a.sh"
parse "$@"
snapshot_main
