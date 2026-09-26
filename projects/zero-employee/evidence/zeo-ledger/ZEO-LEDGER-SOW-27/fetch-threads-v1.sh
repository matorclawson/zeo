#!/bin/bash
# fetch-threads-v1.sh - saves every comment body (and the issue body) of the ruling threads, byte-exact via jq -j, through gh-ledger-v4
set -euo pipefail
G="bash /Volumes/ZeoWork/tmp/zeo-ledger/gh-ledger-v4.sh"; R=repos/rodriveracom/org-zeroemployeeorg; cd /Volumes/ZeoWork/tmp/zeo-ledger/ld
: > thread-index.tsv
for n in 703 717 718 728 729 734 735; do
  $G api "$R/issues/$n" > issue.json; jq -j '.body // ""' issue.json > "bodies/issue-$n.md"
  printf '%s\t%s\t%s\t%s\t%s\t%s\n' "issue-$n" "$n" "$(jq -r .user.login issue.json)" "$(jq -r .created_at issue.json)" "$(shasum -a 256 < bodies/issue-$n.md | cut -c1-64)" "$(jq -r .title issue.json | cut -c1-120)" >> thread-index.tsv
  for p in $(seq 1 50); do
    $G api "$R/issues/$n/comments?per_page=100&page=$p" > page.json
    c=$(jq length page.json)
    for i in $(seq 0 $((c-1))); do
      id=$(jq -r ".[$i].id" page.json); jq -j ".[$i].body" page.json > "bodies/$id.md"
      t=$(grep -m1 -E '^title:|^# ' "bodies/$id.md" | cut -c1-140 || true)
      printf '%s\t%s\t%s\t%s\t%s\t%s\n' "$id" "$n" "$(jq -r ".[$i].user.login" page.json)" "$(jq -r ".[$i].created_at" page.json)" "$(shasum -a 256 < bodies/$id.md | cut -c1-64)" "$t" >> thread-index.tsv
    done
    [ "$c" -lt 100 ] && break
  done
done
wc -l < thread-index.tsv
