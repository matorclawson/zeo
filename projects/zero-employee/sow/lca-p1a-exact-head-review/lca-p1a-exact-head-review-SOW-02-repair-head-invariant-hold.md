---
sow: lca-p1a-exact-head-review
n: 2
schema_rev: 17
project: zero-employee
incarnation: 670d9cde
resume_cost: 10
created: '2026-09-06'
updated: '2026-09-06'
supersedes: 1
predecessor: lca-p1a-exact-head-review-SOW-01-lca-p1a-exact-head-adversarial.md
requested_by: "operator directive relayed by Principal zep5 2026-09-06"
status: HELD
lifecycle: HANDOVER
standdown_cause: GATE-CLOSED
standdown_ground: "Immutable runtime SHA 1aa95d461cb0365aa6cb2fc75e586f1f733e7aef fails two lifecycle invariant reproducers: partial-admission health is overwritten and an admission-planned endpoint can omit AdmissionID and receive control before TRIAD_ACTIVATED."
next_three_acts: ["receive the newer immutable repair SHA from Principal zep5 and verify its remote reachability", "delta-review the repair against 1aa95d4 and rerun both adversarial tests plus focused race tests", "run full make verify and append SOW-03 with the exact-head verdict"]
restaufwand: 3
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-lca-p1a-qa-successor
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-lca-p1a-repair-review
branch: stream/lca-p1a-qa-successor/sow-01
last_host: matormini-01
last_head_sow_repo: e4eb834f
last_head_work_repo: 1aa95d461cb0365aa6cb2fc75e586f1f733e7aef
done_when: "a newer immutable runtime SHA refuses admission-reference omission before registration or control, preserves PRODUCTION_ADMISSION_PARTIAL as the dominant roster health before terminal activation, passes both adversarial race tests and make verify, and receives an append-only exact-head verdict"
ledger:
  - claim: partial-admission-roster-health-is-overwritten
    state: FINDING
    commit: zero-employee@1aa95d461cb0365aa6cb2fc75e586f1f733e7aef
    check: "go test -race -overlay=/private/tmp/lca-p1a-review2/overlay.json -run '^TestAdversarial' -v ./internal/lifecycle -> TestAdversarialPartialAdmissionHealthCannotBeOverwritten FAIL: got ACTIVE_CONTEXT_UNKNOWN; controller.go:383-405 assigns PRODUCTION_ADMISSION_PARTIAL before the later unconditional active-without-context assignment"
    gate: "not-yet-activated production admission must remain visibly partial"
  - claim: omitted-admission-reference-bypasses-terminal-activation-fence
    state: FINDING
    commit: zero-employee@1aa95d461cb0365aa6cb2fc75e586f1f733e7aef
    check: "same adversarial race run -> TestAdversarialAdmissionEndpointCannotOmitReferenceAndReceiveControl FAIL after one injected control turn; fixture derives the Master endpoint from a production admission plan, records its exact authoritative binding, removes only AdmissionID, registers through Controller.RegisterEndpoint, then Issue and Tick dispatch before any TRIAD_ACTIVATED event"
    gate: "an endpoint belonging to production admission cannot erase that relationship to enter the generic active route"
  - claim: repair-head-remains-held-before-production-effects
    state: HELD
    commit: zero-employee@1aa95d461cb0365aa6cb2fc75e586f1f733e7aef
    check: "git branch -r --contains 1aa95d461cb0365aa6cb2fc75e586f1f733e7aef -> origin/stream/lca-p1a-production-admission/runtime-01; this review performed no provider, binding, endpoint, occupancy, supervision, rotation, approval, merge, or production mutation"
    gate: "new immutable repair and independent exact-head review required"
---

# LCA-P1A exact-head adversarial review — SOW-02

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## 1. Verdict at the immutable repair head

Runtime SHA `1aa95d461cb0365aa6cb2fc75e586f1f733e7aef` remains **HELD**.
It is remotely reachable on
`origin/stream/lca-p1a-production-admission/runtime-01`, descends directly
from the SOW-01 review head `32fdcb0f...`, and contains the forward repair for
the first review's identity, allocation, collision, transactional-enrollment,
renewal, and immutable-write findings. This revision does not yet issue a full
acceptance verdict on that broad repair. It preserves two additional lifecycle
invariant failures found at the exact head before the implementation advanced.

