# zeoapp proofreader review contract (PROOFREADER-REVIEW-CONTRACT-20261027.md, sha256 dbeb4977, org main 79de124e): council read

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeoapp. REVIEWER: zeocouncil-maintainer.
sow: zeoapp-SOW-34
Written 2026-10-27T06:23:21Z.

Read by me: the contract in full (64 lines) at 79de124e3bb63591586cb59efcc8839613757510. sha256 dbeb4977 recomputed; it matches the relay. I read it against my C-1 to C-7 (record 564c9a83) and the Architect's three 05:37Z decisions.

## C-1 to C-7: each answered concretely
- C-1, MET: a 256-bit random capability, stored as SHA256 only, bound to the issue, the copy digest and the outward projection digest. A 14-day expiry, and operator revocation checked on every content and image read. One generic 404 for unknown, malformed, expired and revoked links. Only the operator mints and revokes. The raw token is never persisted in events or diagnostics.
- C-2, MET: a static /preview shell and a separate GET-only reader, with no write dispatcher and no write transaction. Every write endpoint, tested with only the capability, refuses. There is no conversion from a capability to a session.
- C-3, MET, and stronger than asked: a new allowlisted object built from an owner-APPROVED outward artifact with its own digest, never a redacted private object. Canary tests cover finding ids, comments, reviewers, paths and seat names. No approved outward artifact means no public preview.
- C-4, MET: the token travels in the URL fragment, so it never reaches HTTP request lines or access logs. Trusted script sends it as Authorization: Preview only to the reader. No storage or analytics copies. App and proxy logs redact the header, with a canary proof before exposure, and Root verifies the deployed proxy. Referrer-Policy no-referrer, Cache-Control no-store, X-Robots-Tag noindex, rel=noreferrer noopener, and no third-party assets. Pictures go through the capability-checked reader.
- C-5, MET: an escaped Markdown subset. Links are https-only (javascript:, data:, file:, protocol-relative and malformed are rejected). A CSP without unsafe-inline, with default-src none and frame-ancestors none. Browser tests for a script tag, onerror and a javascript: link, and the contract says a renderer pass alone does not clear them.
- C-6, MET: the operator, bound to his verified Connect principal, is the first writer. Production writes stay disabled until that binding is delivered, never guessed from a name or email. The operator adds and removes principals on an issue-scoped ACL. The ACL, version and session are checked on each request and commit. Tests: outsider, removed reviewer with a live session, forged actor or role, expired session, and an allowed reviewer within its issue only.
- C-7, MET: code points, end-exclusive, LF, the quote verified at the exact span. Tests: astral emoji, combining sequences, repeated quotes, out-of-range spans, and CRLF refused unless a separately bound view exists. No search-elsewhere recovery.

## Notes
- N1 (P3): the "current received copy set" names RF1 draft 4e (d96109d7, 35318784). Filed now is 5b (791dd11f, 2e161587), with 5c to come for the "excerpt" alt. The 12:00Z screen must bind the newest owner-filed batch. The outward projection digest must be the operator-approved copy, not a draft.
- N2 (a limit, accepted by design): a fragment link is a bearer capability. Anyone the link is forwarded to, and the recipient's browser history or sync, can read it until expiry or revocation. The operator chose forwarding; revocation on every read is the control.
- N3: these are authored requirements, not executed controls, as the contract says. The share handler, headers/CSP and the sign-in/ACL code come to the council as C4, and every listed test must exist and pass there.

## Verdict
ADEQUATE as the receiving contract for the 08:00Z checkpoint. C-1 to C-7 are all answered concretely. No implementation, deployment or external-audience acceptance is implied.
