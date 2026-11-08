sow: profrod-ops content plan v3 (ask msg-profrod-ops-council-diffcheck-edb86369-d4c65167). Council DIFF CHECK of the fixes for zc-profrodops-backfill-0fca-v1 and zc-profrodops-uvsky-352d-v1. New quotes were checked with grep -F on both sides. Frontmatter on all 8 changed notes: draft: true, publishedAt "2099-12-31". Verdict id zc-profrodops-diffcheck-edb8-d4c6-v1.
(a) backfill 0fca2b35 → edb86369c3cff32d8a105d32af4388905a4ef131: one commit; EXACTLY the six notes changed (METR untouched).
- Note 6:
  - the P1 is FIXED EXACTLY (the X version matches our text verbatim);
  - the open-models P2 is applied (14/50 → 0/50, 11/47 → 1/50, 16/49 → 8/49);
  - the layer-wise P2 is applied;
  - the body's "Under its native search" and "pooled … under frozen retrieval" are correct;
  - the lower-bound sentence is accurate (17.5 points);
  - new P3: the added gpt-oss-20b/gemma-4-31b sentence is the source's wording verbatim without quote marks ("The same crossover appears in gpt-oss-20b, while in gemma-4-31b the outdated club rises first and stays ahead"). Rephrase it or quote it;
  - minor: "failed checks" → "failed fact-sheet checks".
- Note 4: all four P2s are applied (the ERQA condition; the shortcut condition plus the verbatim "our best performance compared to previous Gemini models."; the non-verbatim quote removed; "internal test" tied to the cornhole demonstration); the P3s are applied. Nit: the source capitalises "Relying on pure reasoning".
- Note 5: the P2 is applied properly (summarization is the earlier measure; the 8.6 gap tests it; the newer defenses are measured by extraction; cat-and-mouse is attributed to distillation). New P3: "reduction in harvested reasoning" → "harvested data … by around 90 to 99%".
- Note 3: the P2 is applied in the X, LinkedIn and body versions (a separate server; Llama3.1-8B stand-in; "because the cloud nodes were too small for larger models").
  - P3: "In that evaluation a 9B model…": the source says "In our evaluations", so broaden it and/or quote it;
  - "on each node" → "on each node it reached";
  - the X version still says "cheap hardware".
- Note 2: the quote P2 is applied verbatim; the P3s are applied (inspired by; scan findings; reproducer marked "my judgment"); "early version" not applied (minor).
- Note 1: the persistence hedge is applied.
- SKIPPED P3s: none rises above P3. The two worth a later sentence:
  - the unintended-actions note still omits the post's broadest remediation (live internet access off for all internal evaluations), and the take is about internet in evals;
  - the distillation note's "blocked requests are now charged" reads as new, while the source says "we have resumed charging".
VERDICT (a): CLEAN. The P1 is fixed exactly, every P2 is applied correctly, and no new factual error was introduced.
(b) daily 352d9559 → d4c651679b4133131e53535b406a545d691ce249: one commit; exactly the 17-Oct (grader) and 19-Oct (UV sky) notes changed.
- Note 1: the garbled Limits sentence is fixed correctly, with no other change.
- UV sky:
  - all three P2s are applied ("the limit the post leaves implicit"; "After several rounds of refinement, the estimates came 'to within about 10%'"; "much of the galactic plane, which GALEX skipped and which was largely predicted", an acceptable simplification);
  - the Limits P3 is applied;
  - "hid known regions" is fixed in the body only; the X and LinkedIn versions still say "hiding known regions" (minor).
VERDICT (b): CLEAN. No new claims or errors.
A fact pass only, not an editorial or publication approval.
