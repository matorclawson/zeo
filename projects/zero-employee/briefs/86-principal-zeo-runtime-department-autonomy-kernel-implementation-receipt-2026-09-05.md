---
genre: principal-recon-amendment
project: zero-employee
scope: "zeo-runtime:department-autonomy-kernel-implementation-candidate"
created: 2026-09-05
updated: 2026-09-05
status: SPARRING_REVIEW_REQUESTED
authority: "Operator directive on 2026-09-05 to implement all mechanisms recommended by brief 85 and persist the work in governed hard bytes. This receipt requests exact-head review; it does not authorize merge, production activation, credentials, external effects, or substitution of a clock-compressed test for seven wall-clock days of dogfood."
correlation_id: corr_zeo_runtime_department_autonomy_implementation_20260905
org_ground: 08d62e5758c5a774721ac49213abb062d0cc427d
work_base: d12f15f3ed41dcd2876a317db78661b3ff27221b
work_head: facb7bc48c02df84451786a8cdeb33715548d29e
work_pr: "rodriveracom/zero-employee#59"
supersedes: null
---

# Principal implementation receipt — governed department-autonomy kernel

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `SPARRING_REVIEW_REQUESTED`

## 1. Outcome

The first executable kernel for every adoption packet in brief 85 is remote-preserved in
[`zero-employee` PR #59](https://github.com/rodriveracom/zero-employee/pull/59) at exact head
`facb7bc48c02df84451786a8cdeb33715548d29e`.

This is a candidate, not a declaration that a department is operating unattended. It places
the durable types, refusal boundaries, coordinator wiring, command-line surface and
clock-compressed acceptance fixture under review. Merge, production enrollment, a real
isolation-probe issuer, semantic-retrieval backend, business capability adapters, and seven
wall-clock days of quote-desk dogfood remain separate facts.

## 2. What the bytes implement

| Brief-85 packet | Implemented ground |
|---|---|
| `LCA-I0` | The coordinator acquires its host lease before restoring any provider endpoint. Every launched endpoint gains an append-only daemon instance plus process incarnation. Injection and context observations echo both fences; stale or released incarnations refuse. Graceful shutdown releases only runs owned by the current daemon. |
| `LCA-Q0` | A bounded keyed queue coalesces pending keys, records a dirty rerun when a key changes during execution, applies per-key exponential backoff, and lets unrelated keys proceed. The standing supervisor periodically re-enumerates durable loops and re-enqueues eligible keys, so an event is acceleration rather than truth. |
| `DL0` | `OutcomeLoop`, immutable `Occurrence`, observation records and loop holds support `AT`, `INTERVAL`, `CALENDAR`, `EVENT` and `CONDITION`; `REFUSE`, `COALESCE_ONE` and `QUEUE_ONE`; `SKIP`, bounded catch-up and review-required misfire. Superseded loops cannot fire. False conditions commit observation without a model turn; true condition state commits only when the bound occurrence completes. |
| `DL1` | Capability effect counts reserve finite execution allowance. Technical failures coalesce into stable attention keys and repeated failure holds the loop. Material attention has a rolling seven-day minute ledger which refuses budget overflow; technical reconciliation consumes zero Operator minutes. |
| `CB0` | Filesystem/process, network, credential and tool/effect planes each carry an explicit state, evidence, observation time and expiry. Aggregate readiness is conjunctive and rechecked at dispatch. A green name without current evidence is not admissible. |
| `CB1` | The catalog bounds result count, names, descriptions and schemas, and carries provenance. Discovery remains independent from a durable lease fenced to organization, project, attempt/loop, operation, resource, effect count, expiry and revocation. Corrupt persisted lease state fails closed. |
| `CTX0` | Source messages are immutable and digest-bound. Summaries bind a complete contiguous source range. A compaction cursor advances atomically only to an admitted summary; failed/truncated compaction retains source and prior cursor. Context manifests survive provider-session loss. |
| `MEM0` | Memory items are durable, digest-bound and scoped. Organization/project/access-scope filtering happens before scoring. Retrieval exposes lexical, semantic, recency and importance components, diversifies provenance, carries contradiction/tombstone fields, and reports `DEGRADED_LEXICAL_ONLY` when semantic search is absent or fails. |
| `DEPT0` | A clock-compressed seven-day quote-department fixture produces seven completed outcome occurrences and zero Operator minutes. Its source comment explicitly forbids reading that test as the later seven wall-clock-day business receipt. |

The primary evidence locations are:

- `internal/lifecycle/incarnation.go` and the process-fence checks in
  `internal/lifecycle/controller.go`;
- `internal/reconcile/queue.go`;
- `internal/autonomy/{types,store,engine}.go`;
- `internal/capabilities/capabilities.go`;
- `internal/contextledger/ledger.go`;
- `internal/memory/{store,index}.go`;
- `internal/service/coordinator.go`; and
- `cmd/zeo/{autonomy,capability,knowledge}.go`.

## 3. Authority and execution path

An `OutcomeLoop` does not run a shell command. A due trigger first creates an immutable
occurrence and then asks the existing managed lifecycle controller to inject an
`OUTCOME_OCCURRENCE` command into an exact endpoint. That command inherits binding, lease
epoch, endpoint generation, provider session, daemon instance and process incarnation.

Before injection, the runtime separately verifies:

1. all four isolation planes remain evidenced and unexpired;
2. the capability lease matches organization, project, governed attempt/loop, operation and
   resource;
3. the lease is unrevoked, unexpired and inside its effect count; and
4. the endpoint belongs to the currently fenced coordinator incarnation.

The injected instruction says explicitly that the occurrence grants no new seat, repository,
provider, credential or effect authority. External effects still require their own Unit 7
adapter and reconciliation contract.

## 4. Mechanical verification

At the candidate branch:

- `go test ./...` — green across every Go package;
- `go vet ./...` — green;
- `go test -race` over reconciliation, autonomy, capabilities, context, memory, lifecycle and
  service packages — green;
- `make verify` — green: 1,083 Python tests passed, one explicitly reported structural skip,
  Python distribution isolation passed, and the complete Go project gate passed; and
- both pushes ran the repository pre-push suite: 1,083 passed, one explicit skip.

Specific refusal tests cover stale daemon callbacks, released runs, dirty reruns, per-key
failure isolation, false-condition no-fire, superseded loops, one-item queuing, attention
budget exhaustion, one-plane degradation, discovery without authority, allowance exhaustion,
revocation, corrupt lease recovery, summary gaps, failed compaction cursor movement, cross-org
memory exclusion, false memory digests and lexical degraded mode.

The first hosted run correctly rejected the candidate because four new public CLI paths had
no release fragment. The same defect reproduced locally once `make verify` was rerun against
the committed diff. `.release/department-autonomy-kernel.md` was then added, the complete gate
rerun green, and the repair pushed as a new exact head. The earlier red is credited; it was not
dismissed as hosted-CI noise.

## 5. Honest residuals and activation gates

The following are not disguised as implemented behavior:

1. **No production observer catalog exists yet.** Condition/event observers are interfaces;
   a quote-backlog observer must be implemented against governed quote records.
2. **No host-specific four-plane probe issuer exists yet.** The admission type and expiry are
   enforced, but a macOS probe packet must produce the evidence. Static self-assertion is not
   acceptable production evidence.
3. **No external business-effect adapter is enabled.** The runtime can inject the occurrence
   into a managed actor, but customer mail, accounting mutation and similar effects remain
   behind Unit 7 capability adapters and provider reconciliation.
4. **Semantic retrieval is deliberately optional.** Until an approved local embedding/index
   backend lands, memory honestly renders `DEGRADED_LEXICAL_ONLY`.
5. **The 240-minute ledger is a refusal mechanism, not value evidence.** A quiet week with no
   useful result still fails `DEPT0`.
6. **The seven-day fixture compresses time.** Only a later seven wall-clock-day dogfood run can
   satisfy brief-85 probes 31–36.
7. **The cold-start instrument found an older corpus defect before work began.** The existing
   zero-employee cold-start SOW still contains the placeholder repo `example-org/org`, so
   `zeo cold-start` refused to overwrite it. This implementation used a fresh exact-base
   worktree and records the refusal; it does not silently repair that foreign legacy chain.

Consequently, the candidate is suitable for exact-head code review and merge consideration,
not production enrollment. The next governed vertical after review is one read-only quote
observer plus a no-external-effect occurrence, followed by the four-plane probe issuer and a
separately authorized capability adapter.

## 6. Requested Sparring review

At exact head `facb7bc48c02df84451786a8cdeb33715548d29e`, attempt to falsify:

1. whether a stale daemon or process incarnation can inject, observe context, release or
   terminate a successor-owned endpoint;
2. whether queue wakeups can be lost, duplicated without bound or starve another organization;
3. whether false/true condition state can advance on the wrong side of terminal admission;
4. whether overlap, catch-up, failure hold or supersession can produce duplicate occurrences;
5. whether any isolation plane, expired report, corrupt lease, discovery result or exhausted
   allowance can authorize dispatch;
6. whether failed compaction can destroy source bytes or move the cursor;
7. whether another organization can enter memory candidates before scoring;
8. whether a green compressed fixture is being misreported as seven-day live dogfood; and
9. whether these additions duplicate current lifecycle/supervision semantics instead of using
   them.

Requested verdict: `COSIGN`, `AMEND`, `DEFER`, or `REFUSE` per packet. No provider review field
or green CI badge substitutes for the exact-head filed verdict.
