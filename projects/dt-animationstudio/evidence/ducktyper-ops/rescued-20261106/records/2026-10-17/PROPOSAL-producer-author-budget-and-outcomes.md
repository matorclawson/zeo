# Proposal (draft, ducktyper-ops-SOW-1): budget guard and distinct outcomes for `dt producer author`
Requester: ducktyper-ops. Owner: DuckTyper (+ ZEO budget owner). Not sent; waits on the Architect's ruling (a) or (b). Requester-implements ruling 10-14 applies: agree with owner, council and Architect first; security, custody, release and deploy stay owner-only.

## Need
A story-only REHEARSAL on a real brief whose cost is bounded by the run, and whose receipt tells the three failure kinds apart.

## Proposed behaviour (minimal)
1. `--max-usd <n>` (required for a live provider): the run refuses to start without it; before each provider call the remaining budget is checked against a pessimistic estimate; on exhaustion it stops and writes a `budget_refused` receipt. If the ZEO budget API cannot enforce it, the flag fails closed (no live call).
2. No silent provider fallback: the Ollama fallback requires an explicit `--allow-fallback` and is recorded in the receipt with its attribution.
3. Receipt outcome enum: `authored`, `semantic_abstention` (none-of-fit, from the story author), `provider_failure` (timeout/connection, with attempt count), `budget_refused`, `check_failure`; never collapsed. A timeout is never reported as none-of-fit.
4. Receipt records exact inputs (brief digest, intake digest, source head, model/provider, cost so far) and the word REHEARSAL.

## Tests I would ask for
- fake provider that exceeds the cap stops with `budget_refused` and zero further calls;
- fake provider timeout yields `provider_failure`, not `semantic_abstention`;
- story author returning none-of-fit yields `semantic_abstention` and no adaptation;
- default (no flag) refuses a live run.

## Out of scope
Rod's selection, rendering, release, tag, any provider or key custody.

## SUPERSEDED 2026-10-17 19:19Z
Operator ruling relayed by the Architect (msg-architect-20261017T191907Z-0de8f5): authoring is done by the DuckTyper seat's own harness (Codex) under the screenwriter's contract, admitted by the engine like a provider reply, receipt field author harness:codex with session id, 0 USD API cost; no provider call for authoring. The second DuckTyper mint changes from a budget-enforcing route to a harness-authoring route. This proposal is history; only its outcome-receipt distinctions (semantic_abstention, provider_failure, check_failure) may be reused. Not circulated as a rule.
