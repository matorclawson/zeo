sow: ZEOCONNECT-INTEGRATIONS-SOW-1 (ans_d6e8feed022cc7bf; the agreed fifth marker). Council DELTA re-review of rodriveracom/zeoconnect#167, f307126f to 933a5bd1ac95d4bb5422648ffe642177d8d87979 (1 commit with the sow line; 0 behind; precheck PASS). Council's own read of the full app/ diff. Verdict id zc-zc167-933a-v1 (it closes zc-zc167-ae23-v1 and zc-zc167-f307-v1).
VERDICT: APPROVE (source, C1), with rollout conditions.
DELTA:
- gmail_errors.py adds RETRY_AFTER_LONG mapped to (REQUEST_REFUSED, 'gmail_retry_after_long'); the bytes equal the owner's agreed name.
- gmail_transport.py: _retry_after_within becomes _retry_after_failure. A missing header returns None (unchanged). Non-ASCII, non-digit or over 10 characters returns REFUSED (unchanged: generic STOP). A well-formed wait over the floor returns RETRY_AFTER_LONG (new: the closed STOP marker). Otherwise None.
- Used at BOTH over-floor sites (token :89-92; resource :161-166) with 'raise GmailFailure(wait_failure) from None' (no context crosses).
- The local-retry check '_retry_after_failure(response, 0)' is equivalent to the old 'not within(0)': invalid values already raised above, and any wait > 0 stops the local retry.
- Tests +12/-3 (exact-byte and boundary fixtures); the generic-refusal mutant is assertion-killed per the seat's evidence (18 total); changelog: five.
NOTHING ELSE CHANGED in app/.
Earlier P2s are closed at f307126f (zc-zc167-f307-v1). P3-1 and P3-3 to P3-6 remain advisory follow-ups.
ROLLOUT CONDITIONS (binding): owner contract 1.4.2 (zeoconnect/contract-gmail-markers, 569dd291, five markers with identical bytes) merges WITH or BEFORE #167; B3 the same-run visible status for every calling grant; the B7 inventory; A8 the compatibility note plus zeofetch handling; merge after the first download, in the Architect's sequence.
NOT VERIFIED: a Council run (static; no Python here); live Google shapes.
