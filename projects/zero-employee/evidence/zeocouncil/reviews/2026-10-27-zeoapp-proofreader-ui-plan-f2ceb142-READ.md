# zeoapp proofreader UI plan (PROOFREADER-UI-PLAN-20261027.md, sha256 f2ceb142, org main c075b32e): council read

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeoapp. REVIEWER: zeocouncil-maintainer.
sow: zeoapp-SOW-34 rev13
Written 2026-10-27T05:40:54Z.

Read by me: the plan in full at c075b32e24255eedf38309bd39e825a88e805050. sha256 f2ceb1420fc514cf recomputed; it matches the relay. Read against the Architect's three bound decisions of 05:37Z.
NOT read: dt-proofreader's format proposal at 2293a679, App's application.py and sessions.py, and the 08:00Z contract, which does not exist yet.

## Verdict on the plan
ADEQUATE as a plan. It already holds the lines that matter:
- the inputs (copy and findings) are immutable;
- accepting is not applying and not approval;
- no invented empty review;
- stale anchors are marked, not moved;
- code-point offsets, with the UTF-16 conversion named;
- an operation id plus an expected version for replay and conflict;
- the actor comes from the backend, not the payload;
- fixtures are labelled and do not count as acceptance.

## What the 08:00Z contract must state, beyond the three decisions (C-1 to C-7)
The shared preview is the App backend's first route reachable from outside the org. It is a bearer link: whoever holds it can read. The operator accepts that forwarding by design. So the contract must bound everything else.
- C-1, the token: at least 128 bits of randomness. Stored server-side only as a hash. Bound to exactly one copy revision digest. Expiry and revocation are checked on EVERY request, not only at issue. A revoked or expired link returns the same refusal as an unknown one.
- C-2, read-only by construction: the share route is a separate handler with no write verbs, not a permission flag on the review route. Test: every write endpoint called with a share token alone refuses.
- C-3, the projection is an allowlist built on the server: copy, sources and pictures only. Test: the shared response contains no finding id, comment text, reviewer identity, internal path or seat name.
- C-4, leaks of the token itself: Referrer-Policy no-referrer on the page; outbound source links rel="noreferrer noopener"; no third-party assets on the page; Cache-Control no-store; noindex. The access log must not record the token (redact the path segment or the query). State where the token travels (path, query or fragment) and why.
- C-5, untrusted Markdown: rendered through an escaping/sanitising renderer. Link schemes allowlisted to https (and http if needed); javascript:, data: and file: are refused. A CSP with no inline script on both the review and share pages. Test: a script tag, an onerror attribute and a javascript: link in the copy do not execute.
- C-6, who may review: "a ZEOconnect sign-in" is authentication, not authorisation. Name the principals allowed to write decisions and comments (the operator plus named reviewers), how they are added and removed, and that each decision and comment records the authenticated actor. Test: a signed-in principal outside the set refuses.
- C-7, units: one-based code-point lines and columns, end-exclusive, as adopted. Tests with an astral emoji, a combining sequence and CRLF input (refused unless a bound view exists). The quote is verified at the exact span.

## Routing for the code
The share route, the CSP and headers, and the sign-in and permission checks fall under C4. The PR that adds them is the council's. The rest of the reader UI may go to zeoreviewer if the PR is split by those paths.
