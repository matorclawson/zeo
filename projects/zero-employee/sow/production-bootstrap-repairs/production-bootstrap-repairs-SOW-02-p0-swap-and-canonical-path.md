---
sow: production-bootstrap-repairs
n: 2
schema_rev: 17
project: zero-employee
incarnation: 033277ec
created: '2026-09-06'
updated: '2026-09-06'
supersedes: 1
predecessor: production-bootstrap-repairs-SOW-01-production-admission-bootstrap-repairs.md
requested_by: "operator directive 2026-09-06"
status: HELD
lifecycle: HANDOVER
standdown_cause: GATE-CLOSED
standdown_ground: "Independent QA held 5f796f0 on two P0s; both are repaired forward and fully verified at runtime commit c70de3931a16273e64e5c0f7b5f4a0d0857a10fa, with re-review and merge still closed and no production effect performed."
next_three_acts: ["independent reviewer delta-reviews runtime commits 5f796f0..c70de3931a16273e64e5c0f7b5f4a0d0857a10fa against the two P0 counterexamples", "Principal accepts or rejects exact runtime head c70de3931a16273e64e5c0f7b5f4a0d0857a10fa and separately rules any merge or production transition", "only after explicit effect authorization, an authorized operator may prepare exact canonical production capsule and worktree paths"]
restaufwand: "independent P0 delta review; Principal acceptance; merge authority; separate production-effect authorization and exact production inputs"
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-production-bootstrap-repairs
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-production-bootstrap-repairs
branch: stream/production-bootstrap-repairs/runtime-01
last_host: matormini-01.local
last_head_sow_repo: 6544fa312dcfedeac2931de06008bc7baf81a247
last_head_work_repo: c70de3931a16273e64e5c0f7b5f4a0d0857a10fa
done_when: "TestInstallRefusesBindingRootSwapAndRollsBackPlist and parent-alias capsule/worktree cases pass under race; go test -race ./... and make verify exit zero; independent re-review and production effects remain closed"
ledger:
  - claim: in-call-binding-root-swap-refuses-and-rolls-back-plist
    state: HELD
    commit: zero-employee@c70de3931a16273e64e5c0f7b5f4a0d0857a10fa
    check: "go test -race ./internal/service/launchd -> GREEN; TestInstallRefusesBindingRootSwapAndRollsBackPlist deterministically swaps the validated binding directory for a symlink after plist rename, proves Install refuses, proves a new plist is removed, and proves a prior plist is restored byte-for-byte"
    gate: "independent review of held directory descriptor, before-commit and final path/inode/device/type/UID/mode checks, and rollback durability"
  - claim: parent-symlink-aliases-refuse-for-worktrees-and-capsules
    state: HELD
    commit: zero-employee@c70de3931a16273e64e5c0f7b5f4a0d0857a10fa
    check: "go test -race ./internal/lifecycle ./internal/service ./cmd/zeo -> GREEN; TestProductionAdmissionCapsuleContractRefusals parent alias worktree and parent alias capsule cases both refuse because caller paths must equal their canonical realpaths"
    gate: "independent review of exact lexical-to-realpath equality and in-runtime capsule containment"
  - claim: p0-forward-full-runtime-gates-green
    state: HELD
    commit: zero-employee@c70de3931a16273e64e5c0f7b5f4a0d0857a10fa
    check: "go test -race ./... -> every Go package green; make verify -> GREEN with 1092 Python passed, 1 documented pre-existing sibling-org-hook skip, wheel and sdist isolation green, and every Go package green"
    gate: "independent exact-head re-review; no merge or production effect inferred"
---

# Production bootstrap repairs — SOW-02 P0 forward correction

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## 1. Correction to SOW-01

Independent QA falsified two safety claims at runtime head `5f796f0`. First,
daemon install validated the binding root and closed its descriptor before
writing the plist. A deterministic interleaving could rename that directory,
plant a symlink, and let install return success. Second, capsule validation
checked only the supplied worktree's final component; a symlink in a parent
component resolved to the expected directory and passed. Capsule paths had the
same parent-alias exposure.

SOW-01 remains unchanged as the record of the held head. Runtime commit
`c70de3931a16273e64e5c0f7b5f4a0d0857a10fa` repairs both P0s forward on PR #77.

## 2. Binding-root transaction boundary

Install now holds an open no-follow descriptor for the validated binding root
through plist installation. It compares the final path and held descriptor to
the original device and inode and rechecks directory type, exact owner UID, and
exact `0700` mode before plist rename and again as the final successful boundary
after rename and parent-directory sync.

The deterministic test hook swaps the directory for a symlink after the new
plist is installed. Final revalidation refuses. If no plist existed, rollback
removes the newly installed file and syncs its parent. If one existed, rollback
atomically restores its prior bytes and mode and syncs the parent. Neither case
can return successful installation from that injected in-call swap.

The threat boundary is explicit: a same-UID filesystem mutation after Install
has returned is later drift. This transaction detects mutations during its own
call; it does not claim an operating-system lease that prevents all future
same-user path changes.

## 3. Exact canonical paths

Reservation now requires the caller-supplied worktree path itself to equal its
fully resolved canonical realpath. This rejects both a final-component symlink
and an alias hidden in any parent. Capsule references obey the same exact-path
rule before the existing regular-file, read-only, in-runtime, target, Git, and
digest checks. Test fixtures canonicalize their temporary roots rather than
weakening the production rule around macOS `/var` parent aliases.

## 4. Verification and scope

Focused packages passed after both changes. `go test -race ./...` passed every
Go package. `make verify` passed format, lint, release fragments, 1,092 Python
tests with the same one documented pre-existing sibling-org-hook skip, isolated
wheel/sdist installation, and all Go packages.

No provider allocation/adoption behavior changed. No daemon or actor was
started. No production path, binding, endpoint, occupancy, supervision, or
provider session was created. Canary PID 11318 was not touched. No merge was
attempted. No contract contradiction or new design fork was found.

The org base still lacks `make verify`; that separately owned corpus-tooling
drift remains honestly red and was not repaired in this stream.

## 5. Held gates and resume pointer

Resume at exact runtime SHA `c70de3931a16273e64e5c0f7b5f4a0d0857a10fa`
and delta-review both QA counterexamples. Independent re-review, Principal
acceptance, merge authority, and a separate production-effect authorization
remain closed. Code presence and green tests are not production enrollment.

All decisions and ruling requests from this session are durably filed: yes.
The Principal decision remains org issue #224 comment 5560161182; the QA P0
findings and their forward disposition are recorded in this append-only SOW-02.
