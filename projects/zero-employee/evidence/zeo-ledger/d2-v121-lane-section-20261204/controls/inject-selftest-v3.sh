#!/bin/bash
# Same as v2, but the candidate's lane line is placed literally in the block, because eval hides commands from the hook.
# usage: inject-selftest-v3.sh <candidate>
set -uo pipefail
G=$(mktemp); {
printf '%s\n' 'v88_filter() { cat; }; v118_filter() { cat; }' 'O=$(mktemp -d); S=t; LANE="^projects/"; fail=0; printf "A\tprojects/x\n" > $O/diff-$S.tsv' '{'
grep '^echo "## lane outside:"; ' "$1"
printf '%s\n' 'echo "## added path already on main (v88, zeo-ledger stream only):"' '} > $O/out.txt 2>&1' 'cat $O/out.txt; echo "fail=$fail"'
} > $G
set +e; /bin/bash -uo pipefail $G
