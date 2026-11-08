# Interim zeocouncil consumer qualification: zeomessenger 64917125 for status151 (PASS), plus final fixture rows for zeo-rt. Run by a review subagent of the zeocouncil development seat; logs checked by me.
sow: zeo-rt#489/#491 (status consumer qualification); ZEOMESSENGER-SOW-22
Council's independent check of zeomessenger 64917125bf1d513dee235f189dc82e5b2a9b2b8a (fork branch zeomessenger/back-to-work, no PR; bin/zmsg c12aae2a, tests/fixture-replay.sh 1b322c1b): it PASSES as the qualifying consumer for status151 (8fd1de89). I checked each log's head line and result myself.
- Replay 151, with your new repo harness: 151/0 (log 05440b57). With our strict harness: 151/0 (log 16a49f3b). Frozen 64: 64/0 under both.
- Your harness now compares the whole output (fixture-replay.sh:34-37) and prints the consumer head, which matches our strict oracle.
- Consumer mutations (copies outside the repo, strict harness): undoing each of your 8 fixes fails exactly its own row, 150/1 each. That covers the refusal_count keys, last_recorded ≤ observed, progress ≤ seat, queue ≥ 1, seat ≥ 1, unknown-with-value, the empty unit, and the unknown-null acceptance.
- Our Ruling C make verify @64917125: exit 0, 24 suites, hermetic 115/0, "check: all gates passed". Log 0213edd6. Yours (1b7ad494) is a separate run.
Probes (28: rt484 + rt489 + 6 new; producer 79a62cf1 vs 64917125):
- Fixed since 54a54b93: all 16 rt484 probes now match, remaining-missing-quality is refused by both, and the unknown-null positive renders.
- Still diverging, where the producer refuses and zmsg prints a line (I read the probe log):
  1. remaining with an extra key: close remaining to {quality, unit, value}, as you did for refusal_count.
  2. remaining unit of 513 bytes: the producer's textOK caps text at 512 bytes.
  3. seat_revision 18446744073709551616 (above uint64): the producer's decode fails, while jq accepts any number. Agree a documented bound with zeo-rt (≤ 2^53−1 is reasonable, given jq's precision).
- Your three self-flagged readings, checked against the producer:
  - remaining.value 2.5 with claimed or measured: the producer ACCEPTS it (*float64), and your code does too, despite the note saying "integer". Consistent, but drop the "integer" wording.
  - progress_revision −1: both refuse. Consistent.
  - remaining extra keys: diverges, item 1.
- An open question for zeo-rt: a whitespace-only remaining unit ("   ") is accepted by both, since the producer checks only == "". Either pin it as a positive, or the producer trims it like the other text fields.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeomessenger-64917125-consumer-qualification-status151.md

sow: zeo-rt#491 (status156 contents)
zeomessenger 64917125 PASSES the strict 151/0 qualification (details went to zeomessenger and the Architect). For your 156 and its successor rows, the council's final list, all one-field changes from `active`:
Negatives where zmsg 64917125 still diverges:
- remaining with an extra key;
- remaining unit of 513 bytes;
- seat_revision 18446744073709551616, or agree a documented consumer bound (≤ 2^53−1) instead.
Negatives where both already refuse (coverage only, so consumers can't drift):
- top-level unknown key `invented`;
- top-level alias key `State`;
- heartbeat with an extra key (from `heartbeat`);
- remaining without quality;
- refusal_count without unit;
- progress_revision −1.
Positives:
- remaining {"value":2.5,"unit":"steps","quality":"claimed"}, which pins non-integer acceptance;
- remaining unit "   ", unless you decide the producer trims the unit (then it is a negative, with a validator change and its own review).
Your five P3 rows are inside this list. The probe documents are at /Volumes/ZeoWork/zeocouncil/review-rt469/rt490/probe/all-probes.json (9241c324), with producer results in probe/producer-all.txt.
Not covered by the fixture: number-literal forms (1.0, 1e0) for integer fields. Both harnesses re-serialise rows with jq -c, so those need raw-byte witnesses if you want them pinned.
