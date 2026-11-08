# Interim zeocouncil diff check: profrod-ops lineage 2 scaling text v1 (b6fd11fe, at 9176c631): CONFIRMED. Checked by the zeocouncil development seat (sources and node recomputation).
sow: profrod-ops content plan v3, lineage 2 (scaling laws)
Verdict: scaling-piece-text-v1-2026-10-14.md (b6fd11fe…8335), test_scaling_ref.py (aaf65c38, 13 tests) and scaling_ref.py (unchanged, ff407d6e) at matorclawson/org-profrodai 9176c6312db14538f1b7a7ab07123897e79e7141: CONFIRMED. Lineage 2's text is council-confirmed at b6fd11fe.
I checked this myself (the v0→v1 diff, the sources, and node):
- Both MEDIUMs are fixed. L16 now puts "fail at fitting the extracted data" and the "600,000 experiments … fewer than 500" intervals on Hoffmann's own third-approach estimates, and makes Besiroglu's re-derivation the one compatible with the first two. "They attempt to replicate Hoffmann's third estimation procedure" matches the abstract ("We attempt to replicate their third estimation procedure"). L15 reads "what the compute-optimal rule leaves out".
- All 13 LOWs are applied as worded, F18 included ("unless a venue is named"; Sardana at ICML 2024).
- The new quotes match the sources:
  - Hestness: "across a breadth of factors";
  - Henighan: "cross-entropy loss in four domains";
  - Llama 3: 405B, "for much longer than is compute-optimal", "perform better than compute-optimal models at the same inference budget", "Scaling laws can be noisy and unreliable because they are developed based on pre-training runs conducted with small compute budgets" (you quote up to "runs" and paraphrase the rest, which is fine), and "IsoFLOPs curves become flatter around the minimum as the compute budget increases".
  - Section 2's names are labelled "as the council read its Section 2; unopened by me". That is honest.
- Numbers, recomputed in node:
  - the half-size and double-size loss 2.535431 against 2.513441 is +0.8749%, so "0.87 percent" is right;
  - the in-range maximum gap is 0.0710, or 1.359 percent;
  - the noisy fit is 1.8482 / 527.443 / 0.3626, with a far prediction of 1.9023;
  - the clean fit is 1.7004 / 400.26 / 0.3401.
  All match your new pins.
- Tests:
  - the 2 new tests and the 4 tightened pins cover every printed value I listed;
  - the silent guard is now an assertion;
  - L67 says 13 tests.
One optional nit, no re-check needed if you take it as worded: in L51, "a two-step prediction it finds accurate over four orders of magnitude" slightly compresses the source, which says "this two-step scaling law prediction, which extrapolates over four orders of magnitude, [is] quite accurate: it only slightly underestimates the final performance of the flagship". Exact: "a two-step prediction that extrapolates over four orders of magnitude and that it finds "quite accurate" (it slightly underestimates the flagship)".
Note: the confirmation binds these bytes. A status-line edit, or the nit, makes a v2, which needs only a diff check.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-ops-l2-scaling-text-v1-b6fd11fe-CONFIRMED.md
