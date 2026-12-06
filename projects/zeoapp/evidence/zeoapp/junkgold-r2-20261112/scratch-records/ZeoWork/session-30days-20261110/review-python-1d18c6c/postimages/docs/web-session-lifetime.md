# Web App session lifetime

The identity-only Python App session has a separate 30-day sliding expiry in
private storage and its cleanup index. Successful authenticated API activity
renews both this expiry and the Secure, HttpOnly, SameSite=Lax, Path=/
`__Host-zeo_session` cookie (Max-Age=2592000). Login attempts still expire in
five minutes. Existing ready identity-only rows acquire the local expiry on
first use; previously deleted, revoked or failed rows are not revived.

The Connect response is still validated unchanged. Its token expiry is retained
and never extended or sent as fresh wire authority. This identity-only app makes
no Connect calls after exchange and receives no refresh credential. Delegated
conversation/action sessions keep their existing refresh and wire expiry checks.
Any future Connect operation needs the owning interface's token renewal path;
this change grants no expired-token use or new background credential flow.

Logout requires the existing same-origin/CSRF checks and deletes the local row
and index entry. A locally revoked non-ready row or deleted row refuses on the
next request, including after restart. No browser token is an administrative
revocation credential and this patch adds no public revocation endpoint.

Source basis: Architect msg-architect-architect-session-30-days-20261110,
zeoapp-SOW-34 rev15. Python successor to 7043d1bd; Do502 is unchanged. Tests are
synthetic and do not establish production installation or attended acceptance.
