#!/usr/bin/env bash
# qualify-v8-new.sh - the cases added for build-candidate-v8 (Architect review of v7), on LOCAL synthetic heads, nothing pushed.
# Each case runs against the v8 script and, for contrast, the v7 script. A fake git (fails on diff) and a fake validator (names a chosen FAIL path) are shims in a scratch dir.
# Usage: qualify-v8-new.sh <v8 script> <v7 script> <out-dir (new, absolute)>
set -uo pipefail
S8=$1; S7=$2; OUTD=$3; mkdir "$OUTD" || exit 2
GD=/Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate; cd "$GD" || exit 2
H=15eeda7518810a29b1d27471e501b890087371ff; M=e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa
ORIG=projects/zero-employee/design/DRAFT-runtime-reseat-and-handover-v1-20261015.md
REAL=$(command -v git); ok=0; bad=0
mkdir "$OUTD/shim"
printf '#!/bin/bash\nif [ "$1" = diff ]; then echo "fake git: diff fails" >&2; exit 1; fi\nexec %s "$@"\n' "$REAL" > "$OUTD/shim/git"; chmod +x "$OUTD/shim/git"
# fake validator: --commit-check <files...> -> FAIL line for $FAKE_FAIL (relative to cwd) and a consistent summary for N files
cat > "$OUTD/fakev.sh" <<'EOT'
#!/bin/bash
if [ "$1" = --commit-check ]; then n=$(($#-1)); echo "FAIL: $PWD/$FAKE_FAIL"; echo "$((n-1)) passed · 1 failed · 0 cannot-grade"; exit 1; fi
exec /Volumes/ZeoWork/tmp/zeo-ledger/zeo-pinned-v2.sh "$@"
EOT
chmod +x "$OUTD/fakev.sh"
mkhead() { # mkhead <case> [path file-or-SYMLINK:target]... (BASE overrides the parent, default H)
  local case=$1 oid T C B=${BASE:-$H}; shift
  export GIT_INDEX_FILE="$OUTD/idx-$case"; git read-tree "$B"
  while [ $# -ge 2 ]; do
    case "$2" in SYMLINK:*) oid=$(printf '%s' "${2#SYMLINK:}" | git hash-object -w --stdin); git update-index --add --cacheinfo "120000,$oid,$1";;
                 *) oid=$(git hash-object -w "$2"); git update-index --add --cacheinfo "100644,$oid,$1";; esac; shift 2
  done
  T=$(git write-tree); C=$(printf 'v8 qualification %s\n' "$case" | GIT_AUTHOR_DATE="1700000000 +0000" GIT_COMMITTER_DATE="1700000000 +0000" git commit-tree "$T" -p "$B"); unset GIT_INDEX_FILE; echo "$C"
}
judge() { # judge <label> <rc> <want-exit> <out> <want-substring>
  if [ "$2" = "$3" ] && grep -qF -- "$5" "$4"; then echo "ok   $1: exit $2 with '$5'"; ok=$((ok+1)); else echo "FAIL $1: exit $2 (want $3), '$5' $(grep -c -F -- "$5" "$4") hits"; bad=$((bad+1)); fi
}
fake() { sed "s#^GD=\(.*\); V=[^ ]*#GD=\1; V=$OUTD/fakev.sh#" "$1" > "$2"; grep -q "V=$OUTD/fakev.sh" "$2" || { echo "could not shim the validator"; exit 2; }; }
fake "$S8" "$OUTD/s8-fake.sh"; fake "$S7" "$OUTD/s7-fake.sh"
# 1 empty added list: no added SOW, ruling or design file
echo x > "$OUTD/n.txt"; HN=$(BASE=$M mkhead empty-list projects/zero-employee/evidence/zeo-ledger/v8-qual-note.txt "$OUTD/n.txt")
bash "$S8" "$OUTD/c-empty8" "$M" "zeo-rt=$HN" > "$OUTD/empty8.out" 2>&1; judge empty-list-v8 $? 0 "$OUTD/empty8.out" "no added SOW, ruling or design files to lint"
bash "$S7" "$OUTD/c-empty7" "$M" "zeo-rt=$HN" > "$OUTD/empty7.out" 2>&1; rc7=$?; echo "info empty-list-v7 (contrast): exit $rc7"
# 2 git diff fails: refuses
PATH="$OUTD/shim:$PATH" bash "$S8" "$OUTD/c-gd8" "$M" "zeo-rt=$H" > "$OUTD/gd8.out" 2>&1; judge git-diff-fails-v8 $? 1 "$OUTD/gd8.out" "REFUSE: git diff failed for zeo-rt"
PATH="$OUTD/shim:$PATH" bash "$S7" "$OUTD/c-gd7" "$M" "zeo-rt=$H" > "$OUTD/gd7.out" 2>&1; echo "info git-diff-fails-v7 (contrast): exit $?"
# 3 failing path not among the added files (the validator names an existing, unadded file)
NOTADDED=projects/ducktyper/design/2026-08-23-hud-narration-dynamic-demo-pilot.md
FAKE_FAIL=$NOTADDED bash "$OUTD/s8-fake.sh" "$OUTD/c-na8" "$M" "zeo-rt=$H" > "$OUTD/na8.out" 2>&1; judge failing-not-added-v8 $? 1 "$OUTD/na8.out" "failing path is not one of the added files linted"
# 4 failing path with ..
FAKE_FAIL=projects/zero-employee/design/../design/DRAFT-runtime-reseat-and-handover-v1-20261015.md bash "$OUTD/s8-fake.sh" "$OUTD/c-dd8" "$M" "zeo-rt=$H" > "$OUTD/dd8.out" 2>&1; judge failing-dotdot-v8 $? 1 "$OUTD/dd8.out" "contains .."
# 5 failing path is a symlink among the added files
SL=projects/zero-employee/design/V8-SYMLINK-QUAL.md; HS=$(mkhead symlink "$SL" "SYMLINK:DRAFT-runtime-reseat-and-handover-v1-20261015.md")
FAKE_FAIL=$SL bash "$OUTD/s8-fake.sh" "$OUTD/c-sl8" "$M" "zeo-rt=$HS" > "$OUTD/sl8.out" 2>&1; judge failing-symlink-v8 $? 1 "$OUTD/sl8.out" "not a regular file in the candidate"
# 6 failing path missing from the candidate
FAKE_FAIL=projects/zero-employee/design/NOPE-v8.md bash "$OUTD/s8-fake.sh" "$OUTD/c-ms8" "$M" "zeo-rt=$H" > "$OUTD/ms8.out" 2>&1; judge failing-missing-v8 $? 1 "$OUTD/ms8.out" "failing path is not one of the added files linted"
echo "qualification v8 new cases: $ok ok, $bad FAIL"
[ $bad = 0 ]
