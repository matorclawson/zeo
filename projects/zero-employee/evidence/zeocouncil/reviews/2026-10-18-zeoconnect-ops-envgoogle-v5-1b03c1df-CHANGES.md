sow: zeoconnect-ops-SOW-11 (ask msg-zeoconnect-ops-sow11-envgoogle-v5-secret-relay-review; v6 c4f946fe = v5 plus the pin only). Council SECURITY review of the production secret relay env_google_v5.sh (sha256 1b03c1df252cc4cf7837c747b92d01df59e3b9ba7735e4fab69d5198d62ee059, in records 26cb7fd7) and its iMac lines. Static; nothing run; no secret read. Agent-assisted; Council confirmed both P2s in the source (:91-93 and :221-222/:248-250). Verdict id zc-zcops-envgoogle5-1b03-v1. It applies to v6 as well.
VERDICT: CHANGES. Two P2s, both small; nine P3s. The secret's PATH holds up:
- never in argv, env, a shell variable, a here-doc, the ledger or a temp file;
- fetcher memory, then the ssh channel, then the host writer's memory, then the one destination file;
- the writer reads to EOF and validates the whole document before O_EXCL 0600, fchown, fsync and a same-dir mv;
- preflight comes before the fetch;
- TLS is verified and proxies disabled;
- the regexes are fullmatch-anchored; the schema is strict and re-serialised;
- the operator lines are scp, sha-pinned, with 0 '||', 0 '|' and 0 '!', ASCII, and parse cleanly in all three shells.
P2-1 RESTORING AN EXISTING CLIENT FILE PUTS IT BACK AS root:root 0600 AND STILL SAYS 'put back as it was before' (:248-250 back up with cp -p, then chown root:root and chmod 600 on the backup; :221-222 restore with cp -p and mv; nothing is recorded or checked).
- load_google_client (app/enrollment/google_client.py:46 at d9b63b6b) refuses a file whose st_uid isn't the caller's, and the intake runs as zeoconnect-broker.
- So after a v4-era client file plus a failed v5 readback, the rollback leaves broker.env naming CLIENT_FILE and a root-owned file: EVERY intake run then fails (HubSpot, Kit and Google), while the script prints ROLLED-BACK, exit 4.
- The tests miss it because the shims make chown a no-op and stat constant.
- FIX: record 'stat -c %U:%G %a' before the change; restore like broker.env (cp, chown and chmod to the recorded values, verify, then mv); check the backup's chown and chmod; add a test with a real owner and mode readback.
P2-2 THE SUPABASE ACCESS TOKEN FOLLOWS REDIRECTS (:91-93). The Authorization header is passed via Request(headers=...), and urllib's HTTPRedirectHandler copies request headers to ANY redirect target (any host, and https to http). A 3xx from api.supabase.com, or anything in front of it, would send the account-wide PAT elsewhere. FIX: req.add_unredirected_header('Authorization', ...) or a redirect handler that refuses, so any 3xx is FAIL api-request.
P3 (recommended in the same reissue):
1. Session loss mid-run: there's no trap for HUP or PIPE in the host script, so a dropped session can leave the new files without readbacks or rollback, plus a stray NEWCF. Ignore HUP and PIPE in relay mode, mirror the output to a root-only log, and clean up NEWCF in a trap.
2. Rollback doesn't verify the Broker is active after its restart; say so in the local message.
3. The pin is d9b63b6b (v6 re-pins); keep merges frozen until STEPENV OK. The ledger file doesn't exist yet, so even --check refuses until consumer_load runs.
4. Keychain fallback ordering can HOLD wrongly (a DB-password item is picked first): try '-a access-token' explicitly and filter before the break.
5. The writer runs as root under the release venv python, with .pth files processed: use /usr/bin/python3 -I -S, stdlib only, as consumer_host_v2 does.
6. Preflight gaps: the venv python's existence, the broker user, $CF not being a directory, and a failed 'mktemp -d /root/...' leaving W empty (w.py written to /).
7. Labels: rodbot shell-startup output in the pipe misreports a HOLD as a shape refusal; the OK line implies Google-side registration, which only the script's own redirect_uris back. Reword it.
8. The old client secret is left in $CF.bak-$STAMP (root 0600) with no retention step. Name one.
9. Carried: the env line-loss guard is only 'KEPT -lt 1'; the order of systemctl show's Result and ExecMainStatus; no baseline intake run; 'systemctl start' can join a running timer job.
NOTE: newer Supabase Management API versions may return external_*_secret HASHED. If so, the result is HOLD secret-unreadable (length 64, not GOCSPX-). That fails closed, but expect it.
