#!/bin/bash
# mark-integrator-fields-v2.sh - (v2: keys are extracted with awk; v1 used a sed form BSD sed rejects, and stopped before writing anything) elders' review r7 section 2 (org#734 comment 5843271658): every file ZEO-LEDGER landed in
# L-D gets integrator_fields, listing exactly the frontmatter keys ZEO-LEDGER added or changed. The list is computed:
# a key is listed when its line in the landed frontmatter is not a line of the source's frontmatter. Files whose source
# had no frontmatter (the #717 posts) get "integrator_fields: all" and "frontmatter_status: proposed". R-20 (450) binds
# becomes [all-seats] with narrowed_by: 463 (R-32d), per r7. Only frontmatter changes; the body is checked unchanged.
# Writes the manifest (path, before sha256, after sha256, integrator_fields) to stdout.
# Usage: mark-integrator-fields-v2.sh <worktree>
set -euo pipefail
WT=${1:?worktree}; cd "$WT"
L=/Volumes/ZeoWork/tmp/zeo-ledger/ld; IN=/Volumes/ZeoWork/tmp/zeo-ledger/inbox
fm_end() { awk 'NR>1 && /^---$/ {print NR; exit}' "$1"; }
src_of() {  # landed path -> source file (as delivered bytes)
  local p=$1 s
  s=$(awk -F'\t' -v p="$p" '$3==p {print $5; exit}' projects/zero-employee/evidence/zeo-ledger/ZEO-LEDGER-SOW-27/ld-index.tsv)
  if [ -z "$s" ]; then s=$(awk -F'\t' -v p="$p" '$1==p {print $2; exit}' projects/zero-employee/evidence/zeo-ledger/ZEO-LEDGER-SOW-30/charters-index.tsv); fi
  case "$s" in
    "the elders' file "*) f=${s#the elders\' file }; echo "$IN/${f%%,*}";;
    inbox:*) echo "$IN/${s#inbox:}";;
    *"issue body") echo "$L/bodies/issue-$(sed -E 's/.*#([0-9]+) issue body/\1/' <<<"$s").md";;
    *comment\ *) echo "$L/bodies/${s##* }.md";;
    [0-9]*) echo "$L/bodies/$s.md";;
    *) echo "";;
  esac
}
printf 'path\tbefore_sha256\tafter_sha256\tintegrator_fields\n'
for p in $(ls ruling/RULING-44[7-9]-*.md ruling/RULING-45[0-9]-*.md ruling/RULING-46[0-7]-*.md projects/zero-employee/sow/zeo-ledger/ZEO-LEDGER-SOW-01-*.md projects/pomar/sow/pomar/POMAR-SOW-01-*.md projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-01-*.md); do
  grep -q '^integrator_fields:' "$p" && { echo "REFUSE: $p already marked" >&2; exit 1; }
  before=$(shasum -a 256 < "$p" | cut -c1-64); e=$(fm_end "$p"); body_before=$(tail -n +"$e" "$p" | shasum -a 256 | cut -c1-64)
  src=$(src_of "$p"); [ -n "$src" ] && [ -f "$src" ] || { echo "REFUSE: no source for $p" >&2; exit 1; }
  tmp=$(mktemp)
  if [ "$(head -1 "$src")" = "---" ]; then
    se=$(fm_end "$src"); head -n "$se" "$src" > "$tmp.srcfm"
    keys=$(head -n $((e-1)) "$p" | tail -n +2 | while IFS= read -r line; do grep -qxF -- "$line" "$tmp.srcfm" || awk -F: '/^[A-Za-z_][A-Za-z0-9_-]*:/ {print $1}' <<<"$line"; done | awk '!s[$0]++' | paste -sd, - | sed 's/,/, /g')
    { head -n $((e-1)) "$p"; printf 'integrator_fields: [%s]\n' "$keys"; tail -n +"$e" "$p"; } > "$tmp"; fields="[$keys]"
  else
    { head -n $((e-1)) "$p" | if [[ $p == ruling/RULING-450-* ]]; then sed 's/^binds: \[zeo-rt\]$/binds: [all-seats]\nnarrowed_by: "463 (R-32d)"/'; else cat; fi
      printf 'integrator_fields: all\nfrontmatter_status: proposed\n'; tail -n +"$e" "$p"; } > "$tmp"; fields="all (proposed)"
  fi
  e2=$(fm_end "$tmp"); body_after=$(tail -n +"$e2" "$tmp" | shasum -a 256 | cut -c1-64)
  [ "$body_before" = "$body_after" ] || { echo "REFUSE: body of $p would change" >&2; exit 1; }
  mv "$tmp" "$p"
  printf '%s\t%s\t%s\t%s\n' "$p" "$before" "$(shasum -a 256 < "$p" | cut -c1-64)" "$fields"
done
