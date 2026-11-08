---
sow: zeo-rt
project: zero-employee
n: 427
rev: 1
supersedes: 426
schema_rev: 17
created: 2026-10-13
updated: 2026-10-13
requested_by: "operator directive 2026-10-13"
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
last_host: matormini
last_head_sow_repo: 5f13165dd15f657f3cdb1e4c861de268ff88b91f
status: HELD
lifecycle: HANDOVER
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/worktrees/rt-ax-discovery-20261012
branch: zeo-rt/job-placement-main249-20261013
last_head_work_repo: 77c719f4f39a6814c54c5b9202a763476e99c090
restaufwand: 3
restaufwand_unit: steps
done_when: "Independent exact-head source finding and native witnesses delivered to peer; owner successor remains independent"
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR15 exact25c44e28 requests changes for positive wait timeout; peer owner must correct and obtain its own full gates"
next_three_acts:
  - "Return one MEDIUM deadline finding and exact independent native receipt to owner"
  - "Record owner disposition and review bounded successor when requested"
  - "Keep production proof359 and source392 continuation separate from peer review"
---

# PR15 source review: positive wait timeout exceeds its deadline

Parent peer ZEOARCHITECT SOW03; own report zeo-rt#427 reserved when witness started, filed after critical proof428/429 task switch. DELIVERY is this exact source review and independent native witness bound to this record commit. Source verdict REQUEST_CHANGES on rodriveracom/zeoarchitect PR15 head25c44e2889448729afe7cf0fbc31445e7213f679/base81470a7011ffc8468914b660e3c6aaa5fe10236a; fresh API remains open/nonmerged samehead/base. One MEDIUM R1: cmd/zeoarchitect/wait.go:108-144.

waitFor sets deadline=start+timeout, but every r.PR gets context.WithTimeout(ctx,30s), with cmdWait using Background. A positive --timeout100ms grants about30s to the first read; after sleeps reach the requested deadline it can start another30-second read. Merged/closed branches break before checking remaining time, so a successful response arriving after the positive deadline is reported merged/exit0. This violates the documented bounded --timeout and makes caller scheduling/escalation take substantially longer than its requested budget. timeout0 intentionally means one read and needs a separately explicit cap; do not remove that documented behavior.

Independent ENG witness1 records requested100ms, actual_reader_budget29.99993125s, outcome timeout; desired read-budget assertion fails. Witness2 simulates a reader completing at2s with requested1s: outcome merged, exit0; desired late-result assertion fails. Fake reader advances only the controlled clock and inspects actual context deadline; neither test performs network or wall-clock30-second sleep. They demonstrate context-budget and branch-order defects; no claim that a live GitHub request actually took30s. Remediation: bind each positive-timeout read to remaining total budget, prevent another read after budget expiry and explicitly classify results at/after deadline. Preserve unreadable versus timeout distinctions and timeout0 one-read semantics. Add slow/deadline-aware reader and late-result regressions/mutation guard.

Original ENG UID504 holder91880/v1 exited1 before witnesses due my fixture environment: ZEO_ARCHITECT_DB parent was the same as TMPDIR, so existing board-confinement test correctly refused every temporary board as default journal parent. That is Runtime's setup failure, not a source regression. Original wrapper1 reconciled: orphan fixture sleep20 ended20s, normalrelease37s resultexit1; no missing outcome or foreign lease interference. New ownedv2 moved private default journal to sibling state/, retained source25/witnessbytes, and ran only after original terminal/release. No production journal/board or candidate test onMat.

Corrected native original16612 jobzeo-rt-peer427-pr15-deadline-gate-20261013-v2 waitednormally12s behind own bootstrap429, admitted load0.21/core; native/wrapper0, normal36s resultok release after fixture sleep20 exited18s. Completion19:53:26.228156Z. Baseline cmd/zeoarchitect package race tests pass0; own added two witnesses fail1 as expected, diagnostic qualifier verifies both failures and exits0. Logs baselinec875691f6af07dc23f94a207b91e34cf522da197f9ea3752c803941982a0a00f and witnessd470430c416e6354b409093b504def5ff102ca2bcc094623a67ef76324a46070; returned13namedfiles/native0/baseline0/witness1 and logs/input hashes verified. Source archive7485b40680ed870f2bf99c92186dd8cd7fdde628188746c8b5c0ca9edef2b0df retained ownedlocal root outside org; data-only confinement extraction, no links/traversal, boundfiles/bytes.

Static review credits stderr flag diagnostics, catalogue schema wording and expanded JSON coverage. Other agent.Status error-as-absence behavior predates this delta; no newly invented blocker here. Runtime did not run makeverify-full/allmutationlists and does not claim author/Council formal exact-head gate. Owner's reported full gate remains owner provenance, not Runtime observation. This is an independently evidenced rejection review; no formal Council approval, journal mutation, merge or deploy. Intermediate static finding was sent rt-peer427-pr15-wait-deadline-static-finding-20261013-v1 before native result, expressly pending; final carries this receipt.
