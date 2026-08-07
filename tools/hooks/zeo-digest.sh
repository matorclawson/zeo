#!/usr/bin/env bash
# WHAT HAPPENED IN A SESSION - read-only, pasteable, for the operator and any reviewer.
# The operator asks a web chat "what happened"; the chat asks for THIS; the output is the
# GROUND rather than a seat's account of itself. RULING-012's lesson: a reviewer reading a
# SUMMARY reviews the summary. Usage: bash tools/hooks/zeo-digest.sh [since]   e.g. 4h, 1d
set -uo pipefail
SINCE="${1:-}"
# A SESSION is a run of commits by ONE author since the last commit by someone else -
# which is what a reviewer means by "what did it do". Clock windows lie after a rebase:
# git --since filters on AUTHOR date and a rebase preserves it while moving the commit.
if [ -z "$SINCE" ]; then
  ME=$(git log -1 --format='%an')
  BOUND=$(git log --format='%H %an' | awk -v me="$ME" '$0 !~ me {print $1; exit}')
  RANGE="${BOUND}..HEAD"
else
  RANGE=""
fi
LOG() { if [ -n "$RANGE" ]; then git log $RANGE "$@"; else git log --since="$SINCE" "$@"; fi; }
cd "$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
echo "===== ZEO SESSION DIGEST · since $SINCE · $(date '+%F %H:%M') · $(hostname -s) ====="

echo; echo "--- COMMITS ---"
LOG --format='  %h %an  %s' | cut -c1-118 || true
echo -n "  total: "; LOG --oneline | wc -l | tr -d ' '

echo; echo "--- RULINGS FILED ---"
LOG --diff-filter=A --name-only --format='' -- 'ruling/*.md' \
  | grep -v '^$' | sort -u | while read -r f; do
    [ -f "$f" ] || continue
    t=$(grep -m1 '^title:' "$f" | cut -c8-150)
    echo "  $(basename "$f")"; echo "      $t"
  done || echo "  none"

echo; echo "--- SOWs FILED ---"
LOG --diff-filter=A --name-only --format='' -- '*/sow/*' \
  | grep -v '^$' | sort -u | sed 's|.*/|  |' || echo "  none"

echo; echo "--- SELF-CORRECTIONS AND RETRACTIONS (what a reviewer reads FIRST) ---"
LOG --format='%h %s' \
  | grep -iE 'correct|retract|wrong|falsif|my own|i paid|mine|error|withdraw' \
  | cut -c1-118 | sed 's/^/  /' || echo "  none"

echo; echo "--- WHAT IS OWED NOW ---"
zeo --triage . 2>/dev/null | head -16 || echo "  (zeo not on PATH)"

echo; echo "--- UNCOSIGNED ORG-SCOPE RULINGS (RULING-021: not in force until co-signed) ---"
n=0
for f in ruling/RULING-*.md; do
  grep -q '^scope: org' "$f" 2>/dev/null || continue
  grep -qi 'COSIGNED\|SPARRING-COSIGN' "$f" 2>/dev/null && continue
  echo "  $(basename "$f")"; n=$((n+1))
done
echo "  count: $n"

echo; echo "--- TREE STATE (anything a seat left behind) ---"
git status --short | grep -v '^??' | head -8 || echo "  clean"
git log --oneline @{u}..HEAD 2>/dev/null | wc -l | tr -d ' ' | xargs -I{} echo "  unpushed: {}"

echo; echo "--- SESSION COST ---"
tail -4 tools/stream-instruments/session-costs.jsonl 2>/dev/null | sed 's/^/  /' || echo "  no log"
echo; echo "===== END DIGEST ====="
