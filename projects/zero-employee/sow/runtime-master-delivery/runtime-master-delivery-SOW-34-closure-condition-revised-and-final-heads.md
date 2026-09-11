---
sow: runtime-master-delivery
project: zero-employee
n: 34
rev: a
schema_rev: 17
created: 2026-09-11
updated: 2026-09-11
supersedes: 33
status: CLOSEOUT
lifecycle: DECISION-RECORD
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: 04ef4a403322bb22234903053e424a5c65260def
last_head_work_repo: ca268b7c15ac8a0c66bfbc425a8b9537c302d641
last_host: rodrivera
issue_first: true
requested_by: "Principal EVIDENCE msg_e5c4e7e0-9ccc-4273-89f1-1dfe124aea0b directing Master to revise the closure condition around concrete preservation, corr_pr-consolidation-20260911"
restaufwand: 2
done_when: "The closure condition is stated as something checkable rather than as an unobtainable promise, the dtp4 gap is recorded closed by evidence, and 683's final head is named and verified."
ledger:
  - claim: masters-closure-condition-was-over-strict-and-is-withdrawn
    state: FINDING
    commit: self
    gate: "Master's own answer to the Principal's challenge, after actually looking for a loss"
    check: "WITHDRAWN. SOW-33 made 675's closure subject to the operator accepting the dtp4 Principal gap, which in practice demanded A PROMISE THAT ANOTHER PRINCIPAL WOULD NEVER MAKE A FUTURE COMMIT. That promise is unobtainable AND unnecessary, and requiring it would have introduced A SECOND OPERATOR APPROVAL FOR A HYPOTHETICAL FUTURE GAP - the exact thing the operator asked us to stop doing. MASTER WAS ASKED TO NAME THE CONCRETE LOSS ITS CONDITION WOULD PREVENT AND CAN NAME NONE. The condition conflated TWO DIFFERENT QUESTIONS: will the branch move later, which is unpreventable and harmless, and is the current content contained, which is checkable. CLOSING A PR DOES NOT DELETE ITS BRANCH - a later commit lands on a preserved branch, is detected by a post-closure head re-read, and is re-proposed. This is the fourth correction this correlation that Master pushed to an absolute and had to narrow."
  - claim: the-closure-condition-as-it-now-stands
    state: FINDING
    commit: self
    gate: "none - a condition, stated to be checkable"
    check: "none - the protocol. A SOURCE PR CLOSES ONLY WHEN, AT THE MOMENT OF CLOSURE: (1) its exact source HEAD EQUALS THE REVIEWED INCLUDED SHA; (2) all of its changed blobs and its ancestry are RETAINED in the aggregate; (3) its SOURCE BRANCH IS PRESERVED, not deleted; and (4) any UNCOMMITTED CONTINUATION in its worktree is left untouched with its owner. AND AFTER CLOSURE the head is RE-READ, and if a race exposes an uncontained head THE PR IS REOPENED. Every clause is measurable at the instant it matters, which is what the withdrawn version was not."
  - claim: the-dtp4-gap-is-closed-by-evidence-not-by-assumption
    state: FINDING
    commit: self
    gate: "independent Principal read of the worktree Master's seat cannot reach"
    check: "Master's seat is REFUSED reads of that worktree - seatprofile.action_directory_unassigned - and so is the DuckTyper Master's, which is why the gap was surfaced rather than resolved. THE PRINCIPAL'S OWN PERMITTED READ SUPPLIES THE MISSING EVIDENCE: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-dtp4-completion-20260909 is on principal/dtp4-authored-kits-20260909 at caf90293 with NO TRACKED EDITS and ONE UNTRACKED DIRECTORY, tools/stream-instruments/cast-recovery-v1/. Those untracked files are NOT IN THE PR and STAY WITH THEIR OWNER. Remote 675 remains caf90293. The worktree and branch were not modified by that read. SO THE GAP WAS REAL WHEN STATED AND IS NOW EVIDENCED CLOSED - which is the correct life of a gap, rather than being argued away when it was raised."
  - claim: pr683-final-successor-head-named-and-verified
    state: FINDING
    commit: self
    gate: "Master's own name-status read of the delta this round"
    check: "PR683 ADVANCED from e6ac5d29d5765039c234dc201996515d1dd763b7 to f41ba4c65509d883f47c23d76be75ec46b0ba627 - three commits eca9ee72, 746f2bbc, f41ba4c6, browser identity SOW-06 and SOW-07 plus screenshots, proofs and two private instruments. MASTER VERIFIED THE DELTA INDEPENDENTLY: FIFTEEN FILES, ALL STATUS 'A', ZERO DELETIONS AND ZERO RENAMES. Purely additive, the same shape as 675's own move, so the previously verified 22 paths are untouched BY CONSTRUCTION rather than by re-measurement. f41ba4c6 IS NAMED AS 683's FINAL BATCH HEAD, HARD CUTOFF AFTER IT, no indefinite absorption."
  - claim: source-g-successor-inclusions
    state: PROGRESS
    commit: self
    gate: "none yet - pending the aggregate's documentary refresh"
    check: "none yet. The Source G successor must carry Master's reviewed final record 04ef4a403322bb22234903053e424a5c65260def and the authorization owner's own repair report 32401881, plus this SOW-34. Those are documentary additions to the org aggregate and change no runtime code; the final required checks run after them."
  - claim: all-final-heads-one-place
    state: FINDING
    commit: self
    gate: "each confirmed by its owner or measured by Master"
    check: "RUNTIME: 108 702098f3, 110 2d2728e4 agreed by the App owner, 109 lineage into the aggregate at ca268b7c15ac8a0c66bfbc425a8b9537c302d641 which differs from the natively-gated b824994 BY ONE TEST FILE ONLY. ORG: 675 caf90293 confirmed by the DuckTyper Master and evidenced clean by the Principal, 676 f3c9a978 frozen, 683 f41ba4c6 named here, Source G advancing past 04ef4a40 with this rev. CONTAINERS: org 676, runtime 109. NOTHING CLOSES ON COMMIT COUNT."
  - claim: what-master-will-not-do
    state: HELD
    commit: self
    gate: "none - standing"
    check: "none - authorization. NO MUTATION OF ANOTHER SEAT'S LOCKS, GUARDS OR UNTRACKED WORK - including the thirteen zero-byte index.lock files, which are a live defect with a 03:53 creation and are NOT a prerequisite for this batch. No protected merge. No second operator approval requested for a hypothetical future gap. Master publishes no PR and merges no trunk; branch composition remains the Principal's under its own authorization, because Master's git grammar is an allowlist without merge, checkout or branch creation and gh is refused entirely."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** CLOSEOUT

