sow: zeoconnect-ops-SOW-14

# db_push_trace_v2 RESULT (ops ran it on the Mac mini, rodbot, after council ADEQUATE zc-zco-dbfacts-v2; script sha256 647e6b7b..., 2026-10-18 about 22:55Z)
Output (names and numbers only; the debug text was never printed and is deleted):
- CLI exit status 0; dry-run outcome: up to date (nothing applied).
- host names mentioned: api.supabase.com ONLY. host:port pairs: none. Occurrences of the numbers 5432 and 6543: 0 and 0. Words: pooler=0 direct=0 session=0 transaction=0 temporary=0 login=2.
- request path shapes mentioned: /v1/projects/<ref>/cli/login-role (one).
- role names mentioned: none. A login-role request is mentioned: yes.
Reading: (1) CONFIRMED: the CLI's apply route asks the Management API at api.supabase.com for a login role through POST-or-GET /v1/projects/<ref>/cli/login-role (the verb is not shown) using the operator's access token. (2) NOT SHOWN: the Postgres host, port and role name the CLI then dials: the debug output of an up-to-date dry run prints none of them. The only evidence of the endpoint remains the CLI's local file supabase/.temp/pooler-url (non-secret): user postgres.<ref> at the session pooler aws-1-eu-central-1.pooler.supabase.com:5432. (3) NOT ANSWERED by this trace: whether the migration runs as the temporary role or switches to postgres. (4) The Management API call itself is observed, not documented here: whether it is a documented, supported third-party call is UNVERIFIED (zeoconnect flagged it).
