# ZEOAPP cleanup inventory — 10 November 2026

sow: zeoapp-SOW-34 rev15. Seat: zeoapp generation1. Actor/provider: Codex/OpenAI, session 01a101c3-4a96-7933-b7b7-7914d9da286d. Evidence cutoff: 2026-11-10T17:48:46.098895+00:00.

Operator cleanup order 17:08Z and scope/quota addendum govern this inventory. No deletion is authorised to this seat. No images, fonts or assets were changed. Inventory Git commands use GIT_NO_LAZY_FETCH=1; no REST branch crawl. Source files, hooks, sparse/hidden index flags and identities remain untouched.

## Observable result

The live App clone previously reporting 85 commits on no remote now reports **0** after exact fork-ref readback and an explicit tracking-ref refresh. The three requested pushes returned Everything up-to-date. Recovery org history still reports 398 locally untracked commits. Its private-fork preservation push was blocked by committed-input governance; no preservation remote refs were created. Architect ans_3b8d9ed185b3f219 now authorises local complete bundles plus a full archive, each verified on two volumes. Protection completed: PROTECTION-VERIFIED-20261110.json records 18 verified store bundles plus the full archive, each SHA256-matched on two volumes. The initial partial-store failure remains recorded; its missing blob was supplied read-only from an existing local object store without any source changes or fetching. All recovery originals remain held; none are proposed for deletion.

Inventory coverage: 16 remote branches (14 fork, 2 gold), 16 Mini checkouts, 23 ENG checkouts, 96 nested recovery repositories, 225 existing bundles (4,495 ref rows / 360 distinct object tips), and 71 unborn folders (1,352 regular files / 31,297,065 bytes). The unborn-folder manifests include file hashes, bytes and relative names; Git internals remain in place. Of 360 distinct bundle objects, 256 are found in the checked App store, 99 in the checked recovery org store, and 5 are absent from the checked stores. This is scoped local containment, not proof of global absence or remote integration.

## Remote branches

| Repository / branch | Class | Exact tip | Evidence / remaining action |
| --- | --- | --- | --- |
| matorclawson/zeoapp/main | LIVE | `59e8bcd6df9e35534aed86a1b6f84c900eb71c9d` | Default branch; keep. |
| matorclawson/zeoapp/zeoapp/auth-failure-journal-20261110 | MERGED | `e924ed14737790366cbfd5a3cb1ed4bdcd48389b` | Tip is an ancestor of gold 10efd7cb7c6e8403e66d164fe243a03dc8e39e7d; branch ref only is a deletion proposal, subject to operator approval and exact-tip recheck. |
| matorclawson/zeoapp/zeoapp/bootstrap-cli-20261104 | GOLD | `8e193b06371b52b2816009d776da04d711a19504` | Non-equivalent unique source patches; retained pending substantive source reconciliation. |
| matorclawson/zeoapp/zeoapp/cleanup-gate-evidence-20261108 | CARRY | `7e2b7073b1e579416db788b3e5a2b13b537996be` | Unique records/evidence patches; preserve until records carry and owner verdict. |
| matorclawson/zeoapp/zeoapp/connect-user-agent-20261110 | MERGED | `e2f62862336bc70cfedaef11843c155ca9944541` | Tip is an ancestor of gold 10efd7cb7c6e8403e66d164fe243a03dc8e39e7d; branch ref only is a deletion proposal, subject to operator approval and exact-tip recheck. |
| matorclawson/zeoapp/zeoapp/connected-sections-20261110 | MERGED | `a778bb98148d84b2600f9b0111a8fc1ba4681179` | Tip is an ancestor of gold 10efd7cb7c6e8403e66d164fe243a03dc8e39e7d; branch ref only is a deletion proposal, subject to operator approval and exact-tip recheck. |
| matorclawson/zeoapp/zeoapp/core-message-plaintext-20261031 | GOLD | `6e2f579b1d11a5d93581ed70ac1b03efbac8c40c` | Non-equivalent unique source patches; retained pending substantive source reconciliation. |
| matorclawson/zeoapp/zeoapp/preview-renewal-20261109 | MERGED | `9f55376c48d598b9b8755482991ef2c8ba4d1808` | Tip is an ancestor of gold 10efd7cb7c6e8403e66d164fe243a03dc8e39e7d; branch ref only is a deletion proposal, subject to operator approval and exact-tip recheck. |
| matorclawson/zeoapp/zeoapp/public-web-identity-20261109 | MERGED | `6201571056fa0c762a643b60d4ae3ddf3fbef1b4` | Tip is an ancestor of gold 10efd7cb7c6e8403e66d164fe243a03dc8e39e7d; branch ref only is a deletion proposal, subject to operator approval and exact-tip recheck. |
| matorclawson/zeoapp/zeoapp/session-30days-python-20261110 | GOLD | `1d18c6c458e975624488bf889222b427d4773532` | Open repair PR 160; keep. PR160 still has Council/Architect changes despite separate ordinary approval; PR161 is draft. |
| matorclawson/zeoapp/zeoapp/session-30days-typescript-20261110 | GOLD | `caed8b41f217b3a94036b23c8faa00270b2d4d8b` | Open repair PR 161; keep. PR160 still has Council/Architect changes despite separate ordinary approval; PR161 is draft. |
| matorclawson/zeoapp/zeoapp/signin-page-20261109 | MERGED | `ce60ffb4fad784af482ad7e434b4831158392d53` | Tip is an ancestor of gold 10efd7cb7c6e8403e66d164fe243a03dc8e39e7d; branch ref only is a deletion proposal, subject to operator approval and exact-tip recheck. |
| matorclawson/zeoapp/zeoapp/signin-return-path-20261110 | MERGED | `a365946db9bb6d344077ed4d26375fd4f863baaf` | Tip is an ancestor of gold 10efd7cb7c6e8403e66d164fe243a03dc8e39e7d; branch ref only is a deletion proposal, subject to operator approval and exact-tip recheck. |
| matorclawson/zeoapp/zeoapp/typescript-adoption-20261110 | MERGED | `b1c7992d3f3e6d2f9ebe8f3d9b5873437f1f31bc` | Tip is an ancestor of gold 10efd7cb7c6e8403e66d164fe243a03dc8e39e7d; branch ref only is a deletion proposal, subject to operator approval and exact-tip recheck. |
| rodriveracom/zeoapp/main | LIVE | `10efd7cb7c6e8403e66d164fe243a03dc8e39e7d` | Default branch; keep. |
| rodriveracom/zeoapp/zeoapp/cleanup-gate-evidence-20261108 | CARRY | `ba4fb21938951476b78f2e2191ce12357c5b4be6` | Unique records/evidence patches; preserve until records carry and owner verdict. |

