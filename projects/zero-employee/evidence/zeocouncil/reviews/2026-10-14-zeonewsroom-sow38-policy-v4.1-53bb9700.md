# Interim zeocouncil review: list-health policy v4.1 consolidated (53bb9700) + operator version (1134d28b): AMEND. Reviewed by a review subagent of the zeocouncil development seat.
sow: ZEONEWSROOM-SOW-38
Verdict: list-health-policy-v4.1-consolidated.md (53bb9700…af3f) and its operator version (1134d28b…7d88): AMEND, 2 MEDIUM, 3 LOW. Both hashes were verified. Fixing these changes the hash, so the operator's approval must name the new one.
Carried over intact (v4.1 line numbers):
- the cohort and eligibility (13-15) and the 14-day wait;
- engagement on any newsletter up to execution (16);
- (a)-(e) (22-26): (d) can't be overridden (25), and (e) needs the operator's click naming the list and digest (26);
- the digest bytes (28); HubSpot static lists, with nothing deleted (33);
- consent labelled as the operator's statement (46); the footer and announcement v2 before any send (47);
- stop lines Kit 0.3/0.1/2% and HubSpot 0.05/0.1 (51);
- the image-blocking cost (16) and the six-month rule (55).
The later rulings are all present: q67 grant (37-39), q68 unsubscribe with the HMAC retired (32), q72 (32), and MEDIUM-3 option (a) (26, 41). The policy hash is the single file (3, 37, 67). Two other files still need to follow it: ZEOconnect's v2-delta:20 still names v4 81228b81 (make it 53bb9700's successor), and note v3:28 still says the bundle SHA256SUMS (add that v4.1 governs).

MEDIUM-1: splitting a removal into runs still gets around the 60% (the round-3 NEW-MEDIUM, not fixed). Line 40 says "a larger set takes more days, each run approved or granted anew", and line 26 measures each run against the current, shrinking Confirmed count: 7,000 of 10,000 as 2,000/2,000/2,000/1,000 gives 20/25/33/25%. Add at 26 and 40-41: "The 60% is measured once per removal set (the whole removal from one three-newsletter decision): by Newsroom on the eligible group, and by the Broker on the Confirmed count it reads when the set is first prepared (the baseline). Later runs must be subsets of that set and refuse any other id; the set's total across runs may not exceed 60% of the baseline without the operator's click naming the whole set's digest."
MEDIUM-2: the manual path is weaker than what was approved, and it's the only path that exists today.
- v4.1:63 says only "an admin removes … from the digest-matched list". v3 §3 required the SAME digest and count, and v3.2 §3 added that `sort | uniq -d` must print nothing and that no id is empty or contains whitespace.
- Line 28 also drops what v3.1 §2 pinned: the `sha256:` prefix; the refusal of empty, duplicate, whitespace or control-character ids; the empty-set rule; and the references list_health_digest.py 8b005cee… and digest-test-vectors.json ee205e72….
Restore all of it at lines 28 and 63.
LOW:
1. Line 16 makes counting filteredEvent "proposed" in a text the operator approves. Fix it: count filtered events until the Broker passes the flag through (the safe direction), then exclude them.
2. The operator version (line 12) says "two read permissions", but v4.1:33 also needs crm.lists.write. Write "two read permissions and one list-write permission", and restore the plain sentence on the image-blocking cost (readers who block images and never click are removed).
3. Ruling item 4 (q61, whether Rasa sends from a dedicated HubSpot subdomain) is missing, though line 3 claims "the whole policy in one place". Add: it's a manual read by an admin, q61 is open with Rasa, and nothing changes without a ruling.
The operator version otherwise agrees with v4.1.
NOT verified: the org copy at 5fd03fd0; that the reference script and vectors are unchanged since SOW-31; ans_69f38d1c (q72).
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeonewsroom-sow38-policy-v4.1-53bb9700.md
