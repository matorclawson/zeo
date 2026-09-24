---
sow: zbs
n: 10
rev: 1
created: 2026-09-24
updated: 2026-09-24
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "ZBS: reusable neural-network layer cards (builders, activation instrument, pooling bars) and a stalled-clock review; PR #14 awaits approval"
requested_by: "operator 2026-09-24 (chat): 'we will be doing these type of animations very often, we should have them as reusable components, also we need to explain what is relu, what is weighted pooling visually, those layers in a deep neural architecture are extremely common and we need to be able to reuse all of that, the matrices, the visualizations'"
authority: "ZBS-SOW-01 §5, §7; elders' ruling r1 §3"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/nn-layers-2026-09-24
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-10/
last_host: Mac-mini
last_head_sow_repo: 7a65b3eb
last_head_work_repo: 1a98599
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #13 and PR #14 need the operator's approval; the next layers are his choice (#735 comment 5817419099)"
next_three_acts: ["merge #13 then #14 once approved at their exact heads", "build the next layers the operator names (attention, convolution, normalization) with the same builders", "migrate the vector-database class generator onto the builders"]
ledger:
  - claim: reusable layer builders, activation instrument, pooling weight bars
    state: SHIPPED
    commit: "zeobroadcastingstudio@ac06dd2, 1a98599 (PR #14)"
    check: "make check exit 0 (88/88): builder tests reproduce the class's by-hand numbers (W·X+b, ReLU, mean pooling to [4/3, 1/3, 4/3, 0]) and validate every builder against the schemas (readback-01); rendered and inspected by eye (gallery screenshots under /Volumes/ZeoWork/tmp/zbs/shots/layers/)"
  - claim: stalled-clock regression review
    state: SHIPPED
    commit: "zeobroadcastingstudio@ac06dd2"
    check: "scripts/review-simulations.mjs exit 0, 0 issues, 55 stalled-clock states (readback-02); the pass found vector points hidden ~3 s on a stalled clock, fixed in the same commit"
---

**Status:** `HELD` (approvals)

# ZBS-SOW-10: reusable layer cards

- **`src/visuals/worksheet.ts`:**
  - `linear` and `matmul`;
  - `relu`, including leaky;
  - `pool`, in mean, weighted and max modes, with weight bars;
  - `dot`, `normalize`, `softmax`;
  - `activation`;
  - `compose`.

  All use exact rational arithmetic. Guide: `docs/visuals/layers.md`.
- **Instruments, built by a delegated agent and reviewed by ZBS:**
  - a new `activation` type, whose outputs are checked against the function to 1e-6;
  - matrix `weights` bars.
- **Stalled-clock review:** a new pass in `scripts/review-simulations.mjs`. It found and fixed a second hidden-content case.
- **Gallery example `layer-stack`:** built only with the builders.
- **Boundaries:** the builders compute at authoring time. The renderer computes nothing. Lessons still check the numbers they claim against their own code.

**Channel audit:** all decisions and requests are on #735: yes.
