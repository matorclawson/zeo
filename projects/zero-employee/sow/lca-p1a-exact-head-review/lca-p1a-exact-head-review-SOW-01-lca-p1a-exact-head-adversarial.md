---
sow: lca-p1a-exact-head-review
n: 1
schema_rev: 17
project: zero-employee
incarnation: 0da63515
created: '2026-09-06'
updated: '2026-09-06'
supersedes: none
predecessor: none
requested_by: "operator directive 2026-09-06"
status: HELD
lifecycle: HANDOVER
standdown_cause: GATE-CLOSED
standdown_ground: "Exact runtime head 32fdcb0f does not connect its reviewed admission packet to endpoint launch and admits identity/worktree collisions; implementation repair is in flight and production effects remain prohibited."
next_three_acts: ["fetch PR 74 and PR 540 and freeze their new exact heads", "review only the repair delta plus rerun focused race tests and make verify at the new runtime head", "append SOW-02 with the new verdict and never overwrite this exact-head finding"]
restaufwand: 3
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-lca-p1a-exact-review-filing
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-lca-p1a-exact-review
branch: stream/lca-p1a-exact-head-review/sow-01
last_host: matormini-01
last_head_sow_repo: 0ce9de6638f2521676b70b529a7b45148b646081
last_head_work_repo: 32fdcb0f2426252121298e7b9770226465205a27
done_when: "a successor exact runtime head passes the adversarial identity, transport, recovery, concurrency and no-effect probes plus make verify; its matching org SOW passes sow-lint and zeo doctor"
ledger:
  - claim: exact-admission-packet-is-not-consumed-by-launch
    state: FINDING
    commit: zero-employee@32fdcb0f2426252121298e7b9770226465205a27
    check: "git show 32fdcb0f:internal/lifecycle/admission.go lines 48-49 and 133-145 requires exact endpoint_id/controller_id; git show 32fdcb0f:cmd/zeo/main.go lines 118-161 exposes no matching flags and generates both with domain.MustNewID; Claude provider-session is also generated when omitted"
    gate: "P0: Gate L1 packet-to-enrollment identity continuity"
  - claim: admission-validator-accepts-identity-and-worktree-collisions
    state: FINDING
    commit: zero-employee@32fdcb0f2426252121298e7b9770226465205a27
    check: "go test -race -overlay=/private/tmp/lca-p1a-adversarial-overlay/overlay.json -run '^TestAdversarial' -v ./internal/lifecycle ./internal/service -> validator accepts duplicate runtime_id, capsule_id, external subject, exact worktree, and symlink-aliased worktrees; transport/recovery probes green"
    gate: "P0: exact triad identity and exclusive worktree floor"
  - claim: allocation-no-retry-safety-survives-targeted-falsification
    state: FINDING
    commit: zero-employee@32fdcb0f2426252121298e7b9770226465205a27
    check: "go test -race ./internal/lifecycle ./internal/service ./cmd/zeo -> green; overlay probes prove partial stdin write becomes ambiguous, pending intent recovers HELD, conflicting reuse refuses, and ALLOCATED/HELD/REFUSED reuse never dispatches"
    gate: "safe but not sufficient for admission acceptance"
  - claim: reviewed-org-sow-overclaims-the-exact-runtime-head
    state: FINDING
    commit: af1533f6edb829330648059aa203e5455afd1f00
    check: "SOW-01 lines 107-108 documents unsupported admission prepare --runtime-root; lines 110-113 and 148-149 claim exact unique identities contradicted by runtime bytes; ledger cites test names absent from the exact runtime tree"
    gate: "org PR 540 must repair forward with the runtime head"
  - claim: exact-runtime-project-gate-green-but-blind-to-p0
    state: FINDING
    commit: zero-employee@32fdcb0f2426252121298e7b9770226465205a27
    check: "make verify -> 1092 passed, 1 explicit pre-existing sibling-org digest-hook skip, distribution green, every Go package green; go test -race focused packages also green"
    gate: "green instrument does not override the P0 behavioral findings"
---

# LCA-P1A exact-head adversarial review — SOW-01

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## 1. Verdict at the frozen heads

Runtime PR 74 at `32fdcb0f2426252121298e7b9770226465205a27` and org PR
540 at `af1533f6edb829330648059aa203e5455afd1f00` are **HELD**. This
review is independent adversarial evidence, not Sparring approval and not a
ruling. It performed no provider call, endpoint launch, binding, occupancy,
supervision, rotation, PR approval, merge, or production mutation.

