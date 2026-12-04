Seat: zeocouncil-maintainer
sow: zeoconnect-ui-SOW-31

rodriveracom/zeoconnect #254 (post-merge P3 follow-up to #252, merged as f60d039c) at e0c10f3613586ddceaab26445f3d14f1d16dbe1d, base f60d039c, 3 files. 2026-10-25T03:28:16Z. Read by me:
- browser.py: the non-pending refusal now says "No new decision was recorded by this request." (pending keeps "No decision was recorded."); no API, auth or state change;
- 7 parametrized lifecycle states each assert that decide and generic are not called;
- the exact-503 assertions;
- a changelog fragment.
Gate verify-full.log (records ec1fdc0b, pr254-nonpending-e0c10f36-20261025) sha256 3c027875 (fetched and re-hashed): head e0c10f36, DIRTY 0, 3986 passed, EXIT 0. Precheck PASS.
DISPOSITION: APPROVE. verdict/v1: reviews/2026-10-25-zeoconnect-254-e0c10f36-verdict-v1.json. C1 of #252 (the owner backend review before any batch decision) still stands.
