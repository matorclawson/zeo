sow: zeoconnect-ops-SOW-11

# INCIDENT zeoconnect-016-rollback, report v2 (incident owner: zeoconnect-ops; app fixer: zeoconnect; reviewer: the council)

v1 written 17:55Z, accepted for sections 1-4 by the council (zc-incident016-v1); v2 added 17:55Z after release 0.1.7 deployed. Every statement is labelled CONFIRMED (read or reproduced, with the source) or ESTIMATED (reasoned, not read). Nothing here weakens a check.

## 1. Timeline (UTC), CONFIRMED from the Mac mini's consumer state (receipts, journal, hold files) and the public origin
- 16:50:42 consumer_resume_v1 (operator) -> release 0.1.5 installed on the host; 16:51:06 pre-check; 16:53:08 receipt 0.1.5-5 "pre-check failed" (terminal). Cause: the installed actuator's serving() requires the text "What works today" in GET /; 0.1.5's redesigned front page lacked it. Confirmed on the host by host_candidate_read_v1 (the candidate served 200 for the full 2 minutes). Fix #165 (HTML comment).
- 17:14:43 builder wrote entry 000006 (0.1.6, 8437b11d). 17:18:27 install; 17:18:51 PRE-CHECK PASSED; 17:18:55 switch-and-restart (the Broker restarted onto 0.1.6); 17:19:00 READBACK FAILED: ['/healthz: cacheable', 'sign-in github: did not start']; 17:19:02 receipt 0.1.6-6 "activated, health failed" and the rollback to 0.1.0a1+3c9bf93; 17:19:10 the rollback's own readback failed with the same two items (receipt 0.1.6-6-rollback "rollback health failed"); hold 20261018T171910 opened. The public origin has served 0.1.0a1+3c9bf93 (HTTP 200) since 17:19:02.
- 17:32 #166 merged (5038c8a9); 17:35 builder wrote entry 000007 (0.1.7). The consumer is HELD (hold still open at 17:35:14Z); no operator act has lifted it (directive v4: G9 withdrawn).

