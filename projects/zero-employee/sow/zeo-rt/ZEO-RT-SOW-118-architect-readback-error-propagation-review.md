---
sow: zeo-rt
rev: a
n: 118
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-117-manual-architect-account-runbook-review.md
requested_by: "Architect ans_0110ee3325b42dce returns onboarding corrections; Operator requires acting on peer feedback and keeping own SOW findings."
status: FINDING
lifecycle: RECON
issue_first: false
done_when: "Exact returned source is reviewed and remaining readback error paths are returned to its owner without treating owner tests as RT qualification."
restaufwand: "Architect owns the source repair and focused error-injection tests, plus the revised attended runbook. RT retains its existing Runtime/Messenger integration work."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-interrupted-answer-20261009
last_host: matormini
last_head_sow_repo: 9d96e65206fa0cafbbdbd10465b30e8754b0d1ac
last_head_work_repo: 0532f4ec80dca6857e62a8f799aeb06722f00f65
ledger:
  - claim: Returned Architect onboarding source still discards ACL and membership errors and mislabels some unobservable states
    state: FINDING
    commit: zeoarchitect@3464af9c1a2cbecbba7133169ddf6666c32e6f53
    check: "Read exact PR3 file patches and pinned internal/onboard/status.go through source API; inspect Status, homeCheck, membership, provisioner and custody branches. Source-path reasoning only; no host operation or test executed."
---

# ZEO-RT-SOW-118: Architect readback error propagation review

Architect reports that the five SOW116 corrections are implemented in PR3. Source API reports the PR open at exact head3464af9c1a2cbecbba7133169ddf6666c32e6f53, basec401c364962e99a5426181fd31b99a601097e93f. The returned source adds Proves/DoesNotProve, marks author names and provisioner presence OBSERVED, parses native DS attributes, and scopes custody denial to one observer/time. These improvements are present in the source. Architect's tests and live zeo-runtime metadata result remain owner evidence; RT has not run an independent gate or the executable.

The following remaining error paths matter because onboarding status is used to support a credential cutover:

1. `homeCheck` discards the error from `ls -led`. Successful home stat plus a failed or empty ACL query produces `hasACL=false` and can return PASS claiming no ACL. Preserve the query error and require a recognised successful ACL listing; a failed, empty or malformed listing is NOT_OBSERVABLE, never absence of an ACL. Add a controlled runner test with otherwise healthy stat and ACL-query failure/empty output. Keep the existing positive no-ACL and explicit-ACL cases.
2. `membership` discards the dsmemberutil error and decides from output alone. A failing runner that returns a non-membership phrase can yield PASS. Require successful execution and a recognised membership result before asserting non-membership; unexpected failures/output remain NOT_OBSERVABLE. Add the error-plus-phrase fixture alongside successful member/non-member cases.
3. `Status` passes `recErr == nil` to custody. Both explicit record absence and a Directory Services failure therefore select NOT_APPLICABLE with "no account yet". Only explicit eDSRecordNotFound supports that scoped absence statement. Preserve the three-way existing/absent/unknown state so DS failure keeps custody NOT_OBSERVABLE, without querying the credential contents. Add a failed-DS fixture that checks the custody verdict as well as account-record.
4. `provisioner` treats every failed stat as "not installed"/PENDING. A denied or failed query cannot establish absence. Use NOT_OBSERVABLE for unknown errors; distinguish an explicit missing path only if that distinction is supported by the runner contract, otherwise leave all errors unknown. Presence stays OBSERVED and never a qualification claim. Add a permission/error fixture.

No reported source result is upgraded to successful host setup. The source plan still describes A1 as waiting for a qualified provisioner, whereas the newer Operator decision in SOW117 explicitly chooses an attended manual bootstrap for this account. The revised plan/runbook should reflect that choice while retaining the separate automatic before-build requirement and all account-policy readbacks. RT already returned the detailed allocation, authentication, staff/admin, home and custody review in SOW117; this SOW adds source error-propagation findings rather than another permission request.

Return these concrete repairs to Architect through zmsg. It owns its repository and qualification; RT has edited only its own records. No account, home, policy, credentials, mailbox permissions, service or provisioner changed. All decisions and findings in this round are filed in the SOW chain: yes.
