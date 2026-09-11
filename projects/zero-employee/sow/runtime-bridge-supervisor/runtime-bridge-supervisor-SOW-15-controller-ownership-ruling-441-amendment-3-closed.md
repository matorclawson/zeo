---
sow: runtime-bridge-supervisor
rev: o
n: 15
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 4b34ed76
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 14
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "Master (PID 93826): explicit ownership handoff of internal/lifecycle/controller.go and its tests, bound by RULING-441 Amendment 3 (d26c089c), governing the CONTROL_CONSUMED crash window Principal's isolated controller-recovery run against pristine 56cdede evidenced"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: d265799d00ef052e28b4bd38b7176177050efdf6
last_head_work_repo: cf19ba40fecc9aa3f5e3b555339e376e04e9ccbb
open_questions:
  - id: q13-controller-fix-unverified-by-execution
    status: OPEN
    text: "This stream's own execution surface remains authoring and static checks only -- gofmt, go vet, go build (package-scoped and whole-module) all pass, confirmed live this session, but no go test was run by this stream, consistent with its standing constraint. Root owns the tests and will independently rerun the exact candidate (work_repo cf19ba4) against its own existing crash-boundary harnesses. This SOW records what was authored and why, not a claim that it passed execution."
ledger:
  - claim: ownership-handoff-confirmed-no-conflict-before-first-edit
    state: FINDING
    commit: "none — a precondition check, not a code change"
    check: "git status --short internal/lifecycle/ in work_worktree, run live this session before any edit, was empty. The only dirty file in the tree at handoff was src/zero_employee/relay.py (the bridge stream's own ack work, outside this scope), matching Master's own account exactly. Re-checked again after the fix (git status --short internal/lifecycle/ showed only this stream's own two modified files, controller.go and controller_test.go) -- no conflict at any point."
    gate: "none — a live git status read, not a runnable behavioral check"
  - claim: control-consumed-crash-window-closed-per-ruling-441-amendment-3
    state: DESIGN
    commit: "work_repo cf19ba4"
    check: "gofmt -l on both files → clean; go vet ./internal/lifecycle/... → exit 0 (type-checks controller.go and controller_test.go together, including all new test functions); go build ./internal/lifecycle/... and go build ./... (whole module) → exit 0. All four run live this session. No go test was run, per this stream's standing execution-surface constraint -- root owns that verification (open_questions#q13)."
    gate: "none — static syntax, vet, and build checks only; the behavioral gate is root's own test run against the committed candidate"
  - claim: five-ruling-requirements-mapped-to-specific-code
    state: DESIGN
    commit: "work_repo cf19ba4"
    check: "Mapped in prose §2 below, one requirement at a time, citing the exact new code: (1) no re-poll/no re-send -- the new StateControlConsumed case never references the driver at all, reading only status.Receipt and status.Injections; (2) per-kind and handover verification enforced on recovery exactly as the live path -- the SAME receipt.Validate(...) call and the SAME c.Handovers.VerifyHandover(...) call, both re-run against the stored receipt; (3) invalid or missing receipt must not advance -- an explicit nil-receipt check and a turn-id match check both hold rather than advance, checked BEFORE Validate ever runs; (4) both sides of the consumption boundary tested -- the pre-existing live-path test is unchanged in behavior (verified by the refactor introducing no behavioral diff, only a shared helper), and four new tests cover the post-crash side; (5) audit not patch -- the outer switch's only other unhandled branch (the silent `default: return nil`) is replaced with an explicit, durable StateHeld attempt or a real propagated error, covering every state the switch does not name, not only CONTROL_CONSUMED."
    gate: "none — a code citation, not a runnable check; behavioral confirmation is root's own test run"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-15 — `internal/lifecycle/controller.go` ownership; RULING-441 Amendment 3 closed

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 15`, supersedes `n: 14` ·
**DoD (this scope):** close the CONTROL_CONSUMED crash window RULING-441 Amendment 3 names,
governed by that ruling's exact bound. This runs **alongside**, not instead of, the
supervisor-plist hold recorded through `SOW-14` — that hold is unchanged.

## 1 — Ownership confirmed, no conflict

Per Master's own directive: `git status --short internal/lifecycle/` in `work_worktree`,
run live this session before any edit, was **empty**. The tree's only dirty file at handoff
was `src/zero_employee/relay.py` (the bridge stream's own ack work), matching Master's
account exactly. Re-checked after the fix: only this stream's own two files
(`controller.go`, `controller_test.go`) are modified. No conflict at any point.

## 2 — The five ruling requirements, mapped to specific code

1. **Resume from the existing durable receipt; no re-poll, no re-send.** The new
   `case StateControlConsumed:` never touches `driver` at all — it reads `status.Receipt`
   (populated by `Store.Status()` from the immutable `receipt.json` `PutReceipt` already
   wrote) and `status.Injections` (already durable), and nothing else.
2. **Per-kind outcome and handover verification enforced on recovery exactly as on the live
   path.** The SAME `receipt.Validate(status.Command, endpoint, turnID)` call the live path
   makes runs again against the stored receipt; if `Result == "HANDOVER_READY"`, the SAME
   `c.Handovers.VerifyHandover(endpoint, receipt)` call runs again too — proven, not merely
   asserted, by a test (`TestControlConsumedRecoveryEnforcesHandoverVerificationExactlyAsLivePath`)
   in which a failing verifier correctly holds the recovery rather than completing it.
3. **An invalid or missing receipt must not advance.** `status.Receipt == nil` holds
   immediately with a named reason. Before `Validate` ever runs, the receipt's own
   `ProviderTurnID` is matched against the durably recorded `Injections` list —
   **independently**, never by comparing the receipt to itself (which would prove
   consistency, not correctness, the exact failure shape this stream's own session already
   paid for once this session in a different context). A receipt naming no real injection
   holds rather than advances.
4. **Both sides of the consumption boundary are tested.** The live-path side is the
   pre-existing `TestIssueInjectConsumeAndReachHandoverReady`, unchanged in behavior — the
   live path's own inline classification switch was refactored into a shared
   `classifyConsumedReceipt` helper, called identically by both paths, never duplicated
   logic that could drift. The post-crash side is four new tests: resuming to `COMPLETED`,
   resuming to `HANDOVER_READY` (with handover re-verification proven load-bearing by a
   failing case first), a missing receipt holding, and a turn-id-mismatched receipt
   holding — each constructing a genuinely **fresh** `Store` and `Controller` against the
   same durable root, matching Amendment 3's own evidenced methodology, not continuing the
   same in-memory objects.
5. **Audit, not patch.** The switch's only other branch with no explicit case — a silent
   `default: return nil` — is replaced with an attempted, explicit `StateHeld` transition
   naming the unhandled state. Where `Held` is a valid transition, this durably, visibly
   parks the command with a real reason (proven by a fifth new test,
   `TestUnhandledLifecycleStateHoldsInsteadOfSilentNoOp`, which asserts a NEW durable event
   is appended rather than the tick being a true no-op). Where it is not a valid transition,
   `AppendEvent`'s own transition validation surfaces a real, propagated error — never
   silent either way. This closes the *shape* of the defect across the whole switch, not
   only the one evidenced instance, without inventing new business logic for states this
   session has no evidence are actually broken (`StateRequestRecorded`, `StateQuiesceAccepted`,
   `StateHandoverPreparing` were checked and are not, currently, known to be reachable-and-
   stuck the way `CONTROL_CONSUMED` was proven to be — the loud-refusal fix covers them
   defensively regardless, without asserting they need more).

## 3 — What is proven, and what is not, by this stream

`gofmt -l`, `go vet ./internal/lifecycle/...` (which type-checks the new test code as part
of its own analysis), and `go build` (both package-scoped and whole-module) all pass, run
live this session. **No `go test` was run by this stream** — consistent with its standing
execution-surface constraint, unaffected by this new scope. Root owns the tests and will
independently rerun the exact candidate (`work_repo cf19ba4`) against its own existing
crash-boundary harnesses, per Master's own instruction not to build a parallel one. This SOW
records what was authored and reasoned through, not a claim of passing execution
(`open_questions#q13`).

## 4 — What is unchanged

The supervisor-plist hold recorded through `SOW-14` is untouched: `ProgramArguments` remains
deliberately incomplete, the settled `--relay-root`/`--managed-relay-root` contract stands
unwritten pending the final CLI snapshot, and there is still no sequencing signal. This
scope adds work; it does not release that one. Local commit only (`work_repo cf19ba4`), not
pushed, per the standing "no push of this work repo" constraint.

## 5 — Resume pointer

Wait for root's test result against `cf19ba4`. Respond to whatever it shows the same
discipline every prior round used: read, cite, fix if needed, hold, confirm, commit with a
flat single-line message and an explicit pathspec. The plist-side hold continues
independently, per its own triggers (`SOW-13`/`SOW-14`).
