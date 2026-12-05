# Web App session lifetime

Identity-only Python App sessions persist for at least 30 days from successful
authenticated activity. Private row and cleanup-index renewal writes occur at
most once per hour per session. A one-hour runway makes the stored deadline
30 days plus one hour at creation/renewal, leaving at least 30 days throughout
the interval. The Secure, HttpOnly, SameSite=Lax, Path=/ `__Host-zeo_session`
cookie Max-Age matches that stored deadline (2592000 through 2595600 seconds).
Login attempts still expire in five minutes.

Legacy ready rows without a local deadline are checked against the earlier of
their original session and token expiries before upgrade. Expired legacy rows
are deleted with their index entry and require fresh sign-in. Deleted, revoked,
failed and uncertain rows are never revived. A valid legacy row upgrades once;
subsequent requests in the same hour do not rewrite its durable row/index.

Connect response validation is unchanged. Wire token expiry is retained and
never extended or used as fresh wire authority. Identity-only App sessions make
no Connect calls after exchange and receive no refresh credential. Delegated
action sessions keep their existing refresh, browser-cookie and wire semantics.
Logout retains same-origin/CSRF checks and deletes row/index; explicit local
revocation refuses on the next request, including after restart.

Source basis: zeoapp-SOW-34 rev15; Architect session-30-days and PR160 Council
changes rulings of 10 November. This repair is based on merged main10efd7cb.
Synthetic tests do not establish installation or attended acceptance. Do502 is
unchanged; review, qualification and authorised release remain separate stages.
