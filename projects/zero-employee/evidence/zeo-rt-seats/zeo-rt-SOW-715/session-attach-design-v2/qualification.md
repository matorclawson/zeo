# V2 qualification and amendment map — not executed

sow: zeo-rt-SOW-715

Created: 2026-10-18. Requirements for future admitted implementation. No candidate build/test, tmux execution or native acceptance occurred in preparing this amendment.

| Council item | V2 disposition and required proof |
| --- | --- |
| A1 | Single-connection if-shell -F guard, exact server/session tuple, fixed read-only attach branch; prove literal `$N`, non-shell branching and nonzero refusal on the installed versions. |
| A2 | No two-command/name-based interim, on Mat or ENG. Failed atomic-binding cases block delivery; no fallback. |
| A3 | Seat-only grant requires one session. Shared server requires explicit all-reachable-target authority, rejecting protected/unregistered siblings; navigation and destruction are included. |
| A4 | No-PTY zeo-gateway excluded and unchanged; filed ruling permits only a later operator-local writable slice and leaves ENG attach unavailable. Exact disposition and hash are in ruling-request.md. |
| A5 / N1 | First slice read-only,ignore-size only. Prove direct switch-client -r bindings and -T key-table chains cannot clear client_readonly on the admitted version; refuse otherwise. Monitor/detach is additional protection, not permission for an interval of input. |
| A6 | Effective passthrough/clipboard controls off in guard; missing controls refuse; SSH escape processing off; same-UID output mutation and terminal OSC 52 risks disclosed. |
| A7 / N2 | Approved maximum300 seconds or earlier expiry, no renewal and fresh grant/guard per reconnect. Mat CLI ends only its own exact client; Runtime provides server-side enforcement and any future ruled ENG end. Both ends required; no monitor availability or native admission inferred. |
| A8 | Mat grant explicitly policy/audit; same-UID direct tmux access remains outside this boundary. |
| A9 | Ten negative cases below plus retained v1 cases. |

| Required negative case | Behaviour/evidence |
| --- | --- |
| Same name and `$N` after server restart | Changed pid or start_time fails the in-connection guard; no attach to replacement. |
| Same `$N`, different session_created | Refuse rather than selecting another incarnation. |
| Kill between check and attach | Nonzero exit, no server start or MRU/default target. Exercise condition/branch interleavings; do not treat the template as proof. |
| detach-on-destroy off | Destroy selected session with another target present; cannot redirect beyond explicit server grant. Seat-only shared-server grant refuses before connection. |
| switch-client/choose-tree sibling | Explicitly test read-only navigation; singleton or full-server authority is enforced, protected/unregistered siblings refuse. |
| Second attacher | Neither client is detached/taken over by initial attach; no -d/-x and no claim/provider process duplication. |
| Revoke mid-attach | Detach only the exact client, retain target/other clients/claims; verify expiry cap and monitor-unavailable behaviour. |
| Receiver denies PTY | Refuse; no -tt, different key/account, gateway modification or other fallback. |
| Passthrough or OSC 52 enabled | Guard refuses; cover inherited effective settings and unknown values. Also expose the point-in-time limitation under later same-UID option changes. |
| Missing format or flag | Refuse supported-version qualification; never remove the guard or read-only/ignore-size flags to obtain a working connection. |
| Direct read-only toggle and key-table chain (N1) | Exercise session-owner bindings to switch-client -r, including a switch-client -T chain. Prove client_readonly cannot become0 on the admitted route/version. Stock flags alone, an error string or later detach do not prove this; refuse any route that fails. No keystroke reaches the target. |
| Read-only invariant loss (N1) | Independently induce an unexpected client_readonly !=1 or unproved value and verify receiver/monitor detaches only this client. This verifies containment behaviour, not the separate prevention claim in the preceding row. |
| Missing monitor and dual cap (N2) | Identify Mat CLI's exact client_pid/client_name or own child and server-side cap enforcer. Verify both cap expiry paths end only that client by300seconds/earlier grant expiry; a missing enforcing end refuses attach. Fresh reconnect rechecks grant and tuple, without renewal or fallback. |

Retain v1 cases for exact/ambiguous selection, incomplete coverage, absent registration/grant/revocation, forged seat/UID claims, foreign/symlinked sockets, malicious names and options, host-key mismatch/SSH injection, studio aliases, no TTY/JSON/grammar, nested tmux, normal detach, transport failure and terminal restoration. Update successful cases to read-only client semantics and finite lifetime. Capture dispatch counts and client/server/session identities, not merely strings or file presence. Tests must not log displayed contents, tokens or raw process argv.

Council zc-rt715-attach-c6f5-v1 expects the N1 proof to fail on stock tmux; the required outcome is refusal. This is the reviewer's expectation, not a test result from this seat. Any mitigation is a design change requiring re-review. A later detach cannot turn that failure into a qualified read-only route.

The guard and refusal serializer, receiving account, gateway subject/grant port and watchdog remain unimplemented and unverified. Source qualification and native acceptance remain separate future evidence, never inferred from this matrix or the records carry.
