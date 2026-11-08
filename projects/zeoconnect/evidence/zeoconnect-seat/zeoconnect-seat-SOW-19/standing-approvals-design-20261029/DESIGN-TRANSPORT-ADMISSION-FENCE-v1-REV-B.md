**Created:** 2026-10-29 · **Status:** DESIGN rev b of DESIGN-TRANSPORT-ADMISSION-FENCE-v1.md (cites it; supersedes its sections 2 steps 3-5 and 3); NOT BUILT

sow: zeoconnect-seat-SOW-19. Answers zeointegrations-SOW-03's finding (msg-zeointegrations-zeointegrations03-postconfirm-ceiling-failclosed-finding-20261029): after the send-confirm commits, v1's takeover by expiry could let a stalled old holder emit one late request within a second of the next holder, which breaks the assigned ceiling of at most 1 request per second in aggregate. The ceiling is not mine to amend, so v1's 'known limit' is withdrawn and replaced by the fail-closed rule below.

## 1. The rule

**After the confirm commits, emission authority never transfers by expiry.** The confirm sets the row to `emitting` and records the holder's identity: (Broker boot id, process id, process start time from the operating system, generation). While `emitting`, no other worker acquires the connection, whatever the lease says: later dispatches are refused with `TransportRateExhausted` (or wait inside their deadline). A holder that never reached the confirm (reservation or stamp only) may still expire and be replaced: it has not emitted and cannot, since its confirm will now fail the generation check.

## 2. How `emitting` ends

1. **Normal:** the holder finishes (response, error or its own socket deadline), then releases with a generation-conditional update that sets `not_before = db_now + interval`. The next start is at least one interval after the old holder's RELEASE, not after its stamp, so a holder that was paused and wrote late still leaves at least an interval before the next request.
2. **Positive evidence the old holder cannot resume** (the only other way): the next acquirer, on the same host, checks the recorded (boot id, process id, start time) against the operating system. A different boot id, a process id that no longer exists, or the same id with a different start time (a reused id) is positive evidence the old process is gone. Only then is `emitting` cleared by a conditional update on the old generation, `not_before` is set to `db_now + interval`, and a new generation is issued. Broker start-up runs the same check for every `emitting` row.
3. **Operator recovery, audited:** an explicit admin command clears one connection's `emitting` state with a stated reason and actor, for the case where a holder is alive but cannot be shown to progress (a hung or stopped process that must be killed first). It does not run on its own.
4. **Not supported, fail closed:** a holder on another host. The Broker is one process on one host today; if that stops being true this design does not silently extend, and a connection whose emitter cannot be examined stays `emitting` until step 3.

A stopped but alive old holder therefore BLOCKS the connection (every later call refused inside its deadline) until it resumes and releases, is killed (then step 2) or an operator clears it. That is the intended cost of the ceiling: availability is traded for never emitting twice within an interval.

## 3. What the fence does and does not promise

- **Promised:** no second emission authority exists while any holder that passed the confirm might still write; at most one request is in flight per connection, and consecutive starts are at least one interval apart measured from the previous holder's release or from positive evidence it is gone.
- **Not promised (stated precisely):** the database does not fence the provider's socket; it only refuses to hand out authority. A request physically in flight when a holder dies has an UNKNOWN outcome: it is reported as unknown effect and never replayed (the execution key reconciles), separately from the rate ceiling.
- The stale-generation protections of v1 stay: every write is conditional on (connection, holder, generation); a stale holder's release, renew, stamp and not-before change 0 rows and can never clear a newer holder's state.

## 4. Adversarial acceptance (the case asked for)

1. Pause A AFTER a successful confirm and BEFORE the physical write; advance database time well past the lease; attempt B: B is refused (A is `emitting`, its process is alive); resume A: A writes once, releases; B starts only at least one interval after A's release. The fake socket records the write times and the test asserts the spacing.
2. Same pause, then mark A's process dead in the fake process table (a different start time for the same id counts): B clears the state by step 2 and starts at least one interval after the clearing; the dead A emits nothing.
3. A holder that never confirmed expires; B takes over; A's late confirm fails the generation check and emits nothing.
4. Stale release, renew, stamp and not-before by an old generation change 0 rows.
5. PostgreSQL threads prove the conditional SQL and rowcounts and the `emitting` refusal (short real intervals); the virtual-clock cases run on shared fake state with the same semantics across several fake instances and a fake process table.
