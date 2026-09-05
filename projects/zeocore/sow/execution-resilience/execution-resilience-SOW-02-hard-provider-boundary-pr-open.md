---
sow: execution-resilience
n: 2
rev: 1
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
supersedes: execution-resilience-SOW-01-read-only-runner-pr-open.md
done_when: PR 42 merges at exact head 5e5772ef and the next SOW implements durable effect orchestration without treating hard subprocess cancellation as proof that an uncertain external effect did not occur
restaufwand: 3
issue_first: true
requested_by: operator direction to proceed under Principal-only ownership after PR 41 merged, continuing the generic execution-resilience brief while Master and Sparring workflows remain paused
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zcp1-execution-resilience-20260904
work_repo: zeocore
work_worktree: /private/tmp/zeocore-zcp1-execution-resilience-llm-20260905
branch: principal/zcp1/execution-resilience-llm-20260905
last_host: rodbot
last_head_sow_repo: 1d359ac75ee9c56fd40b24bd13b0c40cfb9672b8
last_head_work_repo: 5e5772efbe3727151fa9900e36ff58f934cebfd3
ledger:
  - claim: read-only-runner-tranche-landed-before-continuation
    state: SHIPPED
    commit: zeocore@c0fe4113
    check: "PR 41 reports MERGED with reviewed head 09417e24 and merge commit c0fe41137d1decf6ad0dff3bc2a299f2c30152c3; the new worktree was cut clean from that exact merge commit."
    gate: "gh pr view 41; git rev-parse HEAD before mutation"
  - claim: subprocess-timeout-is-a-hard-process-group-boundary
    state: VERIFIED
    commit: zeocore@5e5772ef
    check: "tests/execution/test_subprocess_target.py starts a child that starts a descendant; timeout terminates the process group and the descendant never writes its delayed marker. Replacing process-group SIGTERM with parent-only terminate made that test fail because the marker appeared, then restoration returned process.py to its pre-mutation SHA-256."
    gate: "make verify-full; targeted paid-failure mutation"
  - claim: child-input-and-errors-do-not-enter-execution-evidence
    state: VERIFIED
    commit: zeocore@5e5772ef
    check: "Requests travel by stdin; shell use and path-resolved executables are structurally barred; the child environment is empty unless explicitly supplied; stderr, timeout input canaries, nonzero-exit canaries, and invocation stdin/environment values are absent from returned evidence and repr."
    gate: "tests/execution/test_subprocess_target.py; make hygiene-secrets"
  - claim: outer-policy-owns-llm-retry-without-breaking-legacy-protocol
    state: VERIFIED
    commit: zeocore@5e5772ef
    check: "LLMClient.chat_once makes one provider call and llm_chat_target converts only structured status codes into normalized failure kinds. Mutating the adapter to call legacy chat hid two provider calls inside one recorded attempt and failed the attempt-history proof. The new OneAttemptLLMProviderProtocol is additive; a legacy three-member provider still satisfies LLMProviderProtocol and correctly does not satisfy the new protocol."
    gate: "tests/execution/test_llm_execution.py; paid-failure mutation; make verify-full"
  - claim: effectful-resilience-and-release-integration-remain-unclaimed
    state: BLOCKED
    commit: "none -- deliberately unclaimed"
    check: "OperationMode.EFFECTFUL remains refused. No durable dispatch record, ambiguity preservation, reconciliation store, PyPI release, catalog migration, credential load, live provider call, or Bluesky post was performed."
    gate: "generic execution-resilience brief acceptance proofs 9 through 14"
open_questions: []
---

