#!/bin/bash
# build-candidate-v5.sh - (v5: a per-file lint failure of an original file is tolerated only through a hash-bound SUPERSEDES-LINT successor declaration, approved by the Architect, ans_4add5fc32ee55611; originals untouched, the failure stays in the report as superseded; no other change from v4.)
# build-candidate-v4.sh - (v4: validator zeo-pinned-v2.sh, the qualified 4c17a09b runtime; otherwise v3. v3: added design/ files, RULING-286 genre, also go through the per-file schema check, per elders r8 Q-L2. v2: the temporary commit dates are "1700000000 +0000"; git refused @0) the exact merge candidate of the daily integration, on local objects: main, then each passing
# head in order, merged with git merge-tree (local, temporary commit objects, nothing pushed). Writes merge-pins.tsv
# (name, head, expected tree) for integrate-api, extracts the final tree, and runs on it: the pinned zeo
# --commit-check on every added SOW and ruling markdown file, --commit-check-corpus, org-tools brief-check and
# org-tools doctrine-check (r4 E5). Usage: build-candidate-v3.sh <dir> <main-sha> <name=head>...
set -euo pipefail
D=$1; M=$2; shift 2
# v5 (approved by the Architect, ans_4add5fc32ee55611, 2026-10-15; asked for by zeo-rt#598): a per-file lint failure of an ORIGINAL
# file may be tolerated only through a hash-bound successor declaration, exactly like d2-check-v24 does for checksums.
# Declaration: a file SUPERSEDES-LINT-<first 12 hex of the sha256 of the original file's bytes>.tsv under projects/*/evidence/,
# tab separated, exactly three lines, no blank lines:
#   supersedes-lint <64 hex: sha256 of the original file bytes>
#   original<TAB><repo-path of the failing original, which is the path the lint reported>
#   successor<TAB><repo-path><TAB><64 hex: sha256 of the successor bytes>
# The successor must be a regular file (not a symlink) in the candidate tree, hash to that value, be a different path, be one of
# the added files this run linted, and itself have PASSED the lint. The original's failure stays in the report and is counted as
# superseded, never as passed. Anything else leaves the failure unresolved and the script exits 1 as v4 did.
v5_resolve() {
  local raw="$D/lint-raw.txt" cand="$D/candidate" failing="$D/lint-failing.txt" f rel osha mk hdr r2 r3 succ ssha got nres=0 nsup=0
  grep '^FAIL: ' "$raw" | sed "s#^FAIL: $cand/##" > "$failing" || true
  [ -s "$failing" ] || return 0
  while IFS= read -r rel; do
    osha=$(shasum -a 256 < "$cand/$rel" | cut -c1-64)
    mk=$(find "$cand/projects" -path '*/evidence/*' -name "SUPERSEDES-LINT-${osha:0:12}.tsv" -type f 2>/dev/null | head -1)
    if [ -z "$mk" ]; then echo "  UNRESOLVED: $rel (no SUPERSEDES-LINT-${osha:0:12}.tsv declaration)"; nres=$((nres+1)); continue; fi
    [ "$(wc -l < "$mk" | tr -d ' ')" = 3 ] || { echo "  UNRESOLVED: $rel (declaration is not exactly 3 lines)"; nres=$((nres+1)); continue; }
    hdr=$(sed -n 1p "$mk"); r2=$(sed -n 2p "$mk"); r3=$(sed -n 3p "$mk")
    [ "$hdr" = "supersedes-lint $osha" ] || { echo "  UNRESOLVED: $rel (header is not 'supersedes-lint $osha')"; nres=$((nres+1)); continue; }
    [ "$r2" = "$(printf 'original\t%s' "$rel")" ] || { echo "  UNRESOLVED: $rel (original row does not name this file)"; nres=$((nres+1)); continue; }
    case "$r3" in successor$'\t'*$'\t'*) ;; *) echo "  UNRESOLVED: $rel (successor row malformed)"; nres=$((nres+1)); continue;; esac
    succ=$(printf '%s' "$r3" | cut -f2); ssha=$(printf '%s' "$r3" | cut -f3); rest=$(printf '%s' "$r3" | cut -f4-)
    [ -z "$rest" ] || { echo "  UNRESOLVED: $rel (successor row has extra fields)"; nres=$((nres+1)); continue; }
    case "$succ" in ""|/*|*..*|*[!A-Za-z0-9._/@+-]*) echo "  UNRESOLVED: $rel (unsafe successor path)"; nres=$((nres+1)); continue;; esac
    [ "$succ" != "$rel" ] || { echo "  UNRESOLVED: $rel (successor is the original)"; nres=$((nres+1)); continue; }
    { [ -f "$cand/$succ" ] && [ ! -L "$cand/$succ" ]; } || { echo "  UNRESOLVED: $rel (successor $succ is not a regular file)"; nres=$((nres+1)); continue; }
    got=$(shasum -a 256 < "$cand/$succ" | cut -c1-64)
    [ "$got" = "$ssha" ] || { echo "  UNRESOLVED: $rel (successor does not hash to $ssha)"; nres=$((nres+1)); continue; }
    grep -qxF "$succ" "$D/added-md.txt" || { echo "  UNRESOLVED: $rel (successor was not one of the added files linted)"; nres=$((nres+1)); continue; }
    ! grep -qxF "$succ" "$failing" || { echo "  UNRESOLVED: $rel (successor itself failed the lint)"; nres=$((nres+1)); continue; }
    echo "  superseded: $rel by $succ (declaration ${mk#$cand/})"; nsup=$((nsup+1))
  done < "$failing"
  echo "## per-file failures: $(wc -l < "$failing" | tr -d ' ') original, $nsup superseded, $nres unresolved"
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
  git diff --no-renames --name-status "$(git merge-base "$M" "$h")" "$h" | awk '$1=="A"{print $2}' | grep -E '(/sow/[^/]+/[^/]+\.md$|^ruling/RULING-[0-9]+-.*\.md$|^projects/[^/]+/design/[^/]+\.md$)' >> "$D/added-md.txt" || true
  echo "$n $h -> tree $T"; TIP=$C
done
FT=$(git rev-parse "$TIP^{tree}"); echo "final tree $FT"
[ -e "$D/candidate" ] && { echo "REFUSE: $D/candidate exists"; exit 1; }
mkdir -p "$D/candidate"; git archive "$TIP" | tar -x -C "$D/candidate"
cd "$D/candidate"
{ echo "## per-file schema on $(wc -l < "$D/added-md.txt" | tr -d ' ') added SOW and ruling files"
  xargs "$V" --commit-check < "$D/added-md.txt" > "$D/lint-raw.txt" 2>&1 || true
  grep -E '^FAIL|✗|passed' "$D/lint-raw.txt" || true
  v5_resolve || exit 1
  echo "## commit-check-corpus"; "$V" --commit-check-corpus . > "$D/corpus.txt" 2>&1; echo "exit $?, error lines $(grep -cE ': (ERROR|FAIL) ' "$D/corpus.txt")"
  echo "## brief-check"; "$V" org-tools brief-check . 2>&1 | tail -2
  echo "## doctrine-check"; "$V" org-tools doctrine-check . 2>&1 | tail -2
} | tee "$D/corpus-and-schema.txt"