This review is independent software-correctness QA. It is not Sparring
approval, a ruling, or production-effect authorization. No live provider call,
binding, endpoint, occupancy, supervision, rotation, PR approval, merge, or
production mutation was performed.

## 2. Finding A — partial health loses precedence

`internal/lifecycle/controller.go:383-386` correctly assigns
`PRODUCTION_ADMISSION_PARTIAL` when an endpoint names an admission whose event
chain has not reached `TRIAD_ACTIVATED`. But `controller.go:404-406` then
unconditionally replaces that health with `ACTIVE_CONTEXT_UNKNOWN` whenever
the stored endpoint is active and has no context observation.

The race-enabled overlay reproducer stores one active endpoint whose valid
admission ID has no activation event, calls `Roster`, and requires the partial
admission signal to survive. It fails with:

```text
not-yet-activated admission health overwritten: got "ACTIVE_CONTEXT_UNKNOWN"
```

This is not cosmetic ordering. Roster health is a control-plane signal. An
incomplete production triad must never render as merely an active endpoint
whose context is unknown, because that hides the stronger admission barrier
from operators and supervision consumers.

## 3. Finding B — omission turns a production endpoint into a generic endpoint

`Controller.RegisterEndpoint` validates controllability and, for an active
endpoint, an exact organization binding, but does not establish whether the
endpoint ID was minted inside a production reservation or require its
`AdmissionID`. `Controller.Issue` at `controller.go:82-84` checks terminal
activation only under the condition `endpoint.AdmissionID != ""`.

The adversarial fixture derives the Master endpoint from a valid production
admission plan, records the exact matching organization binding, and removes
only the endpoint's admission reference. The generic active-registration route
accepts it. `Issue` and `Tick` then deliver one provider control injection even
though no `TRIAD_ACTIVATED` event exists. The failing assertion is:

```text
endpoint with omitted admission reference received 1 control injection before TRIAD_ACTIVATED
```

The necessary invariant is stronger than “an endpoint that carries an
admission ID is fenced.” An endpoint identity minted for production admission
must not be able to erase that relationship. Registration needs authoritative
reservation/admission membership evidence, or a mechanically disjoint identity
class for generic endpoints, so omission refuses before control becomes
possible.

## 4. Exact reproducer and falsification boundary

The two tests were injected only through Go's `-overlay` mechanism; the
immutable worktree stayed clean. The exact command was:

```bash
go test -race -overlay=/private/tmp/lca-p1a-review2/overlay.json -run '^TestAdversarial' -v ./internal/lifecycle
```

Both tests compiled against and failed on exact SHA `1aa95d4`. Observation that
would falsify Finding A: the first test returns roster health
`PRODUCTION_ADMISSION_PARTIAL`. Observation that would falsify Finding B: the
generic registration or command issue refuses before the fake driver receives
an injection. The current blind spot is that this review used an in-memory fake
driver and temporary organization binding store; it proves controller
admission, not a real Claude transport effect. The controller injection count
is sufficient for the invariant because the dispatch boundary was crossed.

## 5. Append-only chain and next review

SOW-01 remains unchanged. Because its PR was still open, this successor branch
carried the exact SOW-01 filing commit onto current `origin/main` and appends
this SOW-02. It did not rebase or modify the frozen prior review branch, in
accordance with RULING-421. Freshness-sensitive claims in the next verdict will
be rerun after the input changes, per RULING-404.

The next act is a narrow delta review of the newer immutable repair SHA supplied
by Principal zep5, followed by both adversarial tests, focused race tests, and
full `make verify`. Until that exact-head review is filed, production admission
remains held.

## 6. Resume pointer and channel audit

Resume from this exact SOW-02 and runtime SHA `1aa95d4`. Obtain the successor
SHA from Principal zep5, confirm it is immutable and remotely reachable, inspect
the delta only after freezing it, then rerun the named gates and append SOW-03.

All decisions, ruling requests, and findings from this review session are filed
in this SOW chain: yes. There is no ruling request.
