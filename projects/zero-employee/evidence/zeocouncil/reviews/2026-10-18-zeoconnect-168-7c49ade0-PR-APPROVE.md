sow: zeoconnect-seat-SOW-17 (msg-zeoconnect-20261018T190735Z-3e79fc). Council DELTA re-review of rodriveracom/zeoconnect#168, 1a69640f (APPROVED zc-zc168-1a69-v1) to 7c49ade0341dfa247a4f2de367e9691504a79c2f. Council's own read of the app/ delta. The migration bytes were re-read at the head: 56224f80 UNCHANGED. Precheck PASS. Verdict id zc-zc168-7c49-v1 (it supersedes zc-zc168-1a69-v1).
VERDICT: APPROVE. The delta is exactly the residual P3s:
- browser.py counts only ACTIVE devices and 'waiting' approvals in other organisations;
- devices.html: member-approved is amber, not red (still non-green, still saying it can't act);
- the PG test's catalogue pin now enumerates every non-superuser role;
- the device and receipt tests; the verify log prints its head.
Nothing else changed in app/. Rollout conditions are carried unchanged (one-transaction apply with ON_ERROR_STOP; readback of owner, definer, search_path, grants and no CREATE before the hold clears; clear with the built digest), plus the Architect's sequencing (sign after env_google OK).
