---
sow: zeo-rt
rev: a
n: 110
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-109-bounded-runtime-pr-authorship-evidence.md
requested_by: "operator directive to implement peer feedback; Messenger owner review ans_9152e2b00d68b8eb identifies the ordinary-answer global scan."
status: FINDING
lifecycle: RECON
issue_first: false
done_when: "Fresh shared-lock exact-head vet, focused lookup regressions, full race and isolated CLI fixtures pass; owner receives reviewed source and preserved receipts."
restaufwand: "4 Runtime/Messenger integration units remain; qualified production index and historical completeness belong to the secure IO adapter unit."
abweichung: DISCOVERED-WORK
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger-worktrees/zeo-rt-separation-20261009
branch: records/zeo-rt
work_branch: codex/rt-communication-core-20261009
last_host: matormini
last_head_sow_repo: a8bb054d47bb52ae6b3b6e4d9de22be6d3214cc5
last_head_work_repo: 0c0204124b80285da4d661badfb78e49a68eaf53
ledger:
  - claim: Complete indexed stores avoid unrelated post reads during first-answer recovery while preserving existing identity and interruption semantics
    state: FINDING
    commit: zeomessenger@0c0204124b80285da4d661badfb78e49a68eaf53
    check: "ENG-UK-0006 verified shared-lock job zeo-rt-answer-lookup-green-20261009-v1: focused go test -race -count=1 -run '^TestAnswerLookup' ./messagelog passes with PostNames forbidden; reopened indexed fixtures recover original reply time and ack generation, refuse stale actors before lookup and contradictions before writes."
  - claim: New lookup regressions expose the old global scan and the repaired exact head passes fresh module and CLI qualification
    state: FINDING
    commit: zeomessenger@0c0204124b80285da4d661badfb78e49a68eaf53
    check: "RED 39926228a57044ce2228efe433abe9aa6573bd7c compiled then failed exit1 on global scan; GREEN 0c020412 passes fsck, go vet ./..., focused and full race all4 packages (63 top-level tests), inbox-order15, wake11 and council26 assertions, clean source and normal lock release."
---

# ZEO-RT-SOW-110: Owner-reviewed boundary and bounded first-answer lookup

Messenger's owner read all five PR13 files at 97b1487890cc99d837fc424b1f95837b87239834, accepts the core TransactionStore/CurrentAuthority/Participant port shape and requests its freeze. Their one substantive finding is valid from source: every Answer on the normal acknowledged state invokes recoverAnswerLocked, which previously listed all posts and loaded every answer post while holding the principal lock. Their live-store count (1,426 posts, 696 answers, 2.9 MB) is owner-reported, not an RT measurement or proof that the live installed binary already uses this extracted code. The owner's review is neither execution qualification nor merge/adapter acceptance.

The fix adds optional read-only AnswerPostLookup.AnswerPostIDs(original, instance). Core interfaces remain unchanged. A qualified indexed store supplies only candidates for that pair; the engine loads them, validates scope, stored identity, derived operation identity, conversation, recipient and body digest, and collects contradictions before any completion writes. Duplicate candidates also refuse. The current caller remains fenced before lookup. Existing ans_ IDs, operation identity, body, first timestamp and original acknowledgement generation are retained. Renaming retained answers or moving recovery outside its transaction lock was rejected for this slice.

The index contract requires durable candidate publication BEFORE answer-post publication. Thus a specifically not-found post can represent an interrupted index-before-post write and is skipped on the indexed path. All other IO errors refuse; lookup failure cannot fall back to a scan or become an empty set. Stores without the optional interface keep the safe legacy full scan, including its cost. Before enabling the interface over historical data, the adapter must backfill and verify completeness under exclusive writer custody and the shared principal lock, then fence old writers. An empty uninitialised index is not absence evidence. No production index, historical backfill or live cutover is implemented or claimed in this commit.

## Controlled verification and retained evidence

The file fixture durably indexes candidates before SavePost, reopens with independent fixture objects and forbids global PostNames entirely. Tests cover ordinary answers despite100 unrelated historical answers; interruption after durable post before fan-out or final original entry; stale predecessor refusal before lookup; preserved original reply/time/ack generation after reopen; lookup IO failure without fallback or mutation; interruption after index before post; and six refusal cases (multiple replies, duplicate IDs, bad digest, wrong scope, identity mismatch, invalid candidate). Legacy fixtures still run the original scan and contradiction regressions.

RED source39926228a57044ce2228efe433abe9aa6573bd7c, tree c8eb804faa318d1c4282b3bab39be98a4e16cf67, bundle SHA256d9923cfd2dd7d69e9b3ae2e629f56c7f5dbc02e78f726a291be27ca165a1e1a2 compiled and failed the lookup tests with exit1 and forbidden global scan. Its log hash is c09fa1c75bee85bab0f98f56d3b79d2a15de3cf20521909e4b1f726f9bd1a106. Shared helper job acquired and released normally, held4s.

GREEN exact head0c0204124b80285da4d661badfb78e49a68eaf53, tree fa0da8be2d18424c0b0ecd8153eb7b305e932ca4, bundle SHA256a8cba94a09b2c400ac50b380d4cffc2a7d35abd1f319d6fe38718b85b9b3fc63: ENG-UK-0006, zeobuild UID504, verified helper9c21b2f3 and pinned node27db838b, two workers, offline module resolution. Shared-lock job zeo-rt-answer-lookup-green-20261009-v1 ran22:38:05Z through22:38:50Z,45s; every child exited normally and the helper released its lock. Data volume62%,345GiB free. Fresh fsck, vet, focused race, all-package race and isolated CLI inbox-order/wake/council passed. Full race log hash fce1081f4c4882156ff247d5900c3c2b74c40cc18c06cfc7e5c1cc5bb95f1346; focused hash8c290defa99ac506ac337a04f928e4ba3423b25f4b1257a61fbb60a5d4613d5d. Downloaded log bytes match result manifests. Evidence and reproducible scripts are under projects/zero-employee/evidence/zeo-rt/answer-lookup-20261009/ with SHA256SUMS. Older97b qualification remains historical and does not qualify the changed head.

These are file-fixture/module results, not production secure IO/index qualification, arbitrary power-loss proof, a signed Runtime gate or an authenticated GitHub Check Run. Installed Runtime, live mailbox, credentials, accounts and retained original recovery backups are unchanged.

## Disposition and next work

Return the supplemental optional IO seam to Messenger's owner for source review; the accepted core authority boundary remains frozen. PR13 receives the fresh head/results and explicit legacy-scan/index limits. Architect's routing acknowledgement ans_e035b5d0d7136779 is read as informational; its embedded owner-review request has reached the correct owner and this filing records the substantive return.

Continue the secure Runtime IO/authority adapter, authorised restart/carry projection seam, exact published dependency adoption and fresh Runtime integration qualification. Production index migration must be independently qualified within the adapter work, with one writer and preserved history. Keep the301-patch idea inventory and actor/controller work in their existing filed states; this owner finding grants no new controller/account or deployment authority. No merge, installation, restart, provider retry or runtime admission occurred. All decisions and findings this round are filed in the SOW chain: yes.

