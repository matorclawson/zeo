#!/bin/bash
# charters-build-v2.sh (v2: adds project: and requested_by: where the delivered frontmatter lacks them, the two fields the pinned validator requires, leaving every delivered line as it is; the ZBS rev 3 slug no longer contains "sow-NN", which the validator read as a SOW number) - lands the delivered stream charters as SOW-01 in each stream's own sow directory
# (charter rev 3 section 3, R-32b; elders' r6: operator-posted GitHub copies and inbox files only). Byte-identical:
# an inbox file lands as it is; a GitHub body lands with the one trailing newline the elders' files carry
# (SOW-26 channel-proof.txt). Usage: charters-build-v2.sh <root>
set -euo pipefail
ROOT=${1:?root}; L=/Volumes/ZeoWork/tmp/zeo-ledger/ld; IN=/Volumes/ZeoWork/tmp/zeo-ledger/inbox
while IFS='|' read -r src dest; do
  [ -z "$src" ] && continue
  mkdir -p "$ROOT/$(dirname "$dest")"; [ -e "$ROOT/$dest" ] && { echo "REFUSE: $dest exists"; exit 1; }
  case "$src" in
    inbox:*) cp "$IN/${src#inbox:}" "$ROOT/$dest";;
    *) by=$(grep -m1 "^$src	" "$L/thread-index.tsv" | cut -f3); [ "$by" = rodriveracom ] || { echo "REFUSE: $src posted by $by"; exit 1; }
       { cat "$L/bodies/$src.md"; printf '\n'; } > "$ROOT/$dest";;
  esac
  proj=$(echo "$dest" | cut -d/ -f2); f="$ROOT/$dest"; end=$(awk 'NR>1 && /^---$/ {print NR; exit}' "$f")
  add=""; head -n "$end" "$f" | grep -q "^project:" || add="${add}project: $proj\n"
  case "$src" in inbox:*) rq="the elders' charter file ${src#inbox:}, delivered to ZEO-LEDGER's inbox by the operator";; *) rq="the elders' charter, posted by the operator as org-zeroemployeeorg comment $src";; esac
  head -n "$end" "$f" | grep -q "^requested_by:" || add="${add}requested_by: \"$rq; landed by ZEO-LEDGER under charter rev 3 section 3\"\n"
  if [ -n "$add" ]; then { head -n $((end-1)) "$f"; printf "$add"; tail -n +"$end" "$f"; } > "$f.new" && mv "$f.new" "$f"; fi
  echo "$dest  <- $src  sha256 $(shasum -a 256 < "$ROOT/$dest" | cut -c1-16)"
done <<'TABLE'
inbox:ZEO-LEDGER-SOW-01-charter-2026-09-23.md|projects/zero-employee/sow/zeo-ledger/ZEO-LEDGER-SOW-01-charter-org-repo-keeper.md
inbox:ZEO-LEDGER-SOW-01-charter-rev2-2026-09-23.md|projects/zero-employee/sow/zeo-ledger/ZEO-LEDGER-SOW-01-charter-github-issue-backlog.md
5831168366|projects/zero-employee/sow/zeo-ledger/ZEO-LEDGER-SOW-01-charter-rulings-strays-and-records-fork.md
5807472116|projects/pomar/sow/pomar/POMAR-SOW-01-charter-isolated-micro-vm-execution.md
5831239686|projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-01-charter-studio-classes-and-visuals-library.md
5832233359|projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-01-charter-katex-trust-and-astro.md
TABLE
