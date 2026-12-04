---
sow: zeoconnect-ui
project: zeoconnect
n: 6
rev: f
schema_rev: 17
genre: sow
created: '2026-10-17'
updated: '2026-10-17'
status: FINDING
lifecycle: RECON
requested_by: 'zeoconnect-ui#5, latest Architect directive implement A then B now and report only a finished slice'
supersedes: e
issue_first: true
sow_repo: matorclawson/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-ui/records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-ui/zeoconnect
branch: zeoconnect-ui/revoke-confirmation-20261017
records_branch: records/zeoconnect-ui
last_host: Mac-mini.local
last_head_work_repo: 3a017908e81d6a3547aa854b3908cda062c93b11
last_head_sow_repo: 6bdbb5778db1d61cb06b4463d0ef1fed163466a7
restaufwand: 1
ledger:
  - claim: slice-a-implemented-on-fork-and-full-local-gate-passes
    state: FINDING
    commit: 'rodriveracom/zeoconnect@3a017908e81d6a3547aa854b3908cda062c93b11'
    gate: make verify
    check: 'slice-a/verify.log first line binds 3a017908; exit=0; 2181 passed, 388 skipped, coverage 91.84%; 9 synthetic browser captures; 2 targeted mutations killed'
next_three_acts:
  - 'Report finished A and route the exact fork commit/evidence to the maintainer for owner/council code review while PR remains held'
  - 'Implement B single-organisation pairing on the same fork branch with tests preserving wrong-organisation refusal, then gate at its committed head'
  - 'When #150 frees the slot, fetch and reconcile main, rerun required checks if changed, rename fragment to actual PR number and open the small fork-to-gold PR'
---

# SOW 6: revoke-confirmation slice finished locally

**Created:** 2026-10-17 · **Status:** FINDING, implemented and gated on the fork; not merged/deployed. Minted execution reference remains `ZEOCONNECT-UI-SOW-5`; parent charter remains ACTIVE.

Slice A is implemented at 3a017908e81d6a3547aa854b3908cda062c93b11, pushed and read back on matorclawson/zeoconnect branch zeoconnect-ui/revoke-confirmation-20261017. [Result and evidence](../../evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-5/slice-a/RESULT-v1.md) contain the full gate receipt, source hashes, bundle, nine screenshots and mutation receipts. GET confirmation and Cancel do not revoke; explicit confirmation uses the unchanged checked POST. Existing display/query scope and role/account authority are preserved. No effect-approval or D1-dependent code is built.

Full make verify passes at this committed head: 2181 passed, 388 venue cases skipped, 91.84% coverage, Go checks and deploy-release self-test passed. Fifteen added regression cases and two killed current-organisation mutations cover the changed boundary. Synthetic local WEB browser clicks check desktop/phone confirmation, Cancel, explicit revocation and stale target; no real provider/network capability is exercised. No schema or migration and no PostgreSQL claim.

Council `zc-zcui-sow1-6bdb-design-v1` partial approval is read and its D1 decision remains the council/maintainer policy programme. The latest Architect user instruction supersedes the previous implementation-start wait for #150 to merge: build A then B now on the fork; PR waits for the slot. No PR or merge is attempted while #150 is open. The code branch was cut from freshly fetched upstream/main 31499d3, not the owner's unmerged work. Future shared-file conflicts are reconciled after main moves before opening the PR.

SOW05 was minted with zeo sow new (stream zeoconnect-ui, n=5). Source/record commits have an exact standalone `sow: ZEOCONNECT-UI-SOW-5` line. A temporary descriptive changelog fragment is committed; it must be renamed when an actual PR number is available. No credentials, production access, provider call, control/allowlist/pin/dependency change, deployment or applied migration edit.

Next is B's single header-selected organisation and fresh application choices with the server's refusal preserved, then full gate and exact-head evidence. The remaining-work count 1 refers to that local implementation slice; owner/council/PR/release steps remain. This is not a claim the whole UI charter has shipped. All decisions/ruling requests this session are filed in the SOW chain: yes.
