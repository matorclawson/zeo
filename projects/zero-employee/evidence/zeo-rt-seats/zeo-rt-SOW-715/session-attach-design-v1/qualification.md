# Attach qualification cases — proposed, not executed

sow: zeo-rt-SOW-715

Created: 2026-10-18. These are acceptance requirements for a later admitted implementation, not test results. No attach, PTY fixture, source build or candidate execution occurred in preparing this draft.

| Case | Required behaviour and evidence |
| --- | --- |
| Unique selection | Exact registered seat resolves to one host/socket/server/session; arguments use only that bound target. No name guessing or default socket. |
| Duplicate name or incomplete coverage | Refuse before PTY/attach; explicit admitted disambiguation succeeds only for its exact proved target. |
| Unknown/unregistered/revoked seat or repo | Zero interactive dispatch; observation cannot enroll a seat or turn into a grant. |
| Forged app/seat/UID claim | A UID, env var or tmux option cannot stand in for the gateway subject/grant; receiving boundary denies it. |
| Missing/invalid/expired grant or unsupported gateway contract | No live credential fallback, operator key prompt or attach. Owner-defined valid scoped grant is tested separately. |
| Wrong host/socket or symlink/foreign owner | Deny before effect; socket disappearance does not start a server or try another socket. |
| Target replacement | Replace target after selection and before final check: refuse. Also exercise replacement across the last-check/dispatch boundary; retain an explicit unresolved result until an admitted atomic binding or reviewed interim race policy exists. |
| Host-key mismatch or SSH-option injection | No PTY reaches an unpinned endpoint; no forwarding, user config, proxy, local command, control socket or trust-on-first-use side files. |
| Malicious name/path/terminal metadata | Control bytes, option-looking names and shell syntax cannot become a command or escape a bounded diagnostic. Metadata observations never include raw process arguments or pane capture. |
| Studio alias | Both protected names and a resolved alias of the protected target refuse attach. |
| No TTY, JSON or invalid grammar | Refuse before gateway interactive dispatch/PTY; help is non-effectful and legacy snapshot parsing remains compatible. |
| Nested tmux | Refuse safely without clearing TMUX, changing another client or nesting as a fallback. |
| Existing other client | Do not detach or take over that client; record selected target/client facts without terminal contents. |
| Normal detach | Disposable fixture: detach only the new client, restore initiating terminal, and independently show the target agent/session remains alive with unchanged ownership/claims. |
| SSH loss, child error, local interruption | Restore terminal; preserve original outcome; report connection state without asserting target exit or releasing its conversation claim. No signal to target agent. |
| Environment | Attach does not apply caller environment changes to the session; server config is not reloaded and cwd is not changed by the tool. |
| Revocation | New requests reject revoked binding; active-client handling follows separately authorized policy and never implies the agent was killed or its claims released. |
| Evidence minimization | Logs contain request/target identity, grant decision reference, outcome and hashes only; no keystrokes, displayed pane contents, token values or credentials. |

Capture negative-case dispatch counts and exact receiver argv, not merely an error string. PTY tests use disposable owned fixtures and inspect terminal modes before/after. Record relevant session/client identities and their differences; do not claim tmux bookkeeping, window sizes or activity are unchanged during an interactive attachment. Separate genuine target effects from attachment/client effects.

Review decisions needed: Runtime must bind the existing Mat riverar-to-rodbot entry and the separate ENG interactive receiver to the gateway subject/grant; Runtime/Council must settle exact-incarnation dispatch or explicitly reviewed interim race semantics. Gateway owner must provide the reviewed typed capability contract; this document invents none. Implementation/native attachment stays gated until these are resolved.
