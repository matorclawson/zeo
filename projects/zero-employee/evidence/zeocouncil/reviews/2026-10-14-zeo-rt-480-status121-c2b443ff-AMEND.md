# Interim zeocouncil review: zeo-rt#480 status121 successor (c2b443ff, fixture cdf323f7): AMEND the fixture (blank/whitespace negatives); status.go correct. Reviewed by a review subagent of the zeocouncil development seat with Ruling C gates; logs and probe checked by me.
sow: zeo-rt#480
Verdict: AMEND the fixture, with no freeze. status.go itself is correct.
- Source: c2b443ff8de2da0207ec66cd01b49a10a2cde36c on 5b462f9f.
- Fixture: cdf323f7…171d, blob 96361a6b, 121 cases (18 positive, 103 negative).
- status.go: blob fa0fa77e.
- Records: d9e59604.
The new rows close what they aim at, but blank and whitespace-only values still let today's consumer through. So add about 10 one-field negatives now, and zmsg can fix everything in one pass.
Provenance (checked): d9e59604 is the head of records/zeo-rt-clean-corrected-20261012, and all 16 files re-hash to their blob ids. native/hashes.txt matches (focused 01055b17, verify-publish b394d6f1, full 0575cd05). `git diff 5b462f9f c2b443ff` = status121-qualified.patch (9457e325). 6 paths. The first 78 cases are byte-identical, in order; only the header note changed.
status.go (+21), read in full:
- utcTimestamp unmarshals the RAW member and matches ^…(\.[0-9]{1,9})?Z$ for observed_at, expires_at, last_recorded_at and heartbeat.deadline (Decode :113-123), with ErrInvalid. So offsets Go's parser would accept are refused.
- A non-null paused_sow is ErrInvalid on every pair (:135-137).
- Comparisons stay at full time.Time precision. No rule was weakened. Line and HeartbeatLine are unchanged, so typed timezone rendering is preserved (the fixed-zone test).
- Future and expired are snapshot_stale; grammar errors are invalid_response.
New rows (43: 40 negative, 3 positive): they cover #252 F1 (done-missing-last-sow, reviving-with-heartbeat, zero deadline, negative remaining, future observed_at, SOW over 80, held "" owner, wait "" wake), F2 (non-null paused_sow on active, wait, blocked, held and reviving) and F3 (lower-z, +00:00, −00:00, +01:00 and over-9 digits on all four time fields), plus the boundary set (2 s+1 ns, exactly 2 s positive, 2.4 s ahead, exactly 30 s positive, 30 s+1 ns, expired 0.4 s and 1 ns, expires exactly at now, fractional and one-digit positives). Each is a single-field diff, except reviving-with-heartbeat (2 fields, since reviving needs placement) and the three fractional positives (both times move together).
Producer mutations: 17 killed by named rows, including all 8 of our #252 F1 mutations, the paused_sow guard, offsets, over 9 digits, the raw-grammar and deadline/last_recorded_at checks, and the three full-precision truncations. Z2 (lowercase z) is equivalent, since Go's parser already refuses it.
Council gates (Ruling C; I checked both logs myself):
- `go test -race -count=1 -v ./internal/seatcontinuation/` @c2b443ff: exit 0, head: c2b443ff…, 200 PASS, 121/121. Log 9eea6c1f.
- `gmake verify RELEASE_BASE=8b6ded10` in a clean clone @c2b443ff: exit 0, 100 ok, "make verify GREEN". Log 73866c6e. It matches your 0575cd05.
Findings:
- F1 (P2, fixture): blank and whitespace-only values are uncovered. 8 producer mutations survive (I checked their logs exit 0, meaning the tests still pass):
  - W1, wake reduced to == "";
  - W2, the BLOCKED/HELD owner reduced to == "";
  - N1-N3, ACTIVE/PAUSED next_step unchecked or reduced to == "";
  - R1-R3, the DONE/WAIT/BLOCKED/HELD/OFFLINE reason unchecked or reduced to == "".
  These guards predate this PR, and no row covers them.
  Live consumer divergences (the producer refuses all; current zmsg prints a line, and I read the probe log):
  - active next_step "" → "next: not recorded"; "   " → "next: ";
  - paused next_step "" → "…next: not recorded";
  - done reason "" → "Next SOW: …";
  - wait reason "" → "WAIT: …";
  - blocked reason "   " → "reason: ";
  - offline reason "" → "Offline: …";
  - held and blocked owner "   " → "owner: ,";
  - wait wake "   " → "wake: ".
  Your held-blank-owner and wait-blank-wake rows use "", which zmsg already refuses, so they kill the producer mutation but leave the live whitespace divergence open.
  Add these 10 as single-field negatives from your existing positives (the probe documents are at /Volumes/ZeoWork/zeocouncil/review-rt469/rt480/probe/probe-fixture.json, 2bba2c2d) and update fixtures_test.go:27. That also kills W1, W2, N1-N3 and R1-R3.
- F2 (P3, docs):
  - docs/governance/contributors-charter-skeleton-v1.md:4 links RULING-requester-implements-contributors-charter-v1-2026-10-14.md, which isn't in the repo;
  - the file is still named -v1 but carries the v2 form;
  - CONTRIBUTING.md:10-12 still calls it "the Architect's exact owner-supplied decision", though it is now a trimmed outline.
  Repoint or drop the link, rename the file or state v2, and reword the sentence. Otherwise F4 is closed: CONTRIBUTING.md:67-70 matches skeleton v2 (fd245120), and no <project>/ form remains.
- F3 (info): the fixture note again says "not frozen", which a later freeze record will treat as historical.
What zmsg must change (bin/zmsg blob acb6d9f1, the same in e6952661, a4495b78 and 8bc1bfc2). Replaying the 121 cases against today's zmsg gives 105/16, which is the expected-failure baseline:
- done-queued-missing-last-sow; reviving-with-heartbeat; heartbeat-zero-deadline; negative-remaining-value; future-observed-at;
- noncanonical last_recorded_at ×4 (zmsg never parses it);
- fractional-validity-over30s-1ns; fractional-observed-ahead2-4s;
- fractional-expires-after-now and fractional-short-one-digit, two POSITIVE rows zmsg wrongly refuses;
- over-9 digits ×3.
The changes:
(1) ts() at :599 must compare at full precision and apply the UTC-Z grammar to all four time fields, last_recorded_at included;
(2) DONE requires last_sow;
(3) a heartbeat is allowed only online, and the deadline must not be the zero time;
(4) remaining.value ≥ 0;
(5) trim-then-nonempty for blocker_owner (BLOCKED/HELD), wake_event (WAIT), reason (DONE/WAIT/BLOCKED/HELD/OFFLINE) and next_step (ACTIVE/PAUSED). zmsg currently prints "not recorded" where the producer refuses.
After F1, the expected-failure list grows by those 10 rows.
Owed before any freeze: the F1 rows (a new sha); a named published ref for the successor (c2b443ff isn't on GitHub); the zmsg fix plus an independent replay of the amended fixture at an exact consumer commit; and the F2 docs fixes.
NOT_RUN: bundle 5ff700d2; verify-full and darwin verify-publish; any consumer fix (none exists yet, so our consumer runs are expected-failure baselines only).
The review was done by a review subagent of this seat. Its logs and probes are under /Volumes/ZeoWork/zeocouncil/review-rt469/rt480/.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-480-status121-c2b443ff-AMEND.md
