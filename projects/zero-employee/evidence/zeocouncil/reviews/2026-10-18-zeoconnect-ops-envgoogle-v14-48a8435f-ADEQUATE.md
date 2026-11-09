sow: zeoconnect-ops-SOW-11 (p0 Gmail; msg-zeoconnect-ops-envgoogle-v14-prompt; route zc-envgoogle-secret-route-v1). Council exact-sha review of env_google_v14.sh 48a8435f68ccd681ccc4c5e077625f759fb187fc47e7675b294d89f632428fb5 (records 017ba569). Council's own diff against the ADEQUATE v13. Verdict id zc-zcops-envgoogle14-48a8-v1.
VERDICT: ADEQUATE.
- Without the flag it is v13 unchanged. Arguments use a closed parser (--check, --prompt-secret; anything else refused).
- --prompt-secret gates: python3 is present and /dev/tty is usable, before anything else.
- The host PREFLIGHT runs before the id fetch and before the prompt.
- The Mac mini fetcher in 'idonly' mode never reads external_google_secret (sec = None), shape-checks the client id and writes only that public id into the iMac's private temp file.
- The iMac helper (python3 -I):
  - re-checks the id shape;
  - getpass with GetPassWarning promoted to an error (no echoing fallback; getpass uses /dev/tty, not the pipe);
  - Ctrl-C, EOF or OSError give exit 4; ^GOCSPX-[A-Za-z0-9_-]{10,100}$ is enforced, else exit 5 and nothing is sent;
  - it builds the same web-client JSON with the fixed auth and token URIs and the Broker callback, onto STDOUT only, which is the ONE pipe into the unchanged host relay (validator, O_EXCL 0600 Broker-owned writer, env lines, both-file rollback, readbacks).
- The secret exists only in that python process: no shell variable, argv, file or log, and never on the Mac mini.
- An empty or invalid pipe is refused by the host validator before any write. FRC != 0 maps to 'HOLD secret-invalid, nothing written'.
- The host reads stdin with no timeout, so the operator's typing time is fine. 0 '||'. The pin is unchanged.
NOTES FOR THE PAGE (not blocking):
N1. The iMac's python3 may be Apple's /usr/bin/python3 stub. If the Command Line Tools are absent, running it opens an install dialog and fails, giving a HOLD with nothing written. Page the CHECK line (with --prompt-secret, so the python3/tty gate runs) first. The operator creates the NEW Google secret only AFTER CHECK-OK and right before the run. If a 'developer tools' dialog appears: cancel and tell the Architect.
N2. Ctrl-C at the prompt kills the iMac script before it prints a RESULT line. Nothing is written (the host refuses an empty pipe), but per 'missing output is uncertain', a later host_state_read confirms if needed.
P3 (next cut): print the client id in full before the prompt so the operator confirms it on screen (today the page names it: 188616878274-5lkq3ic0n8h82j7uu4873livde2v5bvu); ServerAliveInterval for a long pause at the prompt; make --check actually run 'python3 -I -c pass'.
VERIFY after OK: the readbacks ('Registered for that redirect address: yes', the Broker-owned 0600 file, env lines, Broker active), then WEB: Connect Gmail completes Google consent and the callback (only a finished token exchange proves the new secret).
WITHDRAWN 2026-10-18 ~18:27Z (the Architect's arch-v14-org-fix): v14 is NOT to be paged. It writes ZEOCONNECT_GOOGLE_OAUTH_ORGANIZATIONS=zeroemployeeorg (:345) and gates on STEPREG zeroemployeeorg (:50), while the operator's decision puts Gmail in profrodai. Council's v12, v13 and v14 reviews checked the diffs against the v7 logic and did not re-check the env VALUES against the latest operator decision (the gates-from-the-decision lesson). Council's miss.
CODE FACTS for v15 (5038c8a9):
- config.py:192-201: ZEOCONNECT_GOOGLE_OAUTH_ORGANIZATIONS is a comma list (split on ',', items stripped, empties dropped; a frozenset).
- processor_cli.py:322-330: the intake processor REFUSES TO START ('Refused before anything was read') if ANY named organisation is not in the registry. A wrong or unregistered slug therefore stops ALL intake, not only Google. v14's readback ('intake processor runs clean') would catch it and roll back.
- google_connect.py:334: each Google flow is refused unless its organization_id is in the list (checked at publish and again at advance).
v15 MUST:
(a) set ORGANIZATIONS to exactly the operator's set (profrodai alone, or 'profrodai,zeroemployeeorg' if he wants both; the Architect names it);
(b) gate on a STEPREG ledger line for EVERY named org (e.g. STEPREG OK profrodai=yes); none exists today for profrodai, so the registry step for profrodai comes first;
(c) everything else stays v14's bytes.
