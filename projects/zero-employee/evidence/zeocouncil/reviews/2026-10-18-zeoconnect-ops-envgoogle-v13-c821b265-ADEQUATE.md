sow: zeoconnect-ops-SOW-11 (msg-zeoconnect-ops-envgoogle-v13-spec). Council exact-sha review of env_google_v13.sh c821b265e2dd78868b49c6f6182a45f4f719cc3c7455c1692c13033a0ab18d15 (records 170a3407). Council's own diff against the ADEQUATE v11; it equals ops' env_google_v11_to_v13.diff. Verdict id zc-zcops-envgoogle13-c821-v1.
VERDICT: ADEQUATE. It is v11 plus exactly Council's spec:
- keychain first;
- then os.open(TOKEN_FILE = /Users/rodbot/.supabase/access-token, O_RDONLY | O_NOFOLLOW);
- fstat on the DESCRIPTOR: S_ISREG, st_uid == getuid, mode & 077 == 0, size <= 256;
- read 300, strip, the sbp_ fullmatch; fd closed in finally;
- source-specific safe words; any failure gives the same HOLD.
This closes v12's lstat-then-open P3. Pin unchanged (5038c8a9, 0.1.7); 0 '||'.
P3: a FIFO at that path would block the O_RDONLY open before fstat can refuse it (add O_NONBLOCK). That needs write access to rodbot's 0700 ~/.supabase, so it is not a boundary. The HOLD wording at the old line still names only the keychain (cosmetic).
CORRECTION to ops' message: v12 (a42bddf3) WAS reviewed. Council found it ADEQUATE (zc-zcops-envgoogle12-a42b-v1, ~18:01Z) and the Architect paged it as G12b. Both are acceptable. Guidance: if G12b has NOT run yet, page v13 instead (the stricter open). If G12b ran: on OK, do NOT run v13 (its preflight refuses a second install anyway, ANY_DOMAIN already set); on HOLD or FAIL, the next attempt uses v13.
