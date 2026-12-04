---
sow: zeoconnect-ui
project: zeoconnect
n: 12
rev: l
schema_rev: 17
genre: sow
created: '2026-10-17'
updated: '2026-10-17'
status: HELD
lifecycle: RECON
execution_id: ZEOCONNECT-UI-SOW-5
requested_by: 'Architect ans_e5282745b1501836; operator housekeeping and continue-current-SOW instruction'
supersedes: k
issue_first: true
sow_repo: matorclawson/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-ui/records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-ui/zeoconnect
branch: zeoconnect-ui/organization-pages-20261017
records_branch: records/zeoconnect-ui
last_head_work_repo: 26da14c7c19933c2955792a575e349f5b77880d3
last_head_sow_repo: f0ac93a57caa507a1dd5444a505dbe124a556744
last_host: Mac-mini.local
restaufwand: 2
ledger:
  - claim: narrow-organisation-list-and-create-slice-implemented-and-gated
    state: FINDING
    commit: 'matorclawson/zeoconnect@26da14c7c19933c2955792a575e349f5b77880d3'
    gate: make verify
    check: 'Exact-head log exits 0; 2237 passed, 470 skipped, 91.57% coverage; ten added regressions, two killed mutations and eleven fresh local browser captures'
  - claim: separate-a-and-b-rebased-and-locally-gated-with-review-corrections
    state: FINDING
    commit: 'matorclawson/zeoconnect@852e5fccf5f8d9e480bb04ceef02cbeb9f3a676d'
    gate: make verify
    check: 'A182f30de passes 2242/470, B852e5fcc passes 2246/470, both 91.71%; separate future PR bodies, source bundles and council records corrections filed at f0ac93a57'
next_three_acts:
  - 'Report finished organisation slice and exact evidence to Architect and maintainer for review; source council routing remains Architect-directed'
  - 'After #154 merges, fetch/rebase organisation branch and fully re-gate the resulting head before its one-slot fork-to-gold PR'
  - 'Keep A/B in later separate slots with their own rebases/gates; retain later shared-navigation and approval/provider gates'
---

# SOW 12: organisation pages finished locally; PR held

The Architect's newly prioritised organisation-list/create slice is finished on fork branch zeoconnect-ui/organization-pages-20261017 at 26da14c7c19933c2955792a575e349f5b77880d3, pushed and read back. [Result/evidence](../../evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-5/organization-pages-v1/RESULT-v1.md) includes source hashes/bundle, full gate, exact mutant diffs, browser observations/screenshots and prepared first-line-sow PR body. This is not a PR, merge, deployment or source-review approval. Parent ZEOCONNECT-UI-SOW-1 remains ACTIVE; execution/trailers remain ZEOCONNECT-UI-SOW-5.

GET /organizations presents only the same bounded verified memberships already used by header/account, requires ownership of the selected organisation, and switches through the existing checked POST. Creation keeps the merged #153 authority; presentation adds Cancel/list paths, native validation matching server grammar, an explicit created result and truthful feedback restricted to an existing owned membership. A page-scoped grid fix resolves reproduced 320px overflow; shared header changes only add one owner menu link. No Members/Activity, A/B, auth-return, approval discovery, provider, identity/SQL/custody, migration, dependency, control, pin or allowlist change. The new route's owner predicate is tested and mutation-proved; no existing mutation authority is broadened.

Full make verify passes at the final committed head: 2237 passed, 470 skipped venue cases, 91.57% coverage, Go checks and deploy-release self-test passed. Focused organisation/create run passed 38 tests. Eleven fresh local captures prove owner list/create/cancel/result/switch, native validation, duplicate/member/session refusals, keyboard menu and no overflow at 1440/720/390/320. The 720px view is a zoom-layout proxy, not native browser zoom proof. Superseded pre-fix gate output and an unsuitable CSS-root-zoom experiment are excluded from passing evidence. Scratch database/TLS disposed; all content synthetic. No PostgreSQL/live-provider/production claim.

Earlier A and B are also rebased onto main d4dcbe8 and fully gated on separate fork refs: revoke-only-20261017 at 182f30de, single-org-pairing-20261017 at 852e5fcc (stacked on A). [Follow-up](../../evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-5/review-followup-v1/RESULT-v1.md) at f0ac93a57 supplies separate PR bodies, fork-qualified source hashes/bundles, fresh browser/mutation evidence and add-only answers to council zc-zcui-sow5-c712-rec-v1. B layout acceptance is filed; the old combined PR body is obsolete. These remediation records do not claim new council acceptance or final-head owner approval.

Current open product PR is #154 members at 068733a36d1c715aec738e6f39ca55f3062dabae. Architect ans_e5282745b1501836 explicitly orders this narrow organisation slice after #154, then A and B. No competing source PR is opened. The maintainer received one proposal before code, msg-zeoconnect-ui-org-list-create-proposal-0e71960a-20261017; owner/source review is pending. Council capacity/one-request rules remain: no duplicate council request, no approval by silence, routing through Architect. Records adequacy at c71265ef and D2 on older heads do not apply as source approval or as a new-head D2 receipt.

Next objective is review and the authorised free-slot organisation PR. Fetch/rebase onto merged #154 and rerun the entire gate at the resulting committed head; number the temporary changelog after a PR exists, gate any resulting new head before push and update PR evidence. PR first line and every commit carry sow: ZEOCONNECT-UI-SOW-5. Remaining count 2 is review plus slot/rebase/PR; wider charter work remains. All decisions/ruling requests this session are filed in the SOW chain: yes.
