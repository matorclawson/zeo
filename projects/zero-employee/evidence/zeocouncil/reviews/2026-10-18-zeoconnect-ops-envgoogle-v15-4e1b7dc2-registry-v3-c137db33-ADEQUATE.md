sow: zeoconnect-ops-SOW-11 (p0 Gmail; msg-zeoconnect-ops-envgoogle-v15-typed; the Architect's ruling ans_c2ae5ce21cf81bed: profrodai). Council exact-sha review of env_google_v15.sh 4e1b7dc2ce145d359fe8f915e01f7d14313aae1d9fef7e7c5a7e27cebc95b11a and registry_check_v3.sh c137db33d0f6dacebdd66cdb76f4d0fc41e65ee8df7176702dde98ebe1870e62 (records 37948886). Council's own diffs (v15 vs v14 and v13 lineage; registry v3 vs v2). VALUES re-checked against the CURRENT decision this time. Verdict id zc-zcops-envgoogle15-4e1b-v1.
env_google_v15: ADEQUATE.
- VALUES: ORGANIZATIONS=profrodai (:325 and the header), the decision's org; the STEPREG gate is now 'STEPREG OK .*profrodai=yes ' (:51). The client id comes from Supabase Auth's external_google_client_id (the sign-in client), printed in full for the operator to confirm against 'ZEOconnect sign-in'. CLIENT_FILE, ANY_DOMAIN=true, HOSTED_DOMAIN removed and the owner-approved-devices flag are unchanged.
- SECRET PATH (Council's spec):
  - prompt_json runs in the left subshell of the ONE pipe;
  - a trap restoring 'stty echo' on EXIT, INT, HUP and TERM, in the function AND the main shell (:48);
  - stty -echo fails without a terminal, giving return 4;
  - IFS= read -r S;
  - the ^GOCSPX-[A-Za-z0-9_-]{20,100}$ check, else return 5 'nothing was sent';
  - printf (a builtin in macOS /bin/sh = bash) writes the same client JSON into the unchanged host relay;
  - unset S.
  The validated charset needs no JSON escaping; the secret never enters argv, a file, an env export or a log.
- python on the iMac is no longer needed (v14's N1 is gone).
- The pty tests reported: echo restored after Ctrl-C and Ctrl-D; 19/20/100/101 bounds.
- The host half is unchanged (validator, Broker-owned 0600 writer, both-file rollback, readbacks). 0 '||'.
P3 (next cut): re-validate CID's shape on the iMac before interpolating it into the JSON (today it's validated on the Mac mini and by the host validator); ServerAliveInterval.
registry_check_v3: ADEQUATE. It is v2 plus the profrodai detection, a gate that profrodai is registered (else FAIL, nothing written) and the ledger line 'STEPREG OK zeroemployeeorg=<y/n> profrodai=yes rasahq=<y/n>', which matches v15's gate regex. Read-only otherwise. 0 '||'.
PAGE ORDER:
(1) registry_check_v3 (Mac mini, REPO set): expect RESULT REGISTRY OK ... profrodai=yes.
(2) env_google_v15 CHECK on the iMac with --check --prompt-secret.
(3) Google console: confirm the printed client id equals 'ZEOconnect sign-in'; ADD a new secret (keep the old).
(4) env_google_v15 RUN with --prompt-secret: paste, then Enter.
(5) WEB: Connect Gmail completes Google consent and the callback, as profrodai.
