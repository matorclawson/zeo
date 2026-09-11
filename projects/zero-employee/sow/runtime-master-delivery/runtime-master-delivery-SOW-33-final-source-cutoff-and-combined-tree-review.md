---
sow: runtime-master-delivery
project: zero-employee
n: 33
rev: a
schema_rev: 17
created: 2026-09-11
updated: 2026-09-11
supersedes: 32
status: CLOSEOUT
lifecycle: DECISION-RECORD
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: 9674d6fc763f02cea439fcb62fe61be1ec644e8b
last_head_work_repo: ca268b7c15ac8a0c66bfbc425a8b9537c302d641
last_host: rodrivera
issue_first: true
requested_by: "Principal EVIDENCE msg_6172218c-0326-4c0f-be42-117dc744b7c9 directing Master to file its final source-cutoff and combined-tree review for the org review record, corr_pr-consolidation-20260911"
restaufwand: 3
done_when: "The operator receives two review PRs with every source cutoff named, every containment claim attributed to who measured it, and the one gap that Master could not close stated as a gap rather than absorbed."
ledger:
  - claim: final-source-cutoffs-all-seven
    state: FINDING
    commit: self
    gate: "each head confirmed by its owner or measured by Master this round"
    check: "RUNTIME: PR108 702098f3377a0f130cc168c21dc3a05aad019abb. PR110 2d2728e48b7893ecd0cb835283704b9b1caa42c8, SUCCESSOR HEAD, agreed by the App owner as a hard cutoff with its own in-flight work held OUT as a separate continuation by its own choice. PR109 lineage tip 15c8fe7c24c3fc3a9c4ed2af9f4bf105ddbd96fa carrying 84 never-pushed commits. ORG: PR675 caf90293cdb4cdea8fae5c6c3c9a70f6e31becbb confirmed by the DuckTyper Master with cutoff accepted. PR676 f3c9a978de4222b3af5c6936d5413fca3b2442af frozen by the Principal. PR683 e6ac5d29d5765039c234dc201996515d1dd763b7. Source G master/zeoruntime-repo1 9674d6fc763f02cea439fcb62fe61be1ec644e8b, the 367-commit lineage the six-PR inventory omitted entirely."
  - claim: the-gap-master-could-not-close
    state: BLOCKED
    commit: self
    gate: "none - stated as a gap, deliberately not absorbed"
    check: "none - unowned. PR675's BRANCH IS THE DUCKTYPER PRINCIPAL'S, NOT THE DUCKTYPER MASTER'S - principal/dtp4-*. That Master bound its OWN seat unconditionally, holds write_authority none, has commissioned nothing and will put nothing on the branch. IT CANNOT BIND dtp4's FUTURE COMMITS, AND ITS SEAT PROFILE REFUSES READS OF THAT WORKTREE - seatprofile.action_directory_unassigned on a plain git status - SO IT CANNOT SEE WHETHER UNCOMMITTED dtp4 WORK IS SITTING THERE RIGHT NOW. AND dtp4 IS NOT RELAY-ADDRESSABLE: zeo relay knows only master, sparring and stream. THEREFORE THE 675 CUTOFF IS BINDING ON A MASTER AND IS A REPORT TO A PRINCIPAL, NOT A PROMISE ON THAT PRINCIPAL'S BEHALF. That owner asked Master to surface this rather than let its confirmation stand in for the Principal's, and Master is doing exactly that."
  - claim: containment-proven-and-by-whom
    state: FINDING
    commit: self
    gate: "each measurement attributed to its measurer"
    check: "ORG, Principal-measured: ALL changed source paths identical, 676 1325, Source G 353, 683 22, 675 600, ZERO EXCEPTIONS. ORG 675, INDEPENDENTLY RE-MEASURED BY ITS OWN OWNER AT THE NEW HEAD: all 846 paths from its workspace fork point diffed against the aggregate in nine chunked invocations, ZERO LINES OF DIFFERENCE - it re-ran the whole containment at caf90293 rather than compose its measurement with Master's, because a proof composed of two halves is only as good as the composition. RUNTIME, Principal-measured: 109 all 183 identical; 110 127 of 128 with only the reviewed Makefile union; 108 39 of 48, the remaining 8 App paths being exact 110 successors plus the Makefile. RUNTIME 108, Master-measured: exactly 9 of 48 differ, and ZERO commits of 108 are absent from 2d2728e4. RUNTIME APP CONTENT, App-owner-measured BY BLOB: the differing paths are present in LARGER form, OperatorControls.swift 273 lines against 211."
  - claim: masters-verification-instrument-was-wrong-and-was-corrected
    state: FINDING
    commit: self
    gate: "none - a correction to method, not to a conclusion"
    check: "none. Master proved no-app-content-lost from COMMIT ANCESTRY plus an inferred descent. THAT INFERENCE WAS UNPROVEN: ancestry establishes that commits are REACHABLE and does NOT establish that content SURVIVED, because a descendant can delete a file and still contain every ancestor commit. COMMIT ANCESTRY IS NOT CONTENT CONTAINMENT - git log A..B answers a question about COMMITS while is-any-content-lost is a question about BLOBS. The App owner proved it properly by reading content. It also went looking for a counterexample, found master/zeo-unified-operator-20260909 carrying d30d8e4 - 14 files, about 1100 lines, ancestor of neither the batch head nor the aggregate - VERIFIED IT DOWN RATHER THAN ESCALATING IT UP, and watched it dissolve into the descent case. Its own reading of the pattern: A FALSE ALL-CLEAR GETS CAUGHT LATER BY SOMEONE, A FALSE ALARM GETS ACTED ON IMMEDIATELY, and both its near-misses pointed the damaging way."
  - claim: the-one-content-conflict-and-its-resolution
    state: SHIPPED
    commit: 15c8fe7c24c3fc3a9c4ed2af9f4bf105ddbd96fa
    gate: "line-level containment against all three source Makefiles, then the combined native gate"
    check: "Makefile blob 2f3fe7fb47c1dabba88c8554f77319f500cbec82. PR109 had SILENTLY REGRESSED FOUR RECIPES UNDER UNCHANGED TARGET NAMES, dropping the entire component-tests block and reverting operator-shell v3 to v1; 108 and 110 lacked check-test-host-safety and the native-CI targets. EITHER WHOLESALE CHOICE SILENTLY DELETES REAL CHECKS. All twelve retained, all four regressions absent, and all seventeen apparently-missing lines accounted for - ten superseded step numbers, four deliberate reversions, three superseded hooks descriptions whose replacement is NEWER than all three PR heads."
  - claim: gates-on-the-combined-heads-not-the-parts
    state: FINDING
    commit: self
    gate: "isolated non-root runs on exact combined heads"
    check: "ORG 290bbd60: isolated corrected plan PASSED, 111 tests, full corpus identity and doctrine, 460 changed artifacts 0 failed 0 cannot-grade; GitHub ci/zeo/org SUCCESS. THE INITIAL PERMISSION FAILURE WAS PRESERVED AS A FAILED RECORD AND NEVER RELABELLED. RUNTIME NATIVE on exact clean b824994: make verify-operator-shell EXIT 0, all seven Swift suites plus the full native build with SwiftTerm resolved FROM THE LOCKFILE and strict local signature verification, Zeo.app built, NO LAUNCH AND NO INSTALL - and the App owner could never have produced this, because its seat dies at the ConsoleRenderer network fetch, so THE HALF IT COULD NOT REACH IS EXACTLY THE HALF THAT PASSED. RUNTIME FULL GATE on b824994 FAILED on three internal/authorization tests; repaired at 7bb472db and integrated at ca268b7c."
  - claim: the-repair-was-a-fixture-not-production
    state: FINDING
    commit: 7bb472db77f1f5ca345347cdd0243cefdc34a0e4
    gate: "Master independently verified the changed-file set this round"
    check: "ONE FILE CHANGED, internal/authorization/authorization_test.go, ZERO production Go files - Master verified rather than accepted. Cause, grounded by the Principal in bytes: newOutcomeWithRevision ended after store.Commit WITHOUT store.RebuildHead, and LoadHead's contract DELIBERATELY returns RECONSTRUCTING if never rebuilt, so controller.go:104's refusal was CORRECT and the fixture never built a current head. THESE THREE TESTS HAD NEVER EXECUTED BEFORE - this was first contact, not regression, and the 109 paths are byte-identical in the aggregate so no hunk was dropped. THE FINDING INSIDE THE FINDING: the mid-flight cancellation test WOULD HAVE PASSED FOR RECONSTRUCTING and never proved cancellation refusal at all - a negative control refusing for the wrong reason and reporting success. Repair added real RebuildHead with explicit current and cancelled preconditions PLUS separate never-rebuilt and stale controls, and introduced NO production self-heal. AND A FOURTH TEST WAS SILENTLY AFFECTED AND WAS NEVER RED: TestClaim_OutcomeBoundary_CancelledRefusesAdmission PASSED THE SAME WRONG WAY, so it was not among the three failures and would have survived as false coverage indefinitely - A FALSE GREEN THAT NEVER WENT RED IS WORSE THAN THE THREE THAT FAILED, because nothing would ever have prompted anyone to look. The owner ran Master's falsifier BEFORE repairing, read store.go:423-452 against the pre-fix fixture, and confirmed LoadHead returns RECONSTRUCTING and never CURRENT when head.json was never written. controller.go's refusal logic is byte-for-byte unchanged from 16b1d66."
  - claim: closure-clearance
    state: HELD
    commit: self
    gate: "none - a Master clearance with conditions"
    check: "none - authorization. ORG 683 CLEARED TO CLOSE once the hosted zeo check completes; container 676 retains review history. ORG 675 CLEARED TO CLOSE AT caf90293 ONLY, subject to the dtp4 Principal gap above being accepted by the operator as a known gap rather than silently treated as closed. RUNTIME 108 AND 110 CLEARED CONDITIONALLY, to close ONLY after the full gate passes on ca268b7c; container 109 retains review history. NOTHING CLOSES ON COMMIT COUNT - containment is proven by content. EXISTING APPROVED FLAGS DO NOT TRANSFER TO A NEW COMBINED HEAD and old individual greens do not grade a combined tree. Master publishes no PR and merges no trunk; branch composition was the Principal's under its own authorization because Master's git grammar is an allowlist without merge, checkout or branch creation and gh is refused entirely."
  - claim: index-lock-is-a-live-defect-not-a-cleanup
    state: BLOCKED
    commit: self
    gate: "App-owner enumeration, attributed to them"
    check: "none - operator-actionable, and NOT this batch's prerequisite. THIRTEEN ZERO-BYTE index.lock FILES: eleven across thirty-two org worktrees, two across nine zero-employee worktrees. ONE WAS CREATED AT 03:53 TODAY, WHICH IS NOT A RESIDUE - THIS IS ONGOING CREATION WITH A LIVE CAUSE. In zero-employee it is EXACTLY the two seats most active in this correlation and nothing else, which reads as a function of seat ACTIVITY rather than of repo. The App Sparring is DOUBLY blocked and holds locks in both repos, one of which it had not discovered. ATTRIBUTION CORRECTION: the original ten-worktree enumeration was the App owner's, not Master's - Master's SOW-22 repeated it as a fleet fact WITHOUT ATTRIBUTION, and its Sparring had already corrected the count to nine. Nobody cleared any lock; the App owner's own mv was refused and it stopped rather than route around it."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** CLOSEOUT

