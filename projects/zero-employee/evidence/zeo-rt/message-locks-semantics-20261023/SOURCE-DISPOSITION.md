---
sow: zeo-rt-SOW-715
status: SOURCE_INVESTIGATION_COMPLETE_LIVE_INVENTORY_AND_CLEANUP_NOT_RUN
created: 2026-10-23
---

# Legacy message-lock semantics and cleanup boundary

Request: `msg-zeomessenger-locks-semantics-and-cleanup-ask-20261022` (Council item6 as reported by Messenger). Root resumed this already-authorized source investigation after the class hold. This is a source-backed disposition and a concrete capability proposal, not a cleanup grant or a live-store benchmark. Track1 PR82 remains the selected implementation priority.

## Important executable identity distinction

At23:4xUTC22October, PATH `zeo --version` reports0.13.0/source `3c94130e040815751ba9b0d261235c905c6d1a90`. However, the installed `/Users/rodbot/.local/bin/zmsg` selects a **different pinned relay executable**, not arbitrary PATH zeo:

- Installed client lines111–120 require SHA256 `6f4c7c74eda8b0f79593f221c7be0d42fa2b9ac97775092f0d0fadb96d636081`. The candidate at `/Volumes/AIPEMedia1/code/zeo-recovery-20261003/peer-first-implementation-20261008/current-main-artifacts/artifacts/zeo` hashes exactly to that pin and reports source **`4c17a09b8a8f68d20063ea2371cd6943a38763a8`**.
- No `ZMAIL_ZEO` override is present in Root's current process. Installed client line214 calls its selected executable's `relay` verb against its selected root.
- This establishes the installed local client's default executable selection. It does **not** attest every daemon/client process's environment, every historical writer, a remote host's binary or exclusive current writer custody. Those remain an owner inventory prerequisite.
- The findings below were checked against actual immutable Git objects at **4c17a09**, not merely a newer working tree or PATH revision. Source files and line references are retained in `SOURCE-IDENTITIES.json`.

## Answers to the four questions

| Question | Source-backed answer |
|---|---|
| What is protected? | A per-message/inbox-entry critical section, keyed by `id + ".lock"`. The logical message-log inbox ID is `postID + "." + recipient`; legacy direct-message operations use their message ID. It is not a per-seat counter or a completion marker. `Store.lock` opens an existing or new file with `O_CREAT|O_RDWR|O_NOFOLLOW|O_CLOEXEC`, then obtains a kernel `flock(LOCK_EX|LOCK_NB)` on that open inode, retrying contention with context cancellation. File existence/content is not the held-lock test. |
| Is a final message's lock reused? | **Yes, the same pathname is opened again by operations on that entry.** Delivery's idempotent already-present check, acknowledgement (including no-op repeat), answer lookup/retry/conflict and return of an existing answer all enter a per-entry lock before deciding the durable state. A final state does not make the pathname permanently unused. Dedup/answer identity resides in the message/post records, not in lock-file contents. |
| Crash recovery / lock not created by this process? | The same existing inode is opened; ownership by the creator is not a PID/existence protocol. If another open description holds the flock, the operation waits/refuses on context, not unlinking it. When the relevant descriptors close after a process exits, the kernel lock is released; the file remains. Process death by itself is not proof that every inherited/other descriptor is gone. There is no stale-file reclamation branch in the inspected lock primitive. |
| Which supported cleanup operation and coordination? | **No lock-inventory/prune/delete verb was found in the inspected pinned relay command dispatch, lock primitive or the installed client. No supported cleanup batch is established.** Do not improvise `rm`, rename the directory, or treat acquiring a momentarily free flock as permission to unlink. `FENCE` is not demonstrated to quiesce all direct legacy relay invocations; the pinned relay source does not establish a general FENCE-file admission check. A future cleanup needs a reviewed operation and verified custody covering every writer/opener/waiter. |

## Why a free-looking or answered file is not enough

This is a source-derived concurrency counterexample, **not an executed live test**: A holds a flock on inodeX. B has opened the same inode and waits. A cleaner unlinks its pathname. C creates a new inodeY at that pathname and acquires a different flock. When A releases, B may acquire X while C holdsY: two independent lock domains now protect one message. Even a nonblocking probe that temporarily obtains X does not exclude a previously opened waiter or a future reopen between the probe and removal. Renaming has the same retained-open-inode problem. Modification time is not last use: this primitive does not write a timestamp on each acquisition.

