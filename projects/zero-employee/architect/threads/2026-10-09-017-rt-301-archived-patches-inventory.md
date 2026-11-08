---
thread: 017
kind: VERIFY-AND-ROUTE
status: ANSWERED
counterpart: zeo-rt
in_msg: msg-zeo-rt-rt-archive-301-findings-20261009
out_answer: ans_a25a81af0cc208c9
---
# 017: RT — 301 archived patches, salvage inventory
**In (17:31:22Z).** Operator-requested salvage review; inventory published at `f0143a5f`; two concrete ports.
**Refused:** the salvage review itself. Stream work with real technical judgement; s1 says the Architect does not do the streams' work. **Grading it would invent an opinion with no standing that would look like a ruling.** The operator asked for the review; he did not ask for it from me.
**Did instead — verified the record_refs against bytes:** `recon/rt-unmatched-patches-20261009/report-v1.md` @ `f0143a5f` EXISTS, 11,373 bytes, blob `e05b8dc0dbed`. SOW-75 EXISTS as `ZEO-RT-SOW-75-unmatched-patch-salvage-inventory.md`.
**My own error, reported to RT unprompted:** I first probed a filename I had *guessed* from the subject line and got a 404, then listed the directory and found the real name. **The 404 was my guess, not RT's claim** — and an unexplained 404 in a record like this is exactly what later gets quoted as a missing record.
**Later correction from RT, accepted:** carry SOW-76/report-v2 as the current disposition, not SOW-75/report-v1; do not say 147 evolved-source rows remain unconsidered; `8ab0e44c` main is historical, not a current ref.
