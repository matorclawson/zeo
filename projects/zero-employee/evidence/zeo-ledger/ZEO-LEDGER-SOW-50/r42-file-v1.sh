#!/bin/bash
# r42-file-v1.sh - files R-42 and R-42 amendment 1 as RULING-468 under L-D (elders' note r13 §2, org#734 5919718150):
# the base text and the amendment, each unchanged, beside the operator's adoption decision (729 5858458715), his
# clarifications (729 5859364470) and adviser note r33 (729 5858442773), which are saved byte-exact as evidence.
# The same transformation as ld-build-v6: only the integrator's fields are filled. The "ruling: NNN" line gets 468;
# legacy_name is kept; provenance lines go before the closing ---. status stays as written (DRAFT): r13 §2 says the
# adoption is recorded beside the text as a separate fact, never by editing it. The amendment amends R-42 in part and
# stays in force beside it, so neither is marked superseded.
# Usage: r42-file-v1.sh <records-root> <evidence-dir-in-repo>
set -euo pipefail
ROOT=$1; EV=$2; SRC=/Volumes/ZeoWork/tmp/zeo-ledger/r42-sources
N=468; SLUG=recover-forward-architect-and-messaging
ADOPT="adopted_by: \"the operator's decision of 2026-09-27 18:14Z, org-zeroemployeeorg#729 comment 5858458715, saved byte-exact at $EV/operator-decision-5858458715.md.txt\""
CLAR="clarified_by: \"the operator's clarifications of 2026-09-27 20:03Z, org-zeroemployeeorg#729 comment 5859364470, saved at $EV/operator-clarifications-5859364470.md.txt; adviser note r33 §4, 729 comment 5858442773, saved at $EV/adviser-note-r33-5858442773.md.txt\""
file_one() { # <comment-id> <out> <legacy> <extra-sha-line>
  local c=$1 out=$2 legacy=$3 extra=$4 f="$SRC/c$1.md" j="$SRC/c$1.json"
  [ -e "$ROOT/$out" ] && { echo "REFUSE: $out exists"; exit 1; }
  [ "$(jq -r .user.login "$j")" = rodriveracom ] || { echo "REFUSE: $c not posted by the operator"; exit 1; }
  local at thread sha end
  at=$(jq -r .created_at "$j"); thread=$(jq -r '.html_url|split("#")[0]|split("/")[-1]' "$j"); sha=$(shasum -a 256 < "$f" | cut -c1-64)
  [ "$(head -1 "$f")" = "---" ] || { echo "REFUSE: $c has no frontmatter"; exit 1; }
  end=$(awk 'NR>1 && /^---$/ {print NR; exit}' "$f"); [ -n "$end" ] || { echo "REFUSE: $c frontmatter not closed"; exit 1; }
  [ "$(head -n "$end" "$f" | grep -c '^ruling: NNN')" = 1 ] || { echo "REFUSE: $c needs exactly one 'ruling: NNN' line"; exit 1; }
  {
    head -n $((end-1)) "$f" | awk -v n="$N" '/^ruling: NNN/ { print "ruling: " n; next } { print }'
    printf 'source_text: %s\nsource: "org-zeroemployeeorg#%s comment %s"\nsource_posted_by: rodriveracom\nsource_posted_at: %s\nsource_sha256: %s\n' "$legacy" "$thread" "$c" "$at" "$sha"
    [ -n "$extra" ] && printf '%s\n' "$extra"
    printf 'binds-class: role\nnumbered_by: "zeo-ledger, the integrator (R-30d), elders note r13 section 2"\n%s\n%s\n' "$ADOPT" "$CLAR"
    tail -n +"$end" "$f"
  } > "$ROOT/$out"
  echo "wrote $out ($(wc -c < "$ROOT/$out" | tr -d ' ') bytes) from $c sha $sha"
}
file_one 5919722672 "ruling/RULING-$N-$SLUG.md" "R-42" 'source_file_sha256: ce92857b36c1959d22812582ebdaa880a71381ff6509e288fcab477ed7d13c64   # the elders file, 13668 bytes; the posted body is the same bytes less one trailing newline (r13 section 2)'
file_one 5858073649 "ruling/RULING-$N-$SLUG-amendment-1.md" "R-42 amendment 1" ''
mkdir -p "$ROOT/$EV"
cp "$SRC/c5858458715.md" "$ROOT/$EV/operator-decision-5858458715.md.txt"
cp "$SRC/c5859364470.md" "$ROOT/$EV/operator-clarifications-5859364470.md.txt"
cp "$SRC/c5858442773.md" "$ROOT/$EV/adviser-note-r33-5858442773.md.txt"
(cd "$ROOT/$EV" && shasum -a 256 *.md.txt > SHA256SUMS)
echo "evidence: $EV"
