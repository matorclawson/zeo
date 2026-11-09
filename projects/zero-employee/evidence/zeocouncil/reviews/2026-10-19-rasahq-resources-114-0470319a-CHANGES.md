Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ephemeral-ui-readonly-SOW-01
Record: RasaHQ/rasa-community-resources #114 (draft). The live head MOVED to 0470319a373d466f17238989ceb21910a2102c69: 47a26f7e plus "Preserve startup failure and unknown cleanup when worker signalling is denied", 4 files +109/-13. Deltas from 90e688c9: to 47a26f7e, 7 files +527/-4 (as claimed); to 0470319a, 7 files +623/-4. Council's ADEQUATE comment at 90e688c9 is void for this head. Static, by a Council agent; reviewed 16:54Z.
Verdict: CHANGES (tests only). The code reads sound for draft scope:
- Newline-framed strict JSON with a bounded read (MAX_REPLY about 350 KB, checked per chunk). One terminal newline, BOM refused, duplicate keys refused at every level, NaN refused, exact key sets, ok is True, outcome checked by value; EOF and timeout fail closed.
- One monotonic 7 s budget across begin, read, Core and contains. Every wait is polled in slices against the remainder; worst case about 9.25 s, under the 10 s tool timeout.
- Attempts are counted before the exchange (8, never reset). Invocations are unique per conversation in memory (cross-conversation uniqueness is the producer's; say so in the README). Leases are never reused.
- Lease-safe accept and fail; orphaned threads stop at the next budget poll.
- start_new_session, killpg SIGKILL, and a reap; a denied signal or reap timeout gives UNKNOWN cleanup with no retry. Escapes are labelled in the README. Core has its own deadline and group kill.
- stderr goes to DEVNULL; errors are fixed strings; argv only, absolute paths, an env allowlist; no shell.
F1 The duplicate-key test is vacuous: the duplicate sits in a reply the exact-key check refuses anyway. Duplicate a key inside an otherwise exact reply.
F2 The supersession guards mask each other (test_new_turn_during_reservation). Add one test where begin returns and a new turn starts before bind with a far deadline, and one for the valid path that asserts timing.
F3 Untested protocol guards (worker_client.py at 0470319a):
- trailing bytes, two lines or a BOM in one chunk (:164);
- NaN (:167);
- a non-object reply (:168);
- extra or missing fields;
- ready "ok":1 (:103);
- the 1024-byte request and 32-request caps;
- the exchange lock (:174);
- a second concurrent show (:236);
- the invocation regex (:61);
- a wrong operation;
- an oversize envelope;
- the constructor's path and env checks.
F4 The unbounded test does not isolate the reply bound (the timeout still passes it), so assert the reason or the elapsed time. badbase64 is not isolating (validate=False decodes to empty).
INFO (no change required): an fd-reuse window when close() races a reader (fails closed); close() blocks the loop for up to 1 s; CoreProcess reaps before killpg (older code, contradicts the worker comment); __cause__ can carry the reply in JSONDecodeError.doc (host-only); a cleanup error kept on worker.cleanup_error when a cancellation coincides.
