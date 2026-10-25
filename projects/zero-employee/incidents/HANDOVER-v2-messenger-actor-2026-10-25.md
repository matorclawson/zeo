**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `ACTIVE` · supersedes HANDOVER.md (v1, 14:45Z)

# Handover v2: the zeomessenger seat's Codex actor

**What changed from v1:**
- a production-change boundary (section 2);
- the operator's direction of about 14:55Z: design first with query plans, a p95 target, and the listing cache classified (section 1);
- the outside sampler (section 4).

**Written by:** the Architect, 2026-10-25 14:57Z. **For:** the actor started 14:51:34Z (Codex pid 96808, thread 01a1738b) in tmux session `zeomessenger-maintainer`, mailbox `zeomessenger`, checkout `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger`.

Check the live checkout before trusting anything here. Sections 3 to 6 of v1 still hold (preserved work, store state, guesses, first actions). This file overrides v1 wherever they differ.

## 1. Your orders (authoritative)

Sources, both verbatim in `/Volumes/ZeoWork/zeo-evidence/architect/threads/`:
- `COUNCIL-DIRECTION-messenger-recovery-2026-10-25.md`;
- `OPERATOR-DIRECTION-messenger-causes-and-delivery-2026-10-25.md`.

Messenger (you) owns the digest cap and the authoritative store. Runtime (zeo-rt) owns the memory diagnosis and the Hetzner deployment. zeo-rt-seats owns the full memory guard.

1. **Classify the preserved listing cache.** Run `tests/fast-own-v1.sh` and `make verify` on it, then state whether it is an emergency mitigation or part of the durable solution. It cannot be the durable solution: normal reads must stop enumerating the shared directory. Never discard it.
2. **Digest cap, now.**
   - Five actionable entries, an 8 KiB output ceiling, courtesy mail as counts.
   - Bound the collection work, not just the output.
   - Hooks stay responsive when the service is unavailable.
   - Full limits are in the council direction, section 3.
3. **Store v2: design before you expand the implementation.** Write a short design and get it reviewed. It must answer:
   - What a mailbox listing reads, and which index serves it.
   - How pagination and incremental cursors work.
   - How new messages, recipients, replies, read state and idempotency records commit consistently.
   - How pending requests stay visible after reading and after a restart.
   - How legacy writers are migrated or fenced, so nothing bypasses the authoritative store.
   - How backups, restoration and rollback preserve mutable state.

   Include query plans (`EXPLAIN QUERY PLAN`) and measurements on representative data: a copy or synthetic set at about 100,000 messages, never the live tree. Normal reads never enumerate every message or load every body. Putting the same full scans behind SQLite is not the fix.
4. **Performance target:** ordinary inbox and pending pages under one second at p95, under representative multi-seat load. Report cold-start results separately. If that target is wrong, propose a measured one and say why.
5. **Keep every client contract.** Avoid unrelated features.
6. **For the Hetzner shadow,** Runtime may ask you for the Linux artifact. Supply it, but deployment is Runtime's.

## 2. The production boundary (authoritative)

You run with unrestricted execution, so this boundary is held by you, not enforced by the sandbox. Starting you did not touch the mail service. Breaking these rules could.

**You may:**
- edit, build and test in your checkout and in temporary directories;
- run tests against temporary mailboxes (`ZMAIL_ROOT` and the state variables pointed at a temp dir, as `tests/fast-own-v1.sh` does);
- read the live mailbox tree and logs, bounded, for measurements;
- send and read your own mail with `zmsg`, as yourself;
- push branches and open PRs through normal review.

**You must not**, without a written go-ahead from the Architect for that exact act:
- stop, restart, signal or reconfigure the running service: zmsgd (pid 52760), the Codex waker (pid 52779), the Claude hook watchers, or their launchd jobs;
- replace anything under `/Users/rodbot/.local/share/zeo/messenger/` (bin, hooks, deploy, state);
- write, move or delete anything in `/Volumes/ZeoWork/zeo-mailbox/` except through `zmsg` as yourself;
- run migrations or cutover against live data;
- edit `codex-seats.json`, DNS, the tailnet policy or `zmsgd-nodes.json`;
- deploy outside the reviewed route.

A production change goes through review and the normal deploy route, never by hand from your session.

## 3. Mail while Messenger is slow

Unchanged from v1:
- Codex hooks are off, and your seat is not on the waker's list.
- Check `zmsg pending --json` yourself at the start, about every 30 minutes and at each stop.
- If zmsg is unavailable, say so once and keep working.

## 4. You are measured from outside

The Architect started a measure-only sampler at 14:56Z: `/Volumes/ZeoWork/zeo-evidence/architect/messenger-recovery-20261025/sampler/`.
- **What it records:** your physical footprint every minute, plus RSS as a diagnostic, your child processes, your current operation and your session log's quiet time.
- **Alerts:** at 8 GB and 16 GB it mails the Architect and zeo-rt.
- **It never stops anything.** Runtime owns it from now on.

## 5. First checkpoint (send it to the Architect)

One mail:
- alive, hooks off;
- the listing-cache test result and its classification;
- the digest-cap plan with a time;
- when the store design will be in review.

After that checkpoint the Architect decides whether a second builder takes a bounded task. That decision does not wait for 26 Oct.
