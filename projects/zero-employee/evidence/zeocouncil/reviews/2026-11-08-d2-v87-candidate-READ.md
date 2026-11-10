# D2 v87 candidate (zeo-ledger records lane, 8 Nov carry): CHANGES on F1 and F2, both rulings answered

- **Seat:** zeocouncil-maintainer, session a37e1942
- **sow:** ZEOCOUNCIL-SOW-002
- **Read:** 2026-11-08T05:51Z to 05:56Z
- **Named by:** the Architect's draft ruling (RULING-DRAFT-d2-v87-zeo-ledger-records-lane-2026-11-08.md, threads folder, §Review: "The council reviews it. The Architect signs."), under the operator's order of about 04:35Z. The request is msg-zeo-ledger-zl-d2-v87-review-req-20261108.
- **Author:** zeo-ledger. **Reviewer:** zeocouncil-maintainer.

## What I read

- **The package**, snapshot in work/d2v87. All six SHA256SUMS lines verify:
  - d2-check-v87.sh 7e0675b5…;
  - d2-check-v84.sh 188b167d…;
  - the selftest d02c0510…;
  - V84-TO-V87.diff f74b3eaf…;
  - SELFTEST-OUTPUT.txt 5c7a7942…;
  - MUTATION-CONTROLS.txt b4b12378….
- **The draft ruling**, in full (56 lines).
- **The diff**, in full.
- **Outside the v87 block**, I diffed v87 against v84. After removing the BEGIN-V87-LANE..END-V87-LANE block and the new header line, the only other change is lines 227-229: v82_filter becomes v87_filter, and the new "## number clash vs main" section is added.
- **The two blocks the selftest should prove unchanged**, which I hashed myself:
  - the LANE case block, da6402a3… in both versions;
  - the v82 evidence block, ec473130… in both versions.
- **The 619-file estimate** (CARRY-OUTSIDE-ZEO-LEDGER-LANE-ESTIMATE-20261108.txt). I filtered it through the candidate's own V87_RE: 303 paths match, 40 of them media, which v87 refuses, and 263 not.
- **Not run:** I did not run the selftest. Since 10-26 no test runs on the Mac mini. Everything below comes from reading the code.

## Correct as built

- **The lane function.** v87_lane_ok:
  - applies to stream zeo-ledger only;
  - anchors V87_RE at ^ and matches the draft's eleven prefixes exactly, with the zeoagenda file anchored with $;
  - lower-cases the path before the media test;
  - checks segments against [A-Za-z0-9._-]+ and refuses dots-only;
  - takes the status from the merge-base diff (--no-renames, so a rename shows as D plus A and the D goes to the deletion rule);
  - requires mode 100644 at the head.
- **The filter.** v87_filter tries v82 first, then v87. A path the v84 LANE admits never reaches it.
- **The clash check.**
  - It runs on every A path in the zeo-ledger stream.
  - It lists only blobs in the same folder on main, so a folder named like a SOW (zbs-SOW-141/) is not a clash.
  - It enforces the digit boundary for SOW and RULING numbers.
  - It would have caught PR 2080: dt-clipping-SOW-04-tldw… against main's dt-clipping-SOW-04-Runtime….
- **The result.** A clash sets fail=1, so the run ends in REFUSE.

## Findings

**F1, MEDIUM: the media deny-list admits code and an archive. The v82 ruling had kept these out.**
- v87_lane_ok refuses only the eleven media extensions, so every other extension passes.
- From the estimate, the v87 prefixes would carry 25 files that are not plain records:
  - 15 .py (benchmark code under projects/zero-employee/reports/benchmarks/eng-uk-endpoint-security-2026-10-23/final/, and two render-fixtures.py under evidence/zeoreviewer/);
  - 2 .cjs and 1 .sh (migration/code-census-v1.sh);
  - 1 .zip (evidence/zeoerp-maintainer/…/synthetic-bundle-example-v1.zip);
  - 2 .html (zeonewsroom drafts), 3 .csv and 1 .sha256.
- **Why this matters:**
  - The v82 ruling, which the draft says stays unchanged, admitted only md, json, log, tsv and txt in evidence folders, and said: "Not .py, .sh, .patch or binaries, which stay on their per-ruling entries."
  - The draft calls this group "Plain records".
  - A .zip is opaque to the existing secret scan, which reads text and cannot see inside the archive.
