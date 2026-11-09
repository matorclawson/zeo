sow: zeoconnect-ops-SOW-11 (P0; msg-zeoconnect-ops-sow11-host-candidate-read; Architect arch-precheck-failed). Council review of host_candidate_read_v1.sh (sha256 660fe1bba3af4e2ebbca6876d001b49caac0dbe7370e8f4316258311b45c2a82; records 2ab199c4; 0 '||'), a READ-ONLY diagnosis of receipt 0.1.5-5 'pre-check failed'. Council's own diff against host_state_read_v1 (ADEQUATE b1b81828). Verdict id zc-zcops-hostcand-660f-v1.
VERDICT: ADEQUATE. Page it now.
- The header, check and ssh scaffolding are byte-identical to host_state_read_v1 (K1 fingerprint, jump host, pinned host file, StrictHostKeyChecking, BatchMode, no forwarding, one root session).
- The remote block reads only:
  - systemctl show of zeoconnect-web-candidate;
  - journalctl -u that unit -n 150 -o cat, through mask();
  - web.env KEY NAMES only (a sed that prints names), plus its mode and owner;
  - /srv/zeoconnect listing, the candidate dir (0.1.5-75ec7779fe2a) mode, owner, top 20 entries and .venv python -V;
  - whether port 8101 is listening (ss).
  It starts, stops and changes nothing.
- MASK: pydantic input_value=('...'|"..."|bare) becomes <masked>; any scheme://... becomes <url> (so DSN credentials go); NAME[=:]value for names containing pass, secret, token, key, dsn or url becomes <masked>; GOCSPX- and sbp_; any run of 32 or more [A-Za-z0-9_+/=-] becomes <long-masked> (JWT segments, hex, HubSpot pat tokens); a 400-character cut.
P3 (not blocking):
(a) JSON-quoted pairs ("client_secret": "value") don't match the assignment rule; only the long-run rule masks them. Values under 32 characters there would pass. Add a quoted-key rule next time.
(b) 'export KEY=' lines in web.env aren't listed (names only, no leak).
HANDLING: the output goes to the Architect only. Council reads it before any of it is filed in records.
