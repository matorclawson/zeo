#!/usr/bin/env bash
# d2-check-v12.sh - (v12: adds the zeocore lane, projects/zeocore/design/, projects/zeocore/(sow|evidence)/zeocore/, projects/zeocore/briefs/ and learnings/zeocore/, for records/zeocore, which the zeocore seat pushed under r14 section 1 and asked for by mailbox msg-zeocore-20261009T053504Z-5c4b0b, the same basis as v7's zeoconnect lane; the older projects/zeocore/sow/<stream>/ paths are not in it. Otherwise v11.)
# d2-check-v11.sh - (v11: the zeocreator and zeonewsroom lanes gain projects/<own project>/design/, which the elders' r8 Q-L2 gives every lane and v9 left out; found when records/zeonewsroom 5607bf39 placed its joint proposal outside its lane, ZEO-LEDGER-SOW-88. Otherwise v10.)
# d2-check-v10.sh - (v10: a deletion rule, elders' note r17 Q1, org 734 6073629179: "a D2 rule that admits a deletion only when its manifest is named in an operator-merged PR". A head that deletes needs DELETION_MANIFEST_PATH, the manifest's path in main, and MANIFEST_PR, the PR number. D2 reads the manifest from <main-sha>, then through gh-ledger-v10 checks that the PR is merged, that rodriveracom merged it, and that its body names the manifest's sha256; then deletion-manifest-check-v1.sh binds every deleted path to its blob id at the merge base, with the successor already there. Admitted deletions leave the add-only and lane checks; any other deletion still refuses. No deleted blob is read. Otherwise v9.)
# d2-check-v9.sh - (v9: adds the zeocreator and zeonewsroom lanes, each seat's own sow and evidence dirs and learnings, for records/zeocreator and records/zeonewsroom, approved by council rulings org 795 6069754402 C8 and org 796 6069740644 N5. Otherwise v8.)
# d2-check-v8.sh - (v8: adds the pomar-cc lane, projects/pomar/(sow|evidence)/pomar-cc/ and learnings/pomar-cc/; v7 had none, so records/pomar-cc was merged in integrations 1 and 2 of 2026-10-08 without a saved D2 result. Otherwise v7.)
# d2-check-v7.sh - (v7: adds the zeoconnect lane, projects/zeoconnect/{design,briefs}/, its seat SOW dir and its flat evidence dir, for its own add-only branch, which the zeoconnect seat pushed under r14 §1 (org 734 6062440662); states its shell, per elders r15; nothing else changes.) v6 header follows.
# d2-check-v6.sh - (v6: validator zeo-pinned-v2.sh, the qualified 4c17a09b runtime; adds the ducktyper lane projects/ducktyper/ for its relocated evidence, which the operator directed into the org on 2026-10-08, ZEO-LEDGER-SOW-72; the 1 MB limit still reports, and its hits are the operator-directed exception recorded there. v5: the zeo-ledger lane also admits ruling/RULING-469-*, R-42 amendment 1 under its own number, per the elders note of 2026-10-01 (org 734 comment 5942397930, item 2); nothing else changes. v4: the zeo-ledger lane also admits ruling/RULING-468-*, the number elders note r13 section 2 has ZEO-LEDGER file R-42 and its amendment 1 under; nothing else changes. v3: elders r8. PERMITTED_MODS=<file of paths> admits modifications only when the set of modified paths equals that file exactly, the one permitted in-place edit of Q-R7; every lane gains projects/<own project>/design/ per Q-L2. v2: SHA256SUMS paths written as ./file are normalised; a touched evidence dir without SHA256SUMS is a warning, as in the 09-25 run, which checked only the sums that exist; schema is checked on the whole merge candidate by the build, so it is dropped here. v1 read ./file as a missing file and refused.) the per-branch D2 checks of the daily integration (elders' review r1 D2 as amended by r1 to r4,
# charter rev 3 section 2), on local objects: each head diffed against its own merge base with main.
#   lane (binding <p> and <s>, plus the named config file), add-only (deletions only by an elder manifest),
#   schema (pinned zeo --commit-check on added SOW and ruling markdown), SHA256SUMS in each touched evidence dir,
#   credentials (concrete formats; hits are listed by path only), and the 1 MB limit on added files.
# The 09-25 run did these by hand; this script is the same checks, saved. Exit 0 = the branch may merge today.
# Usage: [PERMITTED_MODS=file] d2-check-v3.sh <stream> <head-sha> <main-sha> <out-dir>
set -uo pipefail
S=$1; H=$2; M=$3; O=$4
# v10: the out-dir must be absolute; D2 changes into the integration clone, and on 2026-10-09 a relative out-dir wrote its logs there.
case "$O" in /*) ;; *) echo "REFUSE: out-dir $O is not absolute"; exit 2;; esac
GD=/Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate; V=/Volumes/ZeoWork/tmp/zeo-ledger/zeo-pinned-v2.sh
cd "$GD" || exit 2
mkdir -p "$O"; OUT="$O/checks-$S.txt"; W="$O/files-$S"; mkdir -p "$W"
case "$S" in
  zeo-ledger) LANE='^(projects/zero-employee/design/|projects/zero-employee/(sow|evidence)/zeo-ledger/|projects/[^/]+/imported/|learnings/zeo-ledger/|ruling/RULING-(44[7-9]|45[0-9]|46[0-9])-[a-z0-9-]+\.md$|projects/pomar/sow/pomar/POMAR-SOW-01-charter-[a-z0-9-]+\.md$|projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-01-charter-[a-z0-9-]+\.md$)';;
  zeo-rt) LANE='^(projects/zero-employee/design/|projects/zero-employee/(sow|evidence|briefs)/zeo-rt/|projects/zero-employee/briefs/|learnings/zeo-rt/)';;
  zbs) LANE='^(projects/zeobroadcastingstudio/design/|projects/zeobroadcastingstudio/(sow|evidence)/zbs/|projects/zeobroadcastingstudio/briefs/|learnings/zbs/)';;
  zeoapp) LANE='^(projects/zeoapp/design/|projects/zeoapp/(sow|evidence)/zeoapp/|projects/zeoapp/briefs/|learnings/zeoapp/)';;
  pomar) LANE='^(projects/pomar/design/|projects/pomar/(sow|evidence)/pomar/|projects/pomar/briefs/|projects/pomar/config/hygiene-denylist\.txt$|learnings/pomar/)';;
  pomar-cc) LANE='^(projects/pomar/(sow|evidence)/pomar-cc/|learnings/pomar-cc/)';;
  zeocreator) LANE='^(projects/zeocreator/design/|projects/zeocreator/(sow|evidence)/zeocreator/|learnings/zeocreator/)';;
  zeonewsroom) LANE='^(projects/zeonewsroom/design/|projects/zeonewsroom/(sow|evidence)/zeonewsroom/|learnings/zeonewsroom/)';;
  ducktyper) LANE='^projects/ducktyper/(sow|evidence|design)/';;
  zeocore) LANE='^(projects/zeocore/design/|projects/zeocore/(sow|evidence)/zeocore/|projects/zeocore/briefs/|learnings/zeocore/)';;
  zeoconnect) LANE='^(projects/zeoconnect/(design|briefs)/|projects/zeoconnect/sow/zeoconnect-seat/|projects/zeoconnect/evidence/|learnings/zeoconnect/)';;
  *) echo "REFUSE: no lane for $S"; exit 2;;
esac
B=$(git merge-base "$M" "$H") || { echo "REFUSE: no merge base"; exit 2; }
git diff --no-renames --name-status "$B" "$H" > "$O/diff-$S.tsv"
fail=0
# v10: admit manifest-bound deletions, then run the other checks on the rest of the diff.
DELNOTE=none
if awk -F"\t" '$1=="D"' "$O/diff-$S.tsv" | grep -q .; then
  if [ -n "${DELETION_MANIFEST_PATH:-}" ] && [[ "${MANIFEST_PR:-}" =~ ^[0-9]+$ ]] && git cat-file blob "$M:$DELETION_MANIFEST_PATH" > "$O/manifest-$S.tsv" 2>/dev/null; then
    MSHA=$(shasum -a 256 < "$O/manifest-$S.tsv" | cut -c1-64)
    PRF=$(bash /Volumes/ZeoWork/tmp/zeo-ledger/gh-ledger-v10.sh api "repos/rodriveracom/org-zeroemployeeorg/pulls/$MANIFEST_PR" --jq '[(.merged_at != null), .merged_by.login, .body] | @json' 2>/dev/null)
    PM=$(jq -r '.[0]' <<<"$PRF" 2>/dev/null); PB=$(jq -r '.[1]' <<<"$PRF" 2>/dev/null)
    if [ "$PM" = true ] && [ "$PB" = rodriveracom ] && jq -r '.[2]' <<<"$PRF" | grep -qF "$MSHA" && bash /Volumes/ZeoWork/tmp/zeo-ledger/deletion-manifest-check-v1.sh "$GD" "$B" "$H" "$O/manifest-$S.tsv" > "$O/deletions-$S.txt" 2>&1; then
      DELNOTE="admitted: $(awk -F"\t" '$1=="D"' "$O/diff-$S.tsv" | wc -l | tr -d ' ') paths, manifest $DELETION_MANIFEST_PATH sha256 $MSHA, named in PR $MANIFEST_PR merged by $PB; blob ids bound (deletions-$S.txt)"
      cp "$O/diff-$S.tsv" "$O/diff-all-$S.tsv"; awk -F"\t" '$1!="D"' "$O/diff-all-$S.tsv" > "$O/diff-eff-$S.tsv"; cp "$O/diff-eff-$S.tsv" "$O/diff-$S.tsv"
    else fail=1; DELNOTE="REFUSED: PR $MANIFEST_PR merged=$PM by=$PB, or its body lacks sha256 $MSHA, or the blob-id check failed (deletions-$S.txt)"; fi
  else fail=1; DELNOTE="REFUSED: the head deletes; DELETION_MANIFEST_PATH in main and MANIFEST_PR are required"; fi
fi
{
echo "stream $S head $H base $B main $M"
echo "## changed: $(wc -l < "$O/diff-$S.tsv" | tr -d ' ') ($(awk '$1=="A"' "$O/diff-$S.tsv" | wc -l | tr -d ' ') added)"
echo "## deletions: $DELNOTE"
echo "## not add-only:"; awk '$1!="A"' "$O/diff-$S.tsv" > "$O/nonadd-$S.tsv"
if [ ! -s "$O/nonadd-$S.tsv" ]; then echo none
elif [ -n "${PERMITTED_MODS:-}" ] && ! awk '$1!="M"' "$O/nonadd-$S.tsv" | grep -q . && diff <(cut -f2 "$O/nonadd-$S.tsv" | sort) <(sort "$PERMITTED_MODS") >/dev/null; then echo "only the permitted in-place edit: $(wc -l < "$O/nonadd-$S.tsv" | tr -d ' ') paths, equal to $PERMITTED_MODS (sha256 $(shasum -a 256 < "$PERMITTED_MODS" | cut -c1-16))"
else cat "$O/nonadd-$S.tsv" >&2; cat "$O/nonadd-$S.tsv"; fail=1; fi
echo "## lane outside:"; n=$(cut -f2 "$O/diff-$S.tsv" | grep -vE "$LANE" | tee /dev/stderr | wc -l | tr -d ' '); [ "$n" = 0 ] && echo none || fail=1
echo "## schema: on the merge candidate (see corpus-and-schema.txt)"
echo "## SHA256SUMS in evidence dirs"
for d in $(awk '$1=="A"{print $2}' "$O/diff-$S.tsv" | grep -E '/evidence/[^/]+/[^/]+/' | awk -F/ '{print $1"/"$2"/"$3"/"$4"/"$5}' | sort -u); do
  if git cat-file -e "$H:$d/SHA256SUMS" 2>/dev/null; then
    bad=0; while read -r sum f; do f=${f#\*}; f=${f#./}; got=$(git cat-file blob "$H:$d/$f" 2>/dev/null | shasum -a 256 | cut -c1-64); [ "$got" = "$sum" ] || bad=$((bad+1)); done < <(git cat-file blob "$H:$d/SHA256SUMS")
    echo "not-ok=$bad  $d/SHA256SUMS"; [ $bad = 0 ] || fail=1
  else echo "WARN no SHA256SUMS in $d"; fi
done
echo "## credentials (paths only)"
awk '$1=="A"{print $2}' "$O/diff-$S.tsv" | while read -r p; do git cat-file blob "$H:$p" | grep -qE '(gh[pousr]_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|BEGIN [A-Z ]*PRIVATE KEY|\bsk-[A-Za-z0-9]{20,}|xox[baprs]-[A-Za-z0-9-]{10,})' && echo "HIT $p"; done | tee "$O/cred-$S.txt"
[ -s "$O/cred-$S.txt" ] && fail=1
echo "(end)"
echo "## over 1 MB"
awk '$1=="A"{print $2}' "$O/diff-$S.tsv" | while read -r p; do sz=$(git cat-file -s "$H:$p"); [ "$sz" -gt 1048576 ] && echo "$sz $p"; done | tee "$O/big-$S.txt"
[ -s "$O/big-$S.txt" ] && fail=1
echo "(end)"
echo "## result: $([ $fail = 0 ] && echo PASS || echo REFUSE)"
} > "$OUT" 2>"$O/stderr-$S.txt"
cat "$OUT" | grep -E '^## (changed|result)'
exit $fail
