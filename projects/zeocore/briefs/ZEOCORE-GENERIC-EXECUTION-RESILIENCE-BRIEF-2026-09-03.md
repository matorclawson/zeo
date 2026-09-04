---
brief: zeocore-generic-execution-resilience
n: 01
slug: one-policy-aware-runner-for-timeouts-retries-and-provider-fallback
project: zeocore
genre: brief
created: '2026-09-03'
updated: '2026-09-03'
status: ACTIVE
prepared_by: 'Principal (Zeocore), zcp1'
provenance: >-
  Operator-directed after the 2026-09-03 class trace from
  demo_full_governance.py timed out. Grounded against
  profrodai/sovereign-agent-resources@ba898cca2c8360801712588abc4b7b12cfc91ef6,
  its uv-locked sovereign-agent==1.1.1 and zeocore==0.6.0 environment, and
  profrodai/zeocore@93d9f3749b7978b528528226e7cfd7c1792b3501. The installed
  Sovereign Agent execution.py SHA-256 is
  906c311f0e393b563c17936a5f08c04911a9a0cef2e4d88c833b8edbe6e03610 and
  openai_compatible.py SHA-256 is
  295f020bf8010a65e54fcb61392b07bf19c49b46d7bef7ba7f8d0ebdfd3773d1.
  This is a nonbinding Principal working brief; the executable decision is
  the issue envelope that cites these bytes.
---

# Zeocore Generic Execution Resilience — Principal Brief

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `ACTIVE`

## Outcome

The class failure is real, fail-closed, and architectural—not a reason to add
retry machinery to Sovereign Agent.

**Zeocore is to ship one reusable, policy-aware execution-resilience layer for
all capabilities and connector operations.** It owns timeout budgeting, attempt
records, retry mechanics, explicit provider fallback, cancellation, and
normalized terminal outcomes. Sovereign Agent remains the small governance and
teaching implementation. Integration demos may compose the Zeocore runner with
Sovereign Agent through resource-local glue; they must not teach duplicate retry
logic as part of Sovereign Agent.

“Retry support for all tools” does **not** mean “blindly run every operation
again.” It means every invocation uses the same mechanism and the mechanism
decides from declared effect, dispatch state, idempotency, normalized failure,
and caller-supplied policy whether another attempt is safe.

The safety rule remains:

> Before dispatch, or for a proved read-only/idempotent operation, a bounded
> retry may be safe. After an effectful dispatch begins, a timeout is
> `AMBIGUOUS` unless positive evidence proves success or safe failure. It is
> never silently converted into another provider call.

## 1. What happened in the trace

The trace reaches:

```text
demo_full_governance.py:95
  -> Organization.run_assignment
  -> sovereign_agent.execution.invoke_actor
  -> sovereign_agent.execution.run_spec
  -> subprocess.run(... timeout=60)
  -> subprocess.TimeoutExpired
  -> Refusal(category="timeout")
```

The outer Sovereign Agent provider process and the inner Ollama HTTP request
carry contradictory deadlines:

| Hard byte | Observed contract |
|---|---|
| installed `sovereign_agent/execution.py:21` | `run_spec(..., timeout=60.0)` |
| installed `sovereign_agent/execution.py:28-45` | parent kills the provider subprocess at that deadline and raises a refusal |
| installed `sovereign_agent/providers/openai_compatible.py:137` | `run_llm_report(..., timeout=120.0)` |
| installed `openai_compatible.py:147-156` | that 120-second value is passed into the Ollama HTTP call |

Therefore any otherwise valid first response arriving after 60 seconds and
before 120 seconds is killed by the parent before the child can write its
`ActorReport`. This is not a conjecture about qwen performance. The impossible
deadline nesting exists in the function signatures themselves and was
re-derived at runtime with `inspect.signature`:

```text
run_spec(spec, timeout: float = 60.0)
run_llm_report(output, prompt, *, timeout: float = 120.0)
```

The first local inference is the path most likely to expose it because model
loading and prompt evaluation both occur inside the outer 60-second window.

## 2. What the failure did—and did not—do

