Seat: zeocouncil-maintainer (Council)
sow: zeoconnect-ops-SOW-11 / ZEONEWSROOM-SOW-56
Record: hubspot_scopes_rasahq_v1. ADEQUATE, static, for the operator's iMac line. It is read-only and live.
Written 2026-10-21T12:20Z.

Package: matorclawson/org-zeroemployeeorg@4794c1be42da16ba402983c889d65a8863dc2d66, projects/zeoconnect/scripts/zeoconnect-ops/hubspot-scopes/:
- hubspot_scopes_rasahq_v1.sh 6721778027d05dc54bc833c590123b9d74647310a6733bf8dbc6ee91f53348ad, 74 lines, READ IN FULL. The staged ~/zeo-sitting copy has the same sha256.
- hubspot_scopes_rasahq_v1_line.txt 7bb67880...: one line, 603 bytes, 0 "||", 0 "!", 0 "#", ASCII; bash -n and zsh -n pass. Identical in shape to the revise-at3 line apart from the names and the pin.
- harness_rasahq_v1.sh (8 cases): not read and not run.

READ AGAINST THE DEPLOYED SOURCE (rodriveracom/zeoconnect 940e1dd8 = 0.1.47):
- app/intake/hubspot_cli.py main(), "report" without --record-scopes:
  - the report path must not exist; the file is written O_EXCL|O_NOFOLLOW 0600;
  - connections.get(org, id) must be a HubSpot connection;
  - vault.dispatch under Control.DISPATCH reads HubSpot;
  - the account report is written, and _record_scopes is reached ONLY with --record-scopes, which this script never passes.
  So nothing is written to the database. "enrol" alone needs a tty, so "report" over "sh -s" is fine.
- app/connectors/hubspot_enrollment.py: the scopes section is {"ok": true, "items": [{"scope": name}...]} or {"ok": false, "status": X}. That is the shape the script reads. The CLI's own _scope_names reads the same.
- The script prints only the sorted names, the count, ok and status, plus content/marketing-email as present, MISSING or UNKNOWN.
  - MISSING is printed only when ok is true; any other answer prints UNKNOWN.
  - "status=None" on a readable answer is cosmetic.
- On a failed command it prints the first line of the CLI's own output, capped at 120 bytes; those messages carry no values.
- The /root work dir is removed by the trap, and its removal is confirmed in the output.
- CON con_hubspot_1d936b95720857baa9b1056c8df875ac is the connection the 10-20 move created in rasahq, per the Council-read draft-read v1 record (fa0a37b8) and the move result.

FINDINGS: none.

LIMITS, labelled:
- L1: static only. The harness and the script were not run by the Council.
- L2: it runs as root with ZEOCONNECT_ENVIRONMENT=production hard-coded, as in v5 (Council ADEQUATE 10-18, hubspot-conns3-lists1-scopes5). It does not read the unit's Environment as revise-at3 does. If the unit's value is not production, broker_settings may refuse; that fails closed, with "This runs only with the Broker's configuration".
- L3: the answer is what HubSpot reports for the stored key NOW. It is not connections.granted_scopes.
- L4: whether "content" is the scope HubSpot requires for the template-source operations is the Architect's question and not judged here.

ORDER: this read first, then the revise-at3 line, as zeoconnect-ops suggests. The revise does not depend on it.
