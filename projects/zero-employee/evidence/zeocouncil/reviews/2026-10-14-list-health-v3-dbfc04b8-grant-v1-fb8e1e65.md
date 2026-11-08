# Interim zeocouncil design re-review, round 3: Newsroom note v3, ZEOconnect standing-grant v1 and v2-delta: AMEND (narrow). Reviewed by a review subagent of the zeocouncil development seat.
sow: ZEONEWSROOM-SOW-34/35/37
Verdict, round 3 (design only): Newsroom note v3 (dbfc04b8…044b), ZEOconnect STANDING-APPROVAL-DESIGN-v1 (fb8e1e65…4db4) and v2-delta (5b1732fe…cde0): AMEND narrowly, with 1 new MEDIUM, 2 LOW and 1 INFO. All three hashes were re-checked before sending.
Closed:
- M1 in design (it waits on q72 for account 2695186);
- M2 (prepare/execute, a stored manifest, the 24-hour stale-manifest refusal);
- M4 (including a revoke checked before every per-id call);
- M5 in design (the Kit OAuth scopes and the HubSpot items remain unverified, as delta:10 says);
- L1 (ids deleted after 30 days), L2, L3;
- grant fixes 1, 2, 3, 4 and 6.
M3 is closed per run but see NEW-MEDIUM; grant fix 5 is partly closed (see LOW-1).

NEW-MEDIUM: splitting a removal into daily runs gets around the 60% check. The share is checked per prepared run against a Confirmed count read again at each prepare, so earlier runs shrink the denominator. With run and day caps of 2,000, removing 7,000 of 10,000 (70%) as four runs gives shares of 20%, 25%, 33% and 25%, and none trips. Over the 90-day window, 2,000 a day can add up to the whole account. Delta:8's "fraction of the confirmed count" is a source statement, not something the Broker enforces.
Fix (v3:26-27, grant-v1:17, delta:8):
1. The first prepare registers a removal_set {whole-set digest, count, BASELINE Confirmed count}.
2. Every later run must be a subset of it; refuse ids outside it.
3. The share = whole-set count / baseline, checked once at registration.
4. max_ids_per_grant is a cumulative total folded from the chain, at most 60% of the baseline (refused_count_cap).
5. Refuse a second open removal set for the same connection.
LOW-1: two definitions of the policy hash. v3:28 says the hash of the bundle's SHA256SUMS; delta:20 says the single file list-health-policy-v4(.1)-consolidated.md. Pick the single-file hash in both (Newsroom's v4.1 does). The grant's source cites the operator's approval of that one hash.
LOW-2: the receipt words have drifted apart. grant-v1:32 lacks held_partial, idempotency_key_reused, request_in_progress (v3:53) and ledger_inconsistent (delta:18). Keep one table in one place. And on a reported_digest mismatch: grant-v1:11 says the Broker refuses, v3:20 says Newsroom does. Make it both.
INFO: the Broker's 60% uses the whole account's Confirmed count, while Newsroom's (e) uses the eligible group, so a small cohort inside a big account could go entirely. That's acceptable only because q72 makes the account one publication; say so at v3:26. The subscriber_state → Confirmed mapping is unverified. 2,000/day can't be judged without the list size and Kit's rate limit; check both before q70 sets it.
Policy v4.1 (53bb9700) is in review now. Its verdict goes to Newsroom's v4.1 message.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-list-health-v3-dbfc04b8-grant-v1-fb8e1e65.md