## Checkouts

Generated/ignored evidence and assets are not cleared by a clean Git status. No checkout directory is proposed for deletion in this increment. ENG no-origin/no-GitHub-remote exports are source snapshots in the admitted App gate root, not ownership transfers. Mini default-root dirty worktrees/ is the registered worktree container.

| Venue / checkout | Class | Head | Dirty paths | Remaining action |
| --- | --- | --- | --- | --- |
| Mini /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp | LIVE | `f9bf3fdc05dac6020d46ef439401b83ab3b02b4d` | 1 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| Mini /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp/worktrees/auth-failure-journal-20261110 | CARRY | `e924ed14737790366cbfd5a3cb1ed4bdcd48389b` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| Mini /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp/worktrees/connect-user-agent-20261110 | CARRY | `e2f62862336bc70cfedaef11843c155ca9944541` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| Mini /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp/worktrees/connected-sections-20261110 | CARRY | `a778bb98148d84b2600f9b0111a8fc1ba4681179` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| Mini /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp/worktrees/preview-renewal-20261109 | CARRY | `9f55376c48d598b9b8755482991ef2c8ba4d1808` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| Mini /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp/worktrees/public-web-identity-20261109 | CARRY | `6201571056fa0c762a643b60d4ae3ddf3fbef1b4` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| Mini /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp/worktrees/session-30days-python-20261110 | LIVE | `1d18c6c458e975624488bf889222b427d4773532` | 0 | Keep active repair/gate workspace. |
| Mini /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp/worktrees/session-30days-typescript-20261110 | LIVE | `caed8b41f217b3a94036b23c8faa00270b2d4d8b` | 0 | Keep active repair/gate workspace. |
| Mini /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp/worktrees/signin-page-20261109 | CARRY | `ce60ffb4fad784af482ad7e434b4831158392d53` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| Mini /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp/worktrees/signin-return-path-20261110 | CARRY | `a365946db9bb6d344077ed4d26375fd4f863baaf` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| Mini /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp/worktrees/typescript-adoption-20261110 | CARRY | `b1c7992d3f3e6d2f9ebe8f3d9b5873437f1f31bc` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| Mini /Volumes/ZeoWork/zeoapp/cleanup-gate-records-20261108 | CARRY | `7e2b7073b1e579416db788b3e5a2b13b537996be` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| Mini /Volumes/ZeoWork/zeoapp/external-council-20261109/gold-main-1cbc95d3 | CARRY | `1cbc95d31a74148776e6c30da64977f3d287d747` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| Mini /Volumes/ZeoWork/zeoapp/external-council-20261109/gold-main-64bb46db | CARRY | `64bb46dbe6a08598c7fcf8957c7f162b46ae104f` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| Mini /Volumes/ZeoWork/zeoapp/external-council-20261109/pr154-ce60ffb4 | CARRY | `ce60ffb4fad784af482ad7e434b4831158392d53` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| Mini /Volumes/ZeoWork/zeoapp/external-council-20261109/pr155-e924ed14 | CARRY | `e924ed14737790366cbfd5a3cb1ed4bdcd48389b` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/pr155-e924ed14-journal-r1 | CARRY | `e924ed14737790366cbfd5a3cb1ed4bdcd48389b` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/pr152-9f55376c-whole-r1 | CARRY | `9f55376c48d598b9b8755482991ef2c8ba4d1808` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/pr154-200010b5-signin-r1 | CARRY | `200010b56b187581fa3ef7702ea051eb8a2c86bc` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/records-d2-88a5606c-r1-20261109/objects | CARRY | `88a5606c88fb2a97546470f3997b081bbd89d106` | 50949 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/records-d2-88a5606c-r1-20261109/governance | CARRY | `88a5606c88fb2a97546470f3997b081bbd89d106` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/pr149-8a2e71eb-whole-r2 | CARRY | `8a2e71eba3fbd9b4af2510afa5560abc316719ab` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/pr153-62015710-whole-r2 | CARRY | `6201571056fa0c762a643b60d4ae3ddf3fbef1b4` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/pr157-a365946d-return-path-r2 | CARRY | `a365946db9bb6d344077ed4d26375fd4f863baaf` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/records-d2-d36a28ca-r1-20261109/objects | CARRY | `d36a28ca699eaf1753104e80e1cbde6433827c72` | 50957 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/records-d2-d36a28ca-r1-20261109/governance | CARRY | `d36a28ca699eaf1753104e80e1cbde6433827c72` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/pr156-e2f62862-user-agent-r1 | CARRY | `e2f62862336bc70cfedaef11843c155ca9944541` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/pr150-bdcaa12a-whole | CARRY | `bdcaa12a6f0cde023d4de1e2f795cf4514332635` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/pr150-bdcaa12a-cache-controls | CARRY | `bdcaa12a6f0cde023d4de1e2f795cf4514332635` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/pr158-28468a7a-typescript-r1 | CARRY | `28468a7af082e6001b21014a3f6cbbaf6c38df13` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/records-d2-449c00f2-r1-20261109/governance | CARRY | `449c00f2255ff01acf468bbabed23f361cf9cc9b` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/pr154-d399c717-signin-r2 | CARRY | `d399c717d5c7e450d02e7132c83ac23ec597ca69` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/pr154-ce60ffb4-signin-r3 | CARRY | `ce60ffb4fad784af482ad7e434b4831158392d53` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/pr150-bdcaa12a-whole-r2 | CARRY | `bdcaa12a6f0cde023d4de1e2f795cf4514332635` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/pr148-e48f21b5-whole-r2 | CARRY | `e48f21b5c35dbc0cf209ec0e799686e004d9bda2` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/pr153-5505198f-whole-r1 | CARRY | `5505198f638c1ab74a750083546bb9cce80eeec8` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/pr158-e3911a27-typescript-r2 | LIVE | `1d18c6c458e975624488bf889222b427d4773532` | 0 | Keep active repair/gate workspace. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/pr157-b563cac3-return-path-r1 | CARRY | `b563cac3fff61e21e9234ab70cf11bb09e354baf` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |
| ENG /Users/rodbot/zeo/seat-gates/zeoapp/pr150-3957e03b-cache-controls | CARRY | `3957e03b97d3a25aadb61948e38be94b2559f1d0` | 0 | Keep until source equivalence and ignored/evidence custody are reconciled. |

