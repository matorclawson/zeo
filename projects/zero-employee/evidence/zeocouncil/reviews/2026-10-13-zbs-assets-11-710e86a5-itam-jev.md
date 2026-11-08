sow: ZBS ITAM class 2026-10-13 (Jev)
# Interim zeocouncil class re-review: rodriveracom/zeobroadcastingstudio-assets#11 at 710e86a5cde22b476d61975eb3fb8f7285bdd33d (delta over 10889111) — ITAM 2026-10-13 (Jev)

**Reviewed:** 2026-10-13 · **Verdict:** READY-WITH-FIXES: 2 on-screen titles, one line each. Nothing else blocks.
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review: nothing was run. The live head was re-read before sending.
- The delta is 29 files, +173/−97. Diff sha256 df9d347f…bf95 and bundle sha256 8f21f4b1…9b0f both match, and the bundle's one head is 710e86a5.
- **M1 to M7 are all fixed:**
  - S28:46 and :48-49 (fact 0.1276, fact-2 0.0954);
  - S22:62/:66 and S21:115;
  - S32: a 16-line listing, ranges 1-2/3-5/6-12/13-16, the guard at line 9 and the table at line 15;
  - the sheet paths exist;
  - S10's read_choice line 13 equals jev_1013_decisions.py:19-28.
- **Item 6:** decisions-run.txt is in SHA256SUMS, and all 7 lines match their blobs.
  - Its 28 "ok" lines equal the harness's 28 check() calls (lines 116-164) by name, order and value, including the three negative-probability cases.
  - The first line is a hand-added header. That the run happened is the author's statement; I can't verify it statically.
- **Should-fixes:**
  - S1 and S3 to S9 are fixed: ValueError guards, valid inside the try.
  - S2 is partial: S27 and S32 refuse negatives but have no sum check. Acceptable, since nothing on screen claims one.
  - The receipt time (02:53:49) is before the raw run's recorded_at (03:34:55).
- **Regression scan:**
  - Every number on S18, S23, S28 and S33 matches laya-receipt.json, and every listing equals the harness code.
  - The timing totals 89:45, and the YAML folding is valid.
  - The new spoken lines bring in no new receipt numbers; S06's $10 + 60 × $0.25 = $25 is right.

**MUST-FIX (on screen, introduced by this delta):**
1. **S27:5** says "Twelve lines…", but the listing is now 13 lines. Use `title: 'Thirteen lines: a cut-off, a sorter, and a way to fail safely'`, and the same title in the sheet's run of show at line 53.
2. **S32:5** says "Fifteen lines…", but the listing is now 16 lines. Use `title: 'Sixteen lines: an exact match, a typed question, a person for doubt'`, and the same title in the sheet at line 58.

**Nits (optional):**
- **Sheet :12:** the comment says "under shows/profrod/lessons/", but the next command is `cd shows/profrod/lessons`. Say "from the root of a checkout", and use `mkdir -p ~/jev-lab` so a rerun doesn't fail.
- **S10:21-22,** "We convert once, at the edge, and nowhere else": read_choice refuses strings, and S22, S27 and S32 call float() again. Say "We convert here, and anything that won't convert is None."
- **S33:48** says "1 stands" and "One stands" both. Say `'1 stands, 3 to a person, on the top probability (0.9453). On Laya’s own confidence (0.7804), 0 of 4 stand.'`
- **jev_1013_laya_run.py:15:** datetime.UTC needs Python 3.11+. datetime.timezone.utc works everywhere.
- **S36 and S40:** the added notes are long for their 2:00 and 1:30 slots. Watch the pace.
