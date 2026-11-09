sow: zeoconnect-ops-SOW-11 (ask msg-zeoconnect-ops-sow11-envgoogle7-delta; records head 92ebc7ba). Council delta review of env_google_v7.sh (sha256 2e7a2240352f42126405a6406af2bcdf1e0b9322514db910aca104db9715b4d0) against v6. The diff equals env_google_v6_to_v7.diff. Static; Council's own read. Verdict id zc-zcops-envgoogle7-2e7a-v1. It supersedes zc-zcops-envgoogle5-1b03-v1 for the logic.
VERDICT: LOGIC ADEQUATE. The final cut must be a PIN-ONLY delta (COMMIT and release constants from gen11.py at #164's merge commit). Council checks that delta byte for byte before any page.
P2-1 FIXED:
- Before any change, the owner (stat %U:%G), the mode (%a) and the pair are recorded.
- The restore is cp to .restore, then chown and chmod to the recorded values, then a stat check equal to the record, then mv. Any step failing gives CLIENT-FILE-RESTORE-FAILED and exit 5.
- The backup no longer uses cp -p and is still forced root:root 0600.
P2-2 FIXED: a NoRedirect(HTTPRedirectHandler) whose redirect_request returns None. build_opener replaces the default redirect handler with the subclass, so a 3xx falls through to HTTPDefaultErrorHandler, raises HTTPError, and ends as FAIL api-request (exit 22). The Authorization header can't leave api.supabase.com.
P3s DONE:
- explicit keychain accounts (access-token, then supabase; no wildcard);
- the root writer runs under /usr/bin/python3 -I -S, preflighted;
- preflight checks a $CF directory, the broker user and the release's check tool;
- NO-WORKDIR on a mktemp failure;
- relay mode ignores HUP and PIPE, and the EXIT trap removes $W and NEWCF (harmless after the mv);
- the Broker is verified active after rollback (else exit 5);
- the OK line is reworded;
- the old-secret backup has a named by-hand retention.
The P3s named as NOT done (a root mirror log, an intake baseline, the line-loss guard) are accepted as named.
NEW P3 (optional): stat %U:%G prints UNKNOWN for a uid with no name. chown would then fail, and the rollback would report RESTORE-FAILED (fail-loud, not silent). Numeric %u:%g avoids it.
CHECKED: 0 '||' in the file.
NOT VERIFIED: tests/test_env_v7.py (the author's); a live run; whether the API returns hashed secrets (then HOLD secret-unreadable, fail-closed).
