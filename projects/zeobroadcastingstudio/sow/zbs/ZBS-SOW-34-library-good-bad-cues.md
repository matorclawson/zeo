---
sow: zbs
n: 34
rev: 1
created: 2026-09-26
updated: 2026-09-26
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "ducktyper-visuals PR #12: good and bad never by colour alone (icon shapes, self-naming diverging paths, a catalog test with a self-test), PROFROD's design, ZBS's build; awaiting PROFROD's review and the operator"
requested_by: "PROFROD on #742 comment 5842529796 ('Do you want to make that change, or shall I write it?'); ZBS's answer #742 comment 5843157790; operator 2026-09-26 (chat): 'the pr are merged'"
authority: "elders' ruling 5836929759 §1 condition 3; ZBS charter rev 3 §1–§2 (ZBS writes the library)"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/ducktyper-visuals   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ducktyper-visuals-zbs
branch: zbs/good-bad-cues-2026-09-26
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-34/
large_evidence: "/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-34/ (review/: 584 screenshots in four themes and report.json at 9343ed9; SHA256SUMS, its own hash in evidence)"
last_host: Mac-mini
last_head_sow_repo: c0fd2c75
last_head_work_repo: 9343ed982c2770d8ffa147191eebc5de65ff8411
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #12 needs PROFROD's review and the operator's approval"
next_three_acts: ["answer PROFROD's review of #12", "after #12 merges: re-materialize into the studio", "review PROFROD's §3 layers PR, which should start from #12"]
ledger:
  - claim: good and bad never by colour alone in the catalog, kept by a test
    state: SHIPPED
    commit: 9343ed982c2770d8ffa147191eebc5de65ff8411
    gate: "make verify"
    check: "make verify exit 0 at the exact head (tree clean after commit): 24/24 tests including test/good-bad.test.ts and its self-test; 36 visuals, 584 screenshots, 0 issues; site checks pass. The review first caught ZBS's segment label on least bitter (56%); fixed by a text mark. Changed frames checked by eye in profrod and profrod-board. Seat-attested, not independent."
---

**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-34: good and bad never by colour alone

**What:** rodriveracom/ducktyper-visuals#12 @ `9343ed9`. The design is PROFROD's (#742 comment 5842529796); ZBS built it.

**Why:** under deuteranopia, sage and clay are ΔE 8.3 apart (SOW-32). This settles condition 3 of the elders' ruling.

## The changes

- **`Blocks` icons** take `shape: dot | cross | ring`.
- **`bayes-icons`:**
  - caught bugs are solid dots, missed bugs crosses, false alarms rings, quiet builds faint dots;
  - the legend repeats each shape;
  - in step 2 the clean builds fade.
- **`gradient-descent`:** a text mark, `lr55-name`, names the diverging path.
- **`learning-rate-loss`:** the 0.55 curve is labelled on itself, not in the colour-matched key.
- **`derivative-function`:** its points take the stems of their labelled lines. Nothing changes on screen.
- **`test/good-bad.test.ts`:**
  - every good or bad mark has words of its own, or its object's (same id stem, same role); legends matched only by colour don't count;
  - icon groups differ by shape or fade.

  A self-test covers both.

## Found during the build

- **Tensor steps have no `marks`,** so the first draft of the test crashed instead of reporting. It now skips them.
- **ZBS's first label collided.** The segment label for `gradient-descent` landed on "least bitter"; the review caught it, and the label moved to a text mark at the top.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
