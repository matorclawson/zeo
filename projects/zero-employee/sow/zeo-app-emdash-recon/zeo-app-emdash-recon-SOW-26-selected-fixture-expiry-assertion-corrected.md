---
sow: zeo-app-emdash-recon
n: 26
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator latest elder comments requiring selected-row expiry correction
branch: master/zeo-console-trial-polish-20260909
issue_first: true
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-app-emdash-recon-20260907
supersedes: 25
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/master-zeo-console-20260907
---

# Selected fixture expiry assertion corrected in v12

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD on the unlocked desktop for actual-window evidence

Issue614 comments 5593570169 and 5593571269 accept the bounded polish at source-review scope and identify the stale renewal-copy wait in v11. The refusal at locked preflight hid a later assertion that could not pass; it was a known source defect, not merely absent native evidence. The Principal owns the missed consumer of the changed copy. No other product or architecture correction was requested.

At 8efa6bc6e51162e2b48213b9d947c880c16fcca8, v12 preserves v11 and replaces the global stale-copy wait with selected_expiry(0) after selecting the fixture and proving its rendered marker. The helper requires the selected row's exact full admission identity and fixture label, then a complete positive remaining-minutes line from that row's text. A label elsewhere in the window cannot satisfy it. Existing policy tests still own expiry calculation boundaries; the helper makes no atomic multi-query AX claim.

The private zeo-selected-expiry-regression-v1.py extracts the actual v11 predicate and v12 functions from their ASTs. Controlled accessibility responses reproduce v11 rejecting the current label. Eight literal v12 cases pass, including wrong admission, wrong row name, global-only expiry, expired row and zero minutes. It is a predicate regression, not native window evidence. Ruff checks and full make verify passed. Native app, probe, policy, renderer and runtime source are unchanged, so their prior build/component records apply to identical bytes.

The v12 actual-window preflight still returned77 with locked=true, Accessibility=true and Screen Recording=true. No new capture permission is needed and no updated screenshot or native full-ID/geometry PASS is claimed. After unlock, run make verify-operator-window on this branch, preserve actual-window evidence, inspect the split and publish a new packet/screenshot revision. Rod's laptop and real-seat working-session gates remain separate. This correction updates existing PR100; the follow-up single-file packet is a new Rev2 rather than an in-place replacement of Rev1.
