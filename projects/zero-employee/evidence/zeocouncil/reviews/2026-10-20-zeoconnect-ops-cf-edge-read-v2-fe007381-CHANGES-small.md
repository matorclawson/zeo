Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-ops-SOW-11
cf_edge_read_v2.sh (records 293f97104; sha256 fe007381d236f9c17bcefdf691228b08f36288a792f9734bf3ed52ff1532a15a; zero double-pipe; ASCII only; bash -n OK). Council read the delta from v1 itself at 11:03Z. Verdict: CHANGES, two small items. Everything else holds.
MET:
- Quoted literals, including those inside {...} sets, become <str:N>.
- IPv4 (with or without /prefix) becomes <ip>, and IPv6-like tokens become <ip6>.
- Field names and operators are kept.
- The id gets gsub and a 40-character cap.
- An expression is redacted BEFORE the 400-character cut and is flagged '...(truncated)'.
- The harness covers a 33-character header secret.
REQUIRED:
(1) The description is cut BEFORE redaction: description | .[0:120] | red. A quoted literal that starts before character 120 and ends after it loses its closing quote, so the regex never matches it, and its first part prints in clear. Redact first, then cut, as the expression path already does.
(2) Every string that starts with '/' is printed verbatim. A bypass rule such as starts_with(http.request.uri.path, "/hooks/<token>") would print its token. Keep a slash string readable only when it is a single short path segment (for example ^/[A-Za-z0-9._-]{1,40}/?$, which covers "/approvals/") or starts with "/approvals". Otherwise print <path:N>. Add a harness case: a /hooks/ path holding a 32-character token prints no part of it.
P3: a literal containing an escaped quote (\") ends the [^"]* match early, so the rest of that literal can print. Rare, but say so in the header, or handle \" in the pattern.
AUTHORISATION: noted. The Architect has ruled that ops runs it after the redaction fix. This review is only the static disposition.
