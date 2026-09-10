---
sow: runtime-seat-replacement
n: 13
schema_rev: 17
project: zero-employee
genre: sow
status: SUPERSEDED-BY runtime-seat-replacement-SOW-14-fake-gh-ssh-fixtures-match-verify-contract.md
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-seat-replacement-SOW-12-contrast-restored-relay-defects-fixed-tmux-pin-ratified.md
resolved_by: "ruling: RULING-439"
restaufwand: 8
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 relaying Principal msg_bac03cad: request c1996c72 FAILED exit 1 at 09:46:45.613191Z (log sha256 27b25f91d9d320e778bb93818ee0293056c73132f7fe44262227f8bfd58afe12) on two fixture-construction defects, both before any behavioural assertion ran - TestLiveManagedEndpointRestoreCallIsPinnedAndDeterministic at lifecycle.endpoint_invalid, and the replacement test at project.allocation_overlap. Narrow, bounded scope: fixture defects only, do not expand into adjacent work"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: d092006227b770d29b4af90fc6ba5d1cc19568a9
last_head_work_repo: 437385804e3ca184a27ed2e0754b7cfd201eaea2
issue_first: true
ledger:
  - claim: contrast-endpoint-fixture-missing-lease-epoch-fixed
    state: SHIPPED
    commit: 4373858
    check: "internal/lifecycle/types.go's ActorEndpoint.Validate read directly (not inferred from the error string): its single combined check includes e.LeaseEpoch == 0. The seeded endpoint in TestLiveManagedEndpointRestoreCallIsPinnedAndDeterministic set SchemaVersion, EndpointID, OrganizationID, ProjectID, Seat, BindingID, RuntimeID, Provider, ProviderSessionID, Mode, ControllerID, Generation, Worktree, Capabilities, State, RegisteredAt, OwnershipExpiresAt - every required field except LeaseEpoch, left at its zero value. Confirms Principal's lead exactly. Fixed by adding LeaseEpoch: 1. A positive endpoint.Validate(now) call is now run immediately after construction, before seedController.RegisterEndpoint is ever called, so a future regression in this fixture fails at that exact line rather than resurfacing inside RegisterEndpoint's own call chain. The validator itself is untouched"
    gate: "go build + go vet + gofmt, non-executing; go test in any form NOT run on this host - the isolated gate is the actual behavioral verdict, owed"
  - claim: replacement-allocation-fixture-missing-project-id-prefix-fixed
    state: SHIPPED
    commit: 4373858
    check: "internal/terminalactivation/project.go's ProjectPlan.Validate read directly: project.allocation_overlap is returned by one OR of four conditions, one of which is !strings.HasPrefix(a.ID, p.ID+\"-\") - the allocation's own ID must carry the PROJECT's ID as a literal prefix. buildSeatFixture's two WorkspaceAllocation values used bare 'alloc-master'/'alloc-sparring' IDs, carrying no project-id prefix at all, which is what actually failed - not a genuine collision between the two allocations' own Target()/keys, which were already distinct (different Parent dirs, different seat-qualified names). Fixed by prefixing both allocation IDs with projectID+\"-\" (moving the projectID declaration earlier in the function, before buildSeatFixture's own definition, since the closure needs it). A positive allocation.Validate() call runs immediately after each allocation is constructed (catches the allocation's own internal validity, though this specific project.ID-prefix rule lives one level up, at ProjectPlan.Validate, so it would not by itself have caught this exact defect), and a separate, explicit plan.Validate() call now runs immediately after the full ProjectPlan is assembled and before store.Install is ever called, which is the check that would have caught this exact defect immediately and explicitly rather than resurfacing inside Install's own internal call to the same Validate(). The validator itself is untouched"
    gate: "go build + go vet + gofmt, non-executing; go test in any form NOT run on this host - the isolated gate is the actual behavioral verdict, owed"
  - claim: resolved-by-ruling-439-citation-confirmed-already-landed-not-redone
    state: SHIPPED
    commit: 2906df81 (sow_repo, already pushed)
    check: "Master's message confirms this is 'still owed from before' and asks it land with this fixture work; it is already landed and pushed - SOW-12's frontmatter carries resolved_by: \"ruling: RULING-439\" in the exact bare-reference form zeo --commit-check requires (fixed last round after the first attempt used a file path and failed the push gate, which sow-lint alone did not catch), committed at 2906df81 and confirmed live on origin/master/zeoruntime-repo1 by re-fetch before this SOW was written. This SOW's own frontmatter carries the same field so the citation is not lost across the supersession chain"
    gate: "zeo --commit-check + sow-lint, both run and both passing, per the standing instruction that the two disagree on severity and only the former gates the push; git fetch + git log re-confirmed origin already carries 2906df81"
---

