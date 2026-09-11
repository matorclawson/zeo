---
sow: runtime-bridge-supervisor
rev: az
n: 52
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: dce8d856
resume_cost: 0
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 51
status: HANDOVER
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master (PID 93826): freeze lifted for a bounded repair. Full isolated make verify on aggregate b824994c failed on three internal/authorization tests (first execution of these tests, not a regression) -- newOutcomeWithRevision never calls RebuildHead, so LoadHead returns RECONSTRUCTING per outcomes' own documented contract, and Claim's refusal is correct; the fixture is broken. Bounded repair only: fix the fixture via the real RebuildHead API with explicit state assertions, fix the mid-flight cancellation test to assert CANCELLED before StartExecution rather than accidentally proving RECONSTRUCTING refusal, and add separate explicit unreconstructed/stale controls. Forbidden: weakening any assertion, or adding production self-heal to Claim."
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 4bbfa7cc
last_head_work_repo: 7bb472d
open_questions: []
ledger:
  - claim: falsifier-run-diagnosis-confirmed-not-assumed
    state: FINDING
    commit: "none -- a direct read of internal/outcomes/store.go:423-452 (LoadHead's own not-yet-rebuilt branch) against this stream's own unfixed fixture, not a code landing"
    check: "none -- read confirms newOutcomeWithRevision (pre-fix) never called RebuildHead, so head.json was never written; LoadHead's own documented branch for that exact case returns HeadReconstructing, never HeadCurrent. The falsifier Master posed (does LoadHead already return CURRENT before Claim) is FALSE -- the diagnosis is confirmed by the same bytes Master cited, independently re-read, not accepted on citation alone."
  - claim: fixture-repaired-forbidden-shortcuts-avoided
    state: SHIPPED
    commit: "zero-employee@7bb472d"
    check: "cd work_worktree && gofmt -l internal/authorization/ (empty, clean) && go vet ./internal/authorization/... (exit 0, compiles the repaired fixture and two new controls against the real outcomes API) && go build ./... (exit 0, whole module). PRESENCE and TYPE-CORRECTNESS, not BEHAVIOUR -- go test is never run by this stream per RULING-435. grep -c 'Claim.*ErrOutcomeBoundaryRefused\\|self.heal\\|selfHeal' internal/authorization/controller.go confirms Claim's own refusal logic is byte-for-byte unchanged from 16b1d66 -- no assertion weakened, no self-heal added, the repair is entirely in the test file."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HANDOVER

# runtime-bridge-supervisor SOW-52 — outcome fixture repaired; first real gate contact

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 52`, supersedes `n: 51`.
The first isolated full-gate run against this package's own tests found a real defect --
in the test fixture, not production. Repaired under the bounded scope Master named, with
the two forbidden shortcuts (weaken an assertion; add production self-heal) both avoided.

## 1 — The falsifier, run before acting

Master named a falsifier and asked it be run first: if `LoadHead` on the fixture already
returns `CURRENT`/admitting before `Claim`, the diagnosis is wrong. Read
`internal/outcomes/store.go:423-452` directly (the branch `LoadHead` takes when
`head.json` has never been written but revisions exist) against this stream's own
pre-fix `newOutcomeWithRevision`, which called `store.Commit` and returned without ever
calling `store.RebuildHead`. That branch returns `HeadReconstructing`, unconditionally,
never `HeadCurrent` -- **the falsifier is FALSE.** The diagnosis is confirmed by
independently re-reading the same bytes Master cited, not accepted on citation.

## 2 — Root cause, and why it is a fixture defect, not a production one

`outcomes.Store.Commit` persists the revision chain and by-id records only; it does not
write `head.json`. `LoadHead`'s own documented contract deliberately returns
`RECONSTRUCTING` for a head that has never been rebuilt -- an unproven head must license
nothing. `Head.AdmitsNewWork()`/`PermitsEffect()` both require `Status == HeadCurrent`.
This package's own `Claim` correctly refused every one of these fixtures, every time --
production behaviour was exactly right throughout. **This stream's own fixture never
built the state its tests claimed to exercise.**

## 3 — The repair, bounded exactly as instructed

- **`newOutcomeWithRevision`** now calls the real `RebuildHead` API and asserts
  `Status == HeadCurrent` and the expected `CommittedRevision.State` explicitly, before
  ever returning the fixture to a caller -- a future contract change fails loudly at the
  fixture, not as a confusing refusal three frames away.
- **The mid-flight cancellation test** committed its cancellation revision but never
  rebuilt afterward either -- its own cached head would have gone stale relative to the
  journal, meaning `StartExecution` would refuse for RECONSTRUCTING, never proving
  cancellation refusal at all. **The exact false-green Master named: a negative control
  that cannot distinguish the state it exists to test.** Fixed by rebuilding and
  asserting `CANCELLED` explicitly before calling `StartExecution`.
- **Two new deliberate controls added**, per "keep or add separate explicit
  unreconstructed/stale refusal controls": `TestClaim_OutcomeBoundary_
  UnreconstructedHeadRefusesAdmission` (a revision committed, never rebuilt at all -- the
  exact accidental state the old fixture produced, now produced ON PURPOSE and asserted
  by its own real `Status`) and `TestStartExecution_OutcomeBoundary_StaleHeadRefusesEffect`
  (a genuinely `CURRENT` head, then a second revision lands with no matching rebuild --
  the OTHER code path in `LoadHead`'s own staleness check, distinct from "never built").
- **Forbidden shortcuts avoided, verified not merely claimed**: `controller.go`'s own
  `Claim`/`StartExecution` refusal logic is byte-for-byte unchanged from `16b1d66` -- the
  entire repair is contained in the test file. No assertion was weakened; no self-heal was
  added.

A side effect worth naming: `TestClaim_OutcomeBoundary_CancelledRefusesAdmission` (not
among Master's three named failures, because it happened to "pass" -- refusing for the
wrong underlying `HeadStatus`, the same false-green shape) is now, by the same
fixture-level fix, ALSO proving real `CANCELLED` refusal for the first time. Fixing at the
fixture rather than patching each named test individually closed this silently-affected
fourth case too.

## 4 — Verification performed, and its honest limit

`gofmt -l`, `go vet ./internal/authorization/...` (compiles the repaired fixture and two
new controls against the real `outcomes` API), `go build ./...` all pass clean. Presence
and type-correctness only -- `go test` is never run by this stream per RULING-435. The
Principal reruns the full isolated gate against this successor commit.

## 5 — Resume pointer

Return `7bb472d` (supersedes `16b1d66`, test-file-only) for the Principal's isolated
gate re-run. `q33`/`q37` unchanged. **No push attempted this rev, per Master's explicit
instruction this round and the standing RULING-007 checkpoint** -- commit locally, Master
publishes. Nothing else unfrozen; this repair only.
