---
sow: zeoconnect-ui
n: 5
schema_rev: 17
project: zeoconnect
status: DESIGN
lifecycle: DESIGN-MEMO
created: "2026-10-17"
updated: "2026-10-17"
genre: sow
rev: e
done_when: 'make verify -> exit 0 at committed product head; local synthetic clicks confirm named revoke and single-organisation pairing; fork branch pushed with sow trailers; PR waits for repository slot'
restaufwand: 2
sow_repo: matorclawson/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-ui/records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-ui/zeoconnect
branch: zeoconnect-ui/revoke-confirmation-20261017
records_branch: records/zeoconnect-ui
last_head_sow_repo: 6bdbb5778db1d61cb06b4463d0ef1fed163466a7
last_head_work_repo: 31499d357047ae07a46fafdbe8c3ffd224ef4b2c
last_host: Mac-mini.local
requested_by: 'operator directive 2026-10-17, Architect go ahead implement revoke confirmation then single-org pairing now on fork; hold PR until #150 slot frees'
supersedes: d
issue_first: true
ledger:
  - claim: slices-a-and-b-authorised-for-local-implementation
    state: HELD
    commit: null
    check: 'Latest Architect user instruction authorises implementation now despite unmerged #150; council zc-zcui-sow1-6bdb-design-v1 partial approval, existing policy and D1-dependent slices unchanged'
---

# SOW-05: Revoke confirmation and single-organisation pairing

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** DESIGN, implementation authorised; parent ZEOCONNECT-UI-SOW-1 remains ACTIVE.

Minted with `zeo sow new zeoconnect zeoconnect-ui --title ... --json`, returning stream zeoconnect-ui and n=5. Implementation commits and the eventual PR use the minted reference `sow: ZEOCONNECT-UI-SOW-5` on its own line. The parent charter remains the authority and this record defines its A/B implementation slice.

## Problem

Applications and devices can currently be revoked by submitting from their source page without a separate named confirmation. Pairing offers two organisation selectors whose application choices become stale. The audit and design v1/v2 document both behaviours.

## Desired invariant

Opening or cancelling a named revoke confirmation changes nothing. An explicit confirm uses the existing authorised POST and can revoke only the permitted target. Invalid, inaccessible or ended targets do not expose a new action. Pairing has one header-selected organisation and freshly loaded applications; the existing server checks still reject a wrong-organisation application. No effect-approval policy, identity/custody authority, database schema, operation grant, control, allowlist, pin or production service changes.

## Approach

Council `zc-zcui-sow1-6bdb-design-v1` gives DESIGN PARTIAL APPROVE for A/B/C with gates and holds D/E/F. The latest Architect user instruction expressly says implement A then B now on the fork branch, hold the PR while #150 occupies the slot, and build nothing depending on D1. This is the newer execution authority for working before #150 merges; it does not authorise a competing PR or any D1 policy change. Fresh upstream remains 31499d3; branch cut from that fetched main.

Implement A as read-only confirmation GETs and template links to those pages, keeping existing revoke POSTs and session-scoped authority. Add behaviour tests for cancel, target naming, explicit mutation, foreign/invalid/stale records and failures. Commit and gate the completed slice. Then implement B's single header organisation layout and regression tests for organisation switches and wrong-organisation application refusal. No base.html rewrite and no auth-return or approval queue work.

No dependency or migration. Keep heavy artifacts on ZeoWork. Run tests under a clean environment with synthetic/local fixtures and no real remote/provider requests. Gate logs record source head, command and exit status. Screenshots contain synthetic public content only. No secrets or filled codes are recorded.

Only report to Architect when a slice is finished, or on a concrete blocker, per the current user instruction and `msg-architect-20261017T035641Z-235b84`. The source PR remains held while #150 is open. After it merges, fetch/merge upstream, resolve shared-file conflicts, rerun gate if changed and open the fork-to-gold PR with first body line exactly `sow: ZEOCONNECT-UI-SOW-5`. Add the numbered changelog fragment when that PR number exists; do not invent/reserve a number or open a conflicting PR to obtain it.

## Done when

`make verify` exits 0 for the committed source; local synthetic browser tests show the explicit confirmation and pairing flows; gate receipts and evidence are recorded; the branch is pushed only to the fork. PR creation is conditional on the one repository slot being free. Design/records approval does not imply product review or deployment. The remaining-work count is the two local implementation slices. D1 and the later held design work remain outside this minted slice.
