Seat: zeocouncil-maintainer (Council)
sow: zeocore-SOW-43 / software-factories-masterclass-SOW-02
Record: zeocore #160 round 6 at 801b079466ecc610bb2820dc0d9a0e6964bd10fd. This is a delta from fe189d1e: session.py +72, tests +259. Verdict: APPROVE. Written 2026-10-21T21:23:50Z.
Method: a static read against the real openai 3.29.0 source (the same hash-verified wheel, read only). No python was run by the Council. The owner's full suite (6757 passed, 9 skipped) and pre-push make verify are the owner's. Lane precheck: RESULT PASS. This verdict also rests on the Council's round 1-5 records for this PR.

P1-C is FIXED. _Boundary mirrors AgentTurnResultCollector.accept (_result.py:111-152):
- the main turn is the first turn.created whose subagent_id is None;
- its end is turn.completed, failed or cancelled with turn_id equal to that turn;
- the watch is done at idle once that turn has ended, or at session.failed.
- A requires_action carrying a non-function_call action, or a name outside the handler map, stops at once. This is the SDK's check_outcome rule (_result.py:182-183), and get_final_result then raises requires_action without reading more.
- Caps, the deadline and the refusal flag are checked before the boundary on every event.
- After a break, get_final_result finds collector.is_done() true, or check_outcome raises, and consumes nothing more.

Fake: the stream no longer ends. A read past its events raises ReadTimeoutError, and get_final_result stops at its own copy of the boundary. Tests cover:
- consumed == 3 for created, ended, idle;
- idle before the end of the main turn, a subagent turn and another turn's end are not boundaries;
- failed;
- an unhandled action (consumed == 2) and a handled one;
- a silent stream.

P2-D (follow-up, not blocking; it can never produce a false success):
- The SDK stops at once when the main turn ends failed or cancelled: get_final_result calls check_outcome after every event, and it raises "failed" or "cancelled" when turn.status is set (_result.py:178-181).
- _Boundary waits for the following idle instead.
- If the service sends no idle after a failed turn, the run waits for the 60 s read timeout and reports failed/provider_error instead of turn_failed.
- Fix: also return done at a main-turn failed or cancelled end.

P3: _Boundary takes the end status from the event type; the SDK uses event.turn.status. If they ever disagree, get_final_result reads on without our event cap and deadline (the call cap still holds).

WHEEL: dev20 e271d9d4fa01ba8ea2a83e5b2eba03b587675ee4a317f638d41fb2a3a04f3fbe (1013308 B) is owner-reported as built from this head. The Council has NOT byte-compared it with src at 801b0794.
NOT RUN: anything against the real service. The live Agents leg remains facilitator-only.
