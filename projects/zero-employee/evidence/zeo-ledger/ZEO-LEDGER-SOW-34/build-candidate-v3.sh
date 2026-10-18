#!/bin/bash
# build-candidate-v3.sh - (v3: added design/ files, RULING-286 genre, also go through the per-file schema check, per elders r8 Q-L2. v2: the temporary commit dates are "1700000000 +0000"; git refused @0) the exact merge candidate of the daily integration, on local objects: main, then each passing
# head in order, merged with git merge-tree (local, temporary commit objects, nothing pushed). Writes merge-pins.tsv
# (name, head, expected tree) for integrate-api, extracts the final tree, and runs on it: the pinned zeo
# --commit-check on every added SOW and ruling markdown file, --commit-check-corpus, org-tools brief-check and
# org-tools doctrine-check (r4 E5). Usage: build-candidate-v3.sh <dir> <main-sha> <name=head>...
set -euo pipefail
D=$1; M=$2; shift 2
GD=/Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate; V=/Volumes/ZeoWork/tmp/zeo-ledger/zeo-pinned-v1.sh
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
  xargs "$V" --commit-check < "$D/added-md.txt" 2>&1 | grep -E '^FAIL|✗|passed'
  echo "## commit-check-corpus"; "$V" --commit-check-corpus . > "$D/corpus.txt" 2>&1; echo "exit $?, error lines $(grep -cE ': (ERROR|FAIL) ' "$D/corpus.txt")"
  echo "## brief-check"; "$V" org-tools brief-check . 2>&1 | tail -2
  echo "## doctrine-check"; "$V" org-tools doctrine-check . 2>&1 | tail -2
} | tee "$D/corpus-and-schema.txt"
