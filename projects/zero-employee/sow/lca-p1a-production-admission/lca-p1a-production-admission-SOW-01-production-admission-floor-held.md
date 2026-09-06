---
sow: lca-p1a-production-admission
n: 1
schema_rev: 17
project: zero-employee
incarnation: f6de4a0a
created: '2026-09-06'
updated: '2026-09-06'
supersedes: none
predecessor: none
requested_by: "Operator authorization relayed by Principal zep5; governing org issue #224 comment 5557115977, message msg_f2f07510-c60e-469a-a705-58d93042f87a"
status: HELD
lifecycle: HANDOVER
standdown_cause: GATE-CLOSED
standdown_ground: "Implementation and project verification are complete, but independent review and explicit production-effect authorization remain mandatory; no production endpoint, binding, occupancy, supervision policy, or rotation was created."
next_three_acts: ["Principal independently reviews runtime commit 32fdcb0f2426252121298e7b9770226465205a27 against the LCA-P1A admission and ambiguity floors", "an authorized reviewer supplies or locates the undelivered priority-one brief and compares its bytes without reconstructing its contents from summaries", "only after review and separate production-effect authorization, an authorized operator prepares exact real admission inputs and decides whether to perform any live allocation or admission"]
restaufwand: "independent byte review; delivery and reading of the unseen priority-one brief; explicit authorization for any production effect; operator-supplied exact production identities, capsule paths, roots, worktrees, governed Codex approval policy and sandbox, and Claude permission modes"
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-lca-p1a-production-admission
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-lca-p1a-production-admission
branch: stream/lca-p1a-production-admission/runtime-01
last_host: matormini-01
last_head_sow_repo: f6d47afba727dd9c93a9885eac2ca26a5e0a1391
last_head_work_repo: 32fdcb0f2426252121298e7b9770226465205a27
done_when: "runtime commit prepares, without applying, exact secret-free Principal/Master/Sparring admission inputs; Principal Codex session is provider-native thread/start allocated before admission, ambiguity is durably held and never retried or admitted; full runtime make verify is green; independent review and production-effect authorization remain closed gates"
ledger:
  - claim: provider-native-codex-fresh-thread-allocation-is-durable-and-fail-closed
    state: HELD
    commit: 32fdcb0f2426252121298e7b9770226465205a27
    check: "go test ./internal/lifecycle ./internal/service ./cmd/zeo -> all three packages pass; TestCoordinatorConcurrentCodexAllocationCallsProviderOnce proves two simultaneous identical requests issue exactly one thread/start; TestCoordinatorHoldsAmbiguousCodexAllocation proves an uncertain dispatched call is HELD, an exact repeat does not retry, and endpoint enumeration remains empty"
    gate: "independent review of allocation journal ordering, process-concurrency boundary, provider reconciliation posture, and production-effect authorization"
  - claim: exact-secret-free-triad-admission-plan-is-validation-only
    state: HELD
    commit: 32fdcb0f2426252121298e7b9770226465205a27
    check: "focused lifecycle and CLI tests pass: strict JSON decoding rejects an injected api_key field; plan validation requires exactly operator, principal, master, sparring identities and exactly three endpoint records; Principal requires the governed Codex allocation id, approval policy, sandbox and returned provider thread id; Master and Sparring require exact Claude agents and explicit permission modes; prepare prints the validated plan and does not call binding or endpoint mutation paths"
    gate: "independent review plus exact operator-supplied production facts; code presence does not enroll the triad"
  - claim: full-runtime-project-gate-green-after-final-concurrency-hardening
    state: HELD
    commit: 32fdcb0f2426252121298e7b9770226465205a27
    check: "make verify -> GREEN: Python format and lint green; release fragment green; 1092 passed, 1 skipped in 42.71s; wheel and sdist installed-entrypoint check green; all Go packages including cmd/zeo, internal/lifecycle, and internal/service green"
    gate: "the one skip is pre-existing and explicit: tests/test_digest_item4.py cannot find the sibling org tools/hooks/zeo-digest.sh; it does not cover LCA-P1A behavior"
  - claim: org-project-gate-absence-reported-not-weakened
    state: FINDING
    commit: f6d47afba727dd9c93a9885eac2ca26a5e0a1391
    check: "test ! -e Makefile -> exit 0 and prints org Makefile absent; therefore no org make verify result is claimed. This SOW uses the normal authoring and sow-lint path because repo cold-start is partial and returns ALREADY_COLD_STARTED beyond its generated SOW-01."
    gate: "sow-lint on this exact file and zeo doctor before commit"
---

# LCA-P1A SOW-01 — production admission floor implemented, held before effects

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## 1. Outcome and scope

Runtime commit `32fdcb0f2426252121298e7b9770226465205a27` implements the
production admission floor from clean remote main
`55532422f66e5777e5fd78a33d233097ebf2e265`. It does not enroll an actor.
No real provider call was made, no binding or endpoint record was created, no
occupancy changed, no supervision policy or rotation was created, and the
synthetic canary was not stopped or repurposed.

