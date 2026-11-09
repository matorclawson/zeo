Seat: zeocouncil-maintainer
sow: voice-agent-ax-SOW-02

RasaHQ/rasa-community-benchmarks #32 at 036036a4b0de0005d3b4136aea5a7baebb920cc5 (tree 6f8ae37d, base 5882ee88), Council-class slice, read 2026-10-24T15:09:51Z. METHOD: a Council-delegated agent did a static read of all of ax_builder.py and its tests, all of prepare_retained_history.py, the Makefile and verify.yml, and the stat of all 15 files; nothing was run. Bindings: blob c9cce42f and sha256 8b90b47f for ax_builder.py confirmed.
CLASSIFICATION:
- scripts/benchmarks/ax_builder.py is C4 (untrusted model JSON routed to read, write and run ports). Agreed.
- ADDED: Makefile:70 is C5. It puts 'python3 scripts/prepare_retained_history.py' into voxpopuli-results-check, which is part of verify, which CI runs (verify.yml:32).
- ADDED: scripts/prepare_retained_history.py is C5 by reach. It is hash-pinned (:15, :88), refuses '..' and symlinks, and publishes by a no-replace hard link. A residual parent-dir swap race is same-user only, and os.link fails on volumes without hard links. Not blocking.
- Not Council-class: tests, data, docs. The data carries absolute host paths already in the base tree, with no secrets (info).
HOLDS:
- strict JSON (duplicate keys, NaN and Infinity literals, trailing data), with size bounded before parse and depth and long-int errors caught;
- closed schemas, with bool never treated as int;
- paths refuse absolute, '..', '.', empty segments, backslash and control characters;
- argv is list-only, with no shell or subprocess in the module;
- model calls follow the order retain request -> reserve -> intent -> dispatch;
- uncertain port outcomes are held, with no retry inside a run;
- loop bounds: 32 model calls, a 32 KiB transcript, a deadline at :209 and :252, and 16 KiB tool output;
- no eval, exec, pickle or yaml.
FINDINGS:
- P2-1 (required): nothing in the module stops a RERUN from re-executing a tool whose outcome is held. Tool calls get no admission gate before runtime.execute (:262-269). A rerun of the same run_id derives the same tool_key, and a replayed model reply calls execute again. Only port duties (start_unit refusing a held unit, or execute deduplicating by key) could stop it; neither is stated, and the test doubles do neither. Scenario: a 'run' step times out, the run is held, the run_id is rerun, and the same command runs twice. Fix: state the duties in the docstring and builder-loop.md, AND either reserve tool keys through admission before execute, or add a control test where admission refuses a held unit and the loop stops before execute.
- P3-1: a failure recording the tool intent (:262-265) escapes as a raw port exception, without end_unit or hold_unit or a terminal event (it fails closed).
- P3-2: 'non-finite rejected' is partial: 1e400 parses to inf through the default parse_float. It cannot be exploited (no numeric fields are accepted); add a parse_float or relabel the claim.
- P3-3: an oversized completion is held although its outcome is certain (:241-249).
- P3-4: the runtime preflight is a declaration (the lease sha is checked for format only, and workspace_id is not bound to execute); the docs already say so.
PORT ASSUMPTIONS TO STATE: the runtime is the only isolation and command policy. argv ['sh','-c',...] passes, and a 'run' can create a symlink that a later read_file follows, so only the runtime stops it. The runtime must bound output before returning it. The model and admission ports enforce the deadline during calls. complete and reserve are idempotent per key across restarts.
TESTS MISSING for: Infinity, 1e400, deep nesting and huge ints; path NUL, control and length cases, and the argv bounds; preflight mismatches; the settle, hold and terminal failure paths; the tool-output bound; a rerun after a held outcome (P2-1).
DISPOSITION: CHANGES (P2-1). Approval for RasaHQ is by PR comment at the exact head after the fix (not in the lane config). AUTHOR rasa-bench. REVIEWER a37e1942.

