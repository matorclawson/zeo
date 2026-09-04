---
sow: execution-resilience
n: 1
rev: 1
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
done_when: PR 41 merges at the reviewed head and the next SOW resumes LLM migration, durable effect orchestration, and catalog integration without treating this read-only tranche as full brief acceptance
restaufwand: 4
issue_first: true
requested_by: operator directives on 2026-09-04 to assume full ZeoCore ownership while Master and Sparring workflows are paused and to proceed with the generic execution-resilience brief
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zcp1-execution-resilience-20260904
work_repo: zeocore
work_worktree: /private/tmp/zeocore-zcp1-execution-resilience-20260904
branch: principal/zcp1/execution-resilience-20260904
last_host: rodbot
last_head_sow_repo: 23eb4980
last_head_work_repo: 09417e24bc26666959e9d2e7d0b14ccab3b2b675
ledger:
  - claim: read-only-and-advisory-execution-policy-is-public-and-bounded
    state: SHIPPED
    commit: zeocore@09417e24
    check: "tests/execution/test_resilient_runner.py behaviorally proves one total budget, derived per-attempt ceilings, no hidden 60-second outer deadline, explicit attempt count, bounded backoff and injected jitter, cancellation before calls and during waits, and sync/async classification parity."
    gate: "make verify-full"
  - claim: fallback-and-retry-never-expand-authority-implicitly
    state: SHIPPED
    commit: zeocore@09417e24
    check: "Only attempt_targets entries run; an available but absent B target is never selected; response-contract mismatches, unavailable targets, and nested internal retries refuse before execution; validation, authorization, and authentication cannot be configured as retryable; target preflight failures make zero provider calls."
    gate: "make verify-full"
  - claim: simulated-and-live-results-are-categorically-distinct
    state: SHIPPED
    commit: zeocore@09417e24
    check: "A simulated target is refused by default and, when explicitly allowed, can only return ExecutionMode.SIMULATED; the result and each attempt identify the actual selected target."
    gate: "make verify-full"
  - claim: effectful-retry-is-not-falsely-claimed-safe
    state: SHIPPED
    commit: zeocore@09417e24
    check: "OperationMode.EFFECTFUL returns ZEO_EXEC_EFFECTFUL_REQUIRES_PERSISTENCE before calling any target. Documentation states that persisted DISPATCH_STARTED state, idempotency evidence, and reconciliation are prerequisites."
    gate: "tests/execution/test_resilient_runner.py::test_effectful_operation_is_structurally_refused_before_persistence_exists"
  - claim: generic-runner-full-brief-acceptance
    state: BLOCKED
    commit: "none -- deliberately unclaimed"
    check: "Brief acceptance proofs 9 and 10 require persisted effect orchestration and reconciliation; proof 11 requires durable evidence through the eventual store; delivery step 3 still requires a one-attempt LLM adapter; proof 14 requires released-package catalog integration. None is represented as passed by this SOW."
    gate: "ZEOCORE-GENERIC-EXECUTION-RESILIENCE-BRIEF-2026-09-03.md sections 8 through 10"
open_questions: []
---

