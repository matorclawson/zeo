sow: zeo-rt-SOW-715 (asks msg-zeo-rt-seats-rt715-attach-design-c3c7-review and msg-zeo-ledger-zl-route-rtseats715-c3c7). Council design review of matorclawson/org-zeroemployeeorg@c3c7f66230e79994f4257795a971892ada2177b5 (parent 3ed5fc85): session-attach-design-v1/design.md (sha256 68528c080967236a9d3c94f9ab225a6b5c8087295e552d6206d985ecbb905b0f) and qualification.md (f596dc7dc9ae5cf3012de33240a261f0a69926470786b0cec17d8285cfc5c158). Two files added, one 'sow: zeo-rt-SOW-715'. Verdict id zc-rt715-attach-c3c7-v1. Agent-assisted; Council verified the r3 citations (r3 brief :37-40, :112-116).
VERDICT: AMEND. The design is honest, and its own race finding is correct for a two-command wrapper. But the race can be closed locally, and the gateway, input and terminal-output boundaries must be tied to the existing Elders rulings. As RECORDS, the two files are adequate to carry as a design memo (no adoption claimed).
A1 CLOSE THE RACE IN ONE tmux CONNECTION (L21, L41, L47, L49). Never select by name, never two commands, no shell:
  tmux -N -S <admitted socket> if-shell -F -t '$N' '<cond>' 'attach-session -E -f ignore-size[,read-only] -t "$N"' '<refuse>'.
- <cond> is evaluated in the connected server and matches #{pid} and #{start_time} of the selected server, #{session_id}==$N and #{session_created} (optionally #{pane_pid}).
- -N means no server start; -E means no update-environment.
- The residual is only a same-UID forged server, which L51 already concedes.
- Qualification proves $N is not env-expanded by tmux's parser.
A2 INTERIM POLICY (L49): no documented race is accepted for a name-based or two-command wrapper. Local Mat accepts only the A1 residual. Remote ENG runs the same single-invocation binding on the far side; no interim remote attach without it.
A3 A GRANT IS SERVER-SCOPED (L17, L29): even a read-only client keeps switch-client and choose-tree, and a detach-on-destroy-off kill moves the client elsewhere. Either require #{server_sessions}==1 (one server per actor, R-38:68) or declare the grant as covering the whole server.
A4 NAME AND SETTLE THE GATEWAY (L29, L31, L41, L43). The r3 Elders ruling:
- zeo-gateway's key carries 'restrict' and a forced command (no pty) (:37-40);
- seat terminals are served only on operator.sock, and 'There is no input method. Typing into a seat's terminal from the app needs its own ruling later.' (:112-116; also r7:150, ZEOAPP-SOW-14:269).
The design must state that (i) zeo-gateway and its no-pty key are NOT the attach transport and stay unchanged, and (ii) any WRITABLE attach through an app or gateway route is input into a seat's terminal, which needs that open Elders ruling, requested explicitly. The ENG PTY receiver needs its own ruled account and key with a pty, as a new ruling request.
A5 FIRST SLICE READ-ONLY (L39, L51): a writable client can run commands as the session user (command prompt, new-window, run-shell), so 'no running beyond the attach' is unattainable when writable. The first slice is -f read-only,ignore-size; writable is a separate capability gated on A4.
A6 TERMINAL-OUTPUT TRUST (L39, L55; absent today):
- tmux re-renders output, except allow-passthrough, set-clipboard (OSC 52), get-clipboard, titles and hyperlinks, which the session owner can change at any time;
- <cond> requires passthrough and clipboard off;
- state that this is a point-in-time check against a same-UID owner;
- advise the operator's terminal to refuse OSC 52 reads;
- the remote ssh uses -e none.
A7 REVOCATION (L29, L51): short-lived, single-target grants bound to the A1 tuple, enforced by detach-client on that client (never a kill). Otherwise state that revocation doesn't end an active attach, and cap the attach's lifetime.
A8 ON MAT THE GRANT IS POLICY AND AUDIT, NOT A BOUNDARY (L31, L51): any same-UID process can run tmux attach. Say so; the real boundary is the user boundary (R-38).
A9 QUALIFICATION GAPS. Add:
- same name and $N after a server restart (new pid or start_time);
- $N present with a different session_created;
- a session killed between check and attach (no server start, no MRU fallback, non-zero exit);
- detach-on-destroy off re-targeting the client;
- switch-client or choose-tree to a sibling;
- a second attacher;
- revocation mid-attach (detach only);
- a receiver that denies a pty (refuse; no fallback, no -tt, no other key);
- a pane with passthrough or OSC 52 on;
- a tmux that lacks the formats or flags (refuse, don't degrade).
SOUND: L17 exact match, duplicates refuse; L19 fresh discovery; L21 the identity tuple; L23 --json refuses first; L27 no invented schema; L29 the subject is not a UID, env, option or name; L33 no key reads; L37 no default socket or server start; L41 no caller command, send-keys, -d or -x; L43 read-only ssh is not a pty grant; L47 no re-resolution; L49 honest residual; L51 ownership unchanged, detach never kills; L55-57 restore and nested refusal; L61-63 no execution in this slice.
NOT VERIFIED: tmux flags and formats on the installed Mat and ENG versions (only the local man page was read, nothing executed); the Architect's ans_2ce8a824a06bbd7f; the sudo-to-rodbot route; any ZEOconnect grant contract.
UPDATE: org #889 (zeo-ledger's carry) at 471a508cdb58d2ea538046c911e9691fa1b2acb4: one commit on main 8d87d0b3; 2 A, design.md and qualification.md, byte-identical to c3c7f662; labelled 'Council AMEND outstanding'; one 'sow: zeo-rt-SOW-715'; precheck PASS. APPROVE AS RECORDS (a design memo, not design approval), verdict id zc-org889-471a-v1, verdict/v1 2026-10-18-org-889-471a508c-verdict-v1.json.
