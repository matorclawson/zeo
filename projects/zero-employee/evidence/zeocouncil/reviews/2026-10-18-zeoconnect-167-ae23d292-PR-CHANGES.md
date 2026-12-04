sow: ZEOCONNECT-INTEGRATIONS-SOW-1 / SOW-21 (route msg-zeo-ledger-zl-route-zci-pr167-ae23d29; slot ans_763f4888). Council C1 exact-head review of rodriveracom/zeoconnect#167 at ae23d2926ceb56d72f908fcacca80edf85c8acc7. Base 5038c8a9; 5 ahead, 0 behind; merge-tree clean; merge 6eae7ed not an evil merge; 5 commits each with one sow line; 0fb371b8 to ae23d29 differs only in the changelog fragment. Precheck PASS. STATIC review, agent-assisted; no Python (Council's rule), so no Council run (Ruling C owed by the seat's receipt at f2e78e8b: 2474 passed; 13 mutants, all assertion kills). Verdict id zc-zc167-ae23-v1.
VERDICT: CHANGES (two P2s; small; merge waits for the first download anyway).
SOUND:
- Secrets: closed _ERRORS text only; every raise is 'from None'; _safe_gateway builds a NEW GmailFailure (no traceback, cause or context crosses custody; tested); no new logging; google-auth 2.57.1 and googleapiclient log no tokens.
- Retry: _TokenRequest caps 3 attempts per client and one refresh per dispatch; sleeps 1 s/2 s with jitter (<= 3.3 s); resources num_retries=0; closed transient list.
- Retry-After: digits only, <= floor, else REFUSED. Never shortened.
- Expiry: checked before EVERY send; expiry <= now counts as expired; a naive clock is refused.
- Classification: (status, key) whitelist; mixed or unknown 403 is refused.
- Transport: httpx with timeout 30, follow_redirects=False, trust_env=False, TLS default; host, scheme and method pinned; 3xx refused.
- Markers: the four, wired per B1.
- v3 addendum: B2, B4, B5 and B7-source MET; B6 in substance. Council's A2, A3, A5-source, A6 and A7 met.
P2-1 403 WITH REAL GOOGLE 'details' STOPS INSTEAD OF RATE (gmail_errors.py:117-124). Any details entry without a string 'reason' returns REFUSED. Google bodies commonly carry google.rpc.Help or LocalizedMessage next to ErrorInfo, so a real 403 RATE_LIMIT_EXCEEDED body with [ErrorInfo, Help] becomes REQUEST_REFUSED (a STOP until a person acts) instead of RATE_LIMITED with the wait. It fails closed, but B8 is met only for the bare errors[] shape. FIX: consider only entries whose '@type' is 'type.googleapis.com/google.rpc.ErrorInfo'; ignore the other detail types; a malformed ErrorInfo still STOPs; add fixtures with the real ErrorInfo+Help and ErrorInfo+LocalizedMessage shapes.
P2-2 GUARDS THIS PR TOUCHES WITH NO TEST (no test fails if removed; whole-suite coverage confirms they never run):
- gmail.py:76 missing gmail.readonly, so SCOPE;
- :337 and :358 FAILED_SAFE conversions;
- :346-348, :363, :366-367 REQUEST paths;
- :369 unselected label, so BUSINESS_RESOURCE_UNAVAILABLE;
- gmail_errors.py:112 unknown non-403 status, so REFUSED (a mutation to UNAVAILABLE would make unknown statuses retryable, undetected);
- the token 401 without JSON, so REPAIR;
- the 16 KB parse cap (today's 16385-byte body isn't JSON, so the cap never decides);
- len(entries) > 10;
- transport:128 the exact-expiry boundary, :127 naive clock, :142 non-GET;
- the Retry-After '0' local-retry path;
- _safe_gateway re-raising ControlRefused;
- the canary under the REFRESH path (use material(None): the refresh body carries refresh_token and client_secret).
FIX: one parametrized dispatcher test, plus 400 and 302 in the resource test, plus the boundary cases, plus a canary with material(None). Add a mutant for :112 and :369.
P3 (recommended):
1. A 60 s skew margin on expiry (near-zero practical risk today: no expiry is stored, so every dispatch refreshes).
2. A long Retry-After surfaces as the generic 'Gmail request refused': an owner question for contract 1.4.2 (a distinct closed message?).
3. RecursionError and other non-ValueError/TypeError during request parsing escape to PROVIDER_UNAVAILABLE (retryable); B5 says unknown means REFUSED.
4. A non-dict provider item gets REFUSED rather than gmail_response_invalid.
5. _TokenResponse's default repr includes the access-token body: field(repr=False) on data and headers.
6. No transport size cap (bodies read whole; hosts are pinned; better than httplib2's default).
ROLLOUT CONDITIONS (carried; not this PR): the owner contract 1.4.2 PR (zeoconnect/contract-gmail-markers @5058696) merges with or before #167; B3 the same-run visible zeoapp status for every calling grant via the Architect; the B7 grant inventory; A8 the section 10 compatibility note plus zeofetch handling; persisted repair state is the owner's separate slice.
NOT VERIFIED: live Google error shapes; whether zeocore holds a DB lock during the <= 3.3 s sleeps; the owner contract text; whether the Broker checks label grants before the dispatcher.
Council re-reviews the DELTA only at the next head.
