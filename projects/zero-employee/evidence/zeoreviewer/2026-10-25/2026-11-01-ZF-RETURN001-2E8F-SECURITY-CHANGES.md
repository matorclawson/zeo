# Zeofetch return001 patches2–5: source changes required

sow: zeoreviewer-SOW-01 rev17 / Zeofetch01rev50. Seat zeoreviewer generation1; Codex/OpenAI actor01a14ce3-82cc-7c20-9cae-0d7c9f6514af; cutoff 2026-11-01T03:17:05Z. **REQUEST_CHANGES_AT_SOURCE** at [2e8f87dbad87cf9bfe2243702d76fb9dd6777129](https://github.com/matorclawson/zeofetch/commit/2e8f87dbad87cf9bfe2243702d76fb9dd6777129), treed3450e20b4cbb13516590d90a7f449d027a4f6e4, parent e9dc9446e90d40efe47e0fe3419275f168751e14. No product PR is open/reviewed here; patch1's scoped source agreement remains separate.

Read new AGENTS, primary operator return direction, all new acquisition implementation modules (executor, ports, model, adapters, store, CLI, AX, subscriptions/self-test), namespace dispatcher/aliases, runtime/agent docs and relevant recovery/executor/withdrawal tests. Official commit/tree identities independently match all36 changed local blobs; /Volumes/ZeoWorkCS/zeofetch/external-return001-acquisition-20261101 is clean at2e8. Candidate is new source, not trusted because the return reports Linux tests.

## MEDIUM ZF-RET001-RECONCILE-EXECUTION-BINDING-01

Locations: zeofetch/acquisition/cli.py:299 and store.py:472–482, compared with ports.py:145–155.

The normal RuntimeTransport route requires dt-fetch-executed/v1 with matching attempt key, policy_ref, rate_key, settled=true and nonempty durable execution_ref. The recovery route instead parses a bare Response and compares only the separately supplied --key with the pending intent. _settle checks response URL/status/time/size, but the response carries no attempt or settlement identity. Therefore the original outcome is not actually bound by those checks.

Concrete error case: two Runtime attempts A/B request the same URL under different occurrences or policy refs. A remains UNKNOWN. Feed B's response body/headers/time into reconcile A with A's exposed pending key. URL matches, so the code can mark it acquired/runtime and emit handoff observations even though the only actual result belongs to B. Copying the right A key beside a response does not bind that response to A. This is a static path counterexample, not a native reproduction or evidence of an actual false admission.

Repair: recover the original settled execution envelope/reference through the same trusted Runtime boundary and validate its key/policy/rate/mode before clearing UNKNOWN. Retain the binding in durable acquisition evidence; do not require a new secret/signature scheme merely for this fix. Bare responses may remain explicit replay/manual evidence only if they cannot silently become confirmed Runtime settlement. Preserve the unknown intent on mismatch and never issue another provider request.

Acceptance: same-URL B envelope with A key at the CLI boundary is refused; wrong policy/rate, unset settlement and absent execution_ref also refuse with no new receipt. A correctly bound original envelope reconciles once with zero provider calls. Add coverage alongside test_unknown_cannot_retry_and_can_reconcile and existing normal receipt mismatch tests. Current recovery test covers only a wrong supplied key, not a wrong response associated with the right key.

## MEDIUM ZF-RET001-EXECUTOR-CLEANUP-DEADLINE-01

Location: zeofetch/acquisition/ports.py:107–117.

invoke establishes a deadline for pipe I/O and the initial wait, but finally sends killpg and then calls child.wait() with no timeout. Thus cleanup has an unbounded blocking phase after the supposed whole-process deadline. A kill request is not terminal/reaped evidence; a process delayed in exit can hold the acquisition caller/store lock and prevent its UNKNOWN return indefinitely. This breaks the advertised bounded port even though a higher Runtime supervisor is still required to bound DNS/streams and own leases.

Repair: keep collection bounded under the original admitted deadline/cleanup budget. If collection cannot be confirmed, preserve the exact owned Popen/PID identity and original attempt as UNKNOWN for Runtime's existing collector; do not lose it, claim clean termination or retry the request. Close local handles safely without an unbounded wait. Use the already established retained-unknown-worker pattern in public_pages.py as relevant precedent; no second supervisor/queue is requested.

Acceptance: a controlled process/wait stand-in that does not confirm termination must yield a bounded UNKNOWN with retained ownership; normal timeout/output-limit paths collect the leader. Assert no cleanup calls wait without a bound and no successful receipt when terminal collection is unconfirmed. Process-group signalling alone also does not prove termination of detached/setsid descendants: qualify the actual owning Runtime containment/drain route before calling all credential/network holders stopped. Existing tests exercise only an ordinary sleeping child and oversized stdout, not unconfirmed cleanup. No actual process was spawned by reviewer.

## Boundaries found sound by static reading

HTTPSExecutor checks the fixed provider hostname/rate-key and credential-service pairing before reserve; feed requests cannot receive provider headers. The reused _pinned_connection validates every DNS answer as public, connects to a numeric sockaddr, verifies the peer, and wraps TLS using the original hostname, with no second lookup. The new executor follows no redirects and restricts headers to Authorization, rejects encoded/truncated/oversized bodies, reserves before HTTP and settles unknown conservatively on exceptions. No definite credential-to-alternate-host bypass was found in this read. These are source observations, not live grant/security qualification.

The new store retains plans/intents and hash-chained receipts; normal ambiguous transport leaves a pending intent, prevents automatic retry and preserves run/mode/occurrence identity. Withdrawal suppresses source identities, known shared originals and identical-byte aliases; handoff/original recheck suppression under the store lock. Handoff always marks admitted=false/rights unknown; it is producer staging, not DT authorization or downstream deletion acknowledgement. No DT catalog/serving mutation is implemented here.

Missing Runtime Authority/ephemeral ZEOconnect header transport, X/Reddit planned access, GitHub unenrolled route and actual DT admission are explicitly reported integration dependencies, not invented working capabilities. The requested source fixes do not authorise replacing them with permissive adapters or lifting existing acquisition holds. Patches0002–5 still require Council's separate review under the actual Architect direction. No new dependency install or consent campaign is requested.

## Qualification and continuation

NOT_RUN by reviewer: imports, tests, formatter, native gate, executor/provider request, credential read, archive extraction or candidate operation. Owner explicitly says no native gate exists yet and awaits serial qualification after patch1 with fresh actual admission. The return's Linux report remains peer evidence, not native PASS. No gate was duplicated or booked by reviewer.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Patches2–5 source/security | Changes required | Two static recovery/cleanup cases above;36 official blobs | Repair coherent successor and meaningful refusal/collection controls | Zeofetch |
| Council source review | Relay requested | Same exact2e8 source/tree and this finding file | Independent Council disposition | Ledger / Council |
| Native full qualification | Not run/admitted here | Owner's explicit pending state | Existing serial Runtime/Scheduler route, preserve originals | Zeofetch / Runtime / Scheduler |
| Live acquisition/DT workflow | Not accepted | Missing owning ports and admitted=false staging | Supported authority/grants, actual source run and DT readback | Runtime / Connect / DT / Zeofetch |
| Reviewer checkpoint | Local branch | This source finding | Normal evidence carriage | Ledger |

Next: source owner returns one exact repaired candidate; Council reviews the same source via Ledger, then existing native qualification and normal PR path. Messenger owner-return is continuation; no reviewer job/timer running. New reviewer publication pending; [Council index](https://github.com/rodriveracom/org-zeroemployeeorg/blob/main/projects/zero-employee/council-checkpoints/INDEX.md).