# SOW-13 — two fixture defects fixed before any behaviour ran

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER
(lifecycle: HANDOVER) · **Resolved by:** `RULING-439` (confirmed already
landed, not re-done this round)

Supersedes SOW-12 (append-don't-revert). Binds `operator-runtime-restoration`.
One new commit on `master/zeoruntime-repo2`, **committed locally, deliberately
NOT pushed** per RULING-437: `4373858`.

## 1 — Both defects, read from the validators directly, not guessed at

Request `c1996c72995...` failed exit 1 with two fixture-construction
failures, neither test ever reaching the behaviour it exists to assert -
the exact recurring class Master named across three streams now. Both leads
Principal supplied were confirmed against the validators' actual source,
per instruction, not accepted as conclusions:

1. **`lifecycle.endpoint_invalid`** - `ActorEndpoint.Validate` (`internal/
   lifecycle/types.go`) folds `e.LeaseEpoch == 0` into its one combined
   check. The contrast test's seeded endpoint set every other required
   field and never set `LeaseEpoch` at all - confirmed by reading the
   fixture's own literal, not inferred from the error name.
2. **`project.allocation_overlap`** - `ProjectPlan.Validate` (`internal/
   terminalactivation/project.go`) folds `!strings.HasPrefix(a.ID,
   p.ID+"-")` into the same combined check as genuine target/key overlap.
   The replacement test's two allocations used bare `alloc-master`/
   `alloc-sparring` IDs carrying no project-ID prefix - the error name
   suggested a collision between the two seats' allocations, but their
   `Target()`s and keys were already distinct; the actual failing
   condition was the missing prefix, confirmed by reading the four-way OR
   directly rather than assuming which arm fired.

## 2 — Fixed, and the positive-validation discipline added

Both fixed at the exact points named: `LeaseEpoch: 1` added to the seeded
endpoint; both allocation IDs prefixed with `projectID + "-"`, which
required moving `projectID`'s declaration earlier in the function so the
allocation-building closure could see it. Per Master's instruction 2, a
positive validation call now runs immediately after constructing each
fixture and before any behavioural assertion, in both files:
`endpoint.Validate(now)` right after the endpoint literal, `allocation.
Validate()` right after each `WorkspaceAllocation` literal, and an explicit
`plan.Validate()` right after the full `ProjectPlan` is assembled - the last
of which is the one that actually would have caught defect 2 immediately,
since the ID-prefix rule lives at the plan level, not the allocation's own
`Validate()`. **Neither validator was touched or weakened** - both keep
doing exactly the job they were doing.

## 3 — Scope held to the two fixture defects, nothing adjacent touched

Per the explicit instruction, this round touched only the two literals and
added the three positive-validation calls. No other test, fixture, or
production file was touched.

## 4 — `resolved_by` - confirmed already landed

Master's message names this as still owed; it is not - `SOW-12`'s
frontmatter already carries `resolved_by: "ruling: RULING-439"` in the bare
form the push gate requires, committed at `2906df81` and confirmed live on
`origin/master/zeoruntime-repo1` before this SOW was written. Re-verified
here rather than silently trusted: `git fetch` + `git log --oneline
HEAD..origin/...` show no divergence. This SOW's own frontmatter carries
the same field so the citation is not lost across the supersession chain.

## 5 — What this round did not do

No live restart. No host mutation beyond source edits and static checks.
No daemon action against a real PID. No signing operation. No work-repo
push (one commit held locally, per RULING-437). Master (PID 93826) and the
real daemon (PID 89190) were not touched or signaled.

## 6 — restaufwand

1. **Re-run of the isolated gate** against `4373858`, now that the tmux-
   carrying worker image (`d84b935`, confirmed built and functioning by
   Principal) exists and both fixture defects are fixed - the actual
   behavioral verdict for `TestLiveManagedEndpointRestoreCallIsPinnedAndDeterministic`
   and the replacement sequence.
2. **The `replace-seat`/`provision-replacement` clean-build precondition**
   and the **inferred successor spec-file path** (SOW-11/12, unchanged) -
   both still named, closing once the gate above actually runs clean past
   fixture construction.
3. **Isolated `make verify`/`go test`** against `4373858`.
4. **Re-review of this exact diff** by `runtime-replacement-design-review`.
5. **Go-to-Python orchestration for successor registration** (unchanged,
   separate, unscoped work).
6. **launchd-supervision rehearsal** and **RPC-availability-gap
   measurement** (unchanged, still deliberately unattempted).
7. **The three survivor-identity captures and hard-stop-on-loss preflight**
   (unchanged) - Principal's to run.
8. **A genuinely synthetic profile pair** removing even the fixture-level
   git/GH/SSH stand-ins' remaining assumptions, if further self-containment
   is wanted beyond what `restorationFixture`'s ported pattern already
   provides - not requested, named only as a ceiling not yet reached.
