---
sow: zbs
n: 28
rev: 1
created: 2026-09-25
updated: 2026-09-25
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "ducktyper-visuals: six calculus visuals (derivative as limit and function, chain rule, gradient descent, learning-rate loss, gradient check); catalog at 36; PR #9 awaiting the operator"
requested_by: "operator 2026-09-25 (chat): 'operator here, focus on the next library batch'"
authority: "ZBS charter rev 3 (#735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498) §4: with §5 done or ruled (SOW-27), line B batches resume in the operator's topic order"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/ducktyper-visuals   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ducktyper-visuals-zbs
branch: zbs/calculus-2026-09-25
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-28/
large_evidence: "/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-28/ (28 screenshots of the six visuals in the Prof Rod theme; SHA256SUMS)"
last_host: Mac-mini
last_head_sow_repo: 9d416d2b
last_head_work_repo: df3953af6eb08dc2f96f71acc2a5371b751accb2
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #9 needs the operator's approval; the story setting (the current cast or Lucy's shop) is his to decide"
next_three_acts: ["after #9 merges: a studio PR that re-materializes the library (36 visuals, and profrod's #7)", "the operator's answer on Lucy's shop decides whether the catalog's captions move in one pass", "the next batch in the operator's topic order"]
ledger:
  - claim: six calculus visuals, every value computed
    state: SHIPPED
    commit: df3953af6eb08dc2f96f71acc2a5371b751accb2
    gate: "make verify"
    check: "make verify exit 0 at the exact head: 22/22 tests; 36 visuals, 584 screenshots in four themes, 0 issues; host-CSS, stalled-clock and site checks for all 36; caption claims re-computed in readback-01. Teaching quality and look: none — the operator judges by eye."
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-28: the calculus batch

**What:** PR #9 @ `df3953a` adds six visuals, bringing the catalog to 36.

| id | What it teaches |
|---|---|
| `derivative-slope` | Secant slopes of 30, 25 and 21.25 close on the tangent's 20: the derivative as a limit |
| `derivative-function` | A sliding tangent traces h′(x) = x²/2 − 1, whose zeros at ±√2 are the hilltop and the valley |
| `chain-rule` | A 0.01 nudge through u = 3x + 1 and y = u², measured at 24.09 against 3 × 8 |
| `gradient-descent` | A bowl's contours, with learning rates 0.2 (converges), 0.45 (zigzags) and 0.55 (diverges) |
| `learning-rate-loss` | The same four rates as loss curves |
| `gradient-check` | Float64 finite-difference errors of sin at 1: forward is best near 10⁻⁸, central near 10⁻⁵ at about 10⁻¹¹ |

**Readers v3 §5, applied:** every value is computed, one mechanism per scene, and each equation is bound to its picture term by term. Caption claims were re-computed (readback-01).

**Found and fixed:**

- **By the review:** 10 label collisions, from loss-curve labels piled at step 30 and one label off the chart.
- **By eye:** a curve label that fell back to ink, a label on a curve, and a label on a line.
- **By reading the captions:** a rounded "reaches 0", now "below 0.001", and hyphen exponents, now superscripts.

**Gate at the exact head:** `make verify` exit 0. 22/22 tests; 584 screenshots, 0 issues.

**Story setting.** The new visuals use the current cast (Mator, Quackster). Readers v3 §5 proposes Lucy's shop, and the operator has not decided. The story lives only in captions and labels, so it can move in one pass.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
