---
sow: zeo-rt
rev: a
n: 106
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-105-operator-retains-existing-actor-design.md
requested_by: "operator directive 2026-10-09: separate Runtime execution/state authority from communication and move the necessary logic into the dedicated Messenger repository."
status: FINDING
lifecycle: RECON
issue_first: false
done_when: "The reserved communication transaction source is independently qualified, normally published, and offered for review with exact heads and remaining Runtime adoption work explicit."
restaufwand: "4 integration units: Runtime IO/current-authority adapter; authorised restart/carry projection seam; published dependency pin and fresh Runtime integration qualification; separate owner-controlled live cutover."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger-worktrees/zeo-rt-separation-20261009
branch: records/zeo-rt
work_branch: codex/rt-communication-core-20261009
last_host: matormini
last_head_sow_repo: 00ef6af4650f95cfa974555826a5fb3acca2c6d7
last_head_work_repo: 97b1487890cc99d837fc424b1f95837b87239834
ledger:
  - claim: Messenger transaction source passes fresh native all-package vet and race tests plus isolated CLI fixtures
    state: FINDING
    commit: zeomessenger@97b1487890cc99d837fc424b1f95837b87239834
    check: "ENG-UK-0006 UID504 under verified shared host lock: go vet ./... and go test -race -count=1 -timeout=5m -v ./... exit0; inbox-order15, wake11, council26 assertions pass. Race log SHA256 d3b545b1627fde3d1a7a6308ac91e2cd4a73a18f910ca49aa02c81a11e466426; all four packages executed."
  - claim: Qualified source is remotely preserved and Messenger PR13 is open at the tested head
    state: FINDING
    commit: zeomessenger@97b1487890cc99d837fc424b1f95837b87239834
    check: "Normal git push and ls-remote return97b1487890cc99d837fc424b1f95837b87239834 for codex/rt-communication-core-20261009; gh pr view13 returns OPEN/BLOCKED with that head and main base. No merge or deployed writer is inferred."
---

# ZEO-RT-SOW-106: Qualified Messenger transaction extraction

**Created:** 2026-10-09. **Last-updated:** 2026-10-09. **Status:** FINDING.

Source PR: https://github.com/rodriveracom/zeomessenger/pull/13. Exact qualified and published head97b1487890cc99d837fc424b1f95837b87239834, tree5c7eb71ab01a9be5f3dc2f7fbe93bb9027f9efe4. Messenger main3195da2c61bb43e0b94a5988e18ca751a8f6539e was fetched into the owned independent extraction workspace and separately provider-read before publication. Owner reconfirmed the messagelog directory reservation. The retained b90860f1 history was preserved through a normal main merge47e200da; nothing was reset or rebased away. Existing PR5 is merged history, not the new transaction review. Runtime's own source remains0532f4ec80dca6857e62a8f799aeb06722f00f65/PR240 and its dependency is unchanged.

## What moved

The existing Runtime logical Post, recipient fan-out, Inbox, Acknowledge, Answer, Import and LogStatus algorithm is now in `messagelog/transaction.go`, with explicit IO/lock and current-authority ports in `transaction_port.go`. It is extracted from exact Runtime0532f4ec's log.go, including the freshly reproduced and repaired interrupted-first-answer path. This is the communication algorithm, not a copied Runtime lifecycle store or another live mailbox root.

The port exposes communication records, participant ID/status/bound projection, durable IO, fresh defaults and principal/post/inbox locking. Its primitive authority methods take the caller's instance/generation/token and a new-send reconciliation query. Runtime must implement canonical current-generation/session/lease verification; Messenger has no generation setter, provider/process operation or admission mechanism. No token value is logged or stored by the algorithm. Store construction requires an explicit authority port rather than silently accepting its absence.

Existing post identities, import identities, error classes, project inheritance and record state fields are retained. The original actor fence precedes first-answer recovery. A single durable first answer finishes fan-out and original inbox state before another operation is considered, preserving original post ID/bytes/time and acknowledgement generation. Conflicting durable replies refuse; a changed retry cannot create a second answer. Pending reconciliation blocks a new send but does not block an identical stored post's fan-out completion or ack/answer needed to cure it. Unrelated full exchanges continue after a refused retry.