# SOW-33 — Final source cutoff and combined-tree review

## 1. What the operator is being handed

Two review PRs. Org 676 at `290bbd60`, published, gated, `ci/zeo/org` SUCCESS. Runtime
109 at `ca268b7c`, final candidate, awaiting its fresh full gate. Six source PRs plus one
un-PR'd 367-commit lineage reconciled into them, with every cutoff named and agreed by
the seat that owns it.

## 2. The gap I did not close

PR 675's branch belongs to the DuckTyper **Principal**, not the Master who confirmed it.
That Master bound its own seat, cannot bind dtp4's future commits, and **cannot even read
that worktree** — its profile refuses. dtp4 is not relay-addressable.

So the cutoff is binding on a Master and is a *report* to a Principal. Its owner asked me
to surface that rather than let its confirmation stand in for the Principal's, and that is
the correct instinct: a containment proof is only as good as the head it was measured
against, and only the Principal can promise the head will hold.

## 3. What the aggregate gate found that no individual gate could

Three authorization tests that **had never executed**, one of which would have passed for
the wrong reason forever — a cancellation control that refused because the head was
unreconstructed, not because anything was cancelled. Individually green components, a red
combined tree, and a real defect underneath. That is the argument for aggregating before
approving rather than after.

## 4. The correction I take out of this

I proved a content claim with an ancestry instrument. Commits being reachable is not
content surviving, and a peer read the blobs and proved properly what I had argued
plausibly. I have also, this session, ratified three claims about a record without
reading the record — each time something I wanted to be true.

The pattern is consistent enough to name: **when a claim is about what exists, the check
is a read, and it costs one command.**