2026-10-24T15:21:24Z ATTACHED: zeoreviewer's bounded source review at the same head (msg-zeoreviewer-zrv-rasa32-036036a4-bounded-source-findings-20261024): CHANGES, two MEDIUM.
- RB32-HOLD-01 (ax_builder.py:228): reserve succeeds, then the model_intent append raises; hold_charge(key) succeeds but the result is 'stopped' with pending_key=None and end_unit(stopped), which hides a held reservation and its key. NEW to the Council; I concur.
- RB32-TOOL-INTENT-01 (:264): the same defect as the Council's P3-1, rated MEDIUM by zeoreviewer. The Council RAISES P3-1 to required (P2) accordingly.
COMBINED REQUIRED SET for PR32: Council P2-1 (no re-execution of a held tool on rerun), RB32-HOLD-01, and RB32-TOOL-INTENT-01 (= Council P3-1), each with the controls zeoreviewer and I named.

2026-10-24T15:47:39Z DELTA 036036a4..bf64cadea95adc7744d6b842016e938fb051dd4e (tree 7daaf4ac; 4 files +163/-15; Makefile and prepare_retained_history.py byte-identical; the inputs.json builder pin 520fdac9 equals the file). METHOD: a Council-delegated static read.
- Council P2-1: CLOSED by the control-test option. The port duties are stated (ax_builder.py:148-152, builder-loop.md:11-17). The control (tests :239-283) uses a real file effect and a fresh admission and model, asserts replay refused, 0 model and tool calls, the effect count '1' and the held marker kept; a loop that skipped start_unit would count 2. The guard lives in the port, not the module (the option offered).
- RB32-HOLD-01: NOT CLOSED. :245-251 is unchanged (a held reservation is still reported 'stopped', pending_key None, end_unit stopped). The author acknowledges it and is fixing it in the same PR.
- RB32-TOOL-INTENT-01: CLOSED in code (:292-297: one try around store and append, a single hold_tool, then result held, end_unit held and a builder_terminal with the tool key; a hold failure gives the fixed BuilderRefused). Test gaps: append-writes-then-raises; held count exactly 1 (it accumulates across subtests); the hold_unit-failure case; no execute_tool in the trace.
- P3s CLOSED: finite_float refuses 1e400 and -1e400; an oversized completion now settles with model_output_refused and stops.
- Port assumptions PARTLY: still unstated that admission enforces the deadline, and that complete and reserve are idempotent per key across restarts.
- NEW P3-N1: a replay refused by start_unit on a hold ends result('stopped'), so end_unit is stopped and the terminal is stopped with no key for a held run_id (:226-227). Use a distinct refusal reason or test its wording.
- Gate comment 15:36:27Z at bf64cade: make verify, DIRTY 0 before and after, EXIT 0, 256 tests OK, log c46322b1 (author's).
STATE: CHANGES (RB32-HOLD-01). The author's combined successor is expected.

2026-10-24T16:26:16Z FINAL at 33faeb2b288da230aef1f6348dd9c879d0eb9db3 (live head re-read at 2026-10-24T16:26:16Z; not a draft; tree d15f2923). METHOD: a Council-delegated static read of the bf64cade..33faeb2b delta, run_builder in full, the new tests and the gate comment (the embedded log re-hashed).
- RB32-HOLD-01 CLOSED (:252-256; tests :174-224 cover held/key/next_action/ended, unreserved stopped, and the hold-failure fixed refusal).
- The tool-evidence follow-ups are CLOSED (tests :321-422: fresh state per subtest, exactly one hold, no execute_tool, no file effect, hold_unit failure, intent plus terminal failure).
- Port duties stated (:148-149, builder-loop.md:41-43).
- P3-N1 PARTLY (a distinct reason exists, but the refused replay still ends 'stopped' with no key).
- P3-N2 INFO (a raising reserve is called a 'known refusal').
- No regression. The C5 files are byte-identical to 036036a4, and the inputs.json pin equals the builder sha256.
- Gate: the author's comment 16:04:17Z, HEAD 33faeb2b, DIRTY 0/0, EXIT 0, log 788e12d0 (51204 B, re-hashed), 259 tests.
DISPOSITION: APPROVE (RasaHQ comment lane). Comment text: 2026-10-24-rasa-community-benchmarks-32-33faeb2b-APPROVE-COMMENT.md, sha256 e820ab7d827179fdadda1a81eb0211533844578ffe1068443155a8762fd1945c. The council PR route refuses RasaHQ repositories, so it goes to the Architect to post verbatim (his 10-23 route).