# SOW-02: hard provider boundary and one-attempt LLM seam, PR open

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HELD`

## 0 — Outcome

PR [#41](https://github.com/profrodai/zeocore/pull/41) merged without head
movement. ZeoCore PR [#42](https://github.com/profrodai/zeocore/pull/42) is now
open at exact head `5e5772efbe3727151fa9900e36ff58f934cebfd3`. It closes the
next two gaps from SOW-01: a hard operating-system timeout for blocking child
providers, and an LLM path on which the outer execution policy owns every retry.

This is remotely preserved and fully self-verified by the Principal, but held at
the merge boundary. The paused Master and Sparring seats have not reviewed it,
and their absence is not represented as assent.

## 1 — What changed

`SubprocessInvocation` and `subprocess_target` now provide a shell-free child
boundary for blocking providers. The executable must be absolute, input travels
on stdin, the child receives an empty environment by default, and each child is
placed in its own process group. Timeout or cancellation sends termination to
the group, waits only the configured grace interval, then escalates to a kill.
Only successfully parsed typed stdout can become a result. Raw stdout, stderr,
input bytes, environment values, and provider exception text never enter attempt
records.

The runner's `AttemptContext` now carries its cancellation token into a target,
and `CANCELLED` is a non-retryable normalized failure. A capability or process
that reports cancellation therefore terminates as `ExecutionOutcome.CANCELLED`
rather than being mislabeled as a permanent provider failure.

`LLMClient.chat_once()` factors the existing normalization and provider call out
of the legacy retry loop. `llm_chat_target` calls only that method and classifies
only structured HTTP status: 429 rate limit, 401/403 authentication, 408/504
timeout, and 5xx transient. Unknown provider prose is not parsed into authority
to retry. The longstanding `LLMProviderProtocol` remains compatible; the new
`OneAttemptLLMProviderProtocol` is additive, after self-review caught that
silently adding a required method to the old runtime protocol would break
third-party implementations.

## 2 — Hard verification and paid failures

On the settled bytes at `5e5772ef`:

- focused execution tests: 39 passed;
- `make verify-full`, final run one: 3,279 passed, 4 skipped, 90.19% coverage;
- `make verify-full`, final run two: 3,279 passed, 4 skipped, 90.19% coverage;
- strict mypy: 620 source files, no issues;
- import architecture: 5 contracts kept, 0 broken; and
- format, Ruff, hygiene, secret/path scan, and plugin boundary: clean.

Two mutations establish that the new tests measure behavior rather than mere
presence:

1. Parent-only termination replaced process-group termination. The descendant
   survived and wrote its delayed marker, making the group-kill proof fail.
2. The LLM adapter called legacy `chat()` instead of `chat_once()`. The legacy
   client made two provider calls while the runner recorded only one successful
   attempt, making the outer-attempt-history proof fail.

Both mutations were removed. The process file returned byte-identically to
SHA-256 `9190a19b86088eff9388a7d08960e4b587685af225b96eea0f768343ef3ac357`
after its mutation; focused green and the two final full gates ran after all
restoration and compatibility edits.

## 3 — Failures caught before filing

The first full gate stopped on one formatter mismatch in a test string. After
formatting, the next full gate exposed two executions of the same imported
runtime-protocol test whose positive-control fixture encoded the old interface.
That fixture was corrected and the full gate passed.

A later API review found the more important issue: the first design had added
`chat_once` directly to `LLMProviderProtocol`. That would have turned existing
third-party providers into runtime nonconformers. No gate had called this a
failure because all in-repo clients inherit the new base method. The design was
changed to an additive protocol and a specific legacy-client control now proves
the original interface remains accepted.

## 4 — Boundary that remains

Killing a process proves that local computation stopped. It does not prove that
an external effect did not occur immediately before the timeout. Therefore this
tranche does not loosen the structural refusal of `OperationMode.EFFECTFUL`.

The next SOW must build durable execution orchestration against the existing ZC0
state and receipt contracts: persist before dispatch, require idempotency,
preserve `AMBIGUOUS` after uncertain dispatch, reconcile through positive
confirmation evidence, and append rather than overwrite history. Only after
those behavioral proofs pass should a release be cut and the Sovereign Agent
catalog demo migrate to the released package.

No credentials were loaded, no hosted LLM was called, and no social post was
attempted.
