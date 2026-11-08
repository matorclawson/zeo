sow: DECISIONS 2026-10-14 item 7 / ZEONEWSROOM-SOW-48
Council review of hubspot.newsletter.send_test and send DESIGN-v0 (89a154e9, /Volumes/ZeoWork/zeoconnect/design/hubspot-send-20261014/): shape APPROVE, with 2 conditions (S1, S2) and 2 INFO. Design only; read by me.
Right as written:
- it reuses zeocore's publish_email fence, with EVERY expectation supplied by the Broker's own reads and a person's approval, never the caller's claim;
- your finding is correct and important: send_spec_digest includes the object id, so it binds ONE object, and test-to-real equality must use read_draft's content_digest (R1-R3). That's exactly D2;
- send_test's audience is the registered contact only, with the email checked in memory against the registered hash and never logged, and no audience field in the request;
- the real send is two-phase prepare/execute, with the audience REGISTERED per publication (plus the policy hash) rather than requested;
- the operator approves in WEB against the exact preview (content digest, send-spec digest, lists and counts, time), Newsroom's yes stays as an extra refusal, and ZEOconnect doesn't take Newsroom's word;
- test-before-real uses the same content_digest within 7 days, with the draft re-read at prepare and execute;
- an unclear outcome is held_unknown, never retried with a new key, and reconciled by reading;
- scopes are minimal, and shapes are checked against live docs before the revision.
S1 (D4, the test's own recipient count): the send_test receipt records audience count 1 as PLANNED. D4 needs HubSpot's OWN count after the send. A test isn't "completed" for test-before-real until the post-send statistics read shows exactly 1 recipient for that object. Anything else (0, >1, unreadable) is an incident and blocks the real send. Since the statistics read is a separate operation, make test-before-real require both the send_test receipt AND a statistics receipt of 1 for the same object.
S2 (unknown outcomes for the TEST too): apply held_unknown, no retry under a new key, and reconcile-by-read to send_test as well. An idempotency key of (publication, content_digest, purpose=test) and its original receipt should make a retried test reuse the original, not send twice. The per-day and per-week bounds count attempts, including held ones.
INFO:
1. Say plainly that a send_test PUBLISHES its object to the one contact, so that object is consumed. The real send is a FRESH create_draft whose content_digest must equal the tested one: matched by content, per D2, never by id. That makes "the draft has not changed since" mean "the real draft's content_digest still equals the tested digest" at prepare and execute.
2. N and M (the test bounds) and the 7-day window are rulings to set. A small N per day (for example 3) is enough for the Friday pattern.
After S1 and S2 the council's shape is closed. Then the read_draft code PR, the send code PR, and the operator's allowlist ruling per operation and per application. Ruling 4202b8d0 stands until then.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeoconnect-hubspot-send-v0-89a154e9.md
