#!/usr/bin/env bash
# qualify-v7.sh - qualification of build-candidate-v7 on LOCAL synthetic heads (nothing pushed).
# Base: zeo-rt 15eeda75, whose only per-file lint failure is the immutable design draft DRAFT-runtime-reseat-and-handover-v1-20261015.md.
# Covers the 13 cases of qualify-v5 and the cases of the Architect's REQUEST CHANGES review of v5 (msg-architect-20261015T062142Z-9b1226).
# Usage: qualify-v7.sh <build-candidate-v7.sh path> <out-dir (new, absolute)>
set -uo pipefail
SC=$1; OUTD=$2; mkdir "$OUTD" || exit 2
GD=/Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate; cd "$GD" || exit 2
H=15eeda7518810a29b1d27471e501b890087371ff; M=e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa
ORIG=projects/zero-employee/design/DRAFT-runtime-reseat-and-handover-v1-20261015.md
SUCC=projects/zero-employee/design/DRAFT-architect-session-supervision-v2-20261013.md
NOTADDED=projects/ducktyper/design/2026-08-23-hud-narration-dynamic-demo-pilot.md
EVD=projects/zero-employee/evidence/zeo-ledger/cand-v6-qual; EVD2=projects/zero-employee/evidence/zeo-ledger/cand-v6-qual-second
OSHA=$(git show "$H:$ORIG" | shasum -a 256 | cut -c1-64); SSHA=$(git show "$H:$SUCC" | shasum -a 256 | cut -c1-64)
DECL=$EVD/SUPERSEDES-LINT-${OSHA:0:12}.tsv; DECL2=$EVD2/SUPERSEDES-LINT-${OSHA:0:12}.tsv
ok=0; bad=0; n=0
mk() { # mk <case> <decl-content-file or -> [path file]...
  local case=$1 df=$2 oid T C; shift 2
  export GIT_INDEX_FILE="$OUTD/idx-$case"; git read-tree "$H"
  if [ "$df" != "-" ]; then oid=$(git hash-object -w "$df"); git update-index --add --cacheinfo 100644,$oid,$DECL; fi
  while [ $# -ge 2 ]; do
    case "$2" in SYMLINK:*) oid=$(printf '%s' "${2#SYMLINK:}" | git hash-object -w --stdin); git update-index --add --cacheinfo "120000,$oid,$1";;
                 *) oid=$(git hash-object -w "$2"); git update-index --add --cacheinfo "100644,$oid,$1";; esac
    shift 2
  done
  T=$(git write-tree); C=$(printf 'v6 qualification %s\n' "$case" | GIT_AUTHOR_DATE="1700000000 +0000" GIT_COMMITTER_DATE="1700000000 +0000" git commit-tree "$T" -p "$H"); unset GIT_INDEX_FILE; echo "$C"
}
judge() { # judge <case> <rc> <want-exit> <want-substring>
  local case=$1 rc=$2 wexit=$3 want=$4
  n=$((n+1))
  if [ "$rc" = "$wexit" ] && grep -qF -- "$want" "$OUTD/$case.out"; then echo "ok   $case: exit $rc with '$want'"; ok=$((ok+1)); else echo "FAIL $case: exit $rc (want $wexit), '$want' $(grep -c -F -- "$want" "$OUTD/$case.out") hits"; bad=$((bad+1)); fi
}
run() { # run <case> <expect-exit> <expect-substring> <decl-file or -> [path file]...
  local case=$1 wexit=$2 want=$3 df=$4 head rc; shift 4
  head=$(mk "$case" "$df" "$@")
  bash "$SC" "$OUTD/cand-$case" "$M" "zeo-rt=$head" > "$OUTD/$case.out" 2>&1; rc=$?
  judge "$case" "$rc" "$wexit" "$want"
}
w() { printf '%s\n' "$2" > "$OUTD/$1"; echo "$OUTD/$1"; }
wn() { printf '%s' "$2" > "$OUTD/$1"; echo "$OUTD/$1"; }
GOODT=$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor\t%s\t%s' "$OSHA" "$ORIG" "$SUCC" "$SSHA")
# ---- the 13 cases of qualify-v5 ----
run control 0 "## per-file failures: 1 original, 1 superseded, 0 unresolved" "$(w g "$GOODT")"
run no-declaration 1 "UNRESOLVED: $ORIG (no SUPERSEDES-LINT-${OSHA:0:12}.tsv declaration)" -
run header-wrong 1 "header is not" "$(w h "$(printf 'supersedes-lint %064d\noriginal\t%s\nsuccessor\t%s\t%s' 0 "$ORIG" "$SUCC" "$SSHA")")"
run original-row-wrong 1 "original row does not name this file" "$(w o "$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor\t%s\t%s' "$OSHA" "$SUCC" "$SUCC" "$SSHA")")"
run successor-hash-wrong 1 "successor does not hash to" "$(w s "$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor\t%s\t%064d' "$OSHA" "$ORIG" "$SUCC" 0)")"
run successor-is-original 1 "successor is the original" "$(w t "$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor\t%s\t%s' "$OSHA" "$ORIG" "$ORIG" "$OSHA")")"
run successor-missing 1 "is not a regular file" "$(w m "$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor\t%s\t%s' "$OSHA" "$ORIG" "projects/zero-employee/design/NOPE.md" "$SSHA")")"
run successor-dotdot 1 "unsafe successor path" "$(w d "$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor\t%s\t%s' "$OSHA" "$ORIG" "projects/zero-employee/design/../design/x.md" "$SSHA")")"
NOTA_SHA=$(git show "$M:$NOTADDED" | shasum -a 256 | cut -c1-64)
run successor-not-added 1 "successor was not one of the added files linted" "$(w a "$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor\t%s\t%s' "$OSHA" "$ORIG" "$NOTADDED" "$NOTA_SHA")")"
git show "$H:$ORIG" > "$OUTD/twin.md"; TWIN=projects/zero-employee/design/DRAFT-runtime-reseat-twin-synthetic.md
run successor-fails-lint 1 "successor itself failed the lint" "$(w f "$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor\t%s\t%s' "$OSHA" "$ORIG" "$TWIN" "$OSHA")")" "$TWIN" "$OUTD/twin.md"
run four-lines 1 "declaration is not exactly 3 newline-ended lines" "$(w l "$(printf '%s\nextra' "$GOODT")")"
run extra-field 1 "successor row has extra fields" "$(w x "$(printf '%s\textra' "$GOODT")")"
run successor-row-malformed 1 "successor row malformed" "$(w r "$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor %s %s' "$OSHA" "$ORIG" "$SUCC" "$SSHA")")"
# ---- the Architect's review of v5 ----
# P1-a: a path in the added list that no longer exists makes the validator stop with status 2 and no FAIL lines; v5 passed it silently.
export GIT_INDEX_FILE="$OUTD/idx-missing"; git read-tree "$H"; oid=$(git hash-object -w "$OUTD/twin.md"); git update-index --add --cacheinfo 100644,$oid,"$TWIN"; T=$(git write-tree)
HA=$(printf 'A adds a file\n' | GIT_AUTHOR_DATE="1700000000 +0000" GIT_COMMITTER_DATE="1700000000 +0000" git commit-tree "$T" -p "$H"); git read-tree "$H"; T2=$(git write-tree)
HB=$(printf 'B deletes it\n' | GIT_AUTHOR_DATE="1700000000 +0000" GIT_COMMITTER_DATE="1700000000 +0000" git commit-tree "$T2" -p "$HA"); unset GIT_INDEX_FILE
bash "$SC" "$OUTD/cand-missing-path" "$M" "zeo-rt=$HA" "zeo-rt2=$HB" > "$OUTD/missing-path-in-list.out" 2>&1; judge missing-path-in-list $? 1 "REFUSE: validator exit 2"
# a name with a space must not split the batch: with a valid declaration it still goes through
git show "$H:$SUCC" > "$OUTD/succ-copy.md"; SPACE="projects/zero-employee/design/DRAFT space in name test.md"
run space-in-name 0 "## per-file failures: 1 original, 1 superseded, 0 unresolved" "$(w g3 "$GOODT")" "$SPACE" "$OUTD/succ-copy.md"
# P1-b: an empty file or junk frontmatter is only SKIPPED, which v5 counted as passing
: > "$OUTD/empty.md"; EMPTYP=projects/zero-employee/design/EMPTY-v6-successor-synthetic.md; ESHA=$(shasum -a 256 < "$OUTD/empty.md" | cut -c1-64)
run successor-empty 1 "did not pass the lint alone" "$(w e1 "$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor\t%s\t%s' "$OSHA" "$ORIG" "$EMPTYP" "$ESHA")")" "$EMPTYP" "$OUTD/empty.md"
printf -- '---\njunk: yes\n---\nbody\n' > "$OUTD/junk.md"; JUNKP=projects/zero-employee/design/JUNK-v6-successor-synthetic.md; JSHA=$(shasum -a 256 < "$OUTD/junk.md" | cut -c1-64)
run successor-junk-frontmatter 1 "did not pass the lint alone" "$(w j1 "$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor\t%s\t%s' "$OSHA" "$ORIG" "$JUNKP" "$JSHA")")" "$JUNKP" "$OUTD/junk.md"
# P2: text after a third newline with no final newline; a missing final newline; a '#' in the work directory name
run no-final-newline 1 "declaration is not exactly 3 newline-ended lines" "$(wn n1 "$GOODT")"
run "hash#in-dir" 0 "## per-file failures: 1 original, 1 superseded, 0 unresolved" "$(w g4 "$GOODT")"
# P3: a trailing tab, a short successor hash, duplicate declarations, CR, a symlinked folder in the successor path
run trailing-tab 1 "successor row has extra fields" "$(w t1 "$(printf '%s\t' "$GOODT")")"
run successor-sha-short 1 "successor sha256 is not 64 lowercase hex" "$(w k1 "$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor\t%s\t%s' "$OSHA" "$ORIG" "$SUCC" "${SSHA:0:40}")")"
run duplicate-declaration 1 "more than one SUPERSEDES-LINT-${OSHA:0:12}.tsv declaration" "$(w g5 "$GOODT")" "$DECL2" "$OUTD/g5"
run crlf-declaration 1 "declaration contains a CR" "$(printf 'supersedes-lint %s\r\noriginal\t%s\r\nsuccessor\t%s\t%s\r\n' "$OSHA" "$ORIG" "$SUCC" "$SSHA" > "$OUTD/crlf"; echo "$OUTD/crlf")"
LINKP=$EVD/linkd; SYM_SUCC=$LINKP/${SUCC##*/}
run symlink-folder-in-path 1 "a component of the successor path is a symlink" "$(w y1 "$(printf 'supersedes-lint %s\noriginal\t%s\nsuccessor\t%s\t%s' "$OSHA" "$ORIG" "$SYM_SUCC" "$SSHA")")" "$LINKP" "SYMLINK:../../../design"
run two-skip-reasons-control 0 "## per-file failures: 1 original, 1 superseded, 0 unresolved" "$(w g6 "$GOODT")" "$EMPTYP" "$OUTD/empty.md" "$JUNKP" "$OUTD/junk.md"
# ---- the Architect's review of v6 (ans_0f81cc345a4b0fa4) ----
# P1: the work directory reached through a symlink: the validator prints the RESOLVED path, v6 matched nothing and returned 0 silently.
mkdir "$OUTD/real"; ln -s "$OUTD/real" "$OUTD/lnk"
HSYM=$(mk dsym -)
bash "$SC" "$OUTD/lnk/cand-dsym" "$M" "zeo-rt=$HSYM" > "$OUTD/dir-via-symlink-no-declaration.out" 2>&1; judge dir-via-symlink-no-declaration $? 1 "UNRESOLVED: $ORIG (no SUPERSEDES-LINT-${OSHA:0:12}.tsv declaration)"
HSYM2=$(mk dsym2 "$(w gs "$GOODT")")
bash "$SC" "$OUTD/lnk/cand-dsym2" "$M" "zeo-rt=$HSYM2" > "$OUTD/dir-via-symlink-declared.out" 2>&1; judge dir-via-symlink-declared $? 0 "## per-file failures: 1 original, 1 superseded, 0 unresolved"
# P2: SKIP blocks are printed
run two-skip-reasons-prints-skip 0 "SKIP (not graded" "$(w g7 "$GOODT")" "$EMPTYP" "$OUTD/empty.md" "$JUNKP" "$OUTD/junk.md"
# P3: a declaration anchored under projects/<p>/design/evidence/... does not count
# P3: a quoted (non-ASCII) added name refuses instead of dropping out of the lint
printf '%s\n' "$GOODT" > "$OUTD/g_anch"
run decl-under-design-evidence 1 "no SUPERSEDES-LINT-${OSHA:0:12}.tsv declaration" - "projects/zero-employee/design/evidence/zz/SUPERSEDES-LINT-${OSHA:0:12}.tsv" "$OUTD/g_anch"
run quoted-non-ascii-name 1 "file name(s) git had to quote" "$(w g8 "$GOODT")" "projects/zero-employee/design/DRAFT-caf$(printf '\303\251')-test.md" "$OUTD/succ-copy.md"
# P3: a glob character in the work directory name
run 'glob[x]-in-dir' 0 "## per-file failures: 1 original, 1 superseded, 0 unresolved" "$(w g9 "$GOODT")"
echo "qualification v7: $ok ok, $bad FAIL of $n"
[ $bad = 0 ]