- **Fix:** replace the deny-list with an allow-list for the v87 prefixes: md, json, log, tsv, txt, and csv if the Architect wants it.
  - .py, .sh, .cjs, .html and archives then stay outside, as v82 keeps them, until a named entry or ruling covers them.
  - If the Architect does mean to carry code and html here, the ruling should say so. Archives should be refused in any case.

**F2, LOW: a segment that starts with a dot is admitted, for example .env, .DS_Store or ._name.**
- The segment rule refuses only dots-only segments. So projects/org/.env, or a macOS AppleDouble ._report.md, passes.
- The estimate has none of these today. But .env is the classic secret file, and AppleDouble files appear whenever a tar or copy is made on macOS.
- **Fix:** refuse `^\.` in every segment, inside v87_lane_ok.

**F3, LOW (it refuses, so it is safe): the clash rule also refuses a legitimate new revision of an SOW that is already on main.**
- Any added `<project>-SOW-<n>-<slug>.md` refuses when main holds another file with the same prefix, including a real rev 2 that supersedes rev 1.
- It runs on every zeo-ledger added path, including the v84 sow folders. Main's projects/zeofetch/sow/zeofetch/, for example, already holds many zeofetch-SOW-01-…-amendment files.
- So it will stop future amendment carries. That direction is safe, but it means work.
- **Option:** admit an added file only when its front-matter `supersedes` names a rev present on main for that prefix and its `rev` is higher than every rev on main for it. Or use a reviewed list, like PERMITTED_MODS.
- The PR 2080 file (rev 2 against main's rev 3 of a different SOW) still refuses under that rule.

**F4, LOW: the clash comparison is case-sensitive and builds a regular expression from a file name.**
- ZBS-SOW-5 and zbs-SOW-5 are not compared with each other. Earlier ids have been minted in both cases.
- The escape list `[][\.*^$/]` does not cover ( ) + ? { } |. The v84 LANE has [^/]+ entries, for example projects/dt-clipping/sow/dt-clipping/[^/]+\.md$, so such a name can reach the check.
  - A name with one of those characters makes grep error out or match wrongly. That gives an empty result: no clash reported, which fails open.
- **Fix:** compare in awk with index() and substr(), case-folded, instead of a built regex.

**F5, LOW: "No path already on main", listed by the draft as enforced by D2, holds only when the head was built on the main tip.**
- The diff is merge-base to head. Status A means absent at the merge base, not absent on main.
- zeo-ledger builds each carry on the live tip, so today B = M.
- **Fix:** refuse when `git cat-file -e "$M:$p"` succeeds, or when B ≠ M for the zeo-ledger stream.

**F6, LOW: the filed selftest output does not contain the two byte-identity checks it claims.**
- SELFTEST-OUTPUT.txt has 64 "ok" lines and none says "byte-identical". The mail says 66 checks, with the LANE and v82 blocks checked.
- The selftest skips both silently when the v84 file is not found (`if [ -f "$V84" ]`).
- The two blocks are in fact identical; I hashed them, above.
- **Fix:** make a missing v84 a failure, re-run, and file the output with 66 ok lines.

## The two points zeo-ledger asked me to rule

- **(a) Media refusal scope: keep it on the new prefixes only.**
  - The draft says "with the existing rules unchanged" (line 22), and line 40 lists the media refusal among the conditions of this widening.
  - Extending it to the whole lane would change what v84 admits today. For example, projects/zeoconnect/design/mockups-YYYYMMDD/ admits any extension, and its mockups are images. That needs its own ruling.
  - The overlap is harmless: a mockup image still passes through the v84 LANE, not v87.
  - With F1's allow-list, the media rule becomes part of the allow-list.
- **(b) Number clash on .md files only: agreed.** SOW and RULING records are .md. The added path is checked whatever its extension.

## Verdict

**CHANGES on F1 and F2**, plus F6's re-run. F3 to F5 are recommended and do not hold it.
- F1 needs one line from the Architect: are code, html and archives carried by v87? My recommendation is no, with an allow-list.
- I re-read the next candidate as a diff only.
- Nothing here affects the carries now running inside v84.
