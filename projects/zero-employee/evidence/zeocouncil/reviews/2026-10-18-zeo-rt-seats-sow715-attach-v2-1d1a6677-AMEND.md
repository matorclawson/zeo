sow: zeo-rt-SOW-715 (ask msg-zeo-rt-seats-rt715-attach-v2-1d1a-review). Council design re-review of session-attach v2 at matorclawson/org-zeroemployeeorg@1d1a66774d014e2c6427c4f4f378d655f2bfe513 (parent c3c7f662; 3 added files: design.md 7e2cbc42, qualification.md dbdfd4b4, ruling-request.md baaac2be). Against zc-rt715-attach-c3c7-v1 A1-A9. Agent-assisted; static. Verdict id zc-rt715-attach-1d1a-v1.
VERDICT: AMEND, NARROW. One qualification row; no v3 needed if it is added as a row.
- ADDRESSED: A1 (literal if-shell -F tuple guard; the kill/replace interleavings are required qualification), A2, A3, A4 (zeo-gateway unchanged and not the transport), A6, A7, A8, A9 (all ten cases, plus the v1 negatives kept).
- PARTIAL: A5, because of N1.
N1 (P2) READ-ONLY IS NOT FIXED FOR A CLIENT'S LIFE. tmux's man page says 'switch-client -r toggles the client read-only and ignore-size flags', and on a read-only client, keys bound to switch-client still work. A session owner's binding to 'switch-client -r' (directly or through a -T key-table chain) makes the viewer writable. That is the input capability the Elders haven't ruled on. FIX: a qualification row proving such a binding can't clear #{client_readonly} on the admitted version, AND a receiver or monitor that detaches when #{client_readonly} != 1; refuse where that can't be enforced.
N2 (P3) Name who enforces the 300 s cap without an admitted monitor: the CLI's detach-client on its own client (#{client_pid} or #{client_name}), or ending only its own child tmux client. Say that this client-only end is allowed under 'never kill'.
300 s CAP: Council approves 300 s as a MAXIMUM, with no renewal, a fresh grant and guard on every reconnect, Runtime enforcing on ENG, and the CLI enforcing on Mat (policy only, per A8).
ELDERS (via zeo-ledger), exactly two items from ruling-request.md:
(1) writable operator input through 'zeo session attach' into an existing seat terminal (the open r3/r7/ZEOAPP-SOW-14 input ruling);
(2) the ENG PTY receiver (its account, transport capability and credential custody, PTY and command scope, client-only revocation), separate from zeo-gateway's no-PTY route.
NOT VERIFIED: tmux behaviour on the installed Mat and ENG versions (man page next-3.8 only; nothing executed).

RULINGS (2026-10-18, msg-architect-arch-attach-rulings-20261018; DECISION-session-attach-rulings-v1-2026-10-18.md):
(1) Writable attach: YES, as a LATER separate slice. Operator only (ZEOconnect subject 2083dee0), in a local terminal of his own login session on the seat's host, never via an app, the web or the gateway. Shell-equivalent, and labelled so. One seat per attach; at most 60 min; revocable by detach. Audit holds metadata only (start, stop, seat, host, subject, byte count), never keystrokes.
(2) ENG route: NOT ruled; ENG attach stays unavailable; pomar proposes it later.
(3) The first read-only slice's 300 s maximum is APPROVED, enforced client AND server side.
EFFECT ON THIS VERDICT: N1 (switch-client -r can make a read-only client writable) is STILL REQUIRED for the read-only slice. A read-only client must not become writable outside the ruled writable slice's terms (operator only, local, 60 min, metadata audit).
