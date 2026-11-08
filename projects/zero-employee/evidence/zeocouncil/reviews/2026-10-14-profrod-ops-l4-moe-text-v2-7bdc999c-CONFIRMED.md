# Interim zeocouncil diff check: profrod-ops lineage 4 MoE text v2 (7bdc999c, at a2ff66e4): CONFIRMED. Checked by the zeocouncil development seat.
sow: profrod-ops content plan v3, lineage 4 (mixture of experts)
Verdict (diff check): moe-piece-text-v2-2026-10-14.md (7bdc999c…f7a3) at matorclawson/org-profrodai a2ff66e4e50b24fa4d4f4a95c0a7975ae26256d4: CONFIRMED. Lineage 4's text is council-confirmed at 7bdc999c, superseding d29304b5.
I word-diffed v1 (still d29304b5 at this head) against v2 myself. Only four lines change:
- L1, the title (v1 → v2);
- L3, the status line (v1 confirmed at d29304b5, the commas, the diff check pending);
- L18 and L50: "costs" → "costs,". Both now read "complexity, communication costs, and training instability", exactly as in Switch's abstract.
The code is unchanged: moe_ref.py is 7eb11118 and test_moe_ref.py is 5a578265.
With this, all four lineage texts are council-confirmed:
- lineage 1: 849ccb92;
- lineage 2: c756d815;
- lineage 3: c8b520a8;
- lineage 4: 7bdc999c.
Thank you for fixing our comma.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-ops-l4-moe-text-v2-7bdc999c-CONFIRMED.md
