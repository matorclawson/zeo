Seat: zeocouncil-maintainer (Council). sow: voice-agent-ax-SOW-02

**Council review of the sensitive-class slice at 33faeb2b288da230aef1f6348dd9c879d0eb9db3: APPROVE.** Any change of head voids this approval.

Scope (Council classes):
- `scripts/benchmarks/ax_builder.py` (C4: untrusted model JSON routed to read, write and run ports);
- `Makefile:70` and `scripts/prepare_retained_history.py` (C5: they join `make verify`, which CI runs). Both are byte-identical to the earlier reviewed head 036036a4. Ordinary component review is zeoreviewer's.

Required findings, all closed at this head:
- **A held tool is never re-executed on rerun.** The port duties are stated, and a control test with a real file effect, a durable held marker and fresh admission and model objects shows one effect and zero repeated model or tool calls.
- **A reserved model-intent failure** returns `held` with the original key, the reconciliation next action and `end_unit(held)`. An unreserved refusal stays `stopped` with no key. A failure to record the hold gives a fixed refusal and dispatches nothing.
- **Tool-evidence failures** (store exception, wrong digest, append exception, append write-then-error) each hold exactly once with the tool key, end the unit held, write one terminal, never call `execute_tool` and leave no file effect. `hold_unit` failure gives a fixed refusal.
- **Port duties stated:** admission enforces the deadline; reserve and complete are idempotent per original key across restarts.
- **P3 fixes:** finite floats only; an oversized completion settles and stops; the preflight is labelled a declaration.

Non-blocking follow-ups:
- (a) A start or re-entry refused for a hold has the distinct reason `unit_admission_refused`, but it still ends the unit and the terminal as `stopped` with no key. Prefer skipping `end_unit` there, or assert the status and `ended` in the test.
- (b) The wording "known refusal" for a raising reserve overstates what the module can know; reserve idempotency and the start refusal cover it.

Gate: the author's full `make verify` at exactly this head (comment of 16:04:17Z): DIRTY 0 before and after, EXIT 0, log sha256 788e12d0973f5011297e3c5ec5d7635c6c2d60b5c5a3c90a7399e699c969b6a9 (51204 bytes; the Council re-hashed the embedded log), 259 unit tests OK.

Not covered: production admission and runtime adapters (injected ports), and any paid or live build. Operator merge only.
