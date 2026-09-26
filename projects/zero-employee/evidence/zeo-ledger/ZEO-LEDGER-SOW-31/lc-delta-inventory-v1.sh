#!/bin/bash
# lc-delta-inventory-v1.sh - L-C delta (the operator's direction of 2026-09-26): every issue body, comment and non-empty
# PR review in the org repo that is NOT in L-C step 1's inventory (SOW-05 inventory.tsv), read through gh-ledger-v5.
# Output: items.jsonl, one {repo, thread, kind, id, url, author, at, body, is_pr, title} per new item.
set -euo pipefail
G="bash /Volumes/ZeoWork/tmp/zeo-ledger/gh-ledger-v5.sh"; R=repos/rodriveracom/org-zeroemployeeorg
D=/Volumes/ZeoWork/tmp/zeo-ledger/lc3; cd "$D"
INV=/Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger/projects/zero-employee/evidence/zeo-ledger/ZEO-LEDGER-SOW-05/inventory.tsv
awk -F'\t' 'NR>1 && $1=="org-zeroemployeeorg" {print $7}' "$INV" | sort -u > known-ids.txt
: > items.jsonl; : > threads.json
for p in 1 2 3; do
  $G api "$R/issues?state=all&since=2026-09-23T23:00:00Z&per_page=100&page=$p" > t.json
  jq -c '.[] | {n: .number, is_pr: (.pull_request != null), title, state, created_at, updated_at}' t.json >> threads.json
  [ "$(jq length t.json)" -lt 100 ] && break
done
while read -r th; do
  n=$(jq -r .n <<<"$th"); ispr=$(jq -r .is_pr <<<"$th"); title=$(jq -r .title <<<"$th")
  $G api "$R/issues/$n" > i.json
  jq -c --arg t "$title" --argjson pr "$ispr" '{repo:"org-zeroemployeeorg", thread:.number, kind:"body", id:.id, url:.html_url, author:.user.login, at:.created_at, body:(.body//""), is_pr:$pr, title:$t}' i.json > one.json
  grep -qx "$(jq -r .id one.json)" known-ids.txt || cat one.json >> items.jsonl
  for p in $(seq 1 30); do
    $G api "$R/issues/$n/comments?per_page=100&page=$p" > c.json
    jq -c --arg t "$title" --argjson pr "$ispr" --argjson n "$n" '.[] | {repo:"org-zeroemployeeorg", thread:$n, kind:"comment", id:.id, url:.html_url, author:.user.login, at:.created_at, body:(.body//""), is_pr:$pr, title:$t}' c.json | while read -r it; do grep -qx "$(jq -r .id <<<"$it")" known-ids.txt || printf '%s\n' "$it" >> items.jsonl; done
    [ "$(jq length c.json)" -lt 100 ] && break
  done
  if [ "$ispr" = true ]; then
    $G api "$R/pulls/$n/reviews?per_page=100" > r.json
    jq -c --arg t "$title" --argjson n "$n" '.[] | select((.body//"") != "") | {repo:"org-zeroemployeeorg", thread:$n, kind:"review", id:.id, url:.html_url, author:.user.login, at:.submitted_at, body:.body, is_pr:true, title:$t}' r.json | while read -r it; do grep -qx "$(jq -r .id <<<"$it")" known-ids.txt || printf '%s\n' "$it" >> items.jsonl; done
  fi
done < threads.json
echo "threads updated: $(wc -l < threads.json | tr -d ' '); new items: $(wc -l < items.jsonl | tr -d ' ')"
jq -r '"#\(.thread) \(.kind)"' items.jsonl | sort | uniq -c | sort -k2 -V
