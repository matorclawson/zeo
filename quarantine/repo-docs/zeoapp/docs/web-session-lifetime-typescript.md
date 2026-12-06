# TypeScript App session lifetime

An initially verified and allowlisted Connect identity creates a separate local
SQLite session with a sliding 30-day expiry. The Connect response validation
still requires an unexpired bounded token and no refresh credential/classes;
the token is not retained or used as later wire authority. There are currently
no identity-only Connect calls after exchange, so no invented refresh interface
is needed. Future Connect operations require their own supported renewal path.

The __Host-zeo_session cookie uses Secure, HttpOnly, SameSite=Lax, Path=/ and
Max-Age=2592000. Authenticated activity renews cookie and SQLite deadline. Login
attempts retain their five-minute limit. Existing origin/CSRF logout deletes the
row and clears the cookie; revoked/non-ready rows, deleted rows and principals
removed from the allowlist refuse, including after process restart. There is no
new public administrative revocation endpoint or database migration.

Architect msg-architect-architect-session-30-days-20261110, App34rev15. The Python
release successor is a separate patch on7043d1bd. TypeScript installation stays
subject to the decided interim Linux release route, target qualification,
consistent state backup/restore, tested rollback to7043d1bd and attended desktop
and iPhone sign-in acceptance. Source tests do not establish installation.
