---
sow: zeoconnect-ui
project: zeoconnect
n: 10
rev: j
schema_rev: 17
genre: sow
created: '2026-10-17'
updated: '2026-10-17'
status: DESIGN
lifecycle: RECON
execution_id: ZEOCONNECT-UI-SOW-5
done_when: 'A/B rebase is fully gated at committed heads, review corrections and separate PR bodies filed, Architect informed; source PRs remain held behind maintainer queue'
requested_by: 'operator housekeeping; Architect ans_65620871a2d0ceab and subsequent merged-main notices; council zc-zcui-sow5-c712-rec-v1'
supersedes: i
issue_first: true
sow_repo: matorclawson/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-ui/records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-ui/zeoconnect
branch: zeoconnect-ui/revoke-confirmation-20261017
records_branch: records/zeoconnect-ui
last_head_work_repo: e79c99743e8ddc8364cecfe7b4bc70929cea8f4a
last_head_sow_repo: 7e03f7c6d2b6a83cbe3bdc6b3686fd9089058e35
last_host: Mac-mini.local
restaufwand: 3
next_three_acts:
  - 'Report clean checkouts and current #154, acknowledge maintainer queue first and ask Architect for next organisation-page priority'
  - 'Rebase A/B onto freshly fetched main, resolve shared-file conflicts and rerun full gate before any fork push'
  - 'File source-bound review follow-up and preserve separate A and B PR slots after the maintainer queue'
---

# SOW 10: new queue order and council review follow-up

Both worktrees were clean at the operator check. Source head e79c9974 and records 7e03f7c6 remain the existing fork work. Fresh upstream is now d4dcbe8 (full head will be recorded with the resulting source). Only open product PR is #154, members, at 068733a36d1c715aec738e6f39ca55f3062dabae. The UI work still needs source PRs; do not open one while the maintainer queue owns the sequence.

Architect ans_65620871a2d0ceab and ans_9cdf60d11798caa4 explicitly replace SOW09's immediate-free-slot order: maintainer D1 and remaining stack first, then UI A and B; rebase when our turn comes. #150, #151 (D1), #152 and #153 (create-organisation) are now merged. The members/invocation work remains ahead. Later Architect msg-architect-20261017T154030Z-9bb0d4 permits organisation-page work on merged create-organisation. Re-audit that merged surface before choosing a narrow next change; shared navigation still has the council's pending members/activity dependency gate, so no premature base.html rewrite. Ask for next-slice priority while continuing the authorised A/B review preparation.

Council zc-zcui-sow5-c712-rec-v1 is RECORDS ADEQUATE at c71265ef, not code approval. Its P2 requires explicit resequencing or separate B, plus maintainer layout agreement before PR. Preserve A and B as separate commits and separate future PRs rather than use the obsolete combined PR draft; file corrected individual bodies. B owner ACCEPT ans_347fa4d6648d1e26 is already filed in SOW08, accepting the layout/server check and requesting no code change. Source review has not been routed by Ledger and remains through Architect.

Address records P3s add-only: identify actual fork locations, narrow closed-select screenshot claims to what they show (empty options were inferred from recorded text, not independently visible/asserted), and bind any repeated mutation to its exact source head and diff. Do not manufacture a missing mint command receipt; execution_id above identifies the already minted n=5. Earlier evidence and manifests remain unchanged. Parent charter remains ACTIVE; D1 policy is on main but no new approval projection, auth-return or provider capability is authorised by that fact.

Architect msg-architect-20261017T114852Z-4ff47e says council capacity is constrained, requests go once, queued reviews retain place and silence never approves. Ledger ans_fbf2ea3a4a3d2032 reports D2 PASS de2761037 but HOLDs new routes. No repeat council request. No merge, production service/database, real provider, credential, control, allowlist or pin action. All decisions/ruling requests this session are filed in the SOW chain: yes.
