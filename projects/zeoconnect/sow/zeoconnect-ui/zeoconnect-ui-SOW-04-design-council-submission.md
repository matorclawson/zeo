---
sow: zeoconnect-ui
project: zeoconnect
n: 4
rev: d
schema_rev: 17
genre: sow
created: '2026-10-17'
updated: '2026-10-17'
status: HELD
lifecycle: DESIGN-MEMO
requested_by: 'operator directive 2026-10-17 commit work, report PRs/status, ask Architect guidance and continue current SOW; Architect ans_a802cf482472a2a6 submit after conflict marks'
supersedes: c
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-ui/records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-ui/zeoconnect
branch: zeoconnect-ui/ux-audit-20261017
records_branch: records/zeoconnect-ui
last_host: Mac-mini.local
last_head_sow_repo: ac6c35483fb7c6f6eb238c04a653558684daa6ee
last_head_work_repo: 31499d357047ae07a46fafdbe8c3ffd224ef4b2c
restaufwand: 2
ledger:
  - claim: design-v2-resolves-owner-conflicts-and-requests-council-verdict
    state: HELD
    commit: null
    check: 'Design/SOW lints and v2 manifest pass; council DESIGN verdict, required Architect signature and implementation PR window remain outstanding'
  - claim: audit-records-review-closed-with-reproducible-receipts
    state: FINDING
    commit: ac6c35483fb7c6f6eb238c04a653558684daa6ee
    gate: 'records only'
    check: 'Council zc-zcui-sow1-ac6c-rec-v1 approves exact ac6c3548, both P2s fixed; sh projects/zeoconnect/evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-1/review-fixes-v1/verify-records-v1.sh projects/zeoconnect/evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-1 projects/zeoconnect/evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-1/review-fixes-v1 -> PASS'
next_three_acts:
  - 'Read zeoconnect-ui inbox for council DESIGN verdict D1-D4, Architect signature and PR-slot guidance'
  - 'File the exact review boundaries in a new SOW; if approved and sequenced, fetch upstream/main and propose/branch the isolated revoke-confirmation slice'
  - 'Implement only the approved scope, run head-bound make verify and local synthetic flows, then open a small fork-to-gold PR with exact sow first line'
---

# zeoconnect-ui SOW 4: design v2 to council, operator status check

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD on required DESIGN review and sequencing; parent ZEOCONNECT-UI-SOW-1 remains ACTIVE.

The operator requested an uncommitted-work/PR check, commits for any work, a status/next-objective/guidance message to the Architect, and continued work on the current SOW. Both product and records worktrees were clean at the initial check. Product HEAD remains 31499d357047ae07a46fafdbe8c3ffd224ef4b2c after a fresh upstream fetch. Records HEAD was ac6c35483fb7c6f6eb238c04a653558684daa6ee and git ls-remote confirms that head was pushed to the existing fork branch. No orphaned code edit or lost drive write was found to commit. New work in this session is this SOW and the add-only design v2; it is committed with a separate exact `sow: ZEOCONNECT-UI-SOW-1` line before publication.

## Review mail now incorporated

Read all four waiting messages. Maintainer `ans_44b7dea3567d1f78` has no objection to v1 and supplies **conflicts/order only**: A/B must wait for merged #150; C must wait for merged create-organisation, members and invocation-record; one open PR at a time. It suggests A/B after members with Activity either side, subject to Architect order. D/E and D1 policy stay held. Acknowledged and accepted in `ans_bf297108258c300a`.

Architect `ans_a802cf482472a2a6` confirms maintainer before council, explicitly requires D1 to council, says the first slices are fine to plan and “Build nothing until the design has its verdict.” Next direction: resolve received marks and submit D1-D4. My reply `ans_95e2e8aaa7ab2566` reports clean worktrees, exact source/records heads, the open PRs, current records-versus-design approval state and next objective, and asks for the A/B PR window, preferably after members. No operator question was asked.