The org worktree was provisioned from current remote main
`f6d47afba727dd9c93a9885eac2ca26a5e0a1391`; this drifted from the charter's
initial org head `3f0ac9ed8fbdf4a0d48ea05abc8a78cc77bfa609`. The runtime remote head still
matched the charter's exact `55532422...` base. Both implementation worktrees
were isolated and clean before mutation.

Owned runtime paths are `.release/lca-p1a-production-admission.md`,
`cmd/zeo/main.go`, `cmd/zeo/actor_test.go`, `docs/actor-lifecycle.md`,
`internal/lifecycle/admission.go`, `internal/lifecycle/admission_test.go`,
`internal/lifecycle/codex.go`, `internal/lifecycle/codex_test.go`,
`internal/lifecycle/codex_allocation.go`,
`internal/lifecycle/codex_allocation_test.go`,
`internal/service/coordinator.go`, and
`internal/service/codex_allocation_test.go`. This new SOW chain is the only org
write.

## 2. Grounded cause and decision applied

Live bytes showed that the CLI required a caller-supplied Codex provider
session and the lifecycle driver could only call `thread/resume`. The lifecycle
documentation explicitly identified automatic fresh-thread allocation as
unfinished. Active endpoint registration already validates a binding's
provider session, so allocation must precede binding and endpoint admission.

Principal's decision was applied exactly: native Codex app-server
`thread/start`, using the exact returned `thread.id`, with durable pre-call
intent. The OpenAI app-server protocol reference used was
`https://developers.openai.com/codex/app-server`. After dispatch, transport
closure or timeout becomes an ambiguous terminal `HELD` record. Neither an
exact repeat nor a recovered incomplete intent may call `thread/start` again.
The coordinator serializes the full check-journal-call-terminal transaction,
and the concurrent behavioral test proves one call, not merely one stored
result. A definite provider rejection is `REFUSED`.

No credential field exists in the allocation or admission schemas. Strict JSON
decoders reject unknown input fields, with negative tests injecting `api_key`.
Approval policy and sandbox are required, validated governed inputs and must
match the durable allocated Principal record; they are not defaults inferred by
the runtime.

## 3. Exact admission preparation

`zeo actor admission prepare --runtime-root <absolute> --file <plan>` performs
read-only validation and prints the same plan. It requires an exact operator
identity plus exactly three managed endpoints: Principal on Codex, Master on
Claude Code agent `zeo-master`, and Sparring on Claude Code agent
`zeo-sparring`. All identity, capsule, root, worktree, subject, provider
session, lease and controller fields are caller supplied; identity fields are
never inferred. The Principal's session must resolve to the matching durable
provider-native allocation under the same runtime root. The command contains
no binding or endpoint registration call.

This is deliberately an admission-plan abstraction, not another binding
authority: one validation home checks all triad facts and the existing
lifecycle controller remains the sole mutation path.

## 4. Verification and adversarial review

Focused gate after the final concurrency patch:

```text
go test ./internal/lifecycle ./internal/service ./cmd/zeo
ok internal/lifecycle
ok internal/service
ok cmd/zeo
```

Full runtime gate after that same patch:

```text
make verify
1092 passed, 1 skipped in 42.71s
python-distribution: wheel/sdist isolated; installed zeo entry point works
make verify-go GREEN
make verify GREEN
```

The single skip is the existing sibling-org digest-hook absence and is not
silently promoted to a pass. The org corpus has no Makefile, so an org
`make verify` does not exist and is not claimed. This exact SOW must instead
pass `sow-lint`, followed by `zeo doctor`, before its explicit-path commit.

Adversarial result: credential-shaped unknown fields are rejected; approval
and sandbox are exact; ambiguous allocation cannot be retried or admitted;
triad identities are exact and unique; preparation leaves live state
unchanged. The remaining blind spot is provider-side reconciliation after an
ambiguous transport result. This implementation fails closed in `HELD`; it
does not claim evidence that the current app-server protocol cannot enumerate
by this allocation id.

## 5. Closed gates and external inputs

This chain remains `HELD` for independent review and separately authorized
production effects. Code presence is not production enrollment. Exact real
admission facts remain operator inputs and no secret belongs in the plan.

A priority-one brief was reported to this stream but its bytes were not
delivered. It is external and unseen, and no content or requirement from it is
reconstructed here. A reviewer must locate and read that brief before treating
this implementation as production-admissible.

## 6. Channel audit and resume pointer

All load-bearing decisions, findings, hashes, gates, and remaining risks from
this session are filed here; no ruling request remains only in chat.

Resume at runtime commit `32fdcb0f2426252121298e7b9770226465205a27` and this
HELD record. First independently review the allocation ambiguity boundary and
the strict triad plan, then reconcile the unseen priority-one brief. Do not
perform a provider allocation, binding, endpoint registration, occupancy
change, supervision setup, or rotation without a new explicit production-effect
authorization.
