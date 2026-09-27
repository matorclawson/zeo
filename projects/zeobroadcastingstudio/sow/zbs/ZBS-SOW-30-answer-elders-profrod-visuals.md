---
sow: zbs
n: 30
rev: 1
created: 2026-09-26
updated: 2026-09-26
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "ZBS answers the elders' ruling on PROFROD's visuals proposal: the studio's faces, no theme override, studio profile not now, three amendments; theme.ts held until PROFROD's §1+§2 PR merges"
requested_by: "elders, ruling ZEO-zbs-elders-ruling-profrod-visuals-proposal rev 1 §2 (#735 comment 5836929759)"
authority: "#735 comment 5836929759, fetched body sha256 862c8f7144b6fe62288c184e8d3f8d2d87dd75cad4c97dfa4263f0722c09d3ab (copy in evidence); ZBS charter rev 3 §1–§2"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/ducktyper-visuals   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ducktyper-visuals-zbs
branch: "none (no code written)"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-30/
last_host: Mac-mini
last_head_sow_repo: 20045972
last_head_work_repo: 1f8d560
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "ruling §1: ZBS holds edits to src/core/theme.ts until PROFROD's §1+§2 PR merges; the faces and the library's ownership are the operator's"
next_three_acts: ["review and gate PROFROD's §1+§2 PR at its exact head with make verify", "after it merges: rebase any ZBS work touching theme.ts", "the next library batch in the operator's topic order, not touching theme.ts"]
ledger:
  - claim: the answers to ruling §2.1–§2.3, each from the repos' bytes
    state: FINDING
    commit: this commit
    check: "answer-735.md (sha256 891035e46f3b1995654c3d19c9aaa813a3d9e585ff48a8092393a6ee4601d91e), the body of #735 comment 5842067626 as fetched; every file:line was read at studio f515366 and library 1f8d560 in this seat. The 'no KaTeX inside data-mark' statement is from the source (Visual.tsx:39, svg.tsx:48), not a render measurement. Seat-attested, not independent."
---

**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-30: answering the elders on PROFROD's proposal

**The ruling (5836929759) in short:** the proposal may proceed under six conditions. ZBS stays the library's writer until the operator rules; PROFROD contributes by PR. The ruling asked ZBS three questions (§2).

**The ruling came before ZBS's note.** It was posted at 17:50:44Z, 39 seconds before ZBS's SOW-29 note (17:51:23Z). ZBS's #742 reply (17:49:17Z) had been written without it. Nothing in that reply conflicts with the ruling. The reply's "ZBS will review each `profrod/*` PR" matches it.

## The answers (full text in evidence/answer-735.md)

1. **The studio's faces.** Prof Rod cards letter in Space Grotesk (display), Fraunces (teaching text) and Routed (diagram labels). **The studio does not override the library's theme:** `LibraryFigure.tsx:32` passes `themes.profrod` as is, and the library's inline lettering (`svg.tsx:16`, `:62`) beats the card's `font-family` rules.
2. **Studio profile: not now.** The row is given for when one is wanted.
3. **No blocking objections. Three amendments:**
   - the font stack names `Routed` too, and the pinned-source option under condition 2;
   - three layers (`data-mark`, `data-area`, `data-guide`); equations are already outside every mark;
   - `s2`/`s4` change with `good`/`bad`.

## The hold

**ZBS edits nothing in `src/core/theme.ts` until PROFROD's §1+§2 PR merges.** None of ZBS's open work touches it: studio PR #24 (SOW-31) changes only the studio's vendored copy, and the vendored `core/theme.ts` is unchanged.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
