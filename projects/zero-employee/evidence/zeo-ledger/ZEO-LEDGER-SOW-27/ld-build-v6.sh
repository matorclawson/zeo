#!/bin/bash
# ld-build-v6.sh (v6: a source that carries its own legacy_name line keeps it verbatim; which text it is goes in a new source_text field. v5 replaced the elders legacy_name, a field the integrator may not change. v5: R-23 and R-24 carry legacy_name as the list [R-23, R-24], per r1 D5. v4: the binds-class line v3 describes is actually written; v3 ran as v2. v3: adds "binds-class: role" to every file, the class under which the elders own binds values resolve in the pinned validator; the elders binds values are not changed. v2: reads the table with read -d, since bash 3.2 mis-parses a quoted heredoc with apostrophes inside $(...)) - writes the L-D ruling files (RULING-447..467) into <root>/ruling/, per charter rev 3 section 3,
# r1 D5, R-30g step 3 and the elders' r6 (org#734 comment 5836835262). Sources: operator-posted GitHub bodies saved
# byte-exact by fetch-threads-v1.sh, and the three inbox files. Bodies are never edited:
#  - a body with no frontmatter gets a new frontmatter block above it;
#  - a body with its own frontmatter gets only the integrator's fields filled: the "ruling: NNN" line gets the number,
#    "landing_commit: pending" becomes "landing_commit: self", a superseded text's "status:" line becomes SUPERSEDED
#    with superseded_by, and provenance lines are added before its closing ---.
# Every file records the source, who posted it, when, and the sha256 of the source bytes as saved.
# Usage: ld-build-v6.sh <root> [NNN...]   (no numbers = all)
set -euo pipefail
ROOT=${1:?root}; shift
WANT=" ${*:-all} "
L=/Volumes/ZeoWork/tmp/zeo-ledger/ld; IN=/Volumes/ZeoWork/tmp/zeo-ledger/inbox
mkdir -p "$ROOT/ruling"
# nnn | legacy | role | source | slug | created | title (for bodies without frontmatter)
IFS= read -r -d '' TABLE <<'EOF' || true
447|R-17|ruling|5751142579|worker-port-collision-and-ducktyper-consolidation|2026-09-20|The worker port collision, the DuckTyper consolidation question, and what happens in which order
448|R-18|ruling|5751241108|ephemeral-dev-venues-on-the-shared-workstation|2026-09-20|Ephemeral dev venues on the shared workstation: an interim standing rule
450|R-20|ruling|5751660053|no-agent-provisioned-venues-until-the-runtime-owns-them|2026-09-20|No agent-provisioned venues until the runtime owns them
451|R-21|ruling|5754340096|controller-source-discovery-predicate|2026-09-21|The controller's source-discovery predicate
452|R-22|ruling|5778789072|standing-autonomy-for-the-runtime-stream|2026-09-22|Standing autonomy for the runtime stream
453|[R-23, R-24]|ruling|5780531659|carve-out-and-worktree-removal-scope|2026-09-22|R-23 carve-out and R-24 worktree removal scope
454|R-25|ruling|5781043156|one-ops-ledger-in-git-and-hard-lines-as-permission-rules|2026-09-22|One ops ledger in git, and the hard lines written as permission rules
458|R-27|ruling|5788072376|ci-never-waits-forever|2026-09-23|CI never waits forever
459|R-28|ruling|5788415215|a-github-blip-never-needs-a-human-to-restart-ci|2026-09-23|A GitHub blip must never need a human to restart CI
460|R-29|ruling|5792884569|a-held-controller-stays-alive|2026-09-23|A held controller stays alive; clearing the hold is the only act
461|R-30 amendment 1|superseded-1|issue-729|records-have-one-home|2026-09-23|-
461|R-30 amendment 3|ruling|inbox:RULING-NNN-records-have-one-home-R30-amendment-3-2026-09-23.md|records-have-one-home|2026-09-23|-
462|R-31|superseded-0|5793981035|runtime-keeps-itself-running|2026-09-23|-
462|R-31 amendment 1|superseded-1|5795011946|runtime-keeps-itself-running|2026-09-23|-
462|R-31 amendment 2|superseded-2|5801362970|runtime-keeps-itself-running|2026-09-23|-
462|R-31 amendment 3|superseded-3|5802393657|runtime-keeps-itself-running|2026-09-23|-
462|R-31 amendment 4|superseded-4|5802569283|runtime-keeps-itself-running|2026-09-23|-
462|R-31 amendment 5|ruling|5803300862|runtime-keeps-itself-running|2026-09-23|-
463|R-32|ruling|5801129067|streams-run-under-zeo|2026-09-23|-
464|R-33|ruling|inbox:RULING-NNN-briefs-R33-2026-09-23.md|briefs|2026-09-23|-
465|R-34|ruling|5806345918|ci-capacity-is-per-job-and-ephemeral|2026-09-24|-
466|R-35 amendment 1|ruling|5807947313|every-repo-zeo-ready|2026-09-24|-
467|R-36|superseded-0|5822885964|golden-repos|2026-09-24|-
467|R-36 amendment 1|superseded-1|5822889573|golden-repos|2026-09-24|-
467|R-36 amendment 2|superseded-2|5825727479|golden-repos|2026-09-25|-
467|R-36 amendment 3|ruling|5831138042|golden-repos|2026-09-25|-
EOF
n_written=0
while IFS='|' read -r nnn legacy role src slug created title; do
  [ "$WANT" = " all " ] || [[ "$WANT" == *" $nnn "* ]] || continue
  case "$src" in
    inbox:*) f="$IN/${src#inbox:}"; where="the elders' file ${src#inbox:}, delivered to ZEO-LEDGER's inbox by the operator"; by=operator; at=$(stat -f %Sm -t %Y-%m-%dT%H:%M:%SZ "$f");;
    *) f="$L/bodies/$src.md"; t=$(grep -m1 "^$src	" "$L/thread-index.tsv"); by=$(cut -f3 <<<"$t"); at=$(cut -f4 <<<"$t")
       [ "$by" = rodriveracom ] || { echo "REFUSE: $src was posted by $by, not the operator (r6)"; exit 1; }
       thread=$(cut -f2 <<<"$t"); if [[ $src == issue-* ]]; then where="org-zeroemployeeorg#$thread issue body"; else where="org-zeroemployeeorg#$thread comment $src"; fi;;
  esac
  sha=$(shasum -a 256 < "$f" | cut -c1-64)
  case "$role" in
    ruling) out="ruling/RULING-$nnn-$slug.md";;
    superseded-0) out="ruling/RULING-$nnn-$slug-original.md";;
    superseded-*) out="ruling/RULING-$nnn-$slug-amendment-${role#superseded-}.md";;
  esac
  [ -e "$ROOT/$out" ] && { echo "REFUSE: $out exists"; exit 1; }
  prov=$(printf 'source_text: %s\nsource: "%s"\nsource_posted_by: %s\nsource_posted_at: %s\nsource_sha256: %s\nbinds-class: role\nnumbered_by: "zeo-ledger, the integrator (R-30d), charter rev 3 section 3"\n' "$legacy" "$where" "$by" "$at" "$sha")
  if [ "$(head -1 "$f")" = "---" ]; then
    end=$(awk 'NR>1 && /^---$/ {print NR; exit}' "$f")
    [ -n "$end" ] || { echo "REFUSE: $src frontmatter not closed"; exit 1; }
    grep -qE '^ruling: NNN' <(head -n "$end" "$f") || { echo "REFUSE: $src has no 'ruling: NNN' line"; exit 1; }
    {
      head -n $((end-1)) "$f" | awk -v n="$nnn" -v role="$role" '
        /^ruling: NNN/ { print "ruling: " n; next }
        /^landing_commit: pending/ { print "landing_commit: self"; next }
        /^status:/ && role != "ruling" { print "status: SUPERSEDED"; print "superseded_by: " n "   # the complete later text of this ruling, landed beside it (r1 D5)"; next }
        { print }'
      grep -qE '^legacy_name:' <(head -n "$end" "$f") || printf 'legacy_name: %s\n' "$legacy"
      printf '%s\n' "$prov"
      tail -n +"$end" "$f"
    } > "$ROOT/$out"
  else
    {
      printf -- '---\nruling: %s\ntitle: "%s"\nauthority: operator\nscope: org\nstatus: ACTIVE\nsupersedes:\nrequested_by: "the issue-717 elder series, landed under R-30g step 3"\ncreated: %s\nupdated: %s\nlanding_commit: self\nbinds: [zeo-rt]\ngenre: ruling\nlegacy_name: %s\n' "$nnn" "$title" "$created" "$(date -u +%Y-%m-%d)" "$legacy"
      [ "$nnn" = 454 ] && printf 'superseded_in_part_by: "461 (R-30b supersedes R-25 section 2)"\n'
      printf '%s\n---\n\n' "$prov"
      cat "$f"
    } > "$ROOT/$out"
  fi
  # the body below the frontmatter must equal the source's body bytes
  if [ "$(head -1 "$f")" = "---" ]; then
    a=$(tail -n +"$end" "$f" | shasum -a 256 | cut -c1-64); bstart=$(awk 'NR>1 && /^---$/ {print NR; exit}' "$ROOT/$out"); b=$(tail -n +"$bstart" "$ROOT/$out" | shasum -a 256 | cut -c1-64)
  else
    a=$(shasum -a 256 < "$f" | cut -c1-64); bstart=$(awk 'NR>1 && /^---$/ {print NR; exit}' "$ROOT/$out"); b=$(tail -n +$((bstart+2)) "$ROOT/$out" | shasum -a 256 | cut -c1-64)
  fi
  [ "$a" = "$b" ] || { echo "REFUSE: body of $out differs from its source"; exit 1; }
  echo "$out  <- $legacy  ($src, sha ${sha:0:8})"
  n_written=$((n_written+1))
done <<<"$TABLE"
echo "written: $n_written"