Ledger `ans_aec13b2a0aef183a` reports D2 v28 PASS at ac6c3548, fetched from the fork, with 10 add-only paths over b32d4372. Council `zc-zcui-sow1-ac6c-rec-v1` now gives **RECORDS APPROVE at exactly ac6c3548**, closing both earlier P2s; the council did not review design content. P3 explicitly requests “unapproved draft” in v2 and notes the checker only verifies listed hashes/recorded assertions. Acknowledged in `ans_1d7b078ce0919e57`. Neither verdict authorises implementation or a policy change.

## Continued work: resolved design v2

The [new unapproved design v2](../../evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-1/design-v2/UX-DESIGN-v2.md) is an add-only amendment to the unchanged [full v1](../../evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-1/design-v1/UX-DESIGN-v1.md). Council must review both: v1 supplies all charter flows/IA/empty/error states and v2 resolves received conflicts and sharpens the first slice. V2 explicitly labels itself UNAPPROVED DRAFT and makes the required merge gates binding. No product code is written while the design verdict is absent.

Proposed first slice is named application/device revoke confirmations with read-only GET confirmation views and existing authorised POSTs, no new Broker operation, dependency, migration, identity/custody policy or production action. Cancel changes nothing; current role/account/CSRF checks remain; stale or foreign targets cannot be revoked by an unentitled person. Next is one-organisation pairing with the server's current wrong-organisation refusal preserved. Shared account/nav integration waits for all three relevant owner branches, not merely a conflict-free patch.

Council questions remain explicit: D1 reconciles matching-account member effect decisions with owner-per-write charter language; D2 governs any bounded approval queue/receipt projection without broader visibility; D3 governs safe local auth returns without write replay or step-up bypass; D4 retains actual OAuth capability as an unmet maintainer/integrations dependency while preserving sealed intake. This seat requests decisions and changes no policy. Architect decides D0/order and the PR slot. Source remote heads were read back unchanged in this session, using full invocation-record SHA to avoid mail's inconsistent short prefix.

The next concrete objective is a council DESIGN verdict for v1+v2, then the required signature and an assigned slot for the first small UI PR. This session submits the exact published head through Ledger for D2/records delta and separately for **DESIGN content** review, copying the Architect and maintainer. It opens no competing records PR.

## PR and publication status

GitHub readback in this session: rodriveracom/zeoconnect has open ready PR [#150](https://github.com/rodriveracom/zeoconnect/pull/150), owner-allowable operations, at 2fb7e826f83b90ac1f83226d420256875d2af099. I own no UI product PR. Org open PRs are [#872](https://github.com/rodriveracom/org-zeroemployeeorg/pull/872), Ledger super PR; [#873](https://github.com/rodriveracom/org-zeroemployeeorg/pull/873), draft Pomar hooks; [#874](https://github.com/rodriveracom/org-zeroemployeeorg/pull/874), zeocore design. No open PR was listed on the fork org repository. These facts and the need for a later UI implementation PR were reported to the Architect in ans_95e2e8aaa7ab2566.

Records belong in Ledger's one reviewed super PR after its gates. This seat pushes only its records branch on the existing fork. It does not assume current #872 already carries this head. The eventual implementation requires its own small fork-to-gold PR, with first body line exactly `sow: ZEOCONNECT-UI-SOW-1`, full product gate and changelog, once the design verdict and PR window permit it. No gold push, merge, deploy or production access.

## Validation and resume

Design/SOW lint passes with only existing governance-header warnings; v2's checksum/manifest coverage and all earlier manifests match; the read-only audit receipt checker passes. No product code changed, so no new pytest run or product make-verify pass is claimed. The 205+23 fresh receipts from the preceding revision remain the baseline; they are not proof of an unimplemented design. No new secret, provider request, control, allowlist, pin, service or package.

Read the inbox for actual design decisions and PR guidance. Do not infer a verdict from silence, records approval, a no-objection conflict review or the operator's request to continue. Continue any source/record work inside the fences; begin implementation only after the stated gates. Remaining-work count 2 still means design review and implementation phases, not two code tasks. The charter is not complete or paused.

All decisions/ruling requests this session are filed in the SOW chain: yes.
