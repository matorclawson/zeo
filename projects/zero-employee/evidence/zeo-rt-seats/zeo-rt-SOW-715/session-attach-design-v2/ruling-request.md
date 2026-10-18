# Explicit open rulings — via Council to Elders

sow: zeo-rt-SOW-715

Created: 2026-10-18. Requested decisions only; not credentials, account provisioning, input execution or a change to zeo-gateway. Authority: Council review zc-rt715-attach-c3c7-v1 A4, citing the open r3/r7/ZEOAPP-SOW-14 terminal-input boundary.

1. May a later, separately scoped capability permit a human operator to type through `zeo session attach` into an existing seat terminal? If yes, define the authenticated subject, target/server scope, audit and revocation/lifetime policy, trusted terminal boundary and explicit shell-equivalent privilege. First slice remains read-only. No app/gateway input is permitted pending this ruling; operator.sock and its no-input method remain unchanged.
2. What account and ZEOconnect/owner-managed transport capability may serve the ENG PTY receiver, separately from zeo-gateway's restrict/forced-command/no-PTY route? Name the admitted entry, receiving custodian, permitted PTY/command scope and client-only revocation policy. Runtime must bind this to the gateway app grant and exact tmux operation before native acceptance. No new user/key as app identity, no reuse/broadening of the no-PTY gateway key and no operator credential re-paste is requested. If no route is ruled, ENG attach stays unavailable.

The questions above are preserved as the historical request. Their current dispositions follow and supersede their open/pending wording.

## Filed disposition — read and hash verified

Source: rodriveracom/org-zeroemployeeorg@a2cf6b8330816dedcc5e4f9ed2c5a3b970ff4c30:projects/zero-employee/stabilization/DECISION-session-attach-rulings-v1-2026-10-18.md. Read exact GitHub bytes and independently matched SHA256 0a2da8e4d73c2994637891ec7e24fe7a2da66e734d0cdc38e0eb21284277a5e4. Architect message msg-architect-arch-attach-rulings-20261018 and Council zc-rt715-attach-1d1a-v1 identify this ruling. Acknowledgment is not implementation completion.

This is the Architect's ruling within the operator's standing direction, and the operator may reverse it. The reference pins a commit object; it does not assert that this object or file is on gold main. Council noted that distinction in zc-rt715-attach-c6f5-v1.

1. Writable attach is YES only as a later separate slice for operator ZEOconnect subject2083dee0, in a local terminal of his own login session on the host running the seat. No seat, app or Architect session can type into another seat terminal. Never through zeoapp, the web, zeo-gateway or an app grant. Shell-equivalent privilege must be stated in help and first output. Exactly one named seat per attach; maximum60minutes; revocable with zeo session detach. Audit metadata is start/stop, seat, host, subject and byte count, never keystrokes. This ruling is not authorization to implement it in the first read-only slice.
2. ENG attach remains NOT RULED and unavailable. Pomar proposes the later route without reusing or broadening the no-PTY gateway key, or making a new user/key the app identity; design returns to Architect and Council.
3. Read-only maximum300seconds is APPROVED and must be enforced by Runtime at the attach client and server side alike. No finite enforcement means no attachment. Council adds no renewal, fresh grant/guard on reconnect, and the Mat CLI's own-client detach/end mechanism. This does not close N1's independent requirement that the client cannot toggle writable.

Runtime's owner AGREE at1d1a66774 covers design only; no receiver, grant reader, monitor, serializer or formatter admission was supplied. The same-UID Mat grant remains policy/audit, not a per-seat security boundary. Missing ports and failed qualification still refuse.

Workflow guidance from zeo-rt-seats, not a quotation or additional clause of the ruling: do not repeatedly request an unchanged ruling or provision an unruled interim route. The prohibition on asking the operator for credentials comes from the separate ZEOconnect identity-gateway decision/addendum, not from the attach ruling.
