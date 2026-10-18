#!/bin/bash
# build-candidate-v6.sh - (v6: fail-closed per-file lint (the validator exit code is kept, one array-passed run, summary must agree with the FAIL lines and cover every file) and a hash-bound SUPERSEDES-LINT successor declaration for a per-file lint failure of an original file, approved by the Architect ans_4add5fc32ee55611 and reviewed by him as REQUEST CHANGES on v5 msg-architect-20261015T062142Z-9b1226; v5 is not edited; no other change from v4 except that an empty list of added files prints a note instead of aborting.)
# build-candidate-v4.sh - (v4: validator zeo-pinned-v2.sh, the qualified 4c17a09b runtime; otherwise v3. v3: added design/ files, RULING-286 genre, also go through the per-file schema check, per elders r8 Q-L2. v2: the temporary commit dates are "1700000000 +0000"; git refused @0) the exact merge candidate of the daily integration, on local objects: main, then each passing
# head in order, merged with git merge-tree (local, temporary commit objects, nothing pushed). Writes merge-pins.tsv
# (name, head, expected tree) for integrate-api, extracts the final tree, and runs on it: the pinned zeo
# --commit-check on every added SOW and ruling markdown file, --commit-check-corpus, org-tools brief-check and
# org-tools doctrine-check (r4 E5). Usage: build-candidate-v3.sh <dir> <main-sha> <name=head>...
set -euo pipefail
D=$1; M=$2; shift 2
# v6 (on the Architect's review of v5, msg-architect-20261015T062142Z-9b1226: REQUEST CHANGES; v5 is not edited): fail-closed per-file lint plus
# a hash-bound successor declaration, as approved by him (ans_4add5fc32ee55611) and asked for by zeo-rt#598.
# The per-file lint runs ONCE over the added files, passed as an argument array (spaces and newlines in a name cannot split it). Its exit
# code is kept and is accepted only as 0, or as 1 together with a summary that agrees with the FAIL lines: exactly one summary line,
# failed == number of FAIL lines, cannot-grade == 0, and passed+failed+cannot-grade+skipped == the number of files given, so a batch that
# lints nothing (a missing path stops the validator with status 2 and no FAIL lines) refuses. Anything else exits 1.
# Declaration: a file SUPERSEDES-LINT-<first 12 hex of the sha256 of the original file's bytes>.tsv under projects/*/evidence/, exactly one
# per original (a second one refuses), exactly three lines each ended by a newline, tab separated except that the header's separator is
# one space, no CR, no blank line, nothing after the third newline:
#   supersedes-lint <64 hex: sha256 of the original file bytes>
#   original<TAB><repo-path of the failing original, exactly as the lint reports it>
#   successor<TAB><repo-path><TAB><64 hex: sha256 of the successor bytes>      (no further field, no trailing tab)
# The successor: a safe path (A-Za-z0-9._/@+-, no .., not absolute), no symlink in ANY path component, a regular file, a different path from
# the original, hashing to the stated value, one of the added files this run linted, and it must pass the lint ALONE: validator exit 0 and a
# summary of exactly '1 passed · 0 failed · 0 cannot-grade' with no skipped (an empty file or one with junk frontmatter is only skipped).
# The original's failure stays in the report as superseded, never as passed.
v6_lint() {
  local -a files; local list="$D/added-md.txt" raw="$D/lint-raw.txt" n f rc nsum sum passed failed cant skipped nfail total
  files=(); n=$(awk 'END{print NR}' "$list")
  while IFS= read -r f; do files+=("$f"); done < "$list"
  [ "${#files[@]}" = "$n" ] || { echo "REFUSE: read ${#files[@]} of $n listed files"; return 1; }
  [ "$n" != 0 ] || { echo "  no added SOW, ruling or design files to lint"; return 0; }
  rc=0; "$V" --commit-check "${files[@]}" > "$raw" 2>&1 || rc=$?
  grep -E '^FAIL|✗|passed' "$raw" || true
  nsum=$(grep -cE '^[0-9]+ passed · ' "$raw" || true)
  [ "$nsum" = 1 ] || { echo "REFUSE: validator exit $rc and $nsum summary lines, not exactly one; nothing was graded"; return 1; }
  sum=$(grep -E '^[0-9]+ passed · ' "$raw")
  passed=$(printf '%s' "$sum" | sed -n 's/^\([0-9][0-9]*\) passed.*/\1/p')
  failed=$(printf '%s' "$sum" | sed -n 's/.* · \([0-9][0-9]*\) failed.*/\1/p')
  cant=$(printf '%s' "$sum" | sed -n 's/.* · \([0-9][0-9]*\) cannot-grade.*/\1/p')
  skipped=$({ printf '%s' "$sum" | grep -oE ' · [0-9]+ skipped' || true; } | awk '{s+=$2} END{print s+0}')
  case "$passed$failed$cant$skipped" in *[!0-9]*|"") echo "REFUSE: summary line not understood: $sum"; return 1;; esac
  nfail=$(grep -c '^FAIL: ' "$raw" || true)
  total=$((passed+failed+cant+skipped))
  [ "$total" = "$n" ] || { echo "REFUSE: validator exit $rc graded $total of $n files"; return 1; }
  [ "$cant" = 0 ] || { echo "REFUSE: $cant files cannot be graded"; return 1; }
  [ "$failed" = "$nfail" ] || { echo "REFUSE: summary says $failed failed but $nfail FAIL lines"; return 1; }
  case "$rc" in
    0) [ "$failed" = 0 ] || { echo "REFUSE: validator exit 0 with $failed failures"; return 1; };;
    1) [ "$failed" -ge 1 ] || { echo "REFUSE: validator exit 1 with no failure"; return 1; };;
    *) echo "REFUSE: validator exit $rc"; return 1;;
  esac
  return 0
}
v6_resolve() {
  local raw="$D/lint-raw.txt" cand="$D/candidate" failing="$D/lint-failing.txt" l rel osha mk hdr r2 r3 succ ssha got nres=0 nsup=0 hits p part acc out rest
  : > "$failing"
  while IFS= read -r l; do case "$l" in "FAIL: $cand/"*) printf '%s\n' "${l#"FAIL: $cand/"}" >> "$failing";; esac; done < "$raw"
  [ -s "$failing" ] || return 0
  while IFS= read -r rel; do
    osha=$(shasum -a 256 < "$cand/$rel" | cut -c1-64)
    hits=$(find "$cand/projects" -mindepth 3 -path "$cand/projects/*/evidence/*" -type f -name "SUPERSEDES-LINT-${osha:0:12}.tsv" 2>/dev/null)
    if [ -z "$hits" ]; then echo "  UNRESOLVED: $rel (no SUPERSEDES-LINT-${osha:0:12}.tsv declaration)"; nres=$((nres+1)); continue; fi
    [ "$(printf '%s\n' "$hits" | wc -l | tr -d ' ')" = 1 ] || { echo "  UNRESOLVED: $rel (more than one SUPERSEDES-LINT-${osha:0:12}.tsv declaration)"; nres=$((nres+1)); continue; }
    mk=$hits
    { [ "$(awk 'END{print NR}' "$mk")" = 3 ] && [ "$(wc -l < "$mk" | tr -d ' ')" = 3 ]; } || { echo "  UNRESOLVED: $rel (declaration is not exactly 3 newline-ended lines)"; nres=$((nres+1)); continue; }
    ! grep -q $'\r' "$mk" || { echo "  UNRESOLVED: $rel (declaration contains a CR)"; nres=$((nres+1)); continue; }
    hdr=$(sed -n 1p "$mk"); r2=$(sed -n 2p "$mk"); r3=$(sed -n 3p "$mk")
    [ "$hdr" = "supersedes-lint $osha" ] || { echo "  UNRESOLVED: $rel (header is not 'supersedes-lint $osha')"; nres=$((nres+1)); continue; }
    [ "$r2" = "$(printf 'original\t%s' "$rel")" ] || { echo "  UNRESOLVED: $rel (original row does not name this file)"; nres=$((nres+1)); continue; }
    case "$r3" in successor$'\t'*$'\t'*) ;; *) echo "  UNRESOLVED: $rel (successor row malformed)"; nres=$((nres+1)); continue;; esac
    succ=$(printf '%s' "$r3" | cut -f2); ssha=$(printf '%s' "$r3" | cut -f3); rest=$(printf '%s' "$r3" | cut -f4-)
    { [ "$(printf '%s' "$r3" | awk -F'\t' '{print NF}')" = 3 ] && [ -z "$rest" ]; } || { echo "  UNRESOLVED: $rel (successor row has extra fields)"; nres=$((nres+1)); continue; }
    case "$ssha" in *[!0-9a-f]*|"") echo "  UNRESOLVED: $rel (successor sha256 is not 64 lowercase hex)"; nres=$((nres+1)); continue;; esac
    [ ${#ssha} = 64 ] || { echo "  UNRESOLVED: $rel (successor sha256 is not 64 lowercase hex)"; nres=$((nres+1)); continue; }
    case "$succ" in ""|/*|*..*|*[!A-Za-z0-9._/@+-]*) echo "  UNRESOLVED: $rel (unsafe successor path)"; nres=$((nres+1)); continue;; esac
    [ "$succ" != "$rel" ] || { echo "  UNRESOLVED: $rel (successor is the original)"; nres=$((nres+1)); continue; }
    acc=$cand; part=""; rest=$succ; p=0
    while [ -n "$rest" ]; do
      part=${rest%%/*}; if [ "$part" = "$rest" ]; then rest=""; else rest=${rest#*/}; fi
      acc="$acc/$part"; if [ -L "$acc" ]; then p=1; break; fi
    done
    [ "$p" = 0 ] || { echo "  UNRESOLVED: $rel (a component of the successor path is a symlink)"; nres=$((nres+1)); continue; }
    [ -f "$cand/$succ" ] || { echo "  UNRESOLVED: $rel (successor $succ is not a regular file)"; nres=$((nres+1)); continue; }
    got=$(shasum -a 256 < "$cand/$succ" | cut -c1-64)
    [ "$got" = "$ssha" ] || { echo "  UNRESOLVED: $rel (successor does not hash to $ssha)"; nres=$((nres+1)); continue; }
    grep -qxF "$succ" "$D/added-md.txt" || { echo "  UNRESOLVED: $rel (successor was not one of the added files linted)"; nres=$((nres+1)); continue; }
    ! grep -qxF "$succ" "$failing" || { echo "  UNRESOLVED: $rel (successor itself failed the lint)"; nres=$((nres+1)); continue; }
    got=0; out=$(cd "$cand" && "$V" --commit-check "$succ" 2>&1) || got=$?
    { [ "$got" = 0 ] && printf '%s\n' "$out" | grep -qxE '1 passed · 0 failed · 0 cannot-grade'; } || { echo "  UNRESOLVED: $rel (successor did not pass the lint alone with '1 passed · 0 failed · 0 cannot-grade')"; nres=$((nres+1)); continue; }
    echo "  superseded: $rel by $succ (declaration ${mk#"$cand/"})"; nsup=$((nsup+1))
  done < "$failing"
  echo "## per-file failures: $(awk 'END{print NR}' "$failing") original, $nsup superseded, $nres unresolved"
  [ "$nres" = 0 ] || return 1
  return 0
}
GD=/Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate; V=/Volumes/ZeoWork/tmp/zeo-ledger/zeo-pinned-v2.sh
cd "$GD"; mkdir -p "$D"; : > "$D/merge-pins.tsv"; : > "$D/added-md.txt"
TIP=$M
for nh in "$@"; do
  n=${nh%%=*}; h=${nh#*=}
  T=$(git merge-tree --write-tree "$TIP" "$h") || { echo "STOP: $n conflicts"; exit 1; }
  C=$(printf 'candidate merge %s\n' "$n" | GIT_AUTHOR_DATE="1700000000 +0000" GIT_COMMITTER_DATE="1700000000 +0000" git commit-tree "$T" -p "$TIP" -p "$h")
  printf '%s\t%s\t%s\n' "$n" "$h" "$T" >> "$D/merge-pins.tsv"
  git diff --no-renames --name-status "$(git merge-base "$M" "$h")" "$h" | awk -F'\t' '$1=="A"{print $2}' | grep -E '(/sow/[^/]+/[^/]+\.md$|^ruling/RULING-[0-9]+-.*\.md$|^projects/[^/]+/design/[^/]+\.md$)' >> "$D/added-md.txt" || true
  echo "$n $h -> tree $T"; TIP=$C
done
FT=$(git rev-parse "$TIP^{tree}"); echo "final tree $FT"
[ -e "$D/candidate" ] && { echo "REFUSE: $D/candidate exists"; exit 1; }
mkdir -p "$D/candidate"; git archive "$TIP" | tar -x -C "$D/candidate"
cd "$D/candidate"
{ echo "## per-file schema on $(wc -l < "$D/added-md.txt" | tr -d ' ') added SOW and ruling files"
  v6_lint || exit 1
  v6_resolve || exit 1
  echo "## commit-check-corpus"; "$V" --commit-check-corpus . > "$D/corpus.txt" 2>&1; echo "exit $?, error lines $(grep -cE ': (ERROR|FAIL) ' "$D/corpus.txt")"
  echo "## brief-check"; "$V" org-tools brief-check . 2>&1 | tail -2
  echo "## doctrine-check"; "$V" org-tools doctrine-check . 2>&1 | tail -2
} | tee "$D/corpus-and-schema.txt"