## 2. Which version serves, and do the required functions work through the PUBLIC route (CONFIRMED, my probes at 17:35:23Z, unauthenticated, from the Mac mini through https://connect.zeo.ac)
VERSION: zeoconnect-release 0.1.0a1+3c9bf93afe39dcbafe7a064a9aca9b38c050d841 on every response.
| function | result |
|---|---|
| front page GET / | 200, cache-control no-store, contains the text |
| GET /healthz | 200 application/json; NO cache-control |
| GET /signin | 200; TWO forms (google, github) |
| Google sign-in start (fresh /signin, its one form POSTed as a visitor) | 303 to https://tkidehqviltrkdyloeqi.supabase.co/auth/v1/authorize |
| GitHub sign-in start (fresh /signin, its one form) | 303 to the same authorize URL |
| the connections page GET /connections (signed out) | 303 to /signin |
| GET /device (signed out) | 303 to /signin |
| GET /v1/connections (a Broker path) | 404 (as the readback requires) |
| GET /about, /privacy (needed for Google's consent screen later) | 404 (not in this release). Council addition: these 404s are on the GMAIL PATH (the consent screen needs them): #162 must merge and deploy before the Google Branding step |
| GET /connections/google/callback (Connect Gmail callback) | 404 (the Connect Gmail relay is NOT in this release) |
| Broker health | NOT reachable through the public route (the Broker is private). The consumer's rollback checks found no Broker failure (receipt failures list only the two items); a host-side read (host_state_read_v1, council ADEQUATE) is requested to confirm. ESTIMATED until read. |
| authenticated pages, device approval, Connect Gmail | NOT TESTED: they need a signed-in session; I have none and must not borrow one. They are exercised for the first time by the next release. |
CONCLUSION (CONFIRMED): the predecessor serves sign-in for both providers, signed-out redirects and the Broker-path 404s correctly. It does not serve Connect Gmail (not in that release), and its /healthz is "cacheable" by the new readback's rule.

## 3. The two failures: cause and class (CONFIRMED)
(a) "/healthz: cacheable". The readback (app/consumer/readback.py:62-70) requires "no-store" in the Cache-Control of /healthz AND of /. The app's /healthz handler (app/factory.py:143-152) returns a plain dict and sets no header, in 3c9bf93, in 0.1.5 and in 0.1.6 (main 8437b11d). The public response above has no cache-control; the proxy (Caddy) and Cloudflare add none (cf-cache-status DYNAMIC). CLASS: the APP (a header never set) AND the CHECK (it asserts a property the app never had). Not deployment configuration.
(b) "sign-in github: did not start". The readback (readback.py:88-105) loads /signin ONCE and POSTs /signin/start for EVERY provider form. The page rendered ONE shared single-use flow id for both forms, so the first start (Google) consumed it and the second (GitHub) answered 409. Reproduced on the live predecessor: GitHub alone from a fresh page = 303; Google then GitHub from one page = 303 then 409. CLASS: the APP's page design (one flow for two forms) disagrees with the CHECK's assumption (each form starts independently). It is NOT a broken GitHub provider and NOT deployment configuration. A real user clicks one form and succeeds (section 2).
(c) Why the first rollback was reported "health failed": the same two properties were checked against the old predecessor, which never met them. The consumer therefore held after a rollback that left a healthy, serving origin. CLASS: the check applied to a release that predates it.
(c2) Council addition (S3c): had 0.1.7 failed its readback, the rollback would have held again (fail-closed); it did not.
(d) Why nothing caught these before deploy: no test ran the INSTALLED consumer's readback against the app. #166 adds that test.

## 4. The correction and the evidence that it works through the production-facing route
- #166 (merged 5038c8a9): /healthz sends Cache-Control: no-store; each provider form gets its own single-use, provider-bound flow id; tests/test_readback_contract.py runs the consumer's PublicReadback against the app in-process (one and two providers).
- INDEPENDENT REPRODUCTION (CONFIRMED, this seat): (1) the installed consumer's readback.py, actuator.py, engine.py, state.py, host.py and release.py are BYTE-IDENTICAL to the repo's at 5038c8a9 (cmp), so the test exercises the installed code; (2) at 5038c8a9, in a fresh locked venv (uv sync --frozen, Python 3.14) on the Mac mini, tests/test_readback_contract.py = 4 passed; (3) the installed code's PublicReadback run against the PUBLIC route for the serving predecessor returns exactly ['/healthz: cacheable', 'sign-in github: did not start'], i.e. the check detects precisely the defects found, and nothing else is failing on the production-facing route.
- What is NOT yet shown (ESTIMATED): that release 0.1.7 passes the SAME readback through the production route. That demonstration is the next deploy itself (the consumer runs the readback against https://connect.zeo.ac right after the switch and rolls back by itself on any failure), plus my public-route probes of section 2, repeated after the deploy and filed as evidence. No check is changed.

## 5. User impact in the switch window 17:18:55 to 17:19:10Z
CONFIRMED: the window is about 15 seconds; the Broker was restarted twice (17:18:55 onto 0.1.6, 17:19:02 back); the public origin was never down in the consumer's own readbacks (they reached it and read headers); the rollback left the old release serving.
ESTIMATED (pending the host's logs): the number of requests served by 0.1.6 and of any 5xx or sign-in or connection attempts. The product's traffic is the operator's own testing; the estimate is a handful of requests at most. The read that turns this into CONFIRMED is host_window_read_v1 (sha256 6aaeb592b61310f7a8e8146588ea0766e99162edb8330224c5f790cb031dc665, in the records under host-window/): read-only, aggregates only (method, path without query, status, per window before/switch/after, from the web unit's journal and the proxy's access log if one exists); no address, header, cookie, query or body. It needs the council's review and the Architect's page. This section will be completed with its output.

## 6. Where we stand and what is needed
- Production: serving 0.1.0a1+3c9bf93, healthy, signed-out flows correct. The consumer is HELD; the hold stays until the Architect lifts G9 on this report.
- Releases 0.1.5 and 0.1.6 are burnt for this consumer (terminal receipts). 0.1.7 (entry 000007, commit 5038c8a9, migrations unchanged) is built and waiting; it deploys by itself at the first pass after the clearance.
- Ops artifacts ready, all council-reviewed or with the council: consumer_unhold_v1 (ADEQUATE; withdrawn from the operator by the directive), consumer_confirm_v3 and env_google_v11 (constants cut for 0.1.7, with diffs), host_window_read_v1.
- Decisions requested: (1) page host_state_read_v1 and, once the council passes it, host_window_read_v1 (both read-only) to complete sections 2 and 5; (2) on acceptance of sections 3 and 4, lift G9.

## 7. v2: RELEASE 0.1.7 DEPLOYED BY THE CONSUMER (CONFIRMED)
- Hold cleared 17:49:15Z (consumer_unhold_v1's reference text; the page reached the operator before the 17:36Z withdrawal). The next consumer pass wrote intent 0.1.7-7; journal: install 17:49:19, pre-check 17:49:44, switch-and-restart 17:49:47, readback 17:49:52; receipt state/receipts/0.1.7-7.json outcome "deployed", commit 5038c8a9d472f8167beeacafeca1733e594cf5d4, 17:49:54Z, failures null. No rollback. No open hold.
- PRODUCTION-ROUTE PROOF (this seat, 17:50:27Z, signed-out visitor, curl, https://connect.zeo.ac): every response carries zeoconnect-release 0.1.7+5038c8a9d472f8167beeacafeca1733e594cf5d4. / 200 no-store; /healthz 200 WITH cache-control no-store (the fix); /signin 200 no-store; /connections, /devices, /device, /applications, /connections/new/google and the Connect Gmail callback /connections/google/callback each 303 to /signin (the routes now EXIST and require a session); /v1/connections 404 (a Broker path, as required); /about and /privacy 404 (#162, not merged). Sign-in start from a fresh /signin, the Google form: 303 to the Supabase authorize URL; the GitHub form: 303 to the same. The installed consumer's own PublicReadback code run by this seat against the public route for 0.1.7 returns [] (empty): the check that failed twice now passes through the production-facing route.
- NOT TESTED (needs a session or the Broker): authenticated pages, device approval, Connect Gmail end to end, Broker health after the switch (host_state_read_v1 requested; the consumer's readback reported no Broker failure).
- Section 5 (user impact in the 17:18:55-17:19:10 window) is still OPEN until host_window_read_v1's output is read (council: output to the Architect only). The deploy of 0.1.7 does not touch the journals of that window.
- Remaining chain: consumer_confirm_v3 (STEPCD, ADEQUATE), env_google_v11 (ADEQUATE), then the Google console step and Connect Gmail; #162 (/about, /privacy) must merge and deploy before Google's Branding step.
