---
sow: zeoconnect-ui
project: zeoconnect
n: 26
rev: z
schema_rev: 17
genre: sow
created: '2026-10-18'
updated: '2026-10-18'
status: HELD
lifecycle: RECON
execution_id: ZEOCONNECT-UI-SOW-5
requested_by: 'Architect ans_93eaaff253c3a67f and msg-architect-20261018T031323Z-c6fc59'
supersedes: y
issue_first: true
sow_repo: matorclawson/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-ui/records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-ui/zeoconnect
branch: zeoconnect-ui/members-activity-pages-20261018
records_branch: records/zeoconnect-ui
last_head_work_repo: fd65a2907b9a52dcac6b86a7ae487a09e8ec9e71
last_head_sow_repo: 1434a469cfb11c4abd4c1a39d2acd49d6b0fdefa
last_host: Mac-mini.local
restaufwand: 1
ledger:
  - claim: gmail-path-first-then158-members-activity-and-combined-followups
    state: FINDING
    commit: 'matorclawson/zeoconnect@fd65a2907b9a52dcac6b86a7ae487a09e8ec9e71'
    gate: Architect-order
    check: 'ans_93eaaff253c3a67f: Gmail first, Google connect/reconnect UI if maintainer needs it;158 next, then Members/Activity, then combined audit follow-ups; A/B held'
  - claim: google-reconnect-entry-gap-is-static-candidate-needing-owner-supported-flow
    state: HELD
    commit: 'matorclawson/zeoconnect@fd65a2907b9a52dcac6b86a7ae487a09e8ec9e71'
    gate: source-inspection-only
    check: 'connections list reconnectable is key_names (HubSpot/Kit); Google has Connect another account only when available; no same-account repair/re-enrol guarantee inferred, no provider/production execution'
next_three_acts:
  - 'Reply both Architect messages accepting order and credential rule; ask maintainer whether Gmail needs Google connect/reconnect UX and which supported flow to target'
  - 'Inform existing council scope route of changed order without repeating question; retain ready preparation and no competing PR'
  - 'Execute any owner-confirmed bounded Gmail UI request first with local mocks; otherwise preserve current source and assigned158/Members sequence'
---

# SOW 26: Gmail priority and the identity-gateway credential rule

Main initiative remains charter owner-flow WEB UX; immediate priority is Gmail-path Google connect/reconnect UX if zeoconnect needs it. Architect ans_93eaaff253c3a67f answers the consolidated open list: first Gmail-path work (p0 msg-architect-20261018T031229Z-a3b4a7 is referenced, not read here), then158, then our Members/Activity presentation PR, then combined-audit shared-header/Home-grid/return-path follow-ups. Earlier revoke/pairing A/B remain held. This resolves queue/follow-up priority; no need to resend reset questions. Preparationfd65a29 remains committed/gated/pushed at records1434a469c receipts:2302 passed/537 skipped/91.26%,16 browser checks. No new source or PR,158 still holds slot. Parent charter ACTIVE; execution5 continues.

Architect broadcast msg-architect-20261018T031323Z-c6fc59 binds DECISION-zeoconnect-is-the-identity-gateway-v1 addendum: never ask operator for key/licence/token; already-given credentials move once into ZEOconnect via ops, at most confirming click and no re-paste; apps request registered/scoped access through Broker. Missing providers go to zeoconnect; existing location may continue pending support, no renewed ask. We have no outstanding credential ask to withdraw. No credential values/files/inventory are read, no new identity/key/OS user is created. Ops owns the requested inventory/import programme; UI does not assume custody or ask the operator to supply values. Only synthetic fixtures used for our already-completed validation.

Useful independent static Google entry-path check atfd65a29: app/web/browser.py list_connections supplies reconnectable=sorted(key_names), and key_names contains HubSpot/Kit only. connections.html offers per-card Reconnect only for those providers; Google instead has Connect another Google account when google_available. Existing connect_google.html supplies address/consent/label, state retry/start-again and success navigation, without key entry. Candidate gap is discoverability of repairing an existing Google account, not evidence that a new Reconnect button can actually repair it. Same-account credential replacement/re-enrol and label-policy behavior belong to maintainer-owned OAuth paths; ask owner which supported flow Gmail requires before any UI change. No live provider, credential or production request, no backend edits or claim of Gmail readiness.

Next objective is owner coordination of the conditional Gmail UI need and a locally mocked bounded fix if requested, before158/Members slots. Ask maintainer for the blocking flow and supported repair path; independent source inspection above is complete while waiting, without inventing provider semantics. Reply both actionable Architect messages, retain source freeze where reviewed, and send changed order to existing Ledger scope discussion as status only. Final Ledger ans_f1d09c6c58c893ac confirms next-scope question routed once as msg-zeo-ledger-20261018T031124Z-5662dc, no carry verdict; read without loop. All new records carry exact sow: ZEOCONNECT-UI-SOW-5 and are committed/pushed; no unchanged gate rerun for this record-only update. All decisions/ruling requests this session are filed in the SOW chain: yes.
