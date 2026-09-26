#!/bin/bash
# verify-r7-edit-v1.sh - elders' review r8 Q-R7 (org#734 comment 5849514642): the one permitted in-place frontmatter edit.
# For each file of the r7 manifest, between <before-commit> and <after-commit>:
#   1. every removed line is R-20's old "binds: [zeo-rt]" (file 450 only), and every added line is integrator_fields,
#      frontmatter_status: proposed, or, on 450 only, "binds: [all-seats]" / narrowed_by;
#   2. the body below the frontmatter is byte-identical before and after;
#   3. that body matches the source: for a #717 post (no source frontmatter) the sha256 of the body equals source_sha256;
#      for a source with its own frontmatter, the body equals the source's body below its frontmatter, and the source file's
#      sha256 equals source_sha256 (charters carry no source_sha256; their source is checked from charters-index.tsv).
# Usage: verify-r7-edit-v1.sh <worktree> <before> <after>
set -uo pipefail
WT=$1; A=$2; Z=$3; cd "$WT"
L=/Volumes/ZeoWork/tmp/zeo-ledger/ld; IN=/Volumes/ZeoWork/tmp/zeo-ledger/inbox
fm_end_of() { awk 'NR>1 && /^---$/ {print NR; exit}'; }
ok=0; bad=0
for p in $(tail -n +2 "$L/r7-manifest.tsv" | cut -f1); do
  errs=""
  rem=$(git diff -U0 "$A" "$Z" -- "$p" | grep -E '^-[^-]' | sed 's/^-//')
  add=$(git diff -U0 "$A" "$Z" -- "$p" | grep -E '^\+[^+]' | sed 's/^+//')
  while IFS= read -r l; do [ -z "$l" ] && continue
    if [[ $p == ruling/RULING-450-* && "$l" == "binds: [zeo-rt]" ]]; then :; else errs="$errs removed:[$l]"; fi; done <<<"$rem"
  while IFS= read -r l; do [ -z "$l" ] && continue
    case "$l" in "integrator_fields: "*|"frontmatter_status: proposed") ;;
      "binds: [all-seats]"|'narrowed_by: "463 (R-32d)"') [[ $p == ruling/RULING-450-* ]] || errs="$errs added:[$l]";;
      *) errs="$errs added:[$l]";; esac; done <<<"$add"
  eb=$(git show "$A:$p" | fm_end_of); ea=$(git show "$Z:$p" | fm_end_of)
  hb=$(git show "$A:$p" | tail -n +"$eb" | shasum -a 256 | cut -c1-64); ha=$(git show "$Z:$p" | tail -n +"$ea" | shasum -a 256 | cut -c1-64)
  [ "$hb" = "$ha" ] || errs="$errs body-changed"
  src_sha=$(git show "$Z:$p" | sed -n 's/^source_sha256: //p' | head -1)
  if [ -n "$src_sha" ]; then
    src_text=$(git show "$Z:$p" | sed -n 's/^source: //p' | head -1 | tr -d '"')
    case "$src_text" in
      "the elders' file "*) f=${src_text#the elders\' file }; sf="$IN/${f%%,*}";;
      *"issue body") sf="$L/bodies/issue-$(sed -E 's/.*#([0-9]+) issue body/\1/' <<<"$src_text").md";;
      *) sf="$L/bodies/${src_text##* }.md";;
    esac
    [ "$(shasum -a 256 < "$sf" | cut -c1-64)" = "$src_sha" ] || errs="$errs source-sha-mismatch"
    if [ "$(head -1 "$sf")" = "---" ]; then se=$(fm_end_of < "$sf"); [ "$(tail -n +"$se" "$sf" | shasum -a 256 | cut -c1-64)" = "$ha" ] || errs="$errs body-not-source"
    else [ "$(git show "$Z:$p" | tail -n +$((ea+2)) | shasum -a 256 | cut -c1-64)" = "$src_sha" ] || errs="$errs body-not-source"; fi
  else
    [[ $p == */sow/* ]] || errs="$errs no-source_sha256"
  fi
  if [ -z "$errs" ]; then ok=$((ok+1)); else bad=$((bad+1)); echo "FAIL $p:$errs"; fi
done
echo "r7 edit verified: $ok ok, $bad failed"; [ $bad = 0 ]
