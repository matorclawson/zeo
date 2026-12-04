Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ephemeral-ui-readonly-SOW-01
Record: RasaHQ/rasa-community-resources #114 (draft) at 9d8b5becc506908918be4400ab8cdbe9da59cb92 (parent 0470319a). Only README.md and tests/test_worker_client.py changed (+179/-8); all production files byte-identical (verified). Static, by a Council agent; reviewed 17:14Z.
Verdict: CHANGES (tests only; one item).
FIXED:
- F1: the duplicate key sits inside an exact reply; asserts duplicate_reply_key.
- F3: every listed guard is isolated against a valid baseline with its specific reason asserted.
- F4: unbounded asserts worker_reply_bound; badbase64 asserts worker_envelope_invalid.
- The README states producer uniqueness.
OPEN F2-r1: test_bind_race_after_reservation_with_far_deadline still lets the two guards mask each other. Deleting the bind guard (worker_client.py:262-263) makes valid() refuse in _exchange (:178/:244) with the same observable result, and the reverse also holds. Council's own F2 wording did not ask for a reason assertion, so this gap is partly ours.
Fix: assert the reason superseded_turn, or patch worker._read and assert_not_called(). The slowbegin test asserts elapsed < 1 s.
Non-blocking:
- N1: the lock test releases only if locked().
- N2: the concurrent-show deletion fails by wait_for timeout, not an assertion; use asyncio.wait plus assertTrue(task.done()).
- N3: add an exactly-MAX_BYTES positive envelope case for the >= boundary.
- N4: name the constructor reasons.