## Recovery stores and unborn folders

All rows here are CARRY. Bundles preserve refs; the full archive additionally preserves working trees, uncommitted files and raw Git/index state. Invalid historical linked-worktree pointers and unborn folders cannot produce a commit bundle and are covered by the full archive. No original is disposable merely because a copied bundle verifies.

| Path | Class | State | Remaining action |
| --- | --- | --- | --- |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/backups/20261003T124948Z/worktrees/implementation-seat | CARRY | invalid/empty historical Git metadata | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/backups/20261003T124948Z/worktrees/records-seat | CARRY | invalid/empty historical Git metadata | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/backups/20261003T124948Z/worktrees/wt-dead | CARRY | invalid/empty historical Git metadata | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/backups/20261003T124948Z/worktrees/wt-msg | CARRY | invalid/empty historical Git metadata | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/backups/20261003T124948Z/worktrees/wt-proto | CARRY | invalid/empty historical Git metadata | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/backups/20261003T124948Z/worktrees/wt-r13 | CARRY | invalid/empty historical Git metadata | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/backups/continuation-20261003/discussion-clarity-0ecd677-git-metadata-20261006 | CARRY | invalid/empty historical Git metadata | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/publishing/branch-audit-73 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/publishing/council-adoption-75 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/publishing/council-briefing-83 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/publishing/council-summons-71 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/publishing/council-summons-74 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/publishing/council-summons-76 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/publishing/council-summons-78 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/publishing/intake-rich-writing-80 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/publishing/journey-adoption-77 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/publishing/peer-coordination-82 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/publishing/peer-coordination-82-v2 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/publishing/peer-return85-20261009 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/publishing/peer-return86-20261009 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/publishing/peer-return87-20261009 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/publishing/publication-continuity-79 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/publishing/publication-semantics-81 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/publishing/reading-cache-lifecycle-70 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/publishing/selected-work-72 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/publishing/task-conversation-84 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/publishing/tenth-disposition-preparation-20261009 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/publishing/tenth-disposition-preparation-v2-20261009 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/browser-uncompiled-20261005T130936Z | CARRY | refs=278, head=77c9ff4e93ee001d233b01a8f520b19c5f2e11c7 | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow44-independent-reading | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow45-structured-reading | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow46-operator-workspace | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow47-operating-day | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow48-hierarchy-attended | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow49-work-context | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow50-focused-assessment | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow51-attended-discussion | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow52-council-summons | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow53-council-hierarchy | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow53-council-hierarchy-readable | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow54-council-summons | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow55-storage-reclamation | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow56-council-summons | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow57-council-followthrough | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow58-real-org-data | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow59-council-summons | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow60-local-reading | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow61-reading-layout | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow62-company | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow63-search-consistency | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow64-attended-search | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow65-live-development | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow66-distributed-architecture | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow67-council-summons | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow68-connected-work | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow69-storage-release | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow70-reading-cache-lifecycle | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow70-reading-cache-lifecycle-v2 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow71-council-summons | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow72-selected-work | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow73-branch-inventory | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow74-council | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow75-council | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow76-council | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow77-journey | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow78-council | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow78-council-final | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow79-publication | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow80-intake | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow81-publication | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow82-peers | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow82-peers-v2 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow83-council | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow84 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow85-peer-return | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow86-peer-refresh | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/records-sow87-merged-peer-return | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/restored/gate-src-0d1e922 | CARRY | refs=205, head=0d1e922707ed068cddefc31e7703e7fb24060e63 | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/restored/gate-src-ca9c593 | CARRY | refs=205, head=ca9c593c2e6f03f164a9b15bf9e450f6128ac652 | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/tenth-disposition-metadata-20261009 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/verification/tenth-disposition-metadata-v2-20261009 | CARRY | unborn | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/workspaces/org-zeoapp | CARRY | refs=1812, head=21df1c38870b58085a54595734df560917dc03d0 | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/workspaces/org-zeoapp-owner-ordinary-20261008 | CARRY | refs=1605, head=cee2b3ce3922982b5fbdd8bebf6000366dacc59d | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/workspaces/org-zeoapp-progress-review-20261010 | CARRY | refs=1812, head=cd6d51f692f00c2577876f97a1d18020cd672043 | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/workspaces/runtime-scoped-inputs-sow275-20261015 | CARRY | refs=432, head=c08e7bb4eaae06ac40472e498ed981e0647579fe | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/workspaces/zeoapp | CARRY | refs=286, head=96a63ba8d2ec1f17fe6d503aefc3630d2a1cece0 | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/workspaces/zeoapp-agent-discovery-20261012 | CARRY | refs=508, head=ece279c964c627eb9bb90d89f68d3c6a3831bce1 | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/workspaces/zeoapp-app34-native-profile-inputs-20261020 | CARRY | refs=508, head=b76145d436530d6396e5286fd6daaf2336ecb36a | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/workspaces/zeoapp-messenger-fixtures-20261021 | CARRY | refs=508, head=b1309e902f1f03cae36077787cea626f9e2626a1 | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/workspaces/zeoapp-native-workload-inputs-sow33-20261019 | CARRY | refs=508, head=f4abf59f18bbb093a7e7e46e83fd7ca8e1361c1a | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/workspaces/zeoapp-operating-day | CARRY | refs=286, head=c22834f523adbd9d73d2a3a3ce4719c7d4c15487 | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/workspaces/zeoapp-review-text-policy-sow32-20261018 | CARRY | refs=508, head=d43deca39640c05c066ddc71b35f1ec2599ab359 | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/workspaces/zeoapp-service-status-20261012 | CARRY | refs=508, head=8b4a2e3f6cb7bcefffe0cb6729db4680f7028d21 | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/workspaces/zeoapp-shared-conversation-20261020 | CARRY | refs=508, head=e050cf0cbafa6ba71eaf6abe24398ac1327fd95f | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/workspaces/zeoapp-source-receiving-data-20261022 | CARRY | refs=508, head=509d1c66626fdbe6975b4cbb59598e0426887908 | Verify two-volume protection; reconcile unique gold; retain original. |
| /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-recovery-20261003/workspaces/zeoapp-zbs-review-sow32-20261018 | CARRY | refs=508, head=d77e49270aae6616ce8d27534c619b480aeedd90 | Verify two-volume protection; reconcile unique gold; retain original. |

