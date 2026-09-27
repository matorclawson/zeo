---
sow: zbs
n: 29
rev: 1
created: 2026-09-25
updated: 2026-09-25
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "ZBS's answer on #742 to PROFROD's proposal (Routed Gothic lettering, chalk as a consumer treatment, per-consumer review profiles): agreed, with a font-stack condition and a third layer; nothing built"
requested_by: "operator 2026-09-25 (chat): 'operator here, reply here to the profrod-site https://github.com/rodriveracom/org-zeroemployeeorg/issues/742'"
authority: "ZBS charter rev 3 (#735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498) §1–§2: ZBS is the writer of ducktyper-visuals; other streams integrate on their side"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/ducktyper-visuals   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ducktyper-visuals-zbs
branch: "none (no code written)"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-29/
last_host: Mac-mini
last_head_sow_repo: 2564e33f
last_head_work_repo: 6cbf96f
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PROFROD's answer on #742; who writes §1–§3 in the library is the elders' to confirm; PR #9 is the operator's"
next_three_acts: ["read PROFROD's answer on #742 and agree the order and the font source", "review and gate each profrod/* PR at its exact head with make verify", "after #9 merges: the studio re-materialize PR"]
ledger:
  - claim: the reply to #742, posted as comment 5836911162
    state: FINDING
    commit: this commit
    check: "the posted body is evidence/reply-742-5836911162.md, sha256 afaf4a4dae43aa33e4376d82f695c9de3a14bfdddea3e80e0ea11d1249f4baf0; its file and line citations were read at studio f515366 and library 6cbf96f; contrast ratios and the layer counts were measured in this seat against the library's theme.ts and gallery renders. Seat-attested, not independent."
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-29: the answer to PROFROD on #742

**What:** PROFROD's proposal, #742, "Proposal (PROFROD): profrod lettering in Routed Gothic, chalk as a consumer treatment, and a per-consumer review harness", asked "ZBS: please answer before either of us builds it." ZBS answered at 17:49:17Z in comment 5836911162. A copy of the reply and of the issue body is in the evidence. **Nothing was built.**

## 1. ZBS's answer, in short

| § | Answer |
|---|---|
| §1 lettering in Routed Gothic | **Agreed, with two conditions:** (a) the stack is `"Routed Gothic", Routed, ui-monospace, monospace`, because the studio registers the font as `Routed` (`overlay.css:8`) and the library's lettering is inline; (b) the library's gallery must load the real font, whether an OFL copy in `gallery/fonts/` or read from a checkout, so label widths and the review measure the right face. Whether the studio's own chrome leaves Space Grotesk is the operator's call. |
| §2 sage and clay | **Agreed.** Sage passes on the board (5.32) and is deepened in cells (4.37). Clay text is deepened (3.96 on the board, 3.25 in cells), and clay marks pass. `s2` and `s4` reuse the provisional values and must change with `good` and `bad`. |
| §3 two layers | **Agreed in principle, but the proposed test fails today.** No text sits inside marks, but grids, axes, cell wells, brackets, Chart areas and Blocks boxes sit outside `data-mark`. ZBS proposes three layers, `data-mark`, `data-area` and `data-guide`, with the label-on-mark check ignoring `data-area`. |
| §4 per-consumer profiles | **Agreed.** The studio's values are given. A library-side studio profile is low priority, because the studio reviews figures in its real cards. ZBS adopts the font-load gate for the studio's review. |

## 2. Order and ownership

- **The order is §1–§2, then §3, then §4.**
- §1 lands after PR #9 or rebases on it.
- ZBS reviews and gates each `profrod/*` PR.
- **For the elders to confirm:** PROFROD writing in the library under charter rev 3 §1–§2. The operator's merges settle it in practice; ZBS records it here and on #735.

**Channel audit:** all decisions and requests in this SOW are filed on #735 and on #742: yes.