# SOW-01: read-only resilient runner, PR open

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HELD`

## 0 — Outcome

ZeoCore PR [#41](https://github.com/profrodai/zeocore/pull/41) is open at exact
head `09417e24bc26666959e9d2e7d0b14ccab3b2b675`. It implements the first safe
tranche of the generic execution-resilience brief: a public policy-aware runner
for read-only and advisory work. It is held at the merge boundary because the
operator paused Master and Sparring workflows; no independent review verdict is
being invented in their absence.

The implementation is intentionally narrower than the whole brief. Effectful
operations refuse before dispatch. The LLM migration, durable ZC0 orchestration,
and catalog wiring remain explicit next work, not hidden behind a green gate.

## 1 — Ground and decision

Work began in a clean isolated ZeoCore worktree from `origin/main` at
`5d9182c0c320c459102c937d3d25c445a8d97cd0`. The governing brief was read to EOF
from canonical org bytes. Live ZeoCore bytes confirmed that `invoke_sync` and
`invoke_async` were one-attempt capability primitives, while legacy LLM clients
owned independent retry loops and ZC0 persistence/orchestration was not built.

The Principal therefore implemented delivery-sequence steps 1 and 2 and the
read-only capability half of step 3. Allowing effectful retry in an in-memory
runner would have contradicted the brief's persistence-before-effect contract.
It is structurally refused until a later SOW can prove dispatch persistence,
idempotency, ambiguity, and reconciliation behavior.

## 2 — Shipped surface

The new `zeo_core.execution` package exports:

- immutable `ExecutionPolicy`, normalized failure/outcome enums, sanitized
  `AttemptRecord`, and `ResilientExecutionResult`;
- sync and async targets plus `run_sync` and `run_async`;
- one total deadline with every attempt clipped to the remaining budget;
- explicit ordered attempts and fallback, bounded backoff, optional injected
  jitter, and cancellation polling;
- target preflight refusal, same-response-contract checks, and a structural
  prohibition on nested retries;
- truthful `LIVE` and `SIMULATED` labels; and
- adapters from exactly-read-only `BoundCapability` objects to the runner while
  preserving the existing invocation functions as one-attempt leaves.

The async runner enforces its attempt timeout with `asyncio.timeout`. The sync
runner passes the derived bound through `AttemptContext`; a blocking adapter must
apply it to its own subprocess or network call because arbitrary in-process Python
cannot be killed safely. The tutorial states this boundary rather than promising
a hard timeout the implementation does not provide.

## 3 — Hard verification

At committed head `09417e24`:

- focused runner suite: 22 passed;
- `make verify-full`, clean run one: 3,261 passed, 4 skipped, 90.24% coverage;
- `make verify-full`, clean run two: 3,261 passed, 4 skipped, 90.24% coverage;
- strict mypy: 616 source files, no issues;
- import architecture: 5 contracts kept, 0 broken;
- format, Ruff, hygiene, secret/path scan, and plugin boundary: clean; and
- `make test-docs`: 6 passed, including repository-relative link validation.

The nested-retry guard was mutated off in the shipped file. Its targeted test
failed and showed a target with three internal attempts being accepted as a
success. Restoring the guard returned `runner.py` to SHA-256
`f26fb1e873d11b5166c9ccdb5bd06a5b7483b95163b22f05b904115df809e2b0`; the same
test then passed. This proves the check responds to removal of the behavior it
claims to guard.

## 4 — Filing failure and correction

The first `gh pr create` command placed Markdown backticks inside a
double-quoted shell argument. The shell executed the named gate commands and
expanded their output into the body; GitHub refused the oversized request. No
PR or repository mutation resulted. The corrected command used a literal
single-quoted body and created PR #41. Future filing commands must treat
Markdown as shell data and avoid executable interpolation syntax.

The first push did reach the redirected canonical repository even though the
local remote-tracking read immediately afterward was stale. A repeated push
then reported that the remote ref already existed. `git ls-remote` established
that the remote branch and local commit were byte-addressed to the same
`09417e24` head before upstream tracking was set locally. No force push or
history rewrite occurred.

## 5 — Unclaimed work and resume order

The current PR does not provide:

1. a one-attempt legacy LLM adapter with internal retries disabled;
2. durable SQLite attempt records;
3. effectful timeout-to-`AMBIGUOUS` behavior;
4. reconciliation with positive confirmation evidence; or
5. released-package integration into the Sovereign Agent catalog demo.

Resume only after disposing PR #41 at its exact reviewed head. Then file SOW-02
for the one-attempt LLM migration and hard sync I/O adapters. Persistence and
effect orchestration follow the existing ZC0 contract rather than adding a
second state machine. Catalog work comes only after a ZeoCore release and must
install from the index, not from this worktree.

No credentials were loaded, no live provider was called, and no Bluesky post was
attempted in this tranche.
