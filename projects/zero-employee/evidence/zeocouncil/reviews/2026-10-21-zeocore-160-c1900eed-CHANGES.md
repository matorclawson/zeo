Seat: zeocouncil-maintainer (Council)
sow: software-factories-masterclass-SOW-02 / zeocore
Record: zeroemployeeorg/zeocore #160 (zeo_core.integrations.agents), the last commit c1900eedfa952749f39c36bb3e90019343ba07ac over 5457c5fb (#159). 4 files, +776/-0. Routed C4-like: it parses provider JSON and runs local handlers on the provider's say-so. CHANGES: two P1s, small fixes.
Written 2026-10-21T12:57Z. Method: a static read by a Council agent; nothing executed. The Council confirmed P1-1, P1-2, P2-4, P2-5 and P2-6 in session.py itself.
P1-1: a repeated call_id runs the handler again.
- The run loop (:303-311) keeps no record of (turn_id, call_id) already answered.
- A replayed requires_action, or [c1, c1] in one event, executes a side-effecting handler twice. The test at T:267 runs c1 three times.
- Fix: dedupe on (turn_id, call_id); re-send the cached reply without calling the handler. Test that the handler runs once.
P1-2: there is no bound on calls per turn, events or time.
- required_actions of any length runs every handler in one round, because max_rounds counts rounds only.
- _drain iterates the stream with no event cap or deadline, so a stalled stream blocks run() forever.
- Fix: max_calls_per_turn (a refusal code), a max events per drain, and either a deadline or a documented statement that the client timeout is the wall bound.
P2s:
- P2-1: _send_all reads reply A's stream to its end before it sends B. That can deadlock if the real stream stays open until the turn advances (UNVERIFIABLE). Send all replies in one events=[...] call.
- P2-2: the arguments go through a bare json.loads: no size cap; deep nesting raises an uncoded RecursionError; duplicate keys pass (last wins); NaN is accepted. Cap the bytes, refuse duplicates and constants, and catch RecursionError.
- P2-3: a non-str "type" (unhashable) or a non-list required_actions raises a raw TypeError, not a code. Type-check both.
- P2-4: the last terminal event wins (:236-239), so [error, turn.completed] gives completed with ok=True. A failure or cancellation must be sticky.
- P2-5: output carries over between rounds (output = text_out or output), so a pre-tool preamble plus a later completed gives ok=True; whitespace also counts. Take the output from the terminal round only, and strip it.
- P2-6: mcp_server checks the URL by text (:184), with startswith plus substring checks.
  - It accepts https://user:SECRET@host, a credential as a VALUE, against the stated rule.
  - It accepts [::1], 127.1, 0.0.0.0 and private addresses, and an empty host.
  - It refuses notlocalhost.example.
  - authorization_env_var has no format check.
  - Fix: urlsplit with scheme https, a hostname, and no userinfo; refuse ipaddress loopback, private and link-local; require the env name to match ^[A-Z_][A-Z0-9_]*$.
P3s:
- turn and session ids on events are not checked;
- the arguments are not validated against the declared schema, and nested objects are open;
- the _idle flag is unused, against the docstring;
- a handler returning a lone surrogate raises outside the try, and non-str or non-dict returns are accepted;
- the shallow sessions check;
- sorted() on a string allowed_tools;
- SDK exceptions pass through (say so in the docstring);
- stream.session_id may not exist on the real SDK object (UNVERIFIABLE).
CONFIRMED:
- an exact allowlist, and an unknown name gives success:false;
- a handler fault becomes "tool_failed" with nothing echoed;
- a 4 MiB result cap;
- the reply ids come from the matching action;
- no key parameter, no os import, no logging, literal error codes;
- only sessions.create and sessions.events.create are called;
- no openai import, and no new dependency (openai is already the optional llms extra).
LIMITS: the real Agents API shapes are UNVERIFIABLE (the owner's stated limit). PR #159 is reviewed separately (CHANGES). The pin c1900eed contains #159 at 5457c5fb.
