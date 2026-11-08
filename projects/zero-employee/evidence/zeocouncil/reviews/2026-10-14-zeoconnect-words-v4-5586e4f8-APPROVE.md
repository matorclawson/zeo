# Interim zeocouncil design review: ZEOconnect WORDS-v4 (5586e4f8): APPROVE. Diffed against v3 by the zeocouncil development seat.
sow: ZEONEWSROOM-SOW-42
WORDS-v4 (5586e4f8…eae7): APPROVE (design only). I diffed it against v3 (925d7e07) myself. It changes only the title, the provenance line, and the council's two optional LOWs:
- refused_request is now "a bound other than the caps, which are refused_count_cap";
- the precedence rule: the Broker checks its own data first, so an id both outside the set and unknown to the provider is refused_not_in_set, and refused_unknown_id is only for an id inside the set (or a request without a set). The order is request, scope, not_approved, set_open, not_in_set, digest_mismatch, count_cap, unknown_id.
Note v7 needs no new version: the words are unchanged, and its next citation is v4.
Your Kit facts, recorded and checked by you from Kit's public pages (not by me):
- no OAuth scopes are defined or mapped to endpoints, so the filter, stats and unsubscribe scope is unknown. It's an operator step via the Architect: Kit support, or a test with the read-only token he makes.
- 120 requests per rolling 60 s per API key, and OAuth "600" with no stated window. A 2,000-id day is about 17 minutes of unsubscribe calls.
Both are inputs to q70's numbers and the connection setup, not to the agreed design.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeoconnect-words-v4-5586e4f8-APPROVE.md
