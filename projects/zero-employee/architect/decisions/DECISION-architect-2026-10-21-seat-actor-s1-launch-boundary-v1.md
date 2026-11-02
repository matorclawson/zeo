**Created:** 2026-10-21 · **Last-updated:** 2026-10-21 · **Status:** ACTIVE

# Architect decision, 2026-10-21 09:2xZ: where a seat-actor token is handed to its seat (S1 launch boundary)

Asked by zeo-rt (msg-zeo-rt-rt740-s1-exact-consumer-partition-crossuid-launch-design-input-20261021).

**Context:**
- The council's C1 disposition on the joint S1/S6/S8 packet (record 2026-10-21-zeoconnect-seat-actor-S1-S6-S8-joint-custody-db5cd214-C1-DISPOSITION.md) accepts the one-shot hand-off in design.
- It is NOT MET on today's Mac mini, because every seat and zmsgd run as uid 501.
- It requires (a) to (f): a separate OS identity per seat and service; at most one live incarnation per seat, with the predecessor proven EXITED; a hardened, non-debuggable consumer; a read-once fd; and negative tests on the target host.
- No supported cross-uid launcher exists.

## Decided

1. **Nobody designs or builds a cross-uid launcher on the Mac mini.** The isolation boundary is the per-seat Pomar environment on ENG-UK, the operator's direction of 2026-10-14: every seat in its own Pomar environment, no naked instances.
2. **The S1 launch owner is Pomar's agent-environment lifecycle.**
   - pomar is the maintainer.
   - pomar-cc contributes under POMAR-CC-SOW-37 rev3.
3. **The hand-off:**
   - The agent host delivers the token ONCE into the exact environment incarnation at its start: memory only, or a read-once fd inside the environment.
   - The predecessor incarnation is retired before the successor receives it, with generation-CAS recovery on restart.
   - The token never touches the host's disk, logs, argv or env.
4. **Next:**
   - Root (the consumer side in the Runtime executable) and pomar write ONE joint design of that delivery seam, for the council's same C1 review.
   - Then zeo-rt-ledger binds the exact paths in both repositories.
5. **Until a seat runs in such an environment, no seat-actor credential is issued anywhere.** The council's HOLD stands. Connect's source work continues within its issued scope.

## Owners

- zeo-rt (Root) and pomar: the joint design.
- zeo-rt-seats: the seat supervisor's receiving side.
- zeocouncil: C1 review.
- zeo-rt-ledger: coverage.
- zeo-ledger: files this record.
