#!/bin/bash
set -euo pipefail
umask 077
here=$(cd "$(dirname "$0")" && pwd -P)
parent=/Volumes/ZeoWork/tmp/zeo-rt
[ -d "$parent" ] && [ ! -L "$parent" ]
[ "$(/usr/bin/stat -f %u "$parent")" = "$(id -u)" ]
parent_mode=$(/usr/bin/stat -f %Lp "$parent")
[ $((8#$parent_mode & 022)) -eq 0 ]
rt_run_dir=$(mktemp -d "$parent/sow177-parser.XXXXXX")
trap 'rmdir "$rt_run_dir"' EXIT
TMPDIR="$rt_run_dir" /bin/bash "$here/../SOW175/client/test_remote_client.sh" "$here/../SOW174/zmsg-remote-candidate.sh"
