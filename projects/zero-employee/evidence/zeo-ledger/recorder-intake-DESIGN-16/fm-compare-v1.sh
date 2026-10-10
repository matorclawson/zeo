#!/bin/bash
# fm-compare-v1.sh <dir> - for each <sha>.yaml, compare yq's JSON with our <sha>.ours; prints a tally and a TSV of disagreements.
set -u
d=$1; agree=0; both_refuse=0; we_refuse=0; yq_refuse=0; differ=0
: > $d/disagree.tsv
for y in $d/*.yaml; do
  s=${y%.yaml}; ours=$(cat $s.ours)
  theirs=$(yq -o=json -I=0 '.' "$y" 2>/dev/null); yrc=$?
  if [ $yrc -ne 0 ] || [ -z "$theirs" ]; then
    if [[ $ours == ERR* ]]; then both_refuse=$((both_refuse+1)); else yq_refuse=$((yq_refuse+1)); printf 'YQ-REFUSES\t%s\n' "$(basename $s)" >> $d/disagree.tsv; fi
    continue
  fi
  if [[ $ours == ERR* ]]; then we_refuse=$((we_refuse+1)); printf 'WE-REFUSE\t%s\t%s\n' "$(basename $s)" "$ours" >> $d/disagree.tsv; continue; fi
  a=$(printf '%s' "$ours" | jq -S -c . 2>&1); b=$(printf '%s' "$theirs" | jq -S -c . 2>&1)
  if [ "$a" = "$b" ]; then agree=$((agree+1)); else differ=$((differ+1)); printf 'DIFFER\t%s\n' "$(basename $s)" >> $d/disagree.tsv; fi
done
echo "agree=$agree differ=$differ we_refuse=$we_refuse yq_refuse=$yq_refuse both_refuse=$both_refuse"