The existing Sovereign Agent behavior correctly refuses to call the timeout a
success. `Organization.run_assignment` catches the refusal, writes a failed
receipt, records the assignment and SOW as failed, then re-raises. In the demo,
`apply_restock` is below the failed call at `demo_full_governance.py:107`, so the
trace never reaches the inventory/cash effect.

This particular retry is consequently safe at the **class-script level**: a
fresh run creates a fresh temporary organization and asks for another advisory
proposal before any replenishment effect. That fact does not generalize to an
arbitrary capability.

The diagnostic path is weaker than its refusal text suggests. `invoke_actor`
calls `run_spec` at installed `execution.py:178` and only creates/writes
`provider-raw` afterward at lines 180 onward. A timeout raises before those
writes, so “inspect provider-raw logs” may point at logs that were never
persisted. The new Zeocore runner must retain sanitized attempt diagnostics on
timeout, including partial output where safe, without exposing credentials.

## 3. Why a Zeocore patch cannot catch this path today

An AST read of the live demo finds:

```text
full_demo_zeocore_imports []
full_demo_sovereign_imports
  ['sovereign_agent.models', 'sovereign_agent.organization']
```

Step 3 uses Sovereign Agent's built-in `ollama` provider. It does not invoke
`zeo_core.tools.invoke_sync`, `invoke_async`, `OllamaClient`, or
`FallbackLLMClient`. Zeocore 0.6.0 being installed beside it does not place
Zeocore on that call path.

This is why changing a Zeocore timeout today would not fix the supplied trace.
The demo must later be wired to the new Zeocore runner explicitly. Presence of
a package is not integration.

## 4. Current Zeocore ground

At `profrodai/zeocore@93d9f374`:

1. `docs/concepts.md` correctly separates capability authoring from runner
   policy and says a runner owns retries, concurrency, cancellation and locks.
   This brief keeps that separation: Zeocore will now ship a reusable runner;
   it will not bury policy inside capability handlers.
2. `invoke_sync(capability, request, ctx)` and
   `invoke_async(capability, request, ctx)` each perform exactly one direct
   invocation. Their signatures carry no timeout, retry, fallback, attempt, or
   deadline parameter.
3. `ConnectorRevision.timeout_seconds` exists, but no built orchestration layer
   consumes it. ZC0 steps 4-6—SQLite persistence, admission/fake provider, and
   orchestration—remain unbuilt.
4. The ZC0 state and receipt contracts already represent `DISPATCH_STARTED`,
   `FAILED_SAFE`, and `AMBIGUOUS`. They already forbid treating a post-dispatch
   uncertainty as a pre-dispatch refusal.
5. A legacy LLM-only retry/fallback implementation exists under
   `integrations/llms`. `LLMClient.chat` retries `ZeoApiError` with
   `time.sleep`; `FallbackLLMClient` adds its own provider/attempt loops and
   more `time.sleep` calls.
6. That legacy fallback defaults to `openai`, `anthropic`, and `mock`, and the
   integration service may append `mock`. A real demo must never silently
   become simulated and still print a live-success claim.
7. Retry counts currently exist at both the base client and fallback-client
   layers. Building the new runner on top without neutralizing leaf retries
   risks multiplicative attempts and a deadline the caller cannot calculate.

The existing LLM implementation is evidence that retry mechanics are useful;
it is not the generic contract this work requires.

## 5. Decided ownership and API shape

### 5.1 One-attempt primitive

`invoke_sync` and `invoke_async` remain the direct, one-attempt capability
primitives. A capability handler remains responsible for typed business
behavior and a `CapabilityResult`, not sleeps, retries, provider selection, or
durable attempt history.

### 5.2 One reusable resilient runner

Zeocore adds a separate public runner that wraps the one-attempt primitive. Its
exact symbol names are Master's implementation decision, but its contract must
include:

- immutable execution policy;
- one total deadline and a derived remaining budget for every attempt;
- per-attempt timeout bounded by the remaining total budget;
- maximum attempts, bounded backoff and optional jitter;
- injected clock and sleeper for deterministic tests;
- explicit ordered fallback targets, empty by default;
- normalized retry classification;
- cancellation before and during waits;
- an append-only attempt record for every started attempt;
- actual selected provider/capability identity in the result and record; and
- structured exhaustion, cancellation, safe failure, or ambiguity—never a
  success inferred from absence of an exception.