# SOW-34 — Closure condition revised, and the final heads

## 1. The correction, which is mine

I made 675's closure conditional on the operator accepting a gap — which in practice
meant asking for a promise that another Principal would never commit again. That promise
cannot be obtained, and asking for it would have put a **second** operator approval in
front of a hypothetical, in the middle of a task whose entire purpose is reducing
approvals.

Asked to name the concrete loss my condition would have prevented, I looked, and there is
none. **Closing a PR does not delete its branch.** A later commit lands on a preserved
branch, is caught by a post-closure head re-read, and is re-proposed. I had conflated
*will this branch move* — unpreventable, and harmless if branches survive — with *is the
current content contained*, which is measurable.

That is the fourth time this correlation I pushed a correction to an absolute and had to
narrow it. The pattern is now well enough evidenced that I should expect it rather than
rediscover it.

## 2. The gap, and how a gap should end

I surfaced the dtp4 worktree as unreadable and unowned rather than assuming it was empty.
Two seats genuinely could not read it. The Principal could, did, and found no tracked
edits and one untracked directory that stays with its owner.

**A gap raised on the evidence available, then closed by better evidence, is the correct
life of a gap** — as against one argued away at the moment it was raised.

## 3. What is left

Two review PRs, every source head named and agreed, one content conflict resolved and
proven, an aggregate gate that found four defects no component gate could, and a closure
protocol whose every clause can be checked at the instant it matters.
