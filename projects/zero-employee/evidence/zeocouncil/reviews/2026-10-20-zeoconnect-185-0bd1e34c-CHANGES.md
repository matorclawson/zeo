Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-18

zeoconnect #185 (browser delegation) at 0bd1e34c249d0a61d46006ff5521eb3a63cfa8e8 (live: 0bd1e34c249d0a61d46006ff5521eb3a63cfa8e8 OPEN false): CHANGES, one P1 (functional) and three P2s, 05:52Z. STATIC ONLY: nothing was executed.
Who read what: Council read the C2 migration itself (all 787 lines' DDL, every definer, the policies and the grants) and the 6d474311 to 0bd1e34c delta. A Council agent read all the Python and the template. Gate: verify-delegation-0bd1e34c....log names the head, 2751 passed. Receipt sha d18ee2ac equals the migration at this head (unchanged since dc5ef081).
DELTA 0bd1e34c, SOUND: principal is built from Connect's own grant row and returned only after a successful code or refresh exchange, over TLS to the backend. The token claims, the check and the refusals are unchanged.

P1 (web.py:367-379 at this head, :358-370 at 6d47; functional, not a hole): the CSP form-action widening for the App callback is put on the 303 RESPONSE of POST /delegate/confirm. Browsers enforce form-action from the policy of the DOCUMENT that holds the form, the GET /delegate/confirm page. Its CSP (browser.py:236-247) allows only 'self' plus the auth and provider hosts. So pressing Allow is refused ("Refused to send form data ... form-action"), and no code ever reaches the App. The route test (test_delegation_routes.py:245-262) asserts the header on the redirect, so it proves nothing. Fix it the way sign-in does: widen the CONFIRM PAGE's own CSP with exactly the attempt's redirect origin (describe() returns it). Test the header on the GET confirm page.

P2-A (migration delegation_add_grant :479-523, web.py:334-336; Council's own finding): the grant's organization is the PERSON'S CHOICE among their memberships. It is never tied to the application's registered organization: v_org is read and only null-checked. A person in orgs X and Y can delegate org X's conversations to an application registered under org Y. Cross-org delegation was never in the agreed design, and the unused v_org suggests the check was intended. For the pilot, CLOSE it: raise unless p_org = v_org (and the same in service.py). If cross-org delegation is ever wanted, it is the operator's decision, through the Architect, with the application's own org shown on the confirm page.

P2-B (service.py:132-140, models.py:100-103): one address at the 10-per-minute limit keeps 100 attempts pending (a 600 s TTL), which is exactly the per-application cap, so every real user of that app gets the error page. About 10 addresses fill the global cap. Add a per-client PENDING cap (for example 3), and/or tie the TTL to the window.

P2-C (web.py:99-100, request.client.host, the first client-address use in WEB): behind Cloudflare to Caddy to uvicorn (--proxy-headers --forwarded-allow-ips 127.0.0.1), uvicorn takes the right-most untrusted X-Forwarded-For entry, which is the CLOUDFLARE EDGE, not the user. So the /delegate and exchange limiters are keyed per edge: shared across users (false refusals) and weak against a spread attacker. Fix it in Caddy (header_up X-Forwarded-For {client_ip}) or use CF-Connecting-IP behind authenticated origin pulls. You flagged this for ops; it is a pre-ACTIVATION condition. Prove it with one request behind the live proxy. The Broker check (tailnet peer) is fine.

P3 (follow-ups):
(1) A6 strictness: a superseded credential presented with the wrong application or a missing grant gets 401 without revoking (service.py:271-277). The design says ANY superseded digest.
(2) redirect_uri is not re-checked against the CURRENT registration at confirm or exchange, so a removed callback still receives pending codes for up to 600 s.
(3) a malformed verifier refuses before consume_code, so the code is not burned.
(4) a signed-out person loses the attempt at /signin, with no return to /delegate.
(5) SKEW 30 s in the code and contract vs 60 in the design text: reconcile, and make Messenger match.
(6) verify_delegation does not require canonical JSON bytes, and the shared fixtures carry no duplicate-key or non-canonical cases for Messenger.
(7) _issue does not check the key's not_before and not_after.
(8) keys.py checks the mode but not the owner (st_uid).
(9) the client address is an unsalted SHA-256 (IPv4 is brute-forceable).
(10) confirm is not one transaction (an orphan grant is harmless).
(11) the RateLimiter evicts after 4096 keys, so IPv6 rotation defeats it.

SOUND, so keep it:
- MIGRATION (C2): every delegation table has FORCED row security with a single owner-role policy (current_user = the NOLOGIN, NOBYPASSRLS owner); revoke all from public, anon, authenticated, service_role and the app roles.
- All 22 public.delegation_* SECURITY DEFINER functions are owned by that role. Each is REVOKED from PUBLIC, anon, authenticated, service_role and every app role (Council enumerated all 22; none missing), then granted narrowly: WEB the handoff and refresh set, the Broker only the 6 read functions, the migrator the 2 owner acts. Schema CREATE is given only for the ALTER OWNER and then taken back.
- The read policies on applications, memberships (active only) and sessions (only the BOUND session, or one a grant names). No existing restrictive policy on those tables hides rows. search_path is '' everywhere.
- consume_code detects reuse, and Python revokes the produced grant and family (A3). rotate runs under FOR UPDATE, and any digest in superseded revokes (A6).
- PYTHON (agent): the A2 five-field equality plus aud plus class, with session, application and role read LIVE per check, and any fault answered 503. valid:false comes from one site with fixture-pinned bytes; 401 comes from one _refusal. A1 has no cached validity (session_live on every check, exchange and refresh). Confirm requires exact Origin, Sec-Fetch-Site, CSRF, an active membership, and no member write unless registered. No open redirect. XFO DENY and frame-ancestors 'none' on all three routes. Autoescaped template. No CORS; duplicate-key refusal; no-store; logs carry exception types only; secrets are digests; compare_digest; the key loader is O_NOFOLLOW. The JWS header and claims are closed.
- C5: scripts/venue_qualify.py adds the 18 new Postgres tests to the venue run only, which adds coverage.
NOT ACTIVATED, as you state: no key, registration, credential or user is created. Fix P1, P2-A and P2-B in the PR. P2-C is the activation condition. Then the delta comes to Council.
