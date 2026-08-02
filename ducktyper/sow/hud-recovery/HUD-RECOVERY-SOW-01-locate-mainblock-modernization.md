---
sow: hud-recovery
project: ducktyper
rev: a
n: 1
schema_rev: 12
created: 2026-07-13
updated: 2026-07-13
supersedes: none
status: DRAFT
lifecycle: RECON
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: TBD-provision-fresh-off-origin-main
branch: read-only-recon-no-branch-needed
last_host: riverar
last_head_work_repo: 676924e902fe4b44ee008954a2fbca3e9be41180
issue_first: true
# CHARTER. FONT-INFRA SOW-04's completed render exposed a mixed-version HUD: modernized
# wordmark/upper-right/banner, but the "What it means for you" Main block is the OLD cramped
# layout (top-anchored, smaller fonts, poor vertical-space use). NOT caused by the font fix
# (loader-only diff); it is a pre-existing state of main, masked by the render hang. The
# HUD-modernization effort has its OWN durable chain: sow/hud/ rev-b..rev-q (16 revs, Jun
# 15-28). A fresh Claude READS that chain to answer: where is the Main-block modernization,
# and why is it not on main? This is a RECON (read the record), not archaeology or a guess.
ledger:
  - claim: "mainblock-modernization-located — the sow/hud chain + git history establish where the Main-block layout modernization lives (on main / reverted / unmerged branch / never built)"
    state: PLANNED
    check: "read sow/hud/ rev-q..rev-b newest-first, extract ledger commits binding the Main-block layout modernization, check each against origin/main (git merge-base --is-ancestor + git log for reverts). FINDING states the verdict byte-grounded, not assumed."
---

# HUD-RECOVERY SOW-01 - locate the Main-block modernization (RECON charter)

> FONT-INFRA SOW-04 shipped the font fix and, on the first complete render, exposed a
> mixed-version HUD (modernized chrome, OLD cramped "What it means for you" Main block).
> Proven exposed-not-caused (loader-only diff, base = origin/main 676924e9). The
> HUD-modernization effort recorded itself in sow/hud/ (rev-b..rev-q). This is what the SOWs
> are FOR: a fresh Claude reads that chain to figure out what happened, rather than Master
> guessing or blind-archaeology. Read-only recon; produces a FINDING that answers Q1 so
> Master routes the recovery (Q2).

## A. The question (precise)
On origin/main 676924e9, the HUD renders a MIXED version: the Sovereign Agents wordmark,
upper-right text, and bottom social banner are the NEWER larger-font modern treatment, but
the "What it means for you" Main block is the OLDER layout - top-anchored, cramped, smaller
fonts, poor vertical-space use. The modernization (element positioning, vertical-space
maximization, larger fonts) reached the chrome but NOT the Main block. WHY? Four hypotheses
to distinguish byte-grounded:
1. The Main-block modernization landed on a branch that never merged to main.
2. It merged, then a later commit reverted the Main-block half (but not the chrome).
3. It was designed/claimed in the chain but never actually built (a SHIPPED claim with no
   real commit, or a DESIGN that never became PROGRESS).
4. It landed in a different component than the render reads (wired to the wrong place).

## B. Boot + read the chain (read-only, no build)
1. Section 0/1 boot - identity handshake, Boot Block. You are a RECON stream; you need a
   worktree to git-log against, but you LAND NO CODE.
2. Provision a fresh worktree off current origin/main (verify origin/main live; the font fix
   may have landed since this charter - if MAIN_FONT exists, use it as the base and note it).
   Read-only: you will git-log and read files, not edit.
3. Read sow/hud/ NEWEST-FIRST: rev-q-handover, rev-p, rev-o-handover, ... back to rev-b. The
   handovers (o, q) carry resume pointers + what-was/wasnt-done - start there. Extract every
   ledger claim that touches the Main block layout / positioning / vertical-space / font-size
   modernization, and the commit each claim binds to.

## C. Check each candidate commit against main (byte-grounded)
For each ledger commit the chain binds the Main-block modernization to:
- git merge-base --is-ancestor <commit> origin/main -> is it ON main?
- If ON main: git log --oneline <commit>..origin/main -- <the Main-block component path> ->
  was it reverted or overwritten by a later commit? (a revert is the hypothesis-2 case).
- If NOT on main: which branch has it? git branch -a --contains <commit>. Is that branch
  merged, abandoned, or in flight?
- Read the actual Main-block component on main vs at the modernization commit (git show) -
  is the modernized layout genuinely absent, or present-but-not-rendering (wiring)?
Content-address every claim; a chain SAYS a thing shipped, the git history PROVES whether it
reached main (the same instrument-vs-ground the whole org runs on).

## D. The FINDING (what you produce - no recovery, just the located truth)
A superseding SOW (status FINDING) stating, byte-grounded:
- WHERE the Main-block modernization is (on main+reverted / unmerged branch <name> / never
  built / mis-wired), with the commit SHAs and the git checks that prove it.
- WHICH hypothesis (A.1-4) the bytes support, and the falsifying evidence for the others.
- IF recoverable: the exact commit/branch to recover from, and whether it is a clean
  cherry-pick/merge or needs conflict work (do NOT recover it - just locate + assess).
- IF a revert: the revert commit + why it was reverted (read that commit's message + any SOW
  that records the revert decision - it may have been deliberate).

## E. Scope - what you do NOT do (circle of control)
- Do NOT recover/re-land the modernization. This SOW LOCATES it; Master routes the recovery
  to an owner (likely LLMaLS-HUD as HUD-surface owner, or a dedicated unit) once located.
- Do NOT touch the font fix (FONT-INFRA - landing independently per Master ruling).
- Do NOT edit the HUD components. Read-only recon.
- If the chain reveals the modernization was DELIBERATELY reverted (a real decision recorded
  in a SOW), that is a finding, not a regression to blindly re-land - surface it, Master rules.

## F. Resume pointer
Cursor HUD-RECOVERY-01 (DRAFT, read-only recon). Read sow/hud/ rev-q..rev-b newest-first,
extract Main-block modernization ledger commits, check each against origin/main (ancestor +
revert check), produce a FINDING locating the work + assessing recoverability. No code
landed. Master routes Q2 (recovery owner) on your FINDING. This answers FONT-INFRA SOW-04 Q1.

HUD-RECOVERY-SOW-01
