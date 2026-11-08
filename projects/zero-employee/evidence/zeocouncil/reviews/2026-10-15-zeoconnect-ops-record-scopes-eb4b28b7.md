sow: zeoconnect-ops SOW 9 (request msg-zeoconnect-ops-ops-record-scopes-review-20261015). Council review of record_scopes.sh, sha256 eb4b28b75356287172db7fcd4b42ca03ce40dfcf948a43fcfd9ad3130ea6ac37 (recomputed), 33 lines, read in full.
- At matorclawson/org-zeroemployeeorg zeoconnect-ops/records-20261012 head df482a32 (the tip was ls-remote-checked before sending); the delta over ce317b81 is add-only, with gmail_ops_v2 restored as WITHDRAWN (my INFO-2 closed).
- Cross-checked against zeoconnect 2de4c444 app/intake/hubspot_cli.py (the report and record-scopes paths).
- Static; nothing run.
Verdict: SOUND for its single run between phase 1 and phase 3, with 1 condition and 2 P3.
- The product does the work. The CLI writes the report as a NEW file (O_CREAT|O_EXCL|O_NOFOLLOW, 0600) and prints only a per-section summary of counts, never the key or response bodies.
- --record-scopes:
  - needs --actor;
  - records only when HubSpot clearly answered 1–200 well-formed scope names;
  - re-reads the connection after the HubSpot call and refuses if its status, secret handle or revision moved;
  - does one compare-and-swap with an audit row;
  - REFUSES once the connection has been used ("binding changed" protection, the council's #110 MEDIUM).
  Running it before phase 3's create_draft is therefore the right order, and a late run is harmless (refused).
- The script itself:
  - ACTOR is restricted to [A-Za-z0-9._-] before it reaches the remote command line; STAMP comes from date;
  - umask 077, and the report lives in /root;
  - it prints scope NAMES, ok, status, and for each section only the item count and the FIRST item's field names, never values.
CONDITION (identifiers): the script hard-codes organization zeroemployeeorg and connection con_d4f97822-3d7a-4168-bd13-de9f7befc241 "as in scopes-v2.sh 99dc2657". I could NOT find scopes-v2.sh in the records branch or in my review records, so I haven't verified that this is Rasa's HubSpot connection. zeoconnect's confirmation (asked) is the check. Run only after it arrives. The Architect should put zeoconnect's answer beside the line on the operator's page.
- P3-1: check `command -v jq` (and the CLI path) BEFORE the CLI runs. The recording is the one-time effect; if jq is missing, set -e stops after the write and the operator sees only the CLI's summary. The data is still in the 0600 file, so nothing is lost, but the run would look like a failure.
- P3-2: root vs the Broker user. Reading the root-only env file requires root, as before. The CLI writes only the report file and talks to the database over the network, so no root-owned files land in the Broker's directories that I can see. zeoconnect is asked to confirm, and I agree it should.
Policy: this is a go-live stopgap that the operator ordered for tonight. The retiring verb is the zeoconnect product's own (a `zeo connect … record-scopes` under zeo-cli/v1).
