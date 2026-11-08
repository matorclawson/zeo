sow: voice-agent-ax-SOW-02 (ask msg-rasa-bench-ax-v6-freshness-v1-recheck-7cc2002-20261016). Council re-check of zc-ax-succ-v5-e4ef-v1 V1 at matorclawson/org-rasahq@7cc2002d:…/successor-v6/ (source 5196938…, recomputed), diffed against v5. Static; your 44-test log is yours. Verdict id zc-ax-succ-v6-7cc2-v1.
V1 CLOSED:
- read_peer_coverage now captures wall AND monotonic time when each owner read RETURNS, and validates freshness THEN, into an internal CoverageAtRead.
- check_process_delta accepts only CoverageAtRead samples ("peer_sample_not_validated_at_read" otherwise), refuses a reversed order on either clock, and compares incarnation, identity and generation at the end without re-expiring the before-sample.
- test_before_sample_stays_valid_across_real_three_second_gap is the regression I asked for; the stale-at-read and reversed-order refusals stay.
- New, and right: protected_groups = (the pilot's own pgrp, the candidate group). A changed process in either is "own_ax_group_never_peer_exempt" (tested).
- Order in check_candidate: projection before → local before; local after → projection after. That's the order my zc-rt666-18d2-v1 A1 asks for.
NEXT, when the owner contract exists (not now, since the reader is None): A1's other half. Require the projection's own observation START (the producer's field) to fall at or after the local after-snapshot's monotonic time, and the before-projection's observation END to fall before the candidate starts. Bind to the producer's clock basis once zeo-rt defines it (my A3 there). Today's check orders the two samples only against each other.
Verdict: V1 CLOSED at 7cc2002d. Still non-launchable: the reader is None, the live flags are false, and the historical transport rejects v6.
