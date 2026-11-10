---
sow: zeoconnect-ui
project: zeoconnect
n: 11
rev: k
schema_rev: 17
genre: sow
created: '2026-10-17'
updated: '2026-10-17'
status: DESIGN
lifecycle: DESIGN-MEMO
execution_id: ZEOCONNECT-UI-SOW-5
requested_by: 'Architect ans_e5282745b1501836: organisation list and create page next, after #154; A/B follow'
supersedes: j
issue_first: true
done_when: 'Owner lists only their existing verified memberships, switches and creates through existing checked forms; fixed refusals remain; meaningful tests, local browser proof and full make verify pass at committed head; fork pushed, PR waits for #154'
sow_repo: matorclawson/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-ui/records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-ui/zeoconnect
branch: zeoconnect-ui/organization-pages-20261017
records_branch: records/zeoconnect-ui
last_head_work_repo: d4dcbe8906479b7f339da3c0c356b160d9c51e98
last_head_sow_repo: 0e61ca5f05d30633436468018e8175cc7af97da7
last_host: Mac-mini.local
restaufwand: 3
next_three_acts:
  - 'Finish the already-running B full gate and preserve separate A/B source receipts'
  - 'Implement a narrow owner organisation list and creation presentation on a fresh main branch; no members or activity'
  - 'Gate, file browser/evidence and obtain review; open only after #154 merges, then A/B later'
---

# SOW 11: organisation list and create-page presentation

Architect ans_e5282745b1501836 explicitly sets the next narrow priority and order: owner organisation list plus creation against merged #153, clear errors, no members/activity, fork gated, PR only after #154 merges; A and B follow. This supersedes SOW10's wait for the entire maintainer queue for this specific narrow organisation slice. It does not authorise a broad shared-navigation rewrite or bypass council source review. Parent charter remains ACTIVE, execution and code trailers remain `ZEOCONNECT-UI-SOW-5` as the Architect names.

The local merged-flow re-audit already proved existing owner creation, duplicate refusal, explicit switch and member refusal with six synthetic desktop/phone captures. Create-organisation is maintainer functionality and remains its authority. Add GET /organizations as a read-only presentation of the same bounded verified memberships already used by the header/account. Require ownership of the current organisation, using the existing signed-in/current-role checks. No new database read model, grant, table or identity policy. Other subjects/inactive memberships remain excluded by the existing repository. Cards name organisation, short address and existing role; indicate current selection; switch only through the existing checked POST /organization to Connections.

Make the list reachable by a small owner-only entry beside the existing Create link in the organisation menu, not a header rewrite. Creation keeps the existing GET/POST API, current-owner rule, origin/CSRF, recent-sign-in, caps, reserved-name and other server validation. Add clear return/cancel paths, align native short-address validation with the existing server grammar, and make a created result an explicit result with a switch/list link rather than a second implicit creation form. No hidden retry, auto-switch or repeated write. Retain fixed duplicate/limit/refused/reauth/outage messages and escaped input values.

Before code, send the maintainer one concrete proposal naming this shape and ask for ownership review. Council's existing context/create-flow design remains the presentation basis; final source review is mandatory. Tests must catch owner-role removal, another subject/inactive membership exposure, changed membership before POST, list reads mutating data, unsafe switch/CSRF, misleading creation result and creation regression. Native validation is a usability hint; server authority remains independently tested. New browser proof uses only SQLite/MockTransport and local HTTPS; no invite values, providers or production. Full gate binds the exact committed source and passes before any fork push.

Separate branch from freshly fetched main; no A/B changes in this earlier PR. No members, activity, approvals, auth-return, provider OAuth, secret/custody, migration, dependency, control, pin, allowlist, merge or deployment. #154 still owns the one PR slot. A/B keep separate future PR bodies per council routing P2, with B owner layout acceptance already filed. Council capacity rules prohibit duplicate requests or approval by silence. All decisions/ruling requests this session are filed in the SOW chain: yes.
