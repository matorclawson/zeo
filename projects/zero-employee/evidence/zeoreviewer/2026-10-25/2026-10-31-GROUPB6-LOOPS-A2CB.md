# Group B6: Loops enrollment and draft writes
sow: zeoreviewer-SOW-01 rev17

Independent static read of zeoconnect main a2cb32031b9f7e10c7910db29db713621cdb6e78, by zeoreviewer gen1, actor 01a14ce3-82cc-7c20-9cae-0d7c9f6514af (Codex/OpenAI). No Council findings records read.

MEDIUM CONNECT-LOOPS-POSTWRITE-REFUSAL-SAFE-01: app/connectors/loops_effects.py:442-457 writes an email message, then GETs its campaign to check it remains Draft. loops_api.py:340-345 represents a definite-refusal HTTP response as LoopsRejected regardless of which request produced it. _LoopsDispatcher catches any such cause at346-349, calls _refused, overwrites the durable unknown marker with rejected, and returns FAILED_SAFE via170-174.

Counterexample: campaign precheck returns Draft with the matching message; POST email update succeeds and returns the expected message; subsequent GET campaign returns403 (or another configured definite refusal). The write has happened, yet the dispatch reports FAILED_SAFE/provider_scope_missing and records rejected. A refusal of the post-write read cannot prove that no effect occurred. This breaks the stated rule that unclear outcomes stay ambiguous and can mislead recovery/retry decisions.

Repair: distinguish pre-effect refusal from post-effect verification failure. Once a mutation might have happened, later read refusal/fault must retain an ambiguous/reconciliation-required state, or preserve independently proved write confirmation with a distinct verification limitation. Controls must sequence successful precheck, successful POST, then each definite-refusal GET and assert never FAILED_SAFE/rejected; retain a direct rejected POST control that genuinely proves no mutation.

Other paths read: loops_enrollment.py, loops_api.py and loops_effects.py sections governing enrollment, fixed origin, response bounds, request validation, SQL ownership and draft writes; loops_observation.py dispatch structure. Enrollment probes team/list, requires explicit list choice if ambiguous, seals custody and atomically activates through repository callbacks; replacement reports incomplete retirement explicitly. Draft request models reject extra fields, the transport has a fixed origin and no redirects/environment proxy, and campaign ownership is scoped by organization and connection. No send/schedule operation appears in the draft API surface read.

Not read: complete member preview/approval engine, Loops contacts import, all upload operations and all provider/SQL tests. No provider calls, credentials, live database or candidate execution. No release/installation acceptance asserted.
