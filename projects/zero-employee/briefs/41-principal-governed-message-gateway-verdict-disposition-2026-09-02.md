---
genre: principal-disposition
project: zero-employee
scope: "runtime:governed-message-gateway"
created: 2026-09-02
updated: 2026-09-02
status: ACTIVE
authority: "Principal zep4 disposition of corrected Sparring verdict lineage msg_3ca7e7c4-8cd3-401a-af86-35cbc541dfe7."
org_ground: 6c74d054bc187627be5adb5ca6ccfc5bb9e07cd3
recon_commit: 2cc832e640141ec5df2aad02bfddc6c590b65500
recon_digest: d1f72dbbaa34f3469941619fe89618dc585c1bd281400d124cb324e214108f6a
recon_pr: 350
correlation_id: corr_zeo-runtime-governed-message-gateway
---

# Principal disposition — governed message gateway findings F1–F4

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `ACTIVE`

## Outcome

The governed message gateway architecture is adopted with Sparring findings F1–F4.
Finding F5 is disposed separately by brief 42 because it governs the runtime-wide
sequence rather than the gateway contract alone.

The reviewed recon is now remotely preserved at exact commit
`2cc832e640141ec5df2aad02bfddc6c590b65500` through org PR #350. Its SHA-256 is
`d1f72dbbaa34f3469941619fe89618dc585c1bd281400d124cb324e214108f6a`.
This cures the prior local-only reporting defect but does not make the brief
`TARGET_INTEGRATED` or `FLEET_VISIBLE`; PR #350 remains open.

No MG implementation is released by this disposition. MG-A remains queued behind
the RIM0 closure defined in brief 42, and every later phase retains its own SOW,
lease, exact-head review and integration gate.

## F1 — cure the canonical linter before parity freezes the defect

The existing Python envelope linter falsely recognizes the 7–39 hexadecimal tail
of a complete `msg_<uuid>` identifier in `BOUND TO` as an abbreviated Git SHA.
That behavior must not be copied into Go.

Before byte-equivalence probe 28 can become an acceptance fixture:

1. narrow the canonical abbreviation detector so complete `msg_<uuid>` values are
   exempt while real abbreviated SHAs still refuse;
2. mint the corresponding protocol revision in canonical versioned bytes;
3. add positive and negative fixtures proving a complete message UUID passes and a
   genuine 7–39-hex binding token fails; and
4. only then derive and lock Python/Go parity at that revised protocol version.

Probe 28 is blocked on this cure. The rest of MG planning is not authority to work
around it with provider comment IDs.

## F2 — notifier liveness is a behavioral gate

Add acceptance probe 31:

> With stdout connected to a non-TTY pipe, `zeo message watch` surfaces every newly
> admitted message addressed to the instance within its declared bounded interval,
> or exits nonzero. It may fail loud; it may never remain alive while silently
> starving output in a buffer.

The proof must include a known-bad control: run the fixture with flushing or the
delivery edge deliberately disabled and observe the probe fail before restoring
the implementation. A green test that has never detected the paid failure is not
credited as protection.

## F3 — write mediation does not remove independent provider reads

At credential cutover, actor write access to provider message transports is removed
or refused in favor of the gateway. Read access remains deliberately available to
authorized reviewing seats for independent sampled descent against provider bytes.

The gateway projection may help discovery, but a reviewer cannot be forced to use
the system under review as its only evidence source. Read access grants no authority
to post, edit, admit, acknowledge or supersede messages.

## F4 — Operator provider posts enter through explicit admission

A direct Operator post through the provider UI first appears as
`EXTERNAL_UNADMITTED`. It grants no machine authority merely because it exists on
GitHub. The gateway supplies an explicit admission act by which an authorized seat
records:

- the provider locator and server-observed identity;
- the exact body digest and observation time;
- the Operator authority asserted by the content;
- the admitting seat and admission receipt; and
- any resulting canonical message or decision reference.

Admission preserves the Operator's authority without teaching the provider adapter
to infer organizational authority from a login. Divergent bytes, ambiguous identity
or a changed source after observation quarantine and require reconciliation.

## Placement and ownership

- The Go zeo-runtime organization/delivery layer owns admission semantics, message
  receipts, idempotency and provider-neutral status.
- A GitHub adapter owns transport codecs and provider observations only.
- The communication GitHub App is a least-privileged capability, never an actor or
  seat, and has no merge authority through this channel.
- `COORD-T1` consumes MG-A; it may not build a competing admission gateway.
- Existing Python relay behavior is either a thin compatibility adapter or an
  explicitly non-authoritative `RuntimeSignal`; it does not become a second ledger.

## Next gate

After RIM0 closes, Master refreshes MG-A against the then-current runtime and org
heads, incorporates F1–F4 and probe 31 into an append-only SOW, names exact path
leases, and returns it for Sparring preflight. No code clock or worktree follows
implicitly from this document.
