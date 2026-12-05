#!/bin/bash
# Runs only the lane outside line of a records check script, with pass-through filters, for both cases.
# usage: d2-v120-lane-section-test-v1.sh <script>
set -uo pipefail
SCRIPT=$1; rc=0
LINE=$(grep '^echo "## lane outside:"; ' "$SCRIPT"); [ "$(printf '%s\n' "$LINE" | wc -l | tr -d ' ')" = 1 ] && [ -n "$LINE" ] || { echo "FAIL: lane line not found once"; exit 2; }
v88_filter() { cat; }; v118_filter() { cat; }
run() { # $1 case name, $2 expected stdout body, $3 expected fail, rest: diff paths
  local name=$1 want=$2 wantfail=$3; shift 3
  O=$(mktemp -d); S=t; LANE='^projects/inside/'; fail=0
  : > "$O/diff-$S.tsv"; for p in "$@"; do printf 'A\t%s\n' "$p" >> "$O/diff-$S.tsv"; done
  eval "$LINE" > "$O/stdout" 2> "$O/stderr"
  got=$(sed 1d "$O/stdout")
  if [ "$got" = "$want" ] && [ "$fail" = "$wantfail" ]; then echo "PASS $name"; else echo "FAIL $name: stdout=[$got] fail=$fail"; rc=1; fi
}
run "all paths inside prints none" "none" 0 projects/inside/a.md
run "one path outside is printed on stdout" "projects/outside/b.md" 1 projects/inside/a.md projects/outside/b.md
run "two paths outside are both printed" $'projects/outside/b.md\nother/c.md' 1 projects/outside/b.md other/c.md
exit $rc
