#!/bin/bash
# Runs only the lane outside line of a records check script, with stub filters.
# usage: d2-v121-lane-section-test-v3.sh <script>
# v3: the harness captures output outside the check's scratch directory, so the unwritable case tests the check and not the harness.
set -uo pipefail
SCRIPT=$1; rc=0
LINE=$(grep '^echo "## lane outside:"; ' "$SCRIPT"); [ -n "$LINE" ] && [ "$(printf '%s\n' "$LINE" | wc -l | tr -d ' ')" = 1 ] || { echo "FAIL: lane line not found once"; exit 2; }
reset() { v88_filter() { local p; while IFS= read -r p; do case "$p" in projects/admitted/*) true ;; *) false ;; esac || printf '%s\n' "$p"; done; }; v118_filter() { cat; }; O=$(mktemp -d); S=t; LANE='^projects/inside/'; fail=0; : > "$O/diff-$S.tsv"; }
add() { local p; for p in "$@"; do printf 'A\t%s\n' "$p" >> "$O/diff-$S.tsv"; done; }
C=$(mktemp -d); go() { eval "$LINE" > "$C/stdout" 2> "$C/stderr"; got=$(sed 1d "$C/stdout"); }
ok() { if [ "$got" = "$2" ] && [ "$fail" = "$3" ] && { [ "$3" = 0 ] || [ "$(cat "$C/stderr" | grep -cF -- "$(printf '%s\n' "$2" | head -1)")" -ge 1 ]; }; then echo "PASS $1"; else echo "FAIL $1: stdout=[$got] fail=$fail"; rc=1; fi; }
refused() { if case "$got" in *"REFUSED: the lane outside list could not be collected"*) true ;; *) false ;; esac && grep -q 'REFUSED: the lane outside list' "$C/stderr" && [ "$fail" = 1 ] && ! grep -qx none "$C/stdout"; then echo "PASS $1"; else echo "FAIL $1: stdout=[$got] fail=$fail"; rc=1; fi; }
reset; add projects/inside/a.md; go; ok "all inside prints none" none 0
reset; go; ok "empty diff prints none" none 0
reset; add projects/inside/a.md projects/admitted/z.md; go; ok "filter-admitted path prints none" none 0
reset; add projects/inside/a.md projects/outside/b.md; go; ok "one outside is printed" projects/outside/b.md 1
reset; add projects/outside/b.md "other/c d|e.md"; go; ok "two outside are printed" $'projects/outside/b.md\nother/c d|e.md' 1
reset; add projects/outside/b.md projects/admitted/z.md; go; ok "outside then admitted last" projects/outside/b.md 1
reset; add projects/outside/b.md; rm "$O/diff-$S.tsv"; go; refused "missing diff refuses"
reset; add projects/outside/b.md; LANE='('; go; refused "bad lane pattern refuses"
reset; add projects/outside/b.md; v88_filter() { cat >/dev/null; return 1; }; go; refused "first filter failure refuses"
reset; add projects/outside/b.md; v118_filter() { cat >/dev/null; return 1; }; go; refused "second filter failure refuses"
reset; add projects/outside/b.md; chmod a-w "$O"; go; chmod u+w "$O"; ok "unwritable scratch dir still reports the path" projects/outside/b.md 1
exit $rc
