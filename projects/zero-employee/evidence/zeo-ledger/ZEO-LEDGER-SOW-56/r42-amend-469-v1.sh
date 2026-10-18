#!/bin/bash
# r42-amend-469-v1.sh - refiles R-42 amendment 1 as RULING-469 (elders' note, org #734 comment 5942397930, item 2:
# "A - RULING-469 with amends: RULING-468 ... Preserve the amendment's original text unchanged; distinguish filing
# metadata from the original text"), after ZEO-LEDGER verified 468 is the filed R-42 and 469 is unallocated
# (ZEO-LEDGER-SOW-56). The same transformation as r42-file-v1.sh: only the "ruling: NNN" line is filled (469); the
# original amends: line is left exactly as written; filing metadata goes in separate provenance lines, including
# filed_amends: RULING-468. The 468 copy of the amendment is removed from the records branch (it never reached main).
# Usage: r42-amend-469-v1.sh <records-root> <evidence-dir-in-repo>
set -euo pipefail
ROOT=$1; EV=$2; SRC=/Volumes/ZeoWork/tmp/zeo-ledger/r42-sources
C=5858073649; f="$SRC/c$C.md"; j="$SRC/c$C.json"
OUT="ruling/RULING-469-recover-forward-architect-and-messaging-amendment-1.md"
OLD="ruling/RULING-468-recover-forward-architect-and-messaging-amendment-1.md"
[ -e "$ROOT/$OUT" ] && { echo "REFUSE: $OUT exists"; exit 1; }
[ "$(jq -r .user.login "$j")" = rodriveracom ] || { echo "REFUSE: not posted by the operator"; exit 1; }
at=$(jq -r .created_at "$j"); sha=$(shasum -a 256 < "$f" | cut -c1-64)
end=$(awk 'NR>1 && /^---$/ {print NR; exit}' "$f"); [ -n "$end" ] || { echo "REFUSE: frontmatter not closed"; exit 1; }
[ "$(head -n "$end" "$f" | grep -c '^ruling: NNN')" = 1 ] || { echo "REFUSE: needs exactly one ruling: NNN line"; exit 1; }
{
  head -n $((end-1)) "$f" | awk '/^ruling: NNN/ { print "ruling: 469"; next } { print }'
  printf 'source_text: R-42 amendment 1\nsource: "org-zeroemployeeorg#729 comment %s"\nsource_posted_by: rodriveracom\nsource_posted_at: %s\nsource_sha256: %s\n' "$C" "$at" "$sha"
  printf 'filed_amends: RULING-468   # filing metadata: the original amends: line above is kept as written\n'
  printf 'binds-class: role\nnumbered_by: "zeo-ledger, the integrator (R-30d), on the elders note of 2026-10-01, org #734 comment 5942397930, item 2: its own number because the corpus gate allows one live ruling per number"\n'
  printf 'adopted_by: "the operator'"'"'s decision of 2026-09-27 18:14Z, org-zeroemployeeorg#729 comment 5858458715, saved byte-exact at %s/operator-decision-5858458715.md.txt"\n' "projects/zero-employee/evidence/zeo-ledger/ZEO-LEDGER-SOW-50"
  tail -n +"$end" "$f"
} > "$ROOT/$OUT"
echo "wrote $OUT ($(wc -c < "$ROOT/$OUT" | tr -d ' ') bytes) from $C sha $sha"
