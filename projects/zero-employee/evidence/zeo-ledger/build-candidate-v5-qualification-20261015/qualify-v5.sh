#!/usr/bin/env bash
# qualify-v5.sh - qualification of build-candidate-v5 on LOCAL synthetic heads (nothing pushed).
# Base: zeo-rt 15eeda75, whose only per-file lint failure is the immutable design draft DRAFT-runtime-reseat-and-handover-v1-20261015.md.
# Each case adds ONE declaration (and sometimes one extra file) to that base and expects a stated exit code and output line.
# Usage: qualify-v5.sh <build-candidate-v5.sh path> <out-dir (new, absolute)>
set -uo pipefail
SC=$1; OUTD=$2; mkdir "$OUTD" || exit 2
GD=/Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate; cd "$GD" || exit 2
H=15eeda7518810a29b1d27471e501b890087371ff; M=e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa
ORIG=projects/zero-employee/design/DRAFT-runtime-reseat-and-handover-v1-20261015.md
SUCC=projects/zero-employee/design/DRAFT-architect-session-supervision-v2-20261013.md
NOTADDED=projects/ducktyper/design/2026-08-23-hud-narration-dynamic-demo-pilot.md
EVD=projects/zero-employee/evidence/zeo-ledger/cand-v5-qual
OSHA=$(git show "$H:$ORIG" | shasum -a 256 | cut -c1-64); SSHA=$(git show "$H:$SUCC" | shasum -a 256 | cut -c1-64)
TAB=$(printf '\t'); DECL=$EVD/SUPERSEDES-LINT-${OSHA:0:12}.tsv
ok=0; bad=0; n=0
mk() { # mk <case> <decl-content-file or -> [extra-path extra-file]
  local case=$1 df=$2 xp=${3:-} xf=${4:-} oid T C
  export GIT_INDEX_FILE="$OUTD/idx-$case"; git read-tree "$H"
  if [ "$df" != "-" ]; then oid=$(git hash-object -w "$df"); git update-index --add --cacheinfo 100644,$oid,$DECL; fi
  if [ -n "$xp" ]; then oid=$(git hash-object -w "$xf"); git update-index --add --cacheinfo 100644,$oid,$xp; fi
  T=$(git write-tree); C=$(printf 'v5 qualification %s\n' "$case" | GIT_AUTHOR_DATE="1700000000 +0000" GIT_COMMITTER_DATE="1700000000 +0000" git commit-tree "$T" -p "$H"); unset GIT_INDEX_FILE; echo "$C"
}
run() { # run <case> <expect-exit> <expect-substring> <decl-file or -> [extra-path extra-file]
  local case=$1 wexit=$2 want=$3 head rc
  head=$(mk "$case" "$4" "${5:-}" "${6:-}")
  bash "$SC" "$OUTD/cand-$case" "$M" "zeo-rt=$head" > "$OUTD/$case.out" 2>&1; rc=$?
  n=$((n+1))
  if [ "$rc" = "$wexit" ] && grep -qF -- "$want" "$OUTD/$case.out"; then echo "ok   $case: exit $rc with '$want'"; ok=$((ok+1)); else echo "FAIL $case: exit $rc (want $wexit), '$want' $(grep -c -F -- "$want" "$OUTD/$case.out") hits"; bad=$((bad+1)); fi
}
w() { printf '%s\n' "$2" > "$OUTD/$1"; echo "$OUTD/$1"; }
GOOD=$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor\t%s\t%s' "$OSHA" "$ORIG" "$SUCC" "$SSHA")
run control 0 "## per-file failures: 1 original, 1 superseded, 0 unresolved" "$(w g "$GOOD")"
run no-declaration 1 "UNRESOLVED: $ORIG (no SUPERSEDES-LINT-${OSHA:0:12}.tsv declaration)" -
run header-wrong 1 "header is not" "$(w h "$(printf 'supersedes-lint %064d\noriginal\t%s\nsuccessor\t%s\t%s' 0 "$ORIG" "$SUCC" "$SSHA")")"
run original-row-wrong 1 "original row does not name this file" "$(w o "$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor\t%s\t%s' "$OSHA" "$SUCC" "$SUCC" "$SSHA")")"
run successor-hash-wrong 1 "successor does not hash to" "$(w s "$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor\t%s\t%064d' "$OSHA" "$ORIG" "$SUCC" 0)")"
run successor-is-original 1 "successor is the original" "$(w t "$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor\t%s\t%s' "$OSHA" "$ORIG" "$ORIG" "$OSHA")")"
run successor-missing 1 "is not a regular file" "$(w m "$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor\t%s\t%s' "$OSHA" "$ORIG" "projects/zero-employee/design/NOPE.md" "$SSHA")")"
run successor-dotdot 1 "unsafe successor path" "$(w d "$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor\t%s\t%s' "$OSHA" "$ORIG" "projects/zero-employee/design/../design/x.md" "$SSHA")")"
NSHA=$(git show "$H:$ORIG" | shasum -a 256 | cut -c1-64)
NOTA_SHA=$(git show "$M:$NOTADDED" | shasum -a 256 | cut -c1-64)
run successor-not-added 1 "successor was not one of the added files linted" "$(w a "$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor\t%s\t%s' "$OSHA" "$ORIG" "$NOTADDED" "$NOTA_SHA")")"
git show "$H:$ORIG" > "$OUTD/twin.md"; TWIN=projects/zero-employee/design/DRAFT-runtime-reseat-twin-synthetic.md
run successor-fails-lint 1 "successor itself failed the lint" "$(w f "$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor\t%s\t%s' "$OSHA" "$ORIG" "$TWIN" "$OSHA")")" "$TWIN" "$OUTD/twin.md"
run four-lines 1 "declaration is not exactly 3 lines" "$(w l "$(printf '%s\nextra' "$GOOD")")"
run extra-field 1 "successor row has extra fields" "$(w x "$(printf '%s\textra' "$GOOD")")"
run successor-row-malformed 1 "successor row malformed" "$(w r "$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor %s %s' "$OSHA" "$ORIG" "$SUCC" "$SSHA")")"
echo "qualification v5: $ok ok, $bad FAIL of $n"
[ $bad = 0 ]
