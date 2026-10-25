**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `FINDING`

# Delta: Messenger — memory, slow mail and Hetzner, kept separate

**Author:** the Architect, 2026-10-25 15:00 UTC.
**Answers:** the operator's direction of about 14:55 UTC, filed verbatim beside this file as `OPERATOR-DIRECTION-messenger-causes-and-delivery-2026-10-25.md`. It follows the council direction (`COUNCIL-DIRECTION-messenger-recovery-2026-10-25.md`) and the incident report (`INCIDENT-messenger-seat-memory-2026-10-25.md`).

There are three problems, and none closes another:
- Switching the Messenger seat to Codex restores engineering capacity.
- It does not explain the memory failure.
- It does not fix mail speed or deploy anything.

## 1. What is running now

| What | State, as read at 14:57 to 15:00 UTC |
|---|---|
| **Messenger seat actor** | Codex, pid 96808, started 14:51:34 by the operator in tmux session `zeomessenger-maintainer`, thread `01a1738b`. Launched with `--disable hooks` (Codex then shows the hooks feature as off). No Codex hooks are defined on this host: user config, project, parent folders and plugins were checked. The seat is not on the Codex waker's list (`codex-seats.json`), so no mail is injected into it. It checks mail itself. |
| **Its handover** | `messenger-recovery-20261025/HANDOVER-v2.md` in the Architect's evidence folder, copied beside this file. It sets the production boundary: no restart or signal of zmsgd, the waker or the hook watchers; no writes to the deployed Messenger folders or the live mailbox except through `zmsg`; no live migration; production changes only through review. **The boundary is held by instruction, not enforced:** the actor runs with unrestricted execution. |
| **Outside sampler** | pid 15431, started 14:56:24, detached from any seat (its parent is launchd). Every 60 s it records actor pid and vendor, physical footprint (`footprint(1)`), RSS as a separate diagnostic, owned child processes, current operation, seconds since the session log last changed, and host free memory. Unreadable values are written `unknown`, never 0. At 8 GB and 16 GB it mails the Architect and zeo-rt once. It stops nothing. Logs rotate at 5 MB, and it exits after 72 hours. Script copied beside this file. **Owner from now on: zeo-rt**, until its guard replaces it. |
| **Mail service** | Untouched: zmsgd pid 52760 and the Codex waker pid 52779, the same processes as before the incident. |
| **Preserved work** | Recovery bundle with checksums (`SHA256SUMS` sha256 `9761e2cf…`): the uncommitted listing-cache change to `bin/zmsg` and its tests, base commit `9d9f0e51`, the untracked nested worktrees (clean), and both Claude transcripts copied with hashes and capture time. The checkout matched the bundle at 14:40. |

## 2. What was measured

- **Footprint differs from RSS, in both directions.**
  - At 13:05, on the failed Claude actor: footprint 51 GB, RSS 6 GB.
  - At 14:56, on the new Codex actor: footprint 80 MB, RSS 531 MB.
  - So RSS is no basis for a threshold.
- **The new actor:**
  - 14:56:24: footprint 80 MB, no children, session log quiet for 290 s since its first prompt.
  - 14:57:25: footprint 140 MB, log written 8 s earlier.
  - It is working. A stable Codex session says nothing about what failed under Claude.
- **Host:** 60 to 61% free memory.
- **Where Messenger points:** `messenger.zeo.ac` resolves to 100.123.206.49, the Mac mini. `runtime.zeo.ac` returned no answer from this host. No Hetzner machine appears on the tailnet.
- **No history exists for the failed actor.** No minute-by-minute samples were kept. The only figures are the few spot readings in the incident report, so continuous growth across the 6.5 hours is not established.

## 3. What remains unknown

- **The memory cause.** Four lines stay open, each owned by zeo-rt:
  1. hook execution and surviving subprocesses;
  2. digest collection and output volume;
  3. client and request behaviour while waiting;
  4. anything specific to this repository.

  None is supported or ruled out yet. The Claude versions and effective hook configuration of the failed sessions still have to be recorded; the transcripts are preserved.
- **Whether the listing-cache change passes its tests.** No run is recorded.
- **The store design.** Nobody has yet stated which index serves a mailbox listing, how cursors work, or how legacy writers are fenced.
- **Hetzner, exact state:** the Linux payload, the acceptance file, the installation authority and the target service. The Architect does not hold these facts; zeo-rt establishes them by its next checkpoint (section 4). The Mac keychain is no longer a blocker for the Linux payload and is dropped from every list.

## 4. Next delivery actions and owners

One owner per outcome, as the operator directed. This replaces the Architect's 14:47 note, which made zeo-rt the integration owner for the store and the digest cap.

| Outcome | Owner | Next action |
|---|---|---|
| Memory diagnosis | **zeo-rt** | Take over the sampler. Record the failed sessions' client versions, effective hooks and hashes. Run the four lines above as bounded experiments away from the production mail workload. Report the evidence for and against each. |
| Hetzner deployment | **zeo-rt** (deploys); **zeomessenger** (supplies the artifact) | At the next checkpoint: the exact state of the payload, the acceptance file, the installation authority and the target. Then complete the **shadow** (isolated service, test mailbox, health and version, send and read, restart persistence) through existing authority. Production cutover stays a separate step. If the operator must place the acceptance file, it comes to him as one prepared action with its check. |
| Digest cap | **zeomessenger** | First slice: 5 actionable entries, 8 KiB, courtesy counts, collection bounded, hooks responsive when the service is down. |
| Authoritative store | **zeomessenger** | Classify the listing cache. Then a reviewed design answering the six questions in the direction, with query plans and measurements on about 100,000 representative messages, before the implementation expands. |
| Full memory guard | **zeo-rt-seats** | As already assigned. It must use the footprint metric and the operation states in the council direction, section 4. |
| Second builder | **Architect** | Decided at the Messenger actor's first working checkpoint, not on 26 Oct. |

## 5. Are 27 and 29 October supported by an execution plan?

**No, not yet.** Both are forecasts with no plan behind them today.

- **27 Oct 12:00, mail reads under one second:**
  - No store design or store code exists yet.
  - The actor began at 14:51 today.
  - The date becomes supported once the design (with query plans) is in review and the digest cap has landed. The Architect will judge it at the actor's first checkpoint.
- **29 Oct 12:00, production on Hetzner:**
  - No VPS is visible, and the shadow's state is unknown.
  - Production also waits on the store by the 25 Oct order.
  - The shadow does not have to wait. Whether it is blocked by a real technical dependency or only by capacity is the first thing zeo-rt must answer.

Neither date is a reason to hold back work that is ready now.
