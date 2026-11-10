---
sow: zeoconnect-ui
project: zeoconnect
n: 20
rev: t
schema_rev: 17
genre: sow
created: '2026-10-18'
updated: '2026-10-18'
status: FINDING
lifecycle: RECON
execution_id: ZEOCONNECT-UI-SOW-5
requested_by: 'Architect ans_4102315c3bfca074; operator continue/status directive'
supersedes: s
issue_first: true
sow_repo: matorclawson/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-ui/records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-ui/zeoconnect
branch: zeoconnect-ui/members-activity-pages-20261018
records_branch: records/zeoconnect-ui
last_head_work_repo: e172fcf9b8fa96ee8ec1c3bd6e8de578eae9612c
last_head_sow_repo: 3a2d717b7f4ee61268ee30d25d42d1255d1b67cc
last_host: Mac-mini.local
restaufwand: 2
ledger:
  - claim: organisation-pr155-owner-source-review-has-no-objection
    state: FINDING
    commit: 'matorclawson/zeoconnect@0d7c211f4f3e95fbe183896c84c85c48b7aae5a7'
    gate: maintainer-source-review
    check: 'ans_6f2f4d5aca9196ed NO OBJECTION; LOW current-nonowner404 acceptable without change; not council verdict'
  - claim: separate-main-based-members-activity-preparation-authorised
    state: FINDING
    commit: 'rodriveracom/zeoconnect@e172fcf9b8fa96ee8ec1c3bd6e8de578eae9612c'
    gate: Architect-scope
    check: 'ans_4102315c3bfca074: prepare, commit/gate; no new PR and do not touch155; council findings155 first as ONE delta'
next_three_acts:
  - 'Reply owner/Architect; propose bounded existing-page presentation fixes to owner before edits; keep155 unchanged'
  - 'Reproduce layout/flow issues locally with synthetic fixtures, implement templates/scoped CSS only, browser-check and full-gate committed source'
  - 'Publish finished preparation receipts and status; no PR until assigned; prioritise incoming155 council findings as one delta'
---

# SOW 20: bounded Members and Activity preparation

Main initiative remains the charter web UX programme under already-minted execution SOW5. PR155 organisation slice remains the sole OPEN/DRAFT PR at0d7c211, unchanged. Maintainer ans_6f2f4d5aca9196ed has NO OBJECTION at that exact head. Its LOW note (current nonowner gets404 even if owning another organisation) needs no change; header-switch guidance is accepted. Council receipt ans_85dd340b3be93c9a confirms route msg-zeo-ledger-20261017T213934Z-9ff238. No council source verdict yet, no duplicate request or approval by silence.

Architect ans_4102315c3bfca074 explicitly permits preparing Members and Activity against merged154/156 APIs on a new fork branch from main: commit/gate, open no PR, do not touch155 head; answer council findings155 first as ONE delta. Fetched main e172fcf is unchanged; both worktrees clean on entry. New branch zeoconnect-ui/members-activity-pages-20261018 starts there. Parent charter stays ACTIVE and no runtime mint is needed.

Design boundary before edits: improve only members.html, invocations.html and scoped zeo.css. Existing paths, forms, field names, escaping, CSRF, authority, sign-in age, last-owner protection, removal confirmation, invite account choices/code handling, report data/outcome values/window/caps and tenant boundaries stay with merged implementation. No browser.py, identity/service/API/SQL/migration/dependency or provider/production change is proposed. No new member/activity action, policy or D1 dependency. These are existing-page presentation fixes, not a new organisation-boundary feature; existing council design conditions continue to apply to later source review.

Candidate fixes to qualify locally: table overflow contained in named keyboard-scrollable regions with column headers; exact-filter help and one-click reset using existing GET; clear headings/recovery in existing Activity refusal/error states; explicit no-pending-codes state; target-specific accessible names for existing member actions; long member labels contained without global header rewrite. Choose only fixes supported by the local walk, then compare screenshot/layout and keyboard behavior. Preserve raw displayed report outcome strings and all existing read/write enforcement. No invitation code or browser session is captured in evidence; fixtures synthetic and local only. No backend change means no new security-check mutation is claimed; existing meaningful service/route tests plus full gate and browser checks qualify this presentation slice. Numbered changelog belongs to its future assigned PR and will be added/gated then.

Next objective is finish and gate this permitted presentation preparation, then report exact-head receipts to Architect/owner and retain no-new-PR restriction. Ask Architect for guidance on next preparation priority. Source findings on155 take priority; one consolidated delta when they arrive. Remaining2 is preparation and review. All decisions/ruling requests this session are filed in the SOW chain: yes.