The default policy is **one attempt and no fallback**. Retrying is an explicit
policy choice, not a new permissive default.

### 5.3 One retry owner

The resilient runner is the sole owner of attempt count and delay. An adapter
used beneath it performs one attempt or is configured with its internal retries
disabled. Nested retry multiplication is prohibited.

Legacy LLM clients may remain compatible, but the new path must not stack the
generic runner's attempts over their existing three-retry loop. Their eventual
migration must preserve behavior deliberately and expose the actual attempt
count.

### 5.4 Caller policy versus kernel mechanics

ZEO Go continues to own organizational retry and escalation decisions. Zeocore
executes the explicit mechanical policy supplied with an authorized operation;
it does not invent new organizational authority. A local application or demo
may supply a local execution policy for advisory/read-only work.

## 6. Retry classification

The runner must decide from behavior and state, not exception spelling alone.

| Condition | Automatic next attempt? | Required result |
|---|---:|---|
| validation or guard rejection | no | structured refusal |
| missing/expired authorization | no | `REFUSED`, zero provider calls |
| authentication/credential failure | no blind retry | repair-required/fail-fast |
| cancellation | no | `cancelled` with attempt history |
| transient failure before dispatch | policy-bounded | retry or exhausted safe failure |
| read-only timeout | policy-bounded | retry or exhausted failure |
| effectful operation, no dispatch started | policy-bounded if otherwise authorized | retry or safe failure |
| effectful timeout after dispatch, provider-native idempotency proven | only under the declared idempotency policy | recorded attempt; never an untracked repeat |
| effectful timeout after dispatch, kernel-managed or non-idempotent | no blind retry | `AMBIGUOUS`; invoke declared reconciliation |
| rate limit | only when normalized as retryable and within total deadline | honor bounded delay/Retry-After |
| malformed provider response | only where the operation is advisory or known no-effect | retry or structured failure |

An error message containing “timeout” is not sufficient classification. The
runner must know whether dispatch began and whether the operation may have
changed the world.

## 7. Fallback rules

Fallback is a change of executor/provider, not merely another attempt. It is
allowed only when all of these are true:

1. The ordered fallback set was configured explicitly.
2. Every target satisfies the same typed response contract.
3. The authorization permits the target where provider identity matters.
4. No uncertain effect from the prior target remains unresolved.
5. The attempt record names the target that actually produced the result.

There is no implicit mock fallback. A simulated provider may be selected only
as an explicitly named demonstration mode, and the final output must say
`SIMULATED`. A real Ollama/API path may fail or fall back to another explicitly
configured real model; it may not silently produce a scripted answer and call
the run live.

Credentials are target-specific. An auth failure must not spray the same
credential across fallback providers or trigger repeated login attempts.

## 8. Persistence and effect safety

This work consumes the ZC0 connection execution state already on trunk rather
than inventing a parallel retry state machine.

For effectful connector operations:

1. Persist the execution, authorization digest, normalized request digest,
   connector revision, operation and idempotency identity.
2. Persist `DISPATCH_STARTED` before the provider call.
3. On positive confirmation, persist sanitized confirmation evidence and
   `SUCCEEDED`.
4. On a proved no-effect response, persist `FAILED_SAFE`.
5. On timeout or transport loss after dispatch, persist `AMBIGUOUS`.
6. Run only the connector revision's declared reconciliation method.
7. Preserve every attempt and ambiguous receipt; resolution appends and points
   backward rather than overwriting history.

The generic runner may be built in stages, but it cannot claim the effectful
path complete until the SQLite and orchestration layers make this sequence
behaviorally provable.

## 9. Delivery sequence

This requires two work repos and therefore two separately owned streams/SOWs.

### A. Zeocore implementation

1. Contract and deterministic tests for execution policy, deadlines, retry
   classification, fallback identity and attempt records.
2. Generic resilient sync/async runner over one-attempt capabilities.
3. Migrate one read-only capability and one LLM call through the runner,
   explicitly disabling nested leaf retries.
4. Consume the same policy/attempt mechanism in ZC0's persisted orchestration
   after SQLite and admission exist.
5. Export and document the supported public surface; run `make verify-full`.

### B. Catalog integration after a Zeocore release

