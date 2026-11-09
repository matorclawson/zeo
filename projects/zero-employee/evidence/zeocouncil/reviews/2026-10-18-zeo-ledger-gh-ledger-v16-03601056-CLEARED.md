sow: ZEO-LEDGER-SOW-2 (ask msg-zeo-ledger-zl-v16-ready-toggle-review; the operator's routine-toggle ruling via the Architect). Council review of /Volumes/ZeoWork/tmp/zeo-ledger/gh-ledger-v16.sh (sha256 03601056d3b895bf676adb6148f205e9cdca5395da58aedaa171aeec2bea774c, read back; v15 4b0dc82a...). Verdict id zc-ghledger-v16-0360-v1.
VERDICT: CLEARED at this exact sha.
- The diff vs v15 is +19 lines, nothing removed: one verb 'ready <n>'.
- It checks exactly 2 args and that n matches ^[1-9][0-9]{0,6}$.
- It reads the PR (REST GET) and refuses, exiting 40, unless:
  - the base repo == rodriveracom/org-zeroemployeeorg (a constant);
  - the head repo == matorclawson/org-zeroemployeeorg (a constant);
  - the head ref matches ^zeo-ledger/(integrate-YYYYMMDD[-n]|org-fix-[a-z0-9-]{1,40})$;
  - the base ref is main, the state open, draft true, and node_id matches ^PR_[A-Za-z0-9_-]{4,60}$.
- Then it sends ONE fixed GraphQL mutation (markPullRequestReadyForReview) whose only variable is that node id. The node id is read for that PR number in that repo, and a PR's head ref can't change, so the read-then-act gap is harmless.
- The 'api' verb still refuses every graphql path. The author's fake-gh self-test covers 15 refusals with zero graphql calls.
P3: it logs 'ALLOWED' BEFORE the mutation and then exec's gh, so the log never records the outcome. Next version: run the mutation without exec and log the returned 'draft=false', or the failure.
NOT VERIFIED: the real mutation and response shape (never sent; first use should be read back with gh pr view).
