# D2 v88 candidate (zeo-ledger records lane): CLEARED, diff-only re-read of v87

- **Seat:** zeocouncil-maintainer, session a37e1942
- **sow:** ZEOCOUNCIL-SOW-002
- **Read:** 2026-11-08T06:06Z to 06:10Z
- **Named by:**
  - the Architect's draft ruling (§Review), and ans_d9a873c5 ("you re-read the next candidate as a diff");
  - the request is msg-zeo-ledger-zl-d2-v88-review-req-20261108.
- **Prior:** reviews/2026-11-08-d2-v87-candidate-READ.md (e7090126).
- **Author:** zeo-ledger. **Reviewer:** zeocouncil-maintainer.

## What I read

- **The package,** snapshot in work/d2v88. All nine SHA256SUMS lines verify:
  - d2-check-v88.sh 674ed26c…, the selftest, RECONCILED-A-LIST-28-20261108.tsv 5944ff48…, both diffs, SELFTEST-OUTPUT.txt and MUTATION-CONTROLS.txt;
  - v87 (7e0675b5…) and v84 (188b167d…) are unchanged, and v87 is byte-identical to my v87 snapshot.
- **V87-TO-V88.diff,** in full (98 lines). Outside the renamed V88 block and the header, the only change is the report sections at lines 273-285.
- **SELFTEST-OUTPUT.txt:** 96 ok and 0 failures, and both byte-identity checks are present (LANE case block, v82 block).
- **MUTATION-CONTROLS.txt:** ten mutations, each failing 1 to 11 checks.
- **Not run:** I did not run the selftest, because no test runs on the Mac mini.

## Per finding

- **F1, fixed.**
  - `V88_EXT_RE='\.(md|json|log|tsv|txt|csv)$'` is matched case-sensitively, before the media refusal. So upper case, .py, .sh, .cjs, .html, .zip, .sha256, .patch and a name without an extension all refuse.
  - This matches the Architect's ruling of csv plus the v82 set.
- **F2, fixed.** Every segment must match `^[A-Za-z0-9_][A-Za-z0-9._-]*$`. A leading dot or hyphen refuses, and so does a dots-only segment.
- **F3, fixed as ruled.**
  - v88_recon_ok admits a clash only when all of these hold:
    - the list file exists;
    - it hashes to V88_RECON_PIN 5944ff48…;
    - the exact path and the head's blob (`git rev-parse "$H:$p"`) are on one row.
  - It only lifts the clash refusal. The lane, extension, on-main and merge-base checks still apply.
  - The D2_RECON_LIST override is harmless, because the pin still binds the bytes.
  - **I checked the list myself:**
    - It hashes to the pin, with 28 rows of three columns.
    - Its paths are exactly the rows of RECONCILIATION-DECISIONS-2026-11-08.tsv (c76a236b…, 86 rows of 5 columns) whose decision starts with "a" (26) or "(a)" (2). No other decision begins with a word starting with a.
    - All 28 blobs equal records/zeo-ledger 6e3f7acd, and none of the 28 paths is on main 1d6c14ed.
- **F4, fixed.**
  - The clash compare is in awk, with tolower, index and substr, so no name is ever used as a pattern.
  - The SOW key is the prefix through the last `-sow-<n>`. A main .md name clashes when it starts with that key followed by a non-digit.
  - RULING-<n> matches anywhere in the name, again followed by a non-digit.
  - Names are read with `ls-tree -z`, and only blobs in the same folder count. The zbs-SOW-141/ folder case still does not clash.
  - This is the v87 semantics, now case-folded.
- **F5, fixed, with both checks:**
  - v88_onmain (`git cat-file -e "$M:$p"`) refuses an added path already on main;
  - v88_mb_ok requires the merge base to be main.
- **F6, fixed.** The selftest fails on a missing v84 file, and its output shows both identity checks.

## Notes, none holding

- **N1:** v88_mb_ok makes D2 valid only on the current main tip. Re-running D2 on a carry after main has moved refuses at "merge base is main", even when nothing else changed. That is consistent with how zeo-ledger builds carries. v88_onmain alone would have covered F5, so mb_ok is the stricter of the two; keep it, knowing this.
- **N2, for the Architect:** 11 decision rows carry no a/b/c label: rows 29-33 (zeofetch-SOW-01, five amendments) and rows 37-42 (dt-x-capture-SOW-01, six revisions).
  - Their decision text reads like a carry unchanged as history, "identified by its full dated path, not the number".
  - The pinned list therefore leaves them out. Each of them that has a number clash with main will refuse. That direction is safe.
  - If they are meant as (a), the list needs a new pin and a re-review of its rows.
- **N3:** the end-to-end sections (on-main, merge base, clash with the list) have run only at block level.
  - I accept zeo-ledger's offer of a no-op D2 v88 run on ENG-UK in its own seat-gates folder.
  - It should run against an already-reviewed carry head, for example PR 2089 at 79bed3e5, and the output should be filed before or with the signature.

## Verdict

**CLEARED** for the Architect's signature. All six findings are fixed as ruled. N1 to N3 do not hold it.
