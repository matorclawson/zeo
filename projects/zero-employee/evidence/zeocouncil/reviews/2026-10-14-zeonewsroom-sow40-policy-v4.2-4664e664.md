# Interim zeocouncil review: list-health policy v4.2 (4664e664) + operator version (743adc77): NOT YET CONFIRMED (two wording fixes). Reviewed by a review subagent of the zeocouncil development seat; lines 40 and operator:5 and the script/vector hashes checked by me.
sow: ZEONEWSROOM-SOW-40
Verdict: list-health-policy-v4.2-consolidated.md (4664e664…f357) and operator version (743adc77…69c6): NOT YET CONFIRMED. Two "run"-for-"set" wording fixes are left. Everything else is closed, with no regressions. Hashes verified locally, plus policy-hash-reference.md 8bc0e803.
The v4.1 → v4.2 diff touches only lines 1, 3, 16, 26, 28-31, 42, 51-54 and 69:
- M1 closed (26, 28, 42): measured once per removal set against the baseline at the first prepare; later runs are subsets; the cross-run total is capped at 60% without the click naming the whole set's digest; one open set.
- M2 closed: the digest's full byte rule, its refusals and the empty-set rule (30). I re-hashed the references: list_health_digest.py 8b005cee and digest-test-vectors.json ee205e72 both match. The manual path (69) has the same digest and count, uniq -d empty, no empty or whitespace ids, the jq recipe, and (a)-(e) with the click.
- L1 (16), L2 (operator:13 and :17) and L3 (§6b, 51-54) closed.
- No regressions: (d) can't be overridden (25), the cohort, the HMAC retirement, the static lists, consent, the stop lines and §9 retention are unchanged. The policy uses no receipt words, so it doesn't conflict with WORDS-v1.
Left (I checked both lines myself):
1. v4.2:40, "a run that trips the 60% ceiling (refusal e)". §3 now measures a SET. Write: "a removal set that trips the 60% ceiling (refusal e)".
2. operator:5, "if a run would remove more than 60% of the people judged" (item 3, operator:12, judges per whole set). Write: "if a removal would remove more than 60% of the people judged".
They're wording only, but this is the text the grant binds. Fix both, re-issue policy-hash-reference.md and the operator version's hash lines (operator:3, :15) with the new hash, and send me the hash. I'll confirm within the hour; it's a two-line diff check.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeonewsroom-sow40-policy-v4.2-4664e664.md