The IO adapter still has to enforce the existing canonical-root, no-follow, ownership, schema and byte limits, durable atomic replacement, and common principal→post→inbox order. Retirement, endpoint rebinding and generation advancement must share that principal lock. These are explicit adapter obligations, not proved merely by the interface's existence. Current-authority calls must preserve the presented generation rather than substituting the newest one. No cooperative unbound identity may be used to bypass a bound actor's checks.

## Exact fresh execution evidence

Run1 at29f133509bc12f186d1b0fe90fe8d0bc5e2d37c0 failed vet because the extracted Inbox still referenced the managed-entry discriminator and that helper was omitted. It failed before race or CLI fixtures ran. The original failure/log remains unchanged; vet log SHA256 b5675868d4977e0e94eec249a5d8847ededb7a42c35510f993b3ba9976196187. The missing helper was restored in97b14878 and a new source bundle, root and lock job were used. This is a compile failure, not the earlier Runtime behavioural red reproduction.

Run2 started2026-10-09T22:02:30Z and completed22:03:11Z on ENG-UK-0006, zeobuild UID504. The verified shared helper acquired job zeo-rt-transaction-extraction-20261009-v2 with holder86882; admitted5m load0.24/core against0.67/core; two workers/2GiB Go memory setting, offline module mode and pinned Go/Git tools. The writable Data volume was62% full with346GiB available. Source bundle SHA256 e3594713516f0f47f72fb23898f3e4f24d1f9750444f46c24c4a4461b92bb5d8 was checked before an independent detached checkout and tree proof. Git fsck, all-package vet and race tests, and isolated inbox-order/wake/council fixtures all exited0. The source remained clean. The helper reported normal completion and released the lock after42s; fresh readback observed no owner. No process was signalled and no live service was launched or restarted.

All four Go packages executed: zmsg-backup, zmsg-codex-wake, zmsgd and messagelog. The Go log contains58 top-level PASS entries, with nested cases in addition. New regressions cover eight reopened-file first-answer cases, stale predecessor before recovery, contradictory replies without selecting another answer, independent exchanges, pending reconciliation distinctions, imports and a controlled schedule holding authority verification and writes inside the principal transaction. Files are reopened through a new fixture store; this is not an in-memory-only replay fixture.

The isolated CLI assertions passed15/11/26 respectively. They use the separately pinned legacy Runtime fixture6f4c7c74eda8b0f79593f221c7be0d42fa2b9ac97775092f0d0fadb96d636081 and are not proof that Runtime has adopted the new package. Live-network/restart fixtures were excluded. The file fixture does not qualify the production secure openat/flock adapter or prove arbitrary SIGKILL/power-loss durability. This result is not a signed Runtime gate or GitHub Check Run. Secret-free logs, results, completion and metadata are filed under `projects/zero-employee/recon/zeo-rt/transaction-extraction-20261009/`; raw host-lock ownership nonce data stays local and is omitted from canonical metadata.

## Adoption and peer boundaries

The branch is normally pushed and exact remote head verified; PR13 is OPEN/BLOCKED at the tested head. No review acceptance, main integration, installation or runtime admission is claimed. Runtime adapter, authorised restart/carry projection seam, exact dependency pin and fresh Runtime integration qualification are next. There is still one live writer, with no live store copy or dual-write path.

Messenger ans_082bde0a4badbe1a accepted the earlier source report only as written/unexecuted; this filing supersedes that snapshot with actual fresh results. Owner offers a port-boundary source review. Its reported HTTP inbox maxOutput256KiB refusal with no pagination, POST1MiB and concurrency/watch limits remain transport facts distinct from these in-process tests; no REST backlog/partial-page proof is inferred. Owner also discloses a read-only live version request made under Ledger's node-permitted header because its own seat is absent from the node map. This is an attributed demonstration of the current shared-node/cooperative-seat limitation, not proof of authenticated per-session identity or a new permission to impersonate another seat. The extraction does not upgrade that boundary.

SOW105's Operator correction stands: no destroy-at-will implementation, follow existing actor design, archive-only, actors in Pomar guests and Architect outside. Account/provisioner and reviewer-controller drafts remain separate prerequisites, not detours or live authority changes. All decisions and findings this round are filed in the SOW chain: yes. No merge, deployment, provider retry, key read or runtime admission occurred.