1. Update only `examples/sovereign-agent-live-demo` in
   `profrodai/sovereign-agent-resources`.
2. Compose Sovereign Agent governance with the released Zeocore runner through
   a small resource-local adapter. Do not modify Sovereign Agent itself.
3. Keep Step 1 explicitly scripted and Step 2 explicitly live.
4. Make Step 3 print each actual attempt/provider and distinguish live,
   fallback, exhausted, and simulated outcomes.
5. Re-run the cold-model class path from a clean install, not an editable
   neighboring checkout.

The catalog may not depend on an unreleased Zeocore commit while claiming to
demonstrate the PyPI package.

## 10. Acceptance proofs

The implementation is not accepted on a green happy path alone. It must prove:

1. A deterministic inner operation allowed 120 seconds is never killed by an
   unrelated hidden 60-second outer default; all attempt deadlines derive from
   one total budget.
2. A read-only first attempt forced to time out retries once and succeeds; the
   record contains both attempts.
3. The same policy with an exhausted budget stops without an extra call or
   backoff beyond the deadline.
4. Cancellation during backoff stops before the next provider call.
5. Validation, authorization and authentication failures make exactly one or
   zero provider calls as their classification requires.
6. A nested client with internal retries enabled is rejected or normalized so
   the observed provider-call count never exceeds the runner's declared bound.
7. Explicit fallback A-to-B records A's failure and B's identity; an absent
   fallback set never selects B.
8. A forced mock fallback cannot produce a live result label.
9. A post-dispatch timeout on a non-idempotent synthetic effect produces
   `AMBIGUOUS`, makes exactly one provider call, and invokes reconciliation—not
   dispatch—next.
10. A reconciled success requires positive confirmation evidence; an
    unresolved reconciliation remains `AMBIGUOUS` with its attempt retained.
11. Timeout diagnostics are durable and redacted even when the child never
    returns normally; a synthetic secret canary is absent from result, record,
    logs, exceptions, SQLite bytes and full test output.
12. Sync and async runners have equivalent classifications and bounds.
13. `make verify-full` passes twice from a clean Zeocore worktree with zero
    variance.
14. The catalog's Step 3 succeeds after a deliberately delayed first advisory
    model response, or exits with an honest exhausted/fallback status; it never
    accepts an outcome without a valid model report and committed verified
    effect.

Sparring should inspect call counts, deadline arithmetic, attempt persistence,
mock/live labeling, timeout-after-dispatch, and the secret canary first. A test
that merely raises `TimeoutError` before the dispatch marker does not prove the
post-dispatch case.

## 11. Today’s class disposition

The failed run changed no replenishment state because it stopped before
`apply_restock`. For today's class:

1. Warm `qwen3:latest` before Step 3.
2. Re-run the full script as a fresh temporary organization. This is an
   advisory pre-effect retry, not a retry of an ambiguous purchase.
3. If it exceeds 60 seconds again, do not call Step 3 guaranteed. Show Step 1
   as the deterministic governed loop and Step 2 as the live Zeocore/Ollama
   tool call, and state that the full live path hit the known provider deadline
   defect.

Do not paper over the class result with a simulated provider under the live
banner.

## 12. Explicit non-goals

- No retry/backoff patch in Sovereign Agent.
- No timeout increase presented as resilience.
- No retry loop inside individual demo tools.
- No default cloud fallback or credential requirement.
- No implicit mock provider.
- No blind retry after effect dispatch.
- No second execution state machine beside `zeo_core.connections`.
- No claim that installing Zeocore integrates a call path that imports none of
  it.

## Required next acts

1. **Master (Zeocore):** convert §5-§10 into dependency-ordered SOWs without
   jumping over ZC0 SQLite/admission prerequisites; name whether the generic
   read-only runner can land before persisted effect orchestration.
2. **Sparring (Zeocore):** sampled descent against the timeout mismatch,
   nested-retry multiplication, implicit mock fallback, and post-dispatch
   ambiguity before any lease clears.
3. **Operator:** no new credential or provider setup is required for this work.
   For today's class, use the bounded disposition in §11.

This brief binds nobody by itself. The accompanying issue decision makes the
ownership, non-goals, and next acts operative.