Each of the 71 unborn folders has its individual content manifest in RECOVERY-INVENTORY-RAW-20261110.json. The 225 original bundle paths, bytes, SHA256 and all ref tips are in the same inventory. No broad content search or private-content publication is needed.

## Classification limits and proposal

GOLD: active repairs and non-equivalent source. CARRY: recovery stores, bundles, unborn folders and unfiled evidence. MERGED: only exact ancestry-proven branch tips. LIVE: default branches and active workspaces. ABANDONED: none asserted without source evidence. DELETE-PROPOSAL.tsv proposes only the eight merged fork branch refs, not directories or original recovery material. Unknowns are held, not silently classified as junk.

## Delivery checkpoint

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
| --- | --- | --- | --- | --- |
| Live App 85 | Protected / count zero | LIVE-85-PROTECTED-20261110.json | Keep current repair branches | zeoapp |
| Recovery 398 | Push refused; two-volume protection verified | RECOVERY-PRESERVATION-REFUSAL-20261110.json; PROTECTION-RESULT-20261110.json | 18 store bundles and full archive verified twice; reconcile/carry unique gold; retain originals | zeoapp / Architect governance |
| Session30 Python PR160 | Full R7 passed; changes still required | exact1d18; 393 Python / 79 browser / native gate exit0 | New main-based head, expired legacy-cookie denial, hourly sliding, fresh full qualification and both delta reads | zeoapp / readers / Architect |
| Session30 TS PR161 | Draft source / focused harness failed before load | caed8b41; missing generated seat-validator.cjs | Run generator in existing admitted gate, recheck after Python/base reconciliation | zeoapp / ENG sequencing |
| Interim Linux delivery | Design reviewed; target tuple observed | R4 switch contract; Do517 linux arm64 gnu2.43 | Admitted offhost Linux venue and exact offline dependency closure | Runtime / Ops / Architect |

No App candidate gate is running. Protection controller completed successfully after the one documented store repair; no protection job remains running. Incoming mail wake is supported; no timed wake is registered. Reporter implementation remains approved but deferred behind the current preserve-first cleanup and session repair. Latest unresolved Council source finding: PR160 legacy expired-row resurrection, record 0a282e75; ordinary reviewer approval does not close that independent finding.

Latest previously verified detailed org checkpoint: https://github.com/rodriveracom/org-zeroemployeeorg/blob/3481d52b5bc5309e50a9dc9b407adae8094b0fba/projects/zeoapp/evidence/zeoapp/CLEANUP-zeoapp-20261105-checkpoint-20261110-CONNECTED159-A778-R15-TERMINAL.md (carrier branch at last verification). This inventory is local until Ledger confirms its carry; publication is not asserted.
