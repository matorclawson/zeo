---
sow: zbs
n: 14
rev: 1
created: 2026-09-25
updated: 2026-09-25
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "ducktyper-visuals: five probability visuals for two variables (2-D Gaussian, tree, conditional zoom, independence, joint and marginal); catalog at 30; PR #4 awaiting the operator"
requested_by: "operator 2026-09-25 (chat): 'ok, continue', answering ZBS's next step posted on #735 comment 5826207101 (the 2-D Gaussian, probability trees, conditional probability)"
authority: "ZBS-SOW-01 §7; the operator's direction recorded on #735 comment 5825708032 (ZBS keeps ducktyper-visuals)"
charter: "ZBS-SOW-01-charter-2026-09-23.md sha256 c193fae0fbaab71e892869a7f74d3684947d5a0bb79a1ac629685837276d51da"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/ducktyper-visuals   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ducktyper-visuals-zbs
branch: zbs/probability-more-2026-09-25
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-14/
large_evidence: "/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-14/ (472 screenshots in 4 themes, the site pages, report.json; SHA256SUMS)"
last_host: Mac-mini
last_head_sow_repo: 099493e5
last_head_work_repo: 4e7ad06
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #4 needs the operator's approval of 4e7ad06"
next_three_acts: ["after #4 merges: re-materialize into the studio in a small PR so figure cues can use the five new ids", "next batch: calculus fundamentals the textbooks lean on (derivative as slope, gradient descent on a surface), on the same components", "a label-scale option for narrow site columns if the profrod-site zeo asks for one"]
ledger:
  - claim: five two-variable probability visuals and two new mark types
    state: SHIPPED
    commit: "ducktyper-visuals@4e7ad06 (PR #4)"
    check: "Structural gate, seat-attested, not independent (r1 §3): make check exit 0, 20/20 tests; make review 30 visuals, 472 screenshots, 0 issues, host-CSS check on 30, site checks pass (readback-01). Teaching quality and look: the operator judges by eye."
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` · **Lifecycle:** HANDOVER

# ZBS-SOW-14: probability with two variables

**What:** rodriveracom/ducktyper-visuals#4 @ `4e7ad06`. It adds five visuals, bringing the catalog to 30 (14 linear algebra, 16 probability).

## 1. The visuals

Four of them share one story, in exact rationals: it rains on 30% of Mator's delivery days, and a delivery is late 40% of the time in rain and 10% when dry.

| id | What it teaches |
|---|---|
| `gaussian-2d` | Covariance. 240 seeded samples move as Σ stretches and tilts. The 1σ and 2σ ellipses carry their true 2-D shares, 39% and 86%, and step 1 counts the samples inside. Main axes come from the eigenvectors |
| `probability-tree` | Multiply along paths; the law of total probability (0.19); P(rain given late) ≈ 63% |
| `conditional-zoom` | P(late given rain) as zooming: the rain column becomes the whole square, 0.12 ÷ 0.3 = 0.4 |
| `independence` | Independence as one straight boundary. Dependence breaks it, and the product check fails |
| `joint-marginal` | A joint table and its row and column sums, each adding to 1 |

**Component additions:** `Plane` gains `cloud`, whose points tween; `Blocks` gains `line`.

## 2. Found and fixed during the build

- **Found by eye:**
  - the gaussian ellipse labels crowded each other and sat on an axis; they now sit above each ellipse's top;
  - the tree's posterior step failed to mark the "dry, late" leaf, which is part of the denominator, as late.
- **Found by the schema:**
  - camelCase ids;
  - a caption over 160 characters;
  - a word used as an operator.
- **Found in the records:** the SOW-13 closeout push was refused for invalid status values (`DONE`, `CLOSED`). It was fixed with a new commit (`CLOSEOUT`, `CLOSEOUT-RECORD`), and the gate passed at `099493e5`. A correction was posted on #735 (comment 5826213712).

## 3. Gate at `4e7ad06` (readback-01)

- `make check`: exit 0, 20/20 tests.
- `make review`: 30 visuals, 472 screenshots, 0 issues. The host-CSS check covers 30 visuals, and the site checks pass.

## 4. Still the operator's

Approve ducktyper-visuals#4. After it merges, ZBS re-materializes the studio copy in a small studio PR.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
