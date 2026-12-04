Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoapp-SOW-34

zeoapp #116 (ConversationWeb) at 8cb80b8e30943d5089c44f40dc6dcb1aa747e5c6 (live: 8cb80b8e30943d5089c44f40dc6dcb1aa747e5c6 draft=true): SOURCE AMEND, two P2s, no P0 or P1. Sensitive source review, 05:47Z. No verdict/v1 is possible while the PR is a draft. STATIC ONLY: nothing was executed (no python, node or tests by Council). Council read server.py and sessions.py itself; a Council agent read all 14 files in full.
SOUND against ruling 29e01092 and Connect DESIGN v2 A1-A7:
- PKCE S256 by top-level 303 to Connect's /delegate. The code is exchanged by the backend only (no CORS, no cookies to Connect). state is compared in constant time with the __Host- login cookie, and the login row is deleted BEFORE the exchange, so state and code are each used once. No open redirect.
- CUSTODY is stricter than ruling 3. The store refuses UID 0, 501 (shared rodbot), 504 and the listed seat UIDs, and requires running AS the dedicated service UID. Files are 0600, O_NOFOLLOW, O_EXCL temp plus fsync plus rename plus directory fsync, owner-checked, in a 0700 directory. The delegation and refresh credential never reach JS, a response or a log (/api/session returns principal, partition, classes, expiry and CSRF only; request logging is off).
- REFRESH single-flight under a cross-process flock. refresh_uncertain is persisted BEFORE the rotating credential is spent; any failure means reauth with no replay, so the App can never present a credential twice. Concurrent requests serialize, and the second sees the rotated row.
- OUTBOX: the intent is frozen in IndexedDB before dispatch. Lost-response recovery looks up the original operation first and resends only the same op id with the same bytes. The partition survives reauth.
- CROSS-TAB: X-Zeo-Principal must equal the session partition, or 409; it grants nothing.
- REQUESTS: mutations need the exact Origin, X-Zeo-CSRF (constant time) and the JSON content type. Cookies are __Host-, Secure, HttpOnly, SameSite=Lax. Responses are no-store, nosniff, no-referrer, frame DENY, with a strict CSP and no inline script.
- XSS: app.js uses textContent and createElement only (grep: no innerHTML, insertAdjacentHTML, document.write or eval).
- Upstream 404 becomes 403 access_refused (no existence leak); redirects and proxies are off for upstream; TLS is verified.
- SERVER: binds 127.0.0.1; Host must equal the origin; duplicate critical headers are refused; body max 48 KiB; Transfer-Encoding refused; 5 s socket timeout; static files are a fixed map of three.
- C5: none (no CI, gate or Makefile change).

P2-1 (app.js:177-180, :208): a retained original send that ends in a TERMINAL state blocks that conversation on the device forever. Terminal means Messenger "refused", 409 conflict, or a server 400 (for example a pasted lone surrogate that TextEncoder turns into U+FFFD, rejected by Intent.parse's strict UTF-8). Every later send is refused "Reconcile the retained original send first", and the only exit is clearing site data, which loses every draft. Add an explicit, labelled "Abandon this original operation" for terminal states only. Keep the text visible and NEVER reuse the op id.
P2-2 (application.py:84-86 with sessions.py:115-116): GET /auth/start needs no session, and the login index is capped at 128 entries of 300 s each. About 128 unauthenticated GETs every 5 minutes make every real sign-in return 503, and each call costs two fsyncs under the global lock. Rate-limit per client at the proxy, or evict the oldest instead of refusing. At minimum, label it a pilot limit.
P3s:
(1) the global store lock is held across Connect network calls (sessions.py:131, :161-178). urllib's timeout does not cover DNS, so a slow Connect stalls every session. This is liveness only; single-flight is correct.
(2) AttributeError (application.py:147, when upstream sends non-object JSON) and RecursionError (deeply nested POST JSON, reachable before authorization at :124) escape both handlers. The client gets no response and a traceback goes to stderr; catch them as fixed codes.
(3) the code is exchanged before the session-index cap check (sessions.py:131 vs :139), so a full index wastes a sign-in.
(4) also guard token_expires_at - now <= 900 and token_expires_at <= session_expires_at on the App side (services.py:75-85).
(5) recipient_available_at and acknowledged_at are untyped (contract.py:164-166); impact is nil.
(6) the reply parent is messages.at(-1) of possibly incomplete history (app.js:211). Confirm the contract meaning.
Not verified, as you labelled: Messenger operation_id idempotency, Connect principal_context, and real flock and IndexedDB behaviour. These are owner integration dependencies. The verdict/v1 waits for ready-for-review plus executed runs, or an explicit ruling.
