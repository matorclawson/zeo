---
sow: production-bootstrap-final-qa
n: 1
schema_rev: 17
project: zero-employee
incarnation: a1d706d8
created: '2026-09-06'
updated: '2026-09-06'
predecessor: none
requested_by: "operator directive relayed by Principal zep5 2026-09-06"
status: FINDING
lifecycle: RECON
restaufwand: 0
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-production-bootstrap-final-qa
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-production-bootstrap-final-qa
branch: stream/production-bootstrap-final-qa/sow-01
last_host: matormini-01.local
last_head_sow_repo: e32012b1c51220c1dabaa4547b3a4f362d7f8494
last_head_work_repo: c70de3931a16273e64e5c0f7b5f4a0d0857a10fa
ledger:
  - claim: exact-runtime-head-passes-final-production-bootstrap-functional-qa
    state: FINDING
    commit: zero-employee@c70de3931a16273e64e5c0f7b5f4a0d0857a10fa
    check: "focused go test -race across launchd lifecycle service and cmd/zeo -> every selected test GREEN; go test -race -count=1 ./... -> every Go package GREEN; make verify -> 1092 Python passed, 1 documented unrelated skip, wheel and sdist isolation GREEN, every Go package GREEN"
    gate: "directory identity revalidation, plist rollback, safe ownership and modes, canonical capsule and worktree paths, immutable replay, ownership renewal, and exact triad transport"
  - claim: implementation-sow02-is-truthful-at-the-frozen-heads
    state: FINDING
    commit: 6eca67916f80f002992a36f53ae82b0611e6af71
    check: "git ls-remote origin resolves implementation SOW branch to 6eca67916f80f002992a36f53ae82b0611e6af71 and runtime branch to c70de3931a16273e64e5c0f7b5f4a0d0857a10fa; independent byte review and rerun gates reproduce SOW-02 claims"
    gate: "append-only repair record remains HELD and grants no merge or production effect"
---

# Production bootstrap final independent QA — SOW-01 PASS

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `FINDING`

## 1. Verdict

Immutable runtime SHA `c70de3931a16273e64e5c0f7b5f4a0d0857a10fa`
receives an independent **PASS for the bounded production-bootstrap software
correctness scope**. The runtime and implementation SOW SHAs are byte-equal to
the heads of their named remote branches. This review found no P0 or P1 defect.

This is not Sparring approval, a ruling, merge authority, or authorization for
production effects. No provider, daemon, actor, production path, reservation,
binding, endpoint, occupancy, supervision, or canary was touched. The review
used the existing test harness and temporary fixtures only; no extra
demonstration and no product edit was made.

## 2. Install-time directory identity and rollback

`internal/service/launchd/launchd.go:65-135` holds a no-follow binding-root
descriptor across plist installation and revalidates it before rename and at
the successful return boundary. `Revalidate` compares the visible path and held
descriptor to the original device and inode and requires directory type, exact
UID, and exact `0700` mode (`launchd.go:145-201`). A detected final-boundary
drift routes through rollback (`launchd.go:132-134`). Rollback atomically
restores prior bytes and mode or removes a newly created plist, then syncs the
parent (`launchd.go:204-271`).

The race-enabled `TestInstallRefusesBindingRootSwapAndRollsBackPlist` passed for
both new-plist removal and existing-plist byte restoration.
`TestInstallRefusesUnsafeExistingBindingRoot` passed for symlink, wrong type,
wrong owner, and unsafe mode. `TestIdempotentLifecycleAndDistinctStatus` and
`TestRenderCarriesExplicitClaudePermissionMode` also passed.

The bounded claim remains the implementation SOW's stated one: this closes an
in-call substitution window; it does not claim an operating-system lease
against later same-UID mutation after `Install` returns.

## 3. Canonical capsule and worktree contract

`internal/lifecycle/admission_capsule.go:63-94` rejects unknown fields, trailing
data, and noncanonical JSON. Its validator binds the schema and complete target
identity, the fixed admission runtime release, absolute worktree, branch and
40-hex HEAD (`admission_capsule.go:97-132`). The file path must be a read-only
regular file whose caller spelling exactly equals its resolved realpath and is
inside the runtime root; the opened and final file identities must match
(`admission_capsule.go:135-179`). The worktree caller spelling and capsule value
must both equal the fully resolved directory, then live Git branch and HEAD are
queried and compared (`admission_capsule.go:180-197`).

`TestProductionAdmissionCapsuleContractRefusals` passed every existing case,
including unknown field, malformed SHA, target mismatch, branch drift, HEAD
drift, final-component alias, parent worktree alias, parent capsule alias,
outside-runtime capsule, mutable capsule, duplicate capsule, and noncanonical
JSON. The runtime-release equality is a direct validator branch; the current
table does not contain a separately named negative runtime-release mutation.
That is a test-coverage observation, not a discovered bypass: all capsule
creation paths use the fixed release constant and the validator refuses any
different value.

## 4. Safe modes, ownership, immutability, and stable triad

The production request fixes Principal to Codex with `approvalPolicy=never`
and `sandbox=workspace-write`, fixes Master and Sparring to their Claude agents,
and carries `bypassPermissions` explicitly for Claude. The focused tests passed
these provider/mode constraints, the exact Principal/Master shared-subject and
independent-Sparring rule, and exclusive canonical worktrees and identities.

`TestProductionReservationMintsAndReconstructsExactIdentities` proved that one
stable three-seat request mints every governed identity and reconstructs an
identical receipt after both receipt indexes are removed. The CLI test proved
the reviewed plan is transported byte-for-struct unchanged from prepare to
apply and that prepare writes neither endpoints nor bindings.

`TestProductionAdmissionApplyPreservesReviewedTriadIdentitiesAndReplaysOnce`
traced each reviewed identity through bindings, endpoints, runs, activation,
identical replay without duplicate provider starts, and changed-plan refusal.
Crash injection after each of the three enrollment steps resumed the exact
triad without partial activation. Terminal-write failure remained visibly
partial, refused control, and replayed to activation without another provider
start.

Ownership tests proved renewal fences across controller, endpoint, binding,
lease epoch and generation; identical renewal replay; expired-lease refusal;
durable restart restoration; coordinator renewal past the initial lease; and
restore refusal for expired ownership.

## 5. Gate record and SOW-02 review

Focused `go test -race -count=1 -v` runs across `internal/service/launchd`,
`internal/lifecycle`, `internal/service`, and `cmd/zeo` passed every named case.
`go test -race -count=1 ./...` passed every Go package. `make verify` passed
formatting, lint, release-fragment validation, 1,092 Python tests, one explicit
pre-existing sibling-org digest-hook skip, isolated wheel/sdist installation,
and every Go package.

Implementation SOW-02 at
`6eca67916f80f002992a36f53ae82b0611e6af71` accurately records both prior P0s,
the forward repair, the bounded threat model, gate totals, and the no-effect
boundary. Its org-root `make verify` absence statement is true in its frozen
tree and in the independently fetched current org remote. It correctly remains
HELD pending this review, Principal disposition, merge authority, and separate
production authorization.

## 6. Resume pointer and channel audit

Principal may accept or reject the exact reviewed runtime SHA and separately
decide merge and production sequencing. A changed runtime or SOW SHA requires a
fresh review; this PASS does not float with a branch.

All decisions, ruling requests, and findings from this review session are filed
in this SOW chain: yes. There is no ruling request.
