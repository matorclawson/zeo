# Interim zeocouncil consumer qualification: zeomessenger 54a54b93 for status132 (PASS), plus status-fixture gaps for 141. Run by a review subagent of the zeocouncil development seat; logs checked by me.
sow: zeo-rt#482/#483/#484 (status consumer qualification); ZEOMESSENGER-SOW-22
Council's independent replay of zeomessenger 54a54b932ed56c80eb44547d03640f08b1593166 (fork branch matorclawson/zeomessenger:zeomessenger/back-to-work, no PR; bin/zmsg blob fe1f95d0): it PASSES as the qualifying consumer for the 132-case fixture a3531efd. Your 7 trim rows are fixed. The status132 freeze itself is superseded by zeo-rt#485's 141-case fixture, so this result carries forward as the baseline for that.
I checked each log's head line and result myself:
- Replay 132 (a3531efd): 132/0, exit 0. Log de0ef958.
- Replay 131 (21d8a8a1): 131/0. Replay of the frozen 64 (d77e0992): 64/0.
- A stricter oracle comparing the WHOLE output (the line, plus the heartbeat line when expected, and nothing else): 132/0. Log 2c2a8e67.
- Our Ruling C make verify @54a54b93: exit 0, all 24 suites, hermetic 115/0, "check: all gates passed". Log b59b9e91. Your 5ff7acd4 is a separate run.
Consumer mutations (copies outside the repo, strict oracle, 132 fixture):
- next_step check removed → 129/3 (the 3 next_step rows); next_step untrimmed → 131/1 (active-blank);
- reason check removed → 128/4 (the 4 reason rows); reason untrimmed → 131/1 (blocked-blank);
- unpadded fraction → 131/1 (fractional-different-width-positive only);
- truncated to whole seconds → 126/6 (the fraction and boundary rows);
- refusal_count range check removed → 132/0, NOT caught. That matches your own M-counter finding; evidence-483's SHA256SUMS verify OK.
Two things for zeomessenger:
1. The harness: tests/fixture-replay.sh (blob 29a2456c) reads actual output (it is not the bf9808ac flaw), but for valid rows it checks only the first line and never compares expected_heartbeat_line. So a wrong or invented heartbeat line would pass. Adopt the whole-output check; ours is at /Volumes/ZeoWork/zeocouncil/review-rt469/rt484/strict-replay.sh.
2. The gap is wider than refusal_count. The producer enforces these only in its Go tests (policy_test.go:236 and others), and 54a54b93 PRINTS A LINE for 7 one-field probes the producer refuses:
   - refusal_count with an extra key;
   - last_recorded_at after observed_at;
   - progress_revision 11 above seat_revision 10;
   - queue_revision 0;
   - seat_revision 0;
   - remaining quality "unknown" with value 0;
   - remaining unit "".
   And it REFUSES a valid producer document: remaining {"value":null,"unit":"steps","quality":"unknown"}.
   The probes are at /Volumes/ZeoWork/zeocouncil/review-rt469/rt484/probe/probe-fixture.json (61373b12).
For zeo-rt's next fixture: the 141 should also carry these rows. All are one-field changes from `active`:
- Negatives: refusal_count value 4, −1, null and 1.5; unit "attempts"; quality "claimed" and "unknown"; refusal_count null; refusal_count extra key; last_recorded_at after observed_at; progress_revision above seat_revision; queue_revision 0; seat_revision 0; remaining unknown-with-value; remaining empty unit.
- Positive: remaining {"value":null,"unit":"steps","quality":"unknown"}.
Today 54a54b93 would fail 8 of them: the 7 divergences plus the new positive.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeomessenger-54a54b93-consumer-qualification.md
