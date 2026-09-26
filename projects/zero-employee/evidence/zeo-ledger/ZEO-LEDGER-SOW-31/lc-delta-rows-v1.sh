#!/bin/bash
# lc-delta-rows-v1.sh - turns items.jsonl + classified.tsv into the landing rows (lc-import format) and an exclusion list.
# Lands: ruling, directive, report, evidence, charter. Never: projection, discussion. Out of scope (listed only):
# #5 #730 #731 #741 #742 (DuckTyper R-9, profrod R-32b). Skipped: items L-D already landed (SOW-26 ld-sources.tsv),
# and a second post whose body sha256 equals an earlier one (landed once).
set -euo pipefail
cd /Volumes/ZeoWork/tmp/zeo-ledger/lc3
LDS=/Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger/projects/zero-employee/evidence/zeo-ledger/ZEO-LEDGER-SOW-26/ld-sources.tsv
awk -F'\t' 'NR>1 && $2=="github" {split($3,a," "); print a[2]}' "$LDS" | sort -u > ld-ids.txt
jq -r '[.id, (.body|@base64)] | @tsv' items.jsonl | while IFS=$'\t' read -r id b; do printf '%s\t%s\t%s\n' "$id" "$(printf '%s' "$b" | base64 -d | shasum -a 256 | cut -c1-64)" "$(printf '%s' "$b" | base64 -d | wc -c | tr -d ' ')"; done > shas.tsv
jq -r '[.id, .url, .at] | @tsv' items.jsonl > meta.tsv
: > rows.tsv; printf 'id\tthread\tauthor\tclass\trule\treason\n' > excluded.tsv; : > seen-sha.txt
sort -t$'\t' -k6,6 classified.tsv | while IFS=$'\t' read -r repo thread kind id author at class detail rule; do
  sha=$(grep -m1 "^$id	" shas.tsv | cut -f2); bytes=$(grep -m1 "^$id	" shas.tsv | cut -f3); url=$(grep -m1 "^$id	" meta.tsv | cut -f2)
  why=""
  case "$class" in projection|discussion) why="$class, never landed (L-C rule)";; esac
  case "$thread" in 5|730|731|741|742) why="out of scope: DuckTyper or profrod (R-9, R-32b), listed only";; esac
  if [ -z "$why" ] && grep -qx "$id" ld-ids.txt; then why="landed by L-D as a ruling or charter file"; fi
  if [ -z "$why" ] && grep -q "^$sha " seen-sha.txt; then why="same body as $(grep -m1 "^$sha " seen-sha.txt | cut -d' ' -f2), landed once"; fi
  if [ -n "$why" ]; then printf '%s\t%s\t%s\t%s\t%s\t%s\n' "$id" "$thread" "$author" "$class" "$rule" "$why" >> excluded.tsv; continue; fi
  echo "$sha $id" >> seen-sha.txt
  case "$thread" in 722|724|725) p=zeocore;; 728) p=pomar;; 735) p=zeobroadcastingstudio;; 740) p=zeoapp;; *) p=zero-employee;; esac
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$repo" "$thread" "$kind" "$id" "$url" "$author" "$at" "$bytes" "$sha" "$class" "$detail" "$rule" "projects/$p/imported/github/org-$thread/$id.md" >> rows.tsv
done
echo "to land: $(wc -l < rows.tsv | tr -d ' '); excluded: $(( $(wc -l < excluded.tsv) - 1 ))"
cut -f13 rows.tsv | cut -d/ -f2,5 | sort | uniq -c
tail -n +2 excluded.tsv | cut -f6 | sed 's/same body as [0-9]*/same body as an earlier post/' | sort | uniq -c