Two P0 defects prevent Gate L1 acceptance:

1. The admission packet validates exact endpoint and controller IDs, but the
   only endpoint-launch CLI cannot consume them and silently creates new IDs.
   Its Claude path may also generate a provider session. The reviewed packet is
   therefore not the packet enrolled by the next act.
2. The admission validator accepts duplicate runtime IDs, capsule IDs, numeric
   and login subjects, and worktrees across the triad. It also accepts two
   distinct absolute strings resolving through a symlink to the same worktree.
   This defeats exact identity and exclusive-worktree admission.

The implementation owner is repairing forward. This review does not alter the
reviewed branches and does not authorize effects.

## 2. Allocation safety result

The no-blind-retry core survived the targeted probes available without a live
provider effect:

- intent is written before `thread/start`;
- a partial stdin write is conservatively ambiguous;
- transport closure after dispatch is `HELD`;
- malformed or missing `thread.id` is ambiguous;
- a crash after intent and before terminal recovers to `HELD` without dispatch;
- concurrent identical calls are serialized to one local helper dispatch;
- conflicting reuse refuses before dispatch;
- exact reuse of `ALLOCATED`, `HELD`, or `REFUSED` returns the durable terminal;
- unknown JSON fields, including credential-shaped fields, are rejected;
- admission requires an `ALLOCATED` record under the plan's exact runtime root;
- admission preparation reads and prints but does not register an endpoint or
  create a binding root.

The process-concurrency conclusion is bounded: production `Coordinator.Run`
has a single-runtime fence and the allocation transaction has an in-process
mutex plus immutable `O_EXCL` intent creation. This review did not launch two
real controller processes or call a production provider.

## 3. Protocol compatibility

The primary source is OpenAI's current app-server documentation:
`https://developers.openai.com/codex/app-server`. It requires one
`initialize` request followed by `initialized`, then `thread/start`, and its
response carries `result.thread.id`. The reviewed driver follows that ordering
and extracts only that returned ID.

The public example renders `sandbox` as `workspaceWrite`, while the locally
installed Codex CLI `0.153.4` generated `v2/ThreadStartParams.json` with the
legacy `sandbox` enum `read-only | workspace-write | danger-full-access` and
the approval enum `untrusted | on-request | never`. The reviewed bytes match
that generated schema. Inference: current local protocol compatibility is
supported, but a real handshake remains deliberately unproved because this
scope prohibited provider thread creation.

## 4. Failure boundaries still held

A provider success followed by terminal-journal write failure cannot trigger a
blind retry: the immutable intent remains and a later exact request attempts to
hold it. However, `writeImmutable` leaves a partially written file in place if
the underlying write or sync fails. A partial `terminal.json` then makes the
journal invalid rather than durably `HELD`. This is a safe no-retry posture but
an operational recovery blind spot; it is not promoted above the two proven
P0 admission defects in this review.

## 5. Org PR 540 accuracy defects

The reviewed SOW documents `admission prepare --runtime-root`, but that command
defines only `--file`; the plan itself carries `runtime_root`. It also claims
all triad identities are unique and all launch identities are caller supplied,
which the exact runtime bytes falsify. Its ledger names concurrency tests that
do not exist under those names. The org record must advance append-only with
the repaired runtime head rather than preserve those claims as current.

The org repository still has no root `Makefile`; no `make verify` result is
claimed for this filing. That tooling drift and cold-start's inability to append
past an existing SOW-01 remain priority-one corpus work, not a waiver.

## 6. Verification and current PR state

At the review cutoff, focused race tests were green and full runtime
`make verify` was green with `1092` Python tests passed, one explicit
pre-existing sibling-org digest-hook skip, distribution verification green,
and all Go packages green. The green gate is a false negative for the two P0
admission failures.

Both PRs were open, mergeable and behind their then-current bases. Runtime CI
had Python, ZEO and macOS green while Go was initially in progress; org CI was
green. Moving PR state will be refreshed in the next revision rather than
silently treated as frozen evidence.

## 7. Resume pointer and channel audit

Resume by fetching the implementation owner's new exact PR heads. Review the
delta from `32fdcb0f...` and `af1533f6...`, rerun the collision and launch
continuity probes plus focused race and full runtime gates, then append
`SOW-02`; do not edit this record.

All decisions, ruling requests, and findings from this review session are filed
in this SOW chain: yes. There is no ruling request. Production effects remain
held by issue 224 comments `5557115977` and `5557270886`.
