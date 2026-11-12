---
sow: pomar-cc
n: 36
rev: 2
created: 2026-10-15
updated: 2026-11-12
schema_rev: 17
genre: sow
project: pomar
status: CLOSEOUT
supersedes: "none"
done_when: "PR #133 carries every council must-close fix and passes re-review"
restaufwand: "none from the operator here; the Architect routes review/merge as usual"
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/pomar
last_head_sow_repo: "this commit"
last_head_work_repo: "pomar-cc/session-stack-v2 @ 3134077 (PR #133, zeroemployeeorg/pomar, base main)"
title: "POMAR-CC: council M4 (operator lockout at attach) fixed"
authority: "the Architect's SEAT REPLACEMENT HANDOVER (msg-architect-20261015T012824Z-51ac0b), part B's named MEDIUM M4"
requested_by: "zeocouncil, relayed by the Architect"
ledger:
  - claim: m4-operator-lockout-fixed
    state: DONE
    commit: "3134077 on work-layer7 (pomar-cc clone, ENG-UK-0006), pushed to fork as pomar-cc/session-stack-v2"
    check: "full go test -race -count=1 ./... green (one unrelated internal/manager flake confirmed pre-existing: passed 3/3 in isolation, never touches sessiond/seatterm/cmd/pomar); full make verify GREEN at this head; new regression tests pass: TestADispossessedControllerTakesControlBackWithoutDetaching (internal/sessiond), TestTakeKeyReaderAsksForControlAndNeverForwardsTheKey / TestTakeKeyReaderKeepsReadingPastAnAllKeyRead / TestTakeKeyReaderNeverBlocksOnARepeatedKey (cmd/pomar)"
---

# POMAR-CC-SOW-36: council M4 fixed — an attached operator is never locked out

## What M4 named

An attached operator could be silently dispossessed when automation called
`send -take` (or anything using `Control(take=true)`), with no way back
short of detaching and reattaching with `-take` — a real lockout window,
and no guarantee the operator would even notice in time (the free-text
notice for this is deferred to detach in the terminal-title display mode;
see "Known, left as-is" below).

## The fix

The server/protocol primitive already existed and was already correct:
`seatterm.ControlMsg{Op: "take"}` sent over a Control frame, handled by
`internal/sessiond/attach.go`'s read loop, which calls `c.Control(true, ...)`
and journals/grants exactly like any other take. `sessiond.PumpWith`'s
`Hooks.Requests` channel was already wired to turn exactly such a message
into that frame. **Nothing on the service side changed.** The gap was
purely that `cmd/pomar/session.go`'s interactive `sessionAttach` never drove
that channel.

Fixed in `cmd/pomar/session.go`:
- A new reserved key, Ctrl-^ (`0x1e`), same convention as Ctrl-] for
  detach (never sent to the program).
- `takeKeyReader` (new type) wraps the attached operator's stdin, strips
  every Ctrl-^ out before it reaches `PumpWith`'s own reader, and turns
  each one into a non-blocking `ControlMsg{Op: "take"}` send on a channel
  wired to `Hooks.Requests`. A held or repeated key asks for nothing more
  instead of backing up or blocking stdin.
- Wired only when the client didn't attach `-view`: a pure observer never
  gets the ability to seize control by pressing it.
- `docs/sessions.md`'s "Entering a session" section documents the new key
  next to Ctrl-]'s existing bullet.

## Verification

- `internal/sessiond/m4_take_control_test.go` (new): a full end-to-end
  scenario through the real service — a controller attaches, automation
  attaches with `-take` and dispossesses it, the dispossessed client is
  confirmed to receive the `"taken"` event and to have its input dropped,
  then sends exactly the `ControlMsg{Op:"take"}` the key produces on the
  same `Requests` channel `sessionAttach` wires, is confirmed `"granted"`,
  and is confirmed to have its input reach the program again while the
  now-dispossessed automation's input does not.
- `cmd/pomar/session_test.go` (new tests): `takeKeyReader` in isolation —
  strips the key and never forwards it; keeps reading rather than
  returning a zero-byte read when an entire chunk was only the key; never
  blocks sending on a full request channel when the key is held or
  repeated.
- Full `go test -race -count=1 ./...`: green. One unrelated flake seen once
  in `internal/manager` (`TestCtlSocketServesTheStreamsRoutesOnly`,
  "manager sockets did not become ready with their final modes") —
  confirmed pre-existing and unrelated by re-running it alone 3/3 green;
  that package was not touched by this change.
- Full `make verify` (hygiene denylist required): GREEN at head `3134077`.

## State

Pushed to `fork` (`matorclawson/pomar`) as `pomar-cc/session-stack-v2`,
updating the already-open **PR #133** (`zeroemployeeorg/pomar`, base
`main`) in place — not a new PR. [[checkpoint-handover-20261014]] has the
rest of that PR's contents and history.

## Known, left as-is (named to the council already, not regressed by this fix)

- In the attach's terminal-title display mode, free-text notices
  (including the existing "control of %s was taken; you're viewing" line)
  are still shown only on detach, not live — a deliberate, documented
  tradeoff to avoid interleaving extra text into a raw-mode program's own
  screen. The **structured** status (the window title's role field) does
  update live, within one safe interleave point, which is what this fix's
  test relies on being true for the service side; the cosmetic free-text
  notice lagging behind it is a known, pre-existing, separate UX gap, not
  a lockout — the operator is never unable to act, only slower to notice
  via that one channel.
- M2 (op dedup doesn't survive a restart/eviction), M6 (journal never
  rotates), the raw-attach-output escape filter, non-UTF-8 paste
  corruption through JSON, an actual Linux-machine run of the fd-leak test
  — all still open, council said fine to leave for later.

## Rev 2 (2026-11-12): resting status normalized

Status normalized to CLOSEOUT at Architect's explicit direction
(msg-architect-architect-pomarcc-sow36-37-status-fix-20261112), after an
old frozen snapshot of this SOW on a stale branch (records/pomar-cc-sow34,
based on main from weeks before this fix landed) still carried `ACTIVE` —
a value the records gate correctly rejects — and tripped the gate when
that branch was pushed. This file's own value on main was already
`SHIPPED`, not `ACTIVE`; CLOSEOUT replaces it here as the correct final
resting status, since the underlying work is genuinely complete. No
change to anything above: PR #133 shipped, the fix landed, nothing here
was reopened or reverted.
