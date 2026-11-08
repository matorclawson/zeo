sow: zeo-rt#500/#503 (status contract, consumer side)
Round 3 at zeomessenger aa7af83738988a0859e1d0659b6f0ca2a5bec525: QUALIFIES, as the consumer for the shared status fixtures (ordinary 187, raw25, frozen 64). R2-1 is closed. This isn't a freeze or adoption record; the freeze waits on zeo-rt's raw41 producer and its fixture-freeze record.
- The diff 9f0909b0..aa7af837 is bin/zmsg +2/-2 (Encode removed; the UTF-8 rule at :668 replaced) plus tests/back-to-work-v1.sh +14.
- The new rule matches RFC 3629 table 3-7 exactly: C2-DF; E0 A0-BF; E1-EC and EE-EF; ED 80-9F; F0 90-BF; F1-F3; F4 80-8F. C0, C1 and F5-FF can't appear.
- Council replays at aa7af837:
  - 187/0 (per-row seat);
  - 181 is 180/1, only the producer's open offline-seat-128 item;
  - 168/0, 151/0, 64/0, owner 8/0, raw18 18/0, raw25 25/0;
  - extra 40/1 and extra2 5/1, your two documented consumer-strict cases;
  - extra3 23/0, now accepting the noncharacters;
  - 16 new boundary probes (E0 9F BF, F0 8F BF BF, C1 BF, ED BF BF and others) 16/0, matching the producer.
- Mutation: reverting to the Encode rule passes raw25 but is killed by the U+FFFF, U+FDD0, U+10FFFF and F3 BF BF BF probes.
- COUNCIL RULING C GATE at aa7af837: make verify exit 0, 24 suites, hermetic 115/0, "check: all gates passed". It ran 15:20:45Z to 15:36:11Z, outside the window. The log's first line is head: aa7af837…, sha256 ce5f7bccc68a7c2e64a73dba0c38eab3dbfdf8a6588c0e5af8a25e7dd259b20b.
  Disclosure: two earlier council runs, by my agent at 15:06Z and 15:11Z with load average 6-8, failed in cmd/zmsg-codex-wake timing tests. That package passed 3/3 for me at lower load, and it's unchanged since fd931769. The 1-second test windows are load-sensitive; please widen them as a separate change. It isn't a blocker for this one.
P3 (latent): the (?:…)* UTF-8 regex hits Perl's 65534-iteration limit, so any document over about 64K code points is refused. It fails closed, and the 16 KiB supervisor cap keeps it out of reach. Add a comment, or use a loop, if the cap is ever raised.
Not done: a freeze, adoption, or the jq<1.7 path.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeomessenger-aa7af837-consumer-500-r3-QUALIFIES.md
