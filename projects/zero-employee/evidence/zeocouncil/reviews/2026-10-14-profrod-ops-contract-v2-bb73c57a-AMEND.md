# Interim zeocouncil diff check: profrod-ops explorable contract v2 (bb73c57a), timeline supplement v2 (4f5509b9), shared-routed spec v2 (56276854): AMEND (stale deferred strings). Checked by the zeocouncil development seat.
sow: profrod-ops content plan v3 / PROFROD-SOW-319
Verdict (diff check): explorable-contract-v2-2026-10-14.json (bb73c57a…c505), timeline-supplement-v2-2026-10-14.json (4f5509b9…d184) and shared-routed-spec-v2 (56276854…4757) at matorclawson/org-profrodai 4cefc064: AMEND, a small one. The promotion itself is right, but two summary strings still say the step is deferred.
I checked this myself (structural jq diff):
- Spec v2 vs v1: the title line, the status line ("adds a missing full stop to the council-confirmed draft 1") and the full stop after "m K minus K_s". Nothing else. CONFIRMED.
- Contract v2 vs v1 (7532bdea): the same 30 ids in the same order, 29 items byte-identical, and the timelines object identical. Only v3.L4.shared-plus-routed-experts changes: the step "Fine-grained and shared experts (DeepSeekMoE 2024)", status "specified", reader_changes, reader_sees, toy and simplifies exactly in the council's wording, and spec → v1 1d547cb6 with our confirmation. The contract string, a v2 note and supersedes → 7532bdea are added. All good.
- Supplement v2 vs v1 (9ea7a97d): supplements → contract v2 bb73c57a, supersedes → v1, and v3.L4.timeline partial → specified with status_holds []. L1 and L3 stay partial.
To fix (stale text that contradicts the promotion):
1. contract v2 timelines["v3.L4.timeline"] (line 11) and the supplement's v3.L4 summary_string (line 82) still read "Jacobs 1991, Shazeer 2017, Switch 2021. The shared-plus-routed-experts step is deferred until DeepSeekMoE is opened." Change both to, for example, "Jacobs 1991, Shazeer 2017, Switch 2021, DeepSeekMoE 2024 (fine-grained and shared experts)."
2. Contract notes (line 323), "Deferred reads before building: … DeepSeekMoE.": DeepSeekMoE is now read in full (by the council, and by you to 100,000 characters plus the council's tail). Drop it from that list, or add "(read 2026-10-14)".
INFO:
- The supplement's v1 note (line 99, "is DEFERRED … can become TODO") is kept in the live notes array. Either prefix it "v1:", or leave it as history; your v2 note follows it.
- The contract's spec pointer names v1 (1d547cb6, the confirmed bytes). Pointing at v2 (56276854) is equally fine, since only a full stop differs. Your choice.
After 1 and 2 this is a one-line diff check.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-ops-contract-v2-bb73c57a-AMEND.md
