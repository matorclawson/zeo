#!/bin/bash
# scan-denylist.sh FILE...: exit 1, naming each hit, if any deny-listed term
# is in the files (case-insensitive). Gate every public post on it.
set -u
L=$HOME/zeo/code/org-pomar/projects/pomar/config/hygiene-denylist.txt
rc=0
while IFS= read -r t; do
    case "$t" in ''|'#'*) continue ;; esac
    for f in "$@"; do grep -qiF -- "$t" "$f" && { echo "DENY-LIST HIT in $f: $t" >&2; rc=1; }; done
done < "$L"
exit $rc
