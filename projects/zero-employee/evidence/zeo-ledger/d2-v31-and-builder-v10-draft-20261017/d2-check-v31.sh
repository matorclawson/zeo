#!/usr/bin/env bash
# d2-check-v31.sh - (v31 DRAFT, nothing installed, on the council review of v30, zc-ldg-d2-v30-cd14-v1: CHANGES, one P1 and three P2s; v30 is not edited. v31 vs v30: (1) the approved pin sha256 (the Architect's foreign-mint-carry21.json at a2a1b625, ruling msg-architect-20261017T045203Z-4eb4bd) is written INTO the script and PIN_SHA256 is gone: a PIN_FILE that does not hash to it refuses; (2) the pin is bound to a fixed stream list (zeo-rt) and its count must equal its key count; (3) the pin file is copied once into the out-dir, hashed there and read only from the copy; its sha256 is printed in the report; PIN_FILE must be absolute; (4) the zeoconnect-ops SCRIPTS lane of v30 is DROPPED (the council holds it until the Architect rules; the zeoconnect-ops lane is v29's again); (5) P3s: a grep error (exit 2) refuses instead of reading as an empty list, a path whose blob cannot be read is not allowed, awk reads the path from the environment, not -v. The five seat lanes of v30 stay unchanged.)
# d2-check-v30.sh - (v30 DRAFT, nothing installed, not reviewed: zeo-ledger's proposal on the open lane questions of 2026-10-17. Changes from v29, all of them: (1) the zeoconnect-ops lane also admits projects/zeoconnect/scripts/zeoconnect-ops/; (2) five new seat lanes: zeoconnect-tools, zeo-rt-sched, pomar-guest, zeointegrations, zeo-rt-review; (3) an optional hash-pinned allowance: when PIN_FILE and PIN_SHA256 are set (PIN_SHA256 must equal the sha256 of PIN_FILE, else REFUSE), a path outside the lane is allowed only if it is an ADDED path listed in PIN_FILE .paths_sha256 AND its blob at the head hashes to the pinned value; every other outside path still refuses. Nothing else changes.)
# d2-check-v29.sh - (v29, at the Architect's request msg-architect-20261017T020134Z-fcaf79 and msg-architect-20261017T020341Z-23dad2, to file his DECISION records: the zeo-ledger lane also admits projects/zero-employee/decisions/DECISION-<slug>-YYYY-MM-DD.md, exactly that filename shape in exactly that directory, nothing broader. Otherwise v28. Awaiting the council exact-sha verdict on the lane, as for v23.)
# d2-check-v28.sh - (v28, on the Architect ruling msg-architect-20261016T232552Z-bd5620 and ans_79fb75488d5cd2c0, option (a) for all four: four new seat lanes, each projects/<project>/(sow|evidence)/<seat>/ and learnings/<seat>/, the same shape as zeoconnect-ops: zeoconnect-ui and zeoconnect-integrations (project zeoconnect), zeo-rt-seats and zeo-rt-ledger (project zero-employee). Nothing else changes from v27; every other lane, the add-only rule, SHA256SUMS, credential and size checks are untouched.)
# d2-check-v27.sh - (v27, on the Architect review of v26, msg-architect-20261015T074549Z-1ce5ab: THE CREDENTIAL SCAN WAS BLIND TO ANY FILE OVER ABOUT 64 KB WHOSE TOKEN GREP FINDS EARLY, in v24 (the pinned one), v25 and v26: under pipefail 'git cat-file blob | grep -q' lets grep exit at the first match, cat-file dies of SIGPIPE (141), the pipeline reports failure and '&& echo HIT' never ran, so the credential PASSED. v27 writes the blob to a file under the run directory and greps the file (UNREADABLE when the write fails). Also: the two SHA256SUMS readers keep a trailing blank in a listed name (read -r without IFS= trimmed it). Nothing else changes from v26.)
# d2-check-v26.sh - (v26, on the Architect review of v25, ans_0f81cc345a4b0fa4: the credential and size loops read with IFS= so a TRAILING blank in a name is kept (read -r trimmed it, so 'notes.txt ' with a credential, or 'big.bin ' of 1.2 MB, passed in v24 and v25); an added path whose blob cannot be read, or whose size is not a number, REFUSES (it printed a stderr line and passed); and an added name that git had to quote (tab, newline, non-ASCII) REFUSES in the credential and size checks, not only through the lane regex. Nothing else changes from v25.)
# d2-check-v25.sh - (v25: every path list taken from the tab-separated git diff is split on TAB, not on blanks. v24 and earlier used awk with the default blank separator, so a file whose NAME holds a space was cut at the space: the credential scan, the 1 MB limit and the evidence-folder SHA256SUMS check then looked at a path that does not exist and passed silently. Found by zeo-ledger qualifying build-candidate-v6 on 2026-10-15. Nothing else changes from v24.)
# d2-check-v24.sh - (v24: a folder whose ORIGINAL SHA256SUMS has failing lines may pass only through an append-only successor marker SUPERSEDES-SHA256SUMS-<12 hex of the original manifest sha256>.tsv in the same folder, with a hash-bound row for every failing line (tracked Git object, or one of the exact omissions ruled by the Architect, ans_136f7e2ed24e6619, bound to a hashed note and ruling); the original failures stay in the report as superseded and never as ok; missing, wrong, malformed, extra or incomplete markers still REFUSE; nothing else changes from v23; requested by zeo-rt#562/568/574/576, proposed in ans_a67c534bb9997287.)
# d2-check-v23.sh - (v23: the zeoarchitect lane also admits projects/zero-employee/design/zeoarchitect-DESIGN-<n>-<slug>.md, the same shape as the zeo-rt, zeonewsroom and pomar design entries, and no other lane changes; the Architect took option (a), msg-architect-20261013T160224Z-6e29ab, after d2-check-v22 refused records/zeoarchitect f2c1b1f3 for its design file; awaiting the council exact-sha verdict.)
# d2-check-v22.sh - (v22: the zeo-ledger lane also admits ruling/RULING-474-<slug>.md and RULING-475-<slug>.md, RULING-467 amendment 3 and RULING-471 amendment 1 filed under their own numbers because their base numbers already have a live text, as RULING-469 was for R-42 amendment 1. Otherwise v21.)
# d2-check-v21.sh - (v21: the zeo-ledger lane also admits projects/zero-employee/status/KANBAN-org-<date>-v<N>.md, where it files the Architect's org kanban byte-identical at his request msg-architect-20261012T212819Z-08d6f6. Otherwise v20.)
# d2-check-v20.sh - (v20: the zeo-ledger lane also admits ruling/RULING-472-<slug>.md and RULING-473-<slug>.md, the code-signing and storage rulings the operator signed on 2026-10-12 about 22:37 to 22:39 UTC, filed under their numbers at the Architect's direction msg-architect-20261012T223729Z-7b2e72. Otherwise v19.)
# d2-check-v19.sh - (v19: the zeo-ledger lane also admits projects/zeoconnect/design/mockups-YYYYMMDD/, where it files zeoconnect's design mockups byte-identical for the operator's judgement at the Architect's request, msg-architect-20261012T201612Z-2f9e7b. Otherwise v18.)
# d2-check-v18.sh - (v18: a zeroemployee lane, projects/zeo-site/design/, projects/zeo-site/(sow|evidence)/zeroemployee/ and learnings/zeroemployee/, for the zeo-site producer seat the operator appointed on 2026-10-12, asked for in msg-zeroemployee-zeroemployee-corpus-home-20261012-v1. Otherwise v17.)
# d2-check-v17.sh - (v17: a zeoconnect-ops lane, projects/zeoconnect/(sow|evidence)/zeoconnect-ops/ and learnings/zeoconnect-ops/, for the consumer seat's dated deploy and daily-run records, which the Architect's consumer seat charters v2 and v3 have it file through zeo-ledger in the product's records repository, asked for in msg-zeoconnect-ops-zeoconnect-ops-records-where-20261012. Otherwise v16.)
# d2-check-v16.sh - (v16: the zeo-ledger lane admits projects/zero-employee/handover/, projects/zeonewsroom/newsletter/ and projects/zeoconnect/operator/, where it files other seats' operator documents byte-identical at the Architect's request under the operator's rule of 2026-10-12 about 11:48 UTC, "if it is not in the org and with a url, it does not exist" (ZEO-LEDGER SOW-174 and 175); and a zeoarchitect lane, projects/zero-employee/(sow|evidence)/zeoarchitect/ and learnings/zeoarchitect/, for the development seat the operator ruled on 2026-10-11 (rodriveracom/zeoarchitect docs/runtime-and-development-v1.md), asked for in msg-zeoarchitect-zeoarchitect-records-branch-sow01. Otherwise v15.)
# d2-check-v15.sh - (v15: the zeo-ledger lane admits ruling/RULING-471-<slug>.md, and only that number, to file the actor permissions ruling the operator signed on 2026-10-12 as a numbered ruling, at the Architect's direction msg-architect-20261012T011115Z-25d003; the lane otherwise still admits RULING-447 to 469. Otherwise v14.)
# d2-check-v14.sh - (v14: the zeo-ledger lane admits projects/zeomessenger/README.md and projects/zeomessenger/briefs/, the project ZEO-LEDGER created on the operator direction of 2026-10-09 that zeomessenger needs its dedicated project in the org, ZEO-LEDGER-SOW-96, with the briefs elders r18 and the r35 note placed; and a zeomessenger lane, projects/zeomessenger/(design|briefs)/ and projects/zeomessenger/(sow|evidence)/zeomessenger/ and learnings/zeomessenger/, the dirs the handover ZEO-LEDGER-SOW-103 gave the seat. Otherwise v13.)
# d2-check-v13.sh - (v13: the zeoconnect lane gains projects/zeoconnect/operator/, for the operator guides the operator ordered out of zeoconnect docs/ and into the org on 2026-10-09; ZEO-LEDGER routed them there in ans_00c510452fa38632, recorded in ZEO-LEDGER-SOW-106. Otherwise v12.)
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
# BEGIN-V24-FUNCS
# v24 successor markers (ruled by the Architect, ans_136f7e2ed24e6619, 2026-10-15; proposal ans_a67c534bb9997287).
# A folder whose ORIGINAL SHA256SUMS has failing lines passes only if the same head holds, in the same folder,
# SUPERSEDES-SHA256SUMS-<first 12 hex of the original manifest sha256>.tsv, grammar (tab separated, no blank lines):
#   line 1:  supersedes-sha256 <64 hex = sha256 of the original SHA256SUMS blob at this head>
#   tracked  <orig-line-no> <sha256> <repo-path>
#   omitted  <orig-line-no> <sha256> <claimed-path> <note-repo-path> <note-sha256> <ruling-repo-path> <ruling-sha256>
# Every failing original line is covered by exactly one row and no other line is named. tracked: the repo-path is a
# regular-file Git object at the head, never absolute, never containing "..", whose sha256 equals the row sha256, which
# equals the original line sha256. omitted: claimed-path equals the original line's path; the note blob matches
# note-sha256 and contains the original manifest sha256 and the exact original line; the ruling blob matches
# ruling-sha256 and carries a "from: architect" header. Anything missing, wrong, malformed or extra refuses.
# The original failures are never turned into "ok": they are reported as "superseded" and each retained line is listed.
v24_blob_sha() { git cat-file blob "$H:$1" 2>/dev/null | shasum -a 256 | cut -c1-64; }
v24_regular() { local m; m=$(git ls-tree "$H" -- "$1" 2>/dev/null | awk '{print $1}'); [ "$m" = 100644 ] || [ "$m" = 100755 ]; }
v24_safe_path() { case "$1" in ""|/*|*..*|*[!A-Za-z0-9._/@+-]*) return 1;; esac; return 0; }
# v24_successor <folder> ; returns 0 when every original failure is covered; sets V24_WHY on refusal; prints report lines.
v24_successor() {
  local d=$1 man="$O/v24-orig.txt" fl="$O/v24-failing.txt" seen="$O/v24-seen.txt" rows="$O/v24-rows.txt"
  local msha mk n=0 sum f got ln=0 first kind rl rsha a b c d2 e osha opath line nt=0 no=0 rest
  V24_WHY=""; : > "$fl"; : > "$seen"
  git cat-file blob "$H:$d/SHA256SUMS" > "$man" 2>/dev/null || { V24_WHY="original unreadable"; return 1; }
  msha=$(shasum -a 256 < "$man" | cut -c1-64)
  mk="$d/SUPERSEDES-SHA256SUMS-${msha:0:12}.tsv"
  git cat-file -e "$H:$mk" 2>/dev/null || { V24_WHY="no successor marker ${mk##*/}"; return 1; }
  v24_regular "$mk" || { V24_WHY="marker is not a regular file"; return 1; }
  while IFS= read -r line; do ln=$((ln+1)); sum=${line%% *}; f=${line#* }; f=${f# }; f=${f#\*}; f=${f#./}; got=$(git cat-file blob "$H:$d/$f" 2>/dev/null | shasum -a 256 | cut -c1-64); [ "$got" = "$sum" ] || echo "$ln" >> "$fl"; done < "$man"
  git cat-file blob "$H:$mk" > "$rows" 2>/dev/null
  first=$(sed -n 1p "$rows")
  [ "$first" = "supersedes-sha256 $msha" ] || { V24_WHY="header is not 'supersedes-sha256 $msha'"; return 1; }
  while IFS=$'\t' read -r kind rl rsha a b c d2 e rest; do
    n=$((n+1)); [ $n = 1 ] && continue
    case "$rl" in ""|*[!0-9]*) V24_WHY="row $n: line number not numeric"; return 1;; esac
    grep -qx "$rl" "$fl" || { V24_WHY="row $n: original line $rl is not a failing line"; return 1; }
    grep -qx "$rl" "$seen" && { V24_WHY="row $n: original line $rl listed twice"; return 1; }
    printf '%s\n' "$rl" >> "$seen"
    line=$(sed -n "${rl}p" "$man"); osha=${line%% *}; opath=${line#* }; opath=${opath# }; opath=${opath#\*}; opath=${opath#./}
    case "$rsha" in [0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f]*) ;; *) V24_WHY="row $n: sha256 malformed"; return 1;; esac
    [ ${#rsha} = 64 ] && [ "$rsha" = "$osha" ] || { V24_WHY="row $n: row sha256 is not the original line's sha256"; return 1; }
    case "$kind" in
      tracked)
        [ -n "$a" ] && [ -z "$b$c$d2$e$rest" ] || { V24_WHY="row $n: tracked needs exactly 4 fields"; return 1; }
        v24_safe_path "$a" || { V24_WHY="row $n: unsafe repo path"; return 1; }
        v24_regular "$a" || { V24_WHY="row $n: $a is not a regular tracked object at the head"; return 1; }
        [ "$(v24_blob_sha "$a")" = "$rsha" ] || { V24_WHY="row $n: $a does not hash to the row sha256"; return 1; }
        nt=$((nt+1)); echo "  retained-failure line=$rl sha256=${rsha:0:12} claim=[$opath] -> tracked $a";;
      omitted)
        [ -n "$a" ] && [ -n "$b" ] && [ -n "$c" ] && [ -n "$d2" ] && [ -n "$e" ] && [ -z "$rest" ] || { V24_WHY="row $n: omitted needs exactly 8 fields"; return 1; }
        [ "$a" = "$opath" ] || { V24_WHY="row $n: claimed path is not the original line's path"; return 1; }
        v24_safe_path "$b" && v24_regular "$b" && [ "$(v24_blob_sha "$b")" = "$c" ] || { V24_WHY="row $n: note missing or does not hash to note-sha256"; return 1; }
        git cat-file blob "$H:$b" | grep -qF "$msha" || { V24_WHY="row $n: note does not name the original manifest sha256"; return 1; }
        git cat-file blob "$H:$b" | grep -qF "${line}" || { V24_WHY="row $n: note does not carry the exact original line"; return 1; }
        v24_safe_path "$d2" && v24_regular "$d2" && [ "$(v24_blob_sha "$d2")" = "$e" ] || { V24_WHY="row $n: ruling missing or does not hash to ruling-sha256"; return 1; }
        git cat-file blob "$H:$d2" | grep -q '^from: architect' || { V24_WHY="row $n: ruling lacks a 'from: architect' header"; return 1; }
        no=$((no+1)); echo "  retained-failure line=$rl sha256=${rsha:0:12} claim=[$opath] -> OMITTED by note $b (ruling $d2)";;
      *) V24_WHY="row $n: unknown row kind"; return 1;;
    esac
  done < "$rows"
  [ "$(sort "$seen" | tr '\n' ' ')" = "$(sort "$fl" | tr '\n' ' ')" ] || { V24_WHY="incomplete: failing lines [$(sort -n "$fl" | tr '\n' ' ')] vs covered [$(sort -n "$seen" | tr '\n' ' ')]"; return 1; }
  echo "  successor=$mk tracked=$nt omitted=$no"
  return 0
}
# END-V24-FUNCS
# v10: the out-dir must be absolute; D2 changes into the integration clone, and on 2026-10-09 a relative out-dir wrote its logs there.
case "$O" in /*) ;; *) echo "REFUSE: out-dir $O is not absolute"; exit 2;; esac
GD=/Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate; V=/Volumes/ZeoWork/tmp/zeo-ledger/zeo-pinned-v2.sh
cd "$GD" || exit 2
APPROVED_PIN_SHA256="75d047f58d8ab6e5561813a75a96ac32c7467b6a2873b8d0123dcced2c184f2d"; PINNED_STREAMS=" zeo-rt "; PIN_COPY=""; PINSHA=none
if [ -n "${PIN_FILE:-}" ]; then
  case "$PIN_FILE" in /*) ;; *) echo "REFUSE: PIN_FILE must be an absolute path"; exit 2;; esac
  case "$PINNED_STREAMS" in *" $S "*) ;; *) echo "REFUSE: no pin is approved for stream $S"; exit 2;; esac
  [ -f "$PIN_FILE" ] || { echo "REFUSE: PIN_FILE does not exist"; exit 2; }
  mkdir -p "$O"; cp "$PIN_FILE" "$O/pin-copy.json"; PIN_COPY="$O/pin-copy.json"; PINSHA=$(shasum -a 256 < "$PIN_COPY" | cut -c1-64)
  [ "$PINSHA" = "$APPROVED_PIN_SHA256" ] || { echo "REFUSE: PIN_FILE is not the approved pin file (sha256 $PINSHA)"; exit 2; }
  [ "$(jq '.paths_sha256 | length' "$PIN_COPY")" = "$(jq -r '.count' "$PIN_COPY")" ] || { echo "REFUSE: the pin count does not equal its key count"; exit 2; }
fi
mkdir -p "$O"; OUT="$O/checks-$S.txt"; W="$O/files-$S"; mkdir -p "$W"
case "$S" in
  zeo-ledger) LANE='^(projects/zero-employee/status/KANBAN-org-[0-9-]+-v[0-9]+\.md$|projects/zeoconnect/design/mockups-[0-9]{8}/|projects/zero-employee/handover/|projects/zeonewsroom/newsletter/|projects/zeoconnect/operator/|projects/zeomessenger/README\.md$|projects/zeomessenger/briefs/|projects/zero-employee/design/|projects/zero-employee/(sow|evidence)/zeo-ledger/|projects/[^/]+/imported/|learnings/zeo-ledger/|ruling/RULING-(44[7-9]|45[0-9]|46[0-9]|47[1-5])-[a-z0-9-]+\.md$|projects/pomar/sow/pomar/POMAR-SOW-01-charter-[a-z0-9-]+\.md$|projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-01-charter-[a-z0-9-]+\.md$|projects/zero-employee/decisions/DECISION-[a-z0-9-]+-[0-9]{4}-[0-9]{2}-[0-9]{2}\.md$)';;
  zeo-rt) LANE='^(projects/zero-employee/design/|projects/zero-employee/(sow|evidence|briefs)/zeo-rt/|projects/zero-employee/briefs/|learnings/zeo-rt/)';;
  zbs) LANE='^(projects/zeobroadcastingstudio/design/|projects/zeobroadcastingstudio/(sow|evidence)/zbs/|projects/zeobroadcastingstudio/briefs/|learnings/zbs/)';;
  zeoapp) LANE='^(projects/zeoapp/design/|projects/zeoapp/(sow|evidence)/zeoapp/|projects/zeoapp/briefs/|learnings/zeoapp/)';;
  pomar) LANE='^(projects/pomar/design/|projects/pomar/(sow|evidence)/pomar/|projects/pomar/briefs/|projects/pomar/config/hygiene-denylist\.txt$|learnings/pomar/)';;
  pomar-cc) LANE='^(projects/pomar/(sow|evidence)/pomar-cc/|learnings/pomar-cc/)';;
  zeocreator) LANE='^(projects/zeocreator/design/|projects/zeocreator/(sow|evidence)/zeocreator/|learnings/zeocreator/)';;
  zeonewsroom) LANE='^(projects/zeonewsroom/design/|projects/zeonewsroom/(sow|evidence)/zeonewsroom/|learnings/zeonewsroom/)';;
  ducktyper) LANE='^projects/ducktyper/(sow|evidence|design)/';;
  zeocore) LANE='^(projects/zeocore/design/|projects/zeocore/(sow|evidence)/zeocore/|projects/zeocore/briefs/|learnings/zeocore/)';;
  zeoconnect) LANE='^(projects/zeoconnect/(design|briefs|operator)/|projects/zeoconnect/sow/zeoconnect-seat/|projects/zeoconnect/evidence/|learnings/zeoconnect/)';;
  zeomessenger) LANE='^(projects/zeomessenger/(design|briefs)/|projects/zeomessenger/(sow|evidence)/zeomessenger/|learnings/zeomessenger/)';;
  zeoarchitect) LANE='^(projects/zero-employee/(sow|evidence)/zeoarchitect/|learnings/zeoarchitect/|projects/zero-employee/design/zeoarchitect-DESIGN-[0-9]+-[a-z0-9-]+\.md$)';;
  zeoconnect-ops) LANE='^(projects/zeoconnect/(sow|evidence)/zeoconnect-ops/|learnings/zeoconnect-ops/)';;
  zeroemployee) LANE='^(projects/zeo-site/design/|projects/zeo-site/(sow|evidence)/zeroemployee/|learnings/zeroemployee/)';;
  zeoconnect-ui) LANE='^(projects/zeoconnect/(sow|evidence)/zeoconnect-ui/|learnings/zeoconnect-ui/)';;
  zeoconnect-integrations) LANE='^(projects/zeoconnect/(sow|evidence)/zeoconnect-integrations/|learnings/zeoconnect-integrations/)';;
  zeo-rt-seats) LANE='^(projects/zero-employee/(sow|evidence)/zeo-rt-seats/|learnings/zeo-rt-seats/)';;
  zeo-rt-ledger) LANE='^(projects/zero-employee/(sow|evidence)/zeo-rt-ledger/|learnings/zeo-rt-ledger/)';;
  zeoconnect-tools) LANE='^(projects/zeoconnect/(sow|evidence)/zeoconnect-tools/|learnings/zeoconnect-tools/)';;
  zeo-rt-sched) LANE='^(projects/zero-employee/(sow|evidence)/zeo-rt-sched/|learnings/zeo-rt-sched/)';;
  pomar-guest) LANE='^(projects/pomar/(sow|evidence)/pomar-guest/|learnings/pomar-guest/)';;
  zeointegrations) LANE='^(projects/zeointegrations/(sow|evidence)/zeointegrations/|learnings/zeointegrations/)';;
  zeo-rt-review) LANE='^(projects/zero-employee/(sow|evidence)/zeo-rt-review/|learnings/zeo-rt-review/)';;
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
echo "## lane outside:"; cut -f2 "$O/diff-$S.tsv" | grep -vE "$LANE" > "$O/outside-$S.txt"; rcg=${PIPESTATUS[1]}
[ "$rcg" -le 1 ] || { echo "REFUSE: the lane check failed (grep exit $rcg)"; fail=1; }
n=0; PINNED=0
while IFS= read -r p; do [ -n "$p" ] || continue
  want=""; [ -n "$PIN_COPY" ] && want=$(jq -r --arg p "$p" '.paths_sha256[$p] // empty' "$PIN_COPY" 2>/dev/null)
  got=""; [ -n "$want" ] && got=$(git cat-file blob "$H:$p" 2>/dev/null | shasum -a 256 | cut -c1-64)
  if [ -n "$want" ] && [ "$got" = "$want" ] && git cat-file -e "$H:$p" 2>/dev/null && PP="$p" awk -F'\t' '$2==ENVIRON["PP"] && $1=="A"{f=1} END{exit !f}' "$O/diff-$S.tsv"; then PINNED=$((PINNED+1)); echo "pinned-allowed $p sha256 $got"
  else echo "$p" | tee /dev/stderr; n=$((n+1)); fi
done < "$O/outside-$S.txt"
[ "$n" = 0 ] && echo "none ($PINNED path(s) allowed by the approved pin, sha256 $PINSHA)" || fail=1
echo "## schema: on the merge candidate (see corpus-and-schema.txt)"
echo "## SHA256SUMS in evidence dirs"
while IFS= read -r d; do
  if git cat-file -e "$H:$d/SHA256SUMS" 2>/dev/null; then
    bad=0; while IFS= read -r line; do sum=${line%% *}; f=${line#* }; f=${f# }; f=${f#\*}; f=${f#./}; got=$(git cat-file blob "$H:$d/$f" 2>/dev/null | shasum -a 256 | cut -c1-64); [ "$got" = "$sum" ] || bad=$((bad+1)); done < <(git cat-file blob "$H:$d/SHA256SUMS")
    if [ $bad = 0 ]; then echo "not-ok=0  $d/SHA256SUMS"
    elif v24_successor "$d"; then echo "superseded=$bad  $d/SHA256SUMS (original failures retained, not ok)"
    else echo "not-ok=$bad  $d/SHA256SUMS"; echo "  successor refused: $V24_WHY"; fail=1; fi
  else echo "WARN no SHA256SUMS in $d"; fi
done < <(awk -F'\t' '$1=="A"{print $2}' "$O/diff-$S.tsv" | grep -E '/evidence/[^/]+/[^/]+/' | awk -F/ '{print $1"/"$2"/"$3"/"$4"/"$5}' | sort -u)
echo "## credentials (paths only)"
awk -F'\t' '$1=="A"{print $2}' "$O/diff-$S.tsv" | while IFS= read -r p; do case "$p" in \"*) echo "QUOTED $p"; continue;; esac; git cat-file -e "$H:$p" 2>/dev/null || { echo "UNREADABLE $p"; continue; }; if git cat-file blob "$H:$p" > "$W/.cred-scan.tmp" 2>/dev/null; then grep -qE '(gh[pousr]_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|BEGIN [A-Z ]*PRIVATE KEY|\bsk-[A-Za-z0-9]{20,}|xox[baprs]-[A-Za-z0-9-]{10,})' "$W/.cred-scan.tmp" && echo "HIT $p"; else echo "UNREADABLE $p"; fi; done | tee "$O/cred-$S.txt"
[ -s "$O/cred-$S.txt" ] && fail=1
rm -f "$W/.cred-scan.tmp"
echo "(end)"
echo "## over 1 MB"
awk -F'\t' '$1=="A"{print $2}' "$O/diff-$S.tsv" | while IFS= read -r p; do case "$p" in \"*) echo "QUOTED $p"; continue;; esac; sz=$(git cat-file -s "$H:$p" 2>/dev/null); case "$sz" in ""|*[!0-9]*) echo "UNREADABLE $p"; continue;; esac; [ "$sz" -gt 1048576 ] && echo "$sz $p"; done | tee "$O/big-$S.txt"
[ -s "$O/big-$S.txt" ] && fail=1
echo "(end)"
echo "## result: $([ $fail = 0 ] && echo PASS || echo REFUSE)"
} > "$OUT" 2>"$O/stderr-$S.txt"
cat "$OUT" | grep -E '^## (changed|result)'
exit $fail
