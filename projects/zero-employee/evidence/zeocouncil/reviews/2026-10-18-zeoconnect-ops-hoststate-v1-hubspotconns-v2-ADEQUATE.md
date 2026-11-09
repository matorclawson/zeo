sow: zeoconnect-ops-SOW-11 (ask msg-zeoconnect-ops-sow11-hoststate-hubspotconns-review; records head c01f7446; C3). Council review of two READ-ONLY ops scripts. Static; agent-assisted. Verdict id zc-zcops-hoststate-conns-v1.
host_state_read_v1.sh (sha256 b1b818283f90b0db4d89485b0a51ff68522c106e263e13f16db3506ecad4e50f): ADEQUATE.
- One K1 session as root, hardened: -F /dev/null, IdentitiesOnly, pinned known_hosts, StrictHostKeyChecking=yes, BatchMode, no agent forwarding, ClearAllForwardings.
- The K1 and host fingerprints and the host charset are checked first.
- Remote commands are reads only: systemctl show -p (named properties), list-timers, readlink, a grep of commit and version in release.json, healthz headers, is-active. No env file, logs or keys.
- A RESULT line prints on every path; OK needs ssh rc 0, READ-DONE and BROKER-ACTIVE=active.
- Lines imac_host_state_check.txt and imac_host_state_run.txt: 0 '||', '!' or '#', ASCII, pinned.
- P3: the jump hop may append to the iMac's known_hosts; no ServerAliveInterval; a minified release.json prints whole.
hubspot_conns_v2.sh (sha256 473983c7516758be2e46e66a64bd3abe1a13e101edf15ca9d6700037ed2fa04a): ADEQUATE.
- ONE SELECT via 'supabase db query --linked' from REPO; it refuses SUPABASE_DB_PASSWORD and the override env vars; it pins CLI 2.116.0 and the project ref.
- It selects ONLY bypass, organization_id, status and connection_id; NOT secret_ref, document or external_* columns. No DDL or DML.
- RESULT prints on every path. The line file is clean. It states that the CLI login role is refreshed in production.
- P3: the row regex is narrower than the schema's (fails closed); the version check reads the launcher's package.json; the -f flag of 'db query' couldn't be confirmed statically (a wrong flag fails closed).