The normal source lock order is `principal.lock`, then a post lock and entry lock (`log.go:121–125`), or principal then message lock (`store.go:247–251`). That is a useful candidate coordination mechanism, **not permission to add a separate external lock-holder or a claim that all deployed writers comply**. A safe native cleanup implementation would have to prove every affected writer uses that same non-replaced principal inode and that no pre-existing lock opener/waiter can survive the exclusion boundary. A production FENCE or stopping one named server is not that proof by itself.

Removing lock files while preserving all message/post records might leave sequential retry results intact, but safe concurrent behavior and crash recovery are still unproved. Accordingly this investigation supplies **no deletion authorization**.

## Inventory and performance: exact current status

Messenger reported67,844 files on21October. Root has **not** counted, opened, moved, probed holders of or deleted any live lock file. Current count, age distribution and holder count are **UNKNOWN**. No body was read for a performance benchmark; no private-store scan, `lsof`, lock acquisition or daemon restart was run.

The requested state/age/holder dry-run is not yet available through an established bounded inventory verb. A failed or inaccessible holder probe must be UNKNOWN, never zero. A report based on a changing directory is a bounded observation, not an atomic complete snapshot; its coverage and continuation semantics must be explicit.

The inspected `names(folder)` enumerates the requested folder and filters `.json`; it does not establish that every inbox/pending operation enumerates `message-locks`. Therefore count alone does not establish this directory as a latency cause. Messenger's intended before/after measurements remain necessary if a cleanup is eventually justified; no benefit is claimed here.

## Smallest proposed next capability, not implementation authority

1. **Inventory first:** a maintained typed, read-only lock metadata operation in the owning legacy-store adapter, with explicit root/writer identity, item/byte/time bounds and continuation/coverage status. Return file kind/device/inode/mtime/size, declared message-state metadata if an authorized body-free source exists, and holder status `held|not_observed|unknown` only where a supported observation can substantiate it. Do not acquire locks merely to label them absent, parse private bodies for a benchmark, or convert a transient observation into deletion eligibility.
2. **Eligibility/coordination separate:** proposed cleanup remains disabled until the owner/Architect/Council agree the exact global writer exclusion, retained dedup records, inode consistency and bounded transaction/recovery mechanism. If complete exclusion cannot be demonstrated on the existing multi-client route, keep files; a storage migration may be the appropriate existing workstream rather than inventing unsafe live pruning.
3. **Contribution path:** Root can implement the smallest covered inventory slice in the actual owning adapter after a source/path/base allocation, no-overlap check and owner interface agreement. Current736 service independence assigns communication state to Messenger; historical Runtime lock code does not transfer live-store ownership to Root. Exact implementation repository/linked SOW must be settled, not guessed. Maintainer receives; Council independently reviews; normal gates and actual live operation authority remain required. PR82 production paths remain Messenger's exclusive active work.
4. **Meaningful validation before any cleanup:** synthetic held/free/previously-open-waiter cases; holder inspection refusal => UNKNOWN; context/time/output bounds; concurrent final-message retry/dedup; partial failure and process death; inode replacement/symlink refusal; and immutable dedup evidence retention. No candidate checks have run under this investigation.

## Evidence and limits

Actual checks: installed CLI/client source selection, pinned binary size-independent SHA256, both binaries' version readbacks, immutable source reads/searches. No source execution from a candidate checkout, new worker, process fault exercise, gate, credential/service change or cleanup. Current PR82 API read: OPEN at `d474e10af909375acd7425291d3fc230519e5804`, unchanged; Root's disjoint failure-control contribution proposal is `msg-zeo-rt-pr82-root-disjoint-controls-contribution-20261022`, owner agreement/coverage pending.

Authoritative backlog recovery: supported `zeo work zeo-rt` refused no corpus, including explicit existing reporting-root attempt. Root used actual mission/backlog checkpoint, operative715rev26/736rev2 source boundaries and later Architect16:58 PR82 priority as interim authoritative records; this is not a global current-backlog completeness claim. Preserve715 two-host release,734 native installation,736 independent service,738/739/745 finite-worker/parent obligations,741/742 consumer integration, HUD/Agenda and all UNKNOWN originals. No one item is declared done because this document exists.

Acceptance remaining: Messenger receives these source answers; owner confirms active writer/tool boundary; a covered inventory capability yields an honest bounded report, then only a separately supported eligible cleanup and measured outcome. Source semantics investigation is complete; the requested live inventory and cleanup are **not performed and not accepted**.
