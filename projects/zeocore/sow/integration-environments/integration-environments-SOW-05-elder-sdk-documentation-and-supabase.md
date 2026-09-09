---
sow: integration-environments
n: 5
schema_rev: 17
project: zeocore
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: make verify and make build exit 0
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator elder follow-up 2026-09-09
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** DESIGN

Advances SOW04 after PR57 and org PR636 merged. Both elders accepted the previous implementation, bound to fb6f3a24. Their comments are https://github.com/rodriveracom/org-zeroemployeeorg/issues/608#issuecomment-5593189418 and https://github.com/rodriveracom/org-zeroemployeeorg/issues/608#issuecomment-5593191656.

Implement Steward E1 by documenting residual third-party Google ADC and AWS credential chains under preserved HOME, using official provider documentation. Preserve the trusted-code boundary; SDK sandboxing and optional configuration pinning are not selected. Implement E2 by refusing nonempty identical SUPABASE_URL values in the two selected live namespaces, even with different keys. This is exact supplied-value comparison, not account identity resolution. Identical Bluesky service endpoints remain supported. Missing opposite namespaces and fixtures retain their existing semantics.

Hypothesis: distinct Supabase keys currently let the launcher address the same project in both modes. Evidence: launcher cross-mode comparison only checks secret suffixes. Falsifier: a child launch with equal URLs and distinct keys is already refused. Add a failing regression first and prove refusal precedes state creation and process execution, without exposing keys or URLs. Then run focused tests, full make verify and make build.

Source base is current origin/main 93a1c0280763295a795ac09473532e7be721a9b3, including separately merged Gemini PR58. Preserve that work. Source repository root is now bare and other active worktrees exist; do not remove them. Org session fast-forwarded to current origin/main 60d10ecb. Creator receipt-corpus comment in issue621 is separate companion-track intake, not this elder follow-up charter; authoring receipts PR59 belongs to another actor.

Publish a new self-contained flat Markdown review packet and commit-pinned download in issues608/621, with normal protected PRs and exact-head gates. Prior elder acceptance does not certify the new head. No release or live delivery is claimed; live account/recipient qualification remains external. All decisions this session are filed in this SOW chain: yes.
