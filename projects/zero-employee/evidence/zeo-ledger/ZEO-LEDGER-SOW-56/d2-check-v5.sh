#!/bin/bash
# d2-check-v5.sh - (v5: the zeo-ledger lane also admits ruling/RULING-469-*, R-42 amendment 1 under its own number, per the elders note of 2026-10-01 (org 734 comment 5942397930, item 2); nothing else changes. v4: the zeo-ledger lane also admits ruling/RULING-468-*, the number elders note r13 section 2 has ZEO-LEDGER file R-42 and its amendment 1 under; nothing else changes. v3: elders r8. PERMITTED_MODS=<file of paths> admits modifications only when the set of modified paths equals that file exactly, the one permitted in-place edit of Q-R7; every lane gains projects/<own project>/design/ per Q-L2. v2: SHA256SUMS paths written as ./file are normalised; a touched evidence dir without SHA256SUMS is a warning, as in the 09-25 run, which checked only the sums that exist; schema is checked on the whole merge candidate by the build, so it is dropped here. v1 read ./file as a missing file and refused.) the per-branch D2 checks of the daily integration (elders' review r1 D2 as amended by r1 to r4,
# charter rev 3 section 2), on local objects: each head diffed against its own merge base with main.
#   lane (binding <p> and <s>, plus the named config file), add-only (deletions only by an elder manifest),
#   schema (pinned zeo --commit-check on added SOW and ruling markdown), SHA256SUMS in each touched evidence dir,
#   credentials (concrete formats; hits are listed by path only), and the 1 MB limit on added files.
# The 09-25 run did these by hand; this script is the same checks, saved. Exit 0 = the branch may merge today.
# Usage: [PERMITTED_MODS=file] d2-check-v3.sh <stream> <head-sha> <main-sha> <out-dir>
set -uo pipefail
S=$1; H=$2; M=$3; O=$4
GD=/Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate; V=/Volumes/ZeoWork/tmp/zeo-ledger/zeo-pinned-v1.sh
cd "$GD" || exit 2
mkdir -p "$O"; OUT="$O/checks-$S.txt"; W="$O/files-$S"; mkdir -p "$W"
case "$S" in
  zeo-ledger) LANE='^(projects/zero-employee/design/|projects/zero-employee/(sow|evidence)/zeo-ledger/|projects/[^/]+/imported/|learnings/zeo-ledger/|ruling/RULING-(44[7-9]|45[0-9]|46[0-9])-[a-z0-9-]+\.md$|projects/pomar/sow/pomar/POMAR-SOW-01-charter-[a-z0-9-]+\.md$|projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-01-charter-[a-z0-9-]+\.md$)';;
  zeo-rt) LANE='^(projects/zero-employee/design/|projects/zero-employee/(sow|evidence|briefs)/zeo-rt/|projects/zero-employee/briefs/|learnings/zeo-rt/)';;
  zbs) LANE='^(projects/zeobroadcastingstudio/design/|projects/zeobroadcastingstudio/(sow|evidence)/zbs/|projects/zeobroadcastingstudio/briefs/|learnings/zbs/)';;
  zeoapp) LANE='^(projects/zeoapp/design/|projects/zeoapp/(sow|evidence)/zeoapp/|projects/zeoapp/briefs/|learnings/zeoapp/)';;
  pomar) LANE='^(projects/pomar/design/|projects/pomar/(sow|evidence)/pomar/|projects/pomar/briefs/|projects/pomar/config/hygiene-denylist\.txt$|learnings/pomar/)';;
  *) echo "REFUSE: no lane for $S"; exit 2;;
esac
B=$(git merge-base "$M" "$H") || { echo "REFUSE: no merge base"; exit 2; }
git diff --no-renames --name-status "$B" "$H" > "$O/diff-$S.tsv"
fail=0
{
echo "stream $S head $H base $B main $M"
echo "## changed: $(wc -l < "$O/diff-$S.tsv" | tr -d ' ') ($(awk '$1=="A"' "$O/diff-$S.tsv" | wc -l | tr -d ' ') added)"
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
