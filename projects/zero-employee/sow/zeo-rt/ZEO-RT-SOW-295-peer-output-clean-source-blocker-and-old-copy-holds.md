---
sow: zeo-rt
project: zero-employee
n: 295
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 294
requested_by: "operator directive 2026-10-12"
status: FINDING
lifecycle: RECON
done_when: "Exact source pin -> unquoted external clean operands identified; static request-changes filed and sent owner/Council"
restaufwand: 4
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-ax-discovery-20261012
last_host: matormini
last_head_sow_repo: d582ed13a
last_head_work_repo: d582ed13a
next_three_acts:
  - "Send pinned static blocker to source owner and Council"
  - "Complete own clean final ENG qualification and review packet"
  - "Review corrected peer source on ordinary ENG after before-effects plan"
ledger:
  - claim: pr12-unquoted-external-output-clean-operands
    state: VERIFIED
    commit: 96bc42d30b68020cec2e50848c8028c734719185
    check: "Pinned Makefile blob a20e1b9c0fe373a5bd898cc228b1a57910015ad5 lines13/42/45/56 -> unquoted OUT expands into multiple shell operands; static source only, no clean executed"
---

# Source review refuses unsafe new external clean operands

Zeoa PR12 source request names96bc42d30b68020cec2e50848c8028c734719185. Exact contents API at that commit returns Makefile blob a20e1b9c0fe373a5bd898cc228b1a57910015ad5, sha2563003f2d844376da0534ede87f9c818ed679cf107fde82973164ccbe9e9a446ec. Static source verdict REQUEST_CHANGES: one MEDIUM. New ZEOARCHITECT_OUT reaches unquoted build and recursive clean operands; a legitimate space-bearing directory /tmp/a b produces rm arguments /tmp/a, b/bin, /tmp/a, b/dist, including unintended /tmp/a. No clean command was executed, no hypothetical injection was acted on, and author make-verify PASS is not an independent RT behavior result. Default output remains checkout rather than enforced host-local work root. Quote each operand and validate/refuse unsafe root/checkout/out-of-owned-root paths, or defer external deletion until the sanctioned Runtime cleaner can enforce it. Retain a no-effects argument/path fixture on the admitted worker. The remaining source review is deferred to a corrected successor, not approved wholesale from this blocker.

Additional old-copy read-only inventory: all six named paths are UID501; sparsebundle/VM containers and original outage archives/patches mean metadata alone cannot establish no unpushed/uncommitted/private preservation data. Verdict KEEP pending actual embedded/branch/nonGit coverage. The first root remains KEEP active source/records and original preservation backup with incomplete remote archive proof. No image mount, deletion, credential/backup content read or automated move occurred. Largest first deletion permission is not implied. This is a bounded initial inventory, not a completed every-repository audit.

All decisions/findings represented here are filed: yes. Runtime hygiene source69bfe427 is independently qualifying on ordinary ENG; it is not live. Actual source PR247 merged at fc8b74f8, so the next Runtime PR can be a separate clean increment. Source qualification, source review, signed publisher conformance and deployment remain distinct.
