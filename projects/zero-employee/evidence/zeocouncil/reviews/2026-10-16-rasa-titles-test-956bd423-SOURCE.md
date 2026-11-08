sow: daily-content-SOW-01 / brand recon (ask msg-rasa-rasa-brand-headline-font-regression-956bd423-review-20261016). Council SCOPED source review of bbe00e9c..956bd423073005e8c18265d9cb68a9e6f39d4343 (a test-only delta). Excluded: the full make verify, the owner's run, rendered pages, publication. Verdict id zc-rasa-titles-956b-v1.
- The patch sha256 is fb5ba01a…c2cb (= source.json and manifest.json); apply on 201b9322 → 956bd423; lock 3aecea4a. EXACTLY 1 file, scripts/editor/titles.test.mjs; production fit code unchanged. Worktree: index 956bd423, 0 unstaged and 0 untracked. At the head: titles.test.mjs 15/15 pass; generate-og --check 0; prettier clean.
- THE GUARD'S INVARIANT: socialHeadlineFits renders the real buildSvg in both columns (600 and 568 px) and returns false when the hook isn't actually drawn (hookLines returns null → a silent title fallback); titles.mjs:239-245 makes that a finding.
  - hookLines (og-art.mjs:1125-1158) tries sizes 128 → 72 and refuses only if no size passes all of: (1) ≤ 3 lines; (2) the widest single word ≤ the column; (3) the label plus hook ≤ HOOK_BAND (426).
  - Branch (3) can never be the final refusal (at size 72 with ≤ 3 lines the height is ≤ about 275); highlighting has no separate refusal branch.
- THE FLIPPED EXPECTATIONS ARE JUSTIFIED BY MEASUREMENT (Council replica with the real pinned Newsreader):
  - "Test a *return-to-exchange correction*" fits at 72 in both columns (widest word 558 vs 600 and 568; 3 lines; height 275);
  - "Check the *replacement-card address*" fits at 80 (widest 562; 3 lines; 304);
  - the new negative, a highlighted 100-W word (6736 wide at 72), is refused at every size in both columns.
- MUTANTS (head / base):
  - always fits: KILLED / KILLED;
  - widest-word check removed: KILLED / KILLED;
  - line limit 3 → 2: KILLED;
  - line limit 3 → 99: SURVIVES / SURVIVES;
  - height check removed: SURVIVES / SURVIVES (not observable by this test);
  - highlight padding 0 and highlighting disabled: SURVIVE.
  COVERAGE IS UNCHANGED: the old negatives exercised only branch (2), and so does the new one. Nothing is weakened.
P3s:
- (1) add a LINE-COUNT negative (it closes the 3 → 99 survivor, a gap already at the base): `assert.equal(await socialHeadlineFits('Check the *delivery address* before you retry the refund for the order'), false);` (4 lines at 72 in both columns; true under the mutant);
- (2) highlight padding isn't counted in the widest-word check (og-art.mjs:1150-1154): "Check the *replacement-card address*" in the flipped 568 column at 80 gives a 574 px highlighted line, 6 px over, accepted. It spills into the 72 px empty margin, so nothing is clipped. Pre-existing production code, but the new `true` expectation relies on it in that one column;
- (3) the fit check doesn't cover vertical position (pre-existing);
- (4) glued punctuation is never wrapped and line width isn't re-checked (theoretical; pre-existing).
Verdict: SOURCE APPROVE (scoped) at 956bd423 for the test-only delta. The invariant is not weakened, and the expectation flips are measured. No full-gate or publication approval implied.
