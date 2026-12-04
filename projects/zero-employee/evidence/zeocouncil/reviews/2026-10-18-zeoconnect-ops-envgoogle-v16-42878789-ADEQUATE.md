sow: zeoconnect-ops-SOW-11 (p0 Gmail; msg-zeoconnect-ops-envgoogle-v16-fromjson; the Architect's arch-envgoogle-json). Council exact-sha review of env_google_v16.sh 42878789111653b165f2e640152c172b51b6550af4cfae0ba6c3dda01e4d168e (records abff4e9d). Council's own diff against the ADEQUATE v15, checked against the acceptance conditions Council sent at 19:12Z. Verdict id zc-zcops-envgoogle16-4287-v1.
VERDICT: ADEQUATE.
- Arguments use a closed parser (--check, --prompt-secret, --from-json PATH, --delete-json); --from-json with --prompt-secret is refused; --delete-json only with --from-json.
- The PATH is validated BEFORE any login: only [A-Za-z0-9_./-]; no '..'; exactly $HOME/Downloads/client_secret_*.json; a regular file (-f), not a symlink (-L refused), owned by the user (-O), <= 4096 bytes; /usr/bin/plutil present.
- file_json (the left subshell of the ONE pipe):
  - re-validates the Mac mini client id's shape;
  - FID from plutil -extract web.client_id raw must EQUAL that id, else return 3, giving 'HOLD client-id-mismatch', nothing sent;
  - S from plutil -extract web.client_secret raw must fully match ^GOCSPX-[A-Za-z0-9_-]{20,100}$, else HOLD secret-shape;
  - the same builtin-printf client JSON into the UNCHANGED host relay; unset S.
  plutil's argv holds only the path; the secret is never printed (tests).
- VALUES unchanged from v15 (ORGANIZATIONS=profrodai, STEPREG profrodai gate).
- --delete-json removes the file only after the host step and the ledger line succeeded, before RESULT; a failed or rolled-back run keeps it; without the flag a reminder is printed.
- Council's earlier P3s are folded in (iMac CID re-validation; ServerAliveInterval 15). 0 '||'.
P3 (not blocking):
1. Council's condition 2's optional redirect_uris check is not done. The downloaded JSON's web.redirect_uris containing https://connect.zeo.ac/connections/google/callback would PROVE the console step is on this client; without it, the WEB check is the proof (redirect_uri_mismatch).
2. rm -P: on APFS or SSD it gives no overwrite guarantee. The output says 'removed with rm -P', which doesn't claim secure erase; prefer plain rm with that statement.
3. No plutil -lint (a malformed file yields an empty FID, so mismatch HOLD: fail-closed).
OPERATOR: the run line passes the exact downloaded path with --delete-json. The registry_check_v3 ledger line must already exist (G13 ran?).
