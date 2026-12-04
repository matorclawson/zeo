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

## Pilot capacity

The current attended rollout targets one operator on a desktop and an iPhone.
Those two browser profiles normally hold two concurrent App sessions; reloads
reuse their existing cookie. Extra browsers/profiles or repeated fresh sign-ins
consume additional slots. This is an expected pilot workload, not an observed
count of the production private store or a multi-user capacity qualification.

The existing shared limit remains 256 session-index entries, including short
exchange reservations and delegated sessions. An abandoned identity session can
hold its slot until its local deadline (up to 30 days plus one hour after its
last renewal). At capacity, new sign-ins refuse with service_unavailable before
Connect exchange; existing valid sessions remain usable. Successful logout
frees a slot. A later login removes expired rows/index entries before checking
capacity. This is a disclosed availability limit, not automatic eviction of
another browser or permission to clear the private store. No cap increase or
principal/device retirement policy is introduced in this repair.

The synthetic capacity test fills all 256 slots through real session creation,
checks access after wire expiry at capacity and refusal before exchange, then
checks recovery after logout and after all local deadlines expire. It also
bounds the serialized index against PrivateStore's 32768-byte read limit.
