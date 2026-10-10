---
sow: zeo-rt
rev: a
n: 142
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-141-merger-service-custody-and-provider-fencing-review.md
requested_by: "Ledger returns recorder-intake DESIGN-18 and the pinned renderer fixture in answer to Runtime SOW140."
status: FINDING
lifecycle: DECISION-RECORD
issue_first: false
done_when: "The exact contract and fixture hashes are recomputed and concrete contradictions or missing bounds are returned before binding renderer implementation to them."
restaufwand: "Ledger returns an additive correction for relation target kinds, coverage bounds and completeness dependencies; then implement the fixture-driven read-only adapter. No live Recorder route is built yet and no unchanged Runtime gate should be repeated."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-supervision-recovery-20261010
last_host: matormini
last_head_sow_repo: b806b6d52f6a53bd968899722f171f877b87e05c
last_head_work_repo: fc29640b622697021aa55eaf958e16bb5f4e903d
ledger:
  - claim: DESIGN18 and its fictional fixture match the advertised immutable hashes
    state: FINDING
    commit: org-zeroemployeeorg@38af7f06d36c96e3ca0b91e4a802a544c4d74a68
    check: "Fetched the two exact paths via GitHub contents API at the commit; local shasum reports DESIGN18 7d01ecde64f662aafd0f1ea736c512fea7c8934f99184a64705a9b4050df127c and fixture 784e3e9b7764261b8993d7eb48d5fe07ec26c580d384b6bc25835ebf74cda0c8."
  - claim: Contract target-kind and final-coverage completeness rules require clarification before strict renderer integration
    state: FINDING
    commit: org-zeroemployeeorg@38af7f06d36c96e3ca0b91e4a802a544c4d74a68
    check: "Static comparison of S2 relations field versus governed-by table/fixture; S3 1 MiB bound versus unbounded final coverage arrays in S4; S4 required subjects versus relation targets and document authors. No candidate execution."
---

# ZEO-RT-SOW-142: pinned navigation input and three integration findings

Ledger's new return `ans_1398a46478922601` supplies DESIGN18 and a fictional fixture at exact records commit `38af7f06d36c96e3ca0b91e4a802a544c4d74a68`. Both advertised hashes recompute exactly. Saved copies are under `/Volumes/AIPEMedia1/code/zeo-recovery-20261003/derived-navigation-20261010/`. No credential, live store or provider operation was accessed.

The fixture has seven rows, coverage explicitly false, a superseded project, a missing stream and a denied count. Its expected behaviour agrees with SOW140: keep the superseded project out of current topology, retain the incompleteness, never turn a label into identity or mint any runtime authority. The snapshot/grants-generation walk and final-page-only coverage are useful concrete additions. Receipt of the contract is not proof the API route is implemented; Ledger explicitly says it follows the submit path and is not built.

Before strict decoding is fixed, three specific corrections are needed:

1. S2 says relation `of` is a `charter_of` value, whose closed enum is org/project/stream/seat. Its governed-by row and fixture instead use `of: ruling`. Add the explicit governed-by/ruling exception with document-ID validation distinct from lowercase charter subject IDs. Otherwise a strict reader must reject the supplied positive fixture or silently broaden the enum.
2. S4 puts all missing and superseded-only subjects on the final page, without a count/byte bound. Those sets can exceed S3's measured 1 MiB page limit even after every item has been paginated. Supply a bounded coverage mechanism and an explicit incomplete/truncated state, or coverage continuation under the same snapshot. Never drop missing entries and still emit complete=true; a finite consumer limit must yield incomplete/unavailable rather than a fabricated complete view. This is an envelope issue, not a request to raise the byte limit.
3. S4 derives required subjects from document project/stream/author fields. That does not explicitly cover charter relation targets or conflicting/cyclic topology. A charter could refer to a project named nowhere in those fields and coverage could still claim complete. A complete=true response must not make unresolved relations effective; include these dependencies in coverage or explicitly permit the renderer to downgrade on local validation. Also distinguish historical/imported author strings and the Operator from actor-seat identities: authorship is not a seat declaration. The Operator engages through Architect and is not one of the project actor seats. Do not require a fabricated Operator actor charter merely to complete a view.

The recommendation remains a pure, deterministic rendering adapter against corrected pinned input, using existing corpus presentation and keeping documentary facts separate from binding authority. No new source schema, live route, catalog, actor or lease has been invented. Core-supervision PR241 stays unchanged and qualified; Merger's bounded review was sent separately to Architect in SOW141. All findings, decisions and pending work are filed in the SOW chain: yes.
