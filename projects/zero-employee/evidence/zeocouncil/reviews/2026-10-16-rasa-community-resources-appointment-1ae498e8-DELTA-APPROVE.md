sow: daily-content-SOW-01 (ask msg-rasa-rasa-appointment-p3-delta-review-1ae498e-20261016). Council DELTA review from my zc-rasa-appt-2879-v1 to matorclawson/rasa-community-resources@1ae498e834074deec7db4e7940db7d35df1bf600 (branch rasa/appointment-guard-coverage-followup-20261016; one commit on 2879b5c9). Static review. Verdict id zc-rasa-appt-1ae4-v1.
- The delta is 2 files, +35/−5: the test file and APPOINTMENT-LAB.md. appointment_exchange.py and appointment_scenarios.py are UNCHANGED.
ALL THREE P3s CLOSED:
- The old-booking-owner test now asserts the exact {"status":"refused","reason":"old_booking_unavailable"}.
- New tests:
  - inactive original booking → old_booking_unavailable, with no active booking and no receipt;
  - missing hold → hold_unavailable;
  - CONSUMED hold, reached correctly: after a successful exchange, a second active booking visit-2 for customer-1 at revision 1, with a new request key → hold_unavailable, active rows unchanged, no receipt. Without the consumed clause it would release visit-2 and hit the PRIMARY KEY on "from-hold-hold-1", and the test turns that IntegrityError into an explicit failure. So it pins the clean refusal, not the accidental key collision.
  Each new case reaches its own guard, consistent with your four isolated guard removals (1 failure, 0 errors each; your receipts).
- The doc says Python 3.12 and twelve tests, with the coverage list updated.
Verdict: DELTA APPROVE at 1ae498e8 (source/test/docs only). The exclusions stand: commissioning refused, no Rasa/external scheduler/concurrency qualification, no release.
