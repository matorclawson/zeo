# Public sign-in failure journal

The read-only Todos service emits one compact JSON line to stderr before turning
an unsuccessful GET `/auth/start` or `/auth/callback` into the public sign-in retry
redirect. The service manager can retain this line in its journal.

The closed event has four fields: `event` (`zeoapp.auth_failure.v1`), `route`
(`start` or `callback`), `original_status` (the pre-redirect HTTP status), and
`reason` (a maintained fixed error code, or `unclassified_auth_failure`). Unknown
provider text is discarded. No request URL/query, cookie, state, authorization
code, verifier, principal, response detail or exception message is logged.
Successful authentication and ordinary API refusals do not produce this event.
A failed journal write leaves the same public redirect and cookie clearing.

Callback reasons distinguish `state_cookie_mismatch`, `attempt_missing`,
`attempt_expired`, `reservation_or_grant_expired`, `exchange_contract`, and fixed
transport categories (`exchange_transport_timeout`, `_tls`, `_dns`, `_connection`,
`_other`). HTTP refusals retain only an allowlisted numeric status as
`exchange_http_<status>` (400,401,403,404,409,410,429,500,502,503,504); all other
HTTP statuses become `exchange_http_other`. Unknown exceptions never contribute
class names or messages. These are internal diagnostics, not response fields.

This does not establish the cause of an earlier failure or prove connectivity.
It does not add an authentication grant, retry a spent code, or change the
cookie/timeout policy. Installation and an attended consumer check are separate.

Outbound Connect requests identify this client with the fixed product version
`User-Agent: zeoapp-web/1`, set centrally by the HTTP transport before urllib's
request processors. This applies to exchange and other transport calls. The
identifier describes the App; it does not imitate a browser or grant permission.

## Returning to the App page

The public sign-in form starts the App's own `/auth/start?return_to=...` flow.
The backend bounds and validates the local path, query and fragment, rejecting
external, protocol-relative, control-character, backslash, dot-segment and auth/API
destinations to `/`. The accepted path stays in the existing private login
attempt alongside its PKCE verifier and expiry. A successful callback uses only
that attempt-bound destination; callback query parameters cannot replace it.
Existing attempts without a destination still return to `/`. State/cookie
binding and spent-code rejection are unchanged. Connect owns continuation
through its Google sign-in and organisation choice; this App change alone does
not prove that cross-service or attended round trip.
