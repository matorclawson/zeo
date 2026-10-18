#!/bin/bash
# integrate-api-v4.sh (v4: branch name must match ^zeo-ledger/integrate-[0-9]{8}(-[0-9]+)?$ per the elders review r4 E3; reads of the branch ref retry for up to 30 s before stopping, after the stale read of 2026-09-24. v3: also allows the one-time zeo-ledger/integrate-20260924-3 the operator authorized on 2026-09-24 after #736 failed ci/zeo/org. v2: the branch name is an argument; allowed are zeo-ledger/integrate-YYYYMMDD and the one-time zeo-ledger/integrate-20260924-2 the operator authorized on 2026-09-24) — REQ-02 answer 2 (org#734 comment 5806920287): build zeo-ledger/integrate-YYYYMMDD
# server-side. Refuses if the branch exists; creates it at the pinned main; merges one pinned head per call;
# each result must be a two-parent merge (previous tip, pinned head) whose tree equals the expected tree.
# Never touches main or any records/* branch; never updates or forces a ref it did not just create.
# Usage: integrate-api-v2.sh <branch> <main-sha> <pins.tsv: name<TAB>head-sha<TAB>expected-tree>
set -euo pipefail
REPO=rodriveracom/org-zeroemployeeorg
BR=$1; MAIN=$2; PINS=$3
[[ "$BR" =~ ^zeo-ledger/integrate-[0-9]{8}(-[0-9]+)?$ ]] || { echo "REFUSE: branch name $BR not allowed"; exit 1; }
[ "$(gh api repos/$REPO/commits/main --jq .sha)" = "$MAIN" ] || { echo "REFUSE: main moved from $MAIN"; exit 1; }
if gh api "repos/$REPO/git/ref/heads/$BR" >/dev/null 2>&1; then echo "REFUSE: $BR already exists"; exit 1; fi
gh api "repos/$REPO/git/refs" -f ref="refs/heads/$BR" -f sha="$MAIN" --jq '"created refs/heads/'"$BR"' at " + .object.sha'
TIP=$MAIN
while IFS=$'\t' read -r name head want; do
  [ -n "$name" ] || continue
  for try in 1 2 3 4 5 6; do cur=$(gh api "repos/$REPO/git/ref/heads/$BR" --jq .object.sha); [ "$cur" = "$TIP" ] && break; sleep 5; done
  [ "$cur" = "$TIP" ] || { echo "STOP: $BR is at $cur, expected $TIP"; exit 1; }
  out=$(gh api -i "repos/$REPO/merges" -f base="$BR" -f head="$head" -f commit_message="Integrate records/$name at $head into $BR" 2>&1) || { echo "STOP: merge of $name refused"; echo "$out" | head -20; exit 1; }
  status=$(echo "$out" | head -1 | awk '{print $2}')
  [ "$status" = "201" ] || { echo "STOP: merge of $name returned HTTP $status (201 required)"; echo "$out" | head -5; exit 1; }
  body=$(echo "$out" | sed '1,/^\r\{0,1\}$/d')
  sha=$(jq -r .sha <<<"$body"); tree=$(jq -r .commit.tree.sha <<<"$body"); parents=$(jq -r '[.parents[].sha]|join(" ")' <<<"$body")
  [ "$parents" = "$TIP $head" ] || { echo "STOP: $name merge $sha parents '$parents', expected '$TIP $head'"; exit 1; }
  [ "$tree" = "$want" ] || { echo "STOP: $name merge $sha tree $tree, expected $want"; exit 1; }
  echo "OK merge $name: $sha parents=[$parents] tree=$tree"
  TIP=$sha
done < "$PINS"
echo "branch $BR tip $TIP"
