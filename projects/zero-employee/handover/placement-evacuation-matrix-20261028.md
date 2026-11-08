**Created:** 2026-10-28 · **Last-updated:** 2026-10-28 · **Status:** `DRAFT` v1, 18:50Z (rows filled as receipts and zeo-rt's 19:00Z plans arrive; v2 by 21:00Z) · **Owner:** the Architect (one migration work item) · **Basis:** DIRECTION-operator-placement-evacuation-plan-2026-10-28.md

# Placement and evacuation matrix

**Goal:** losing a work drive inconveniences a disposable job; it is never an organisational outage.
**Stages:** P Preserve, then D Detach, then I Prove independence, then E Erase. **E is the operator's go only**, and it names the old volume, never its shared container.
**Roles:** Hetzner runs persistent services. The Mac mini is for development (with a small local Runtime worker). ENG-UK is for CI and staging. Durable storage holds originals and backups.
**Placement order:** role, then capabilities, then isolation, then capacity, then transfer cost.

## A. Persistent services (target: Hetzner)

| Service | Today | Destination | Executor | Preservation / recovery | Acceptance test | Stage |
|---|---|---|---|---|---|---|
| Mail (zmsgd and store) | -02 since 15:20Z | -02 (stays) | zeomessenger; zeo-rt by CD | Backup missing until tonight. Local snapshot first, then offsite encrypted (custodian being found) | Restore test, plus readers run on the restored copy | P (backup) |
| Old Mac mail service and backup plists | Mac mini launchd, referencing ZeoWork | Retire after the history is verified on -02 | zeo-rt | Old message history: verify the import into -02, then keep a verified recovery copy | Count and hash reconciliation, old against -02 | P |
| zeoruntime coordinator | Mac mini (user zeo-runtime) | -02, own user, CD | zeo-rt | Scheduling state on -02 with backup | 19:30Z go/no-go (five conditions) | D (plan) |
| zeocouncil signing service and keycheck | Mac mini system daemons | Hetzner (which server: to decide) | zeocouncil; zeo-rt | Keys stay in their custody files | Signature round trip on a test PR | open |
| zeomerger and keycheck | Mac mini system daemons | Hetzner (to decide) | zeo-rt | Key custody, 0400 role file | One merge from a signed test PR | open |
| zeo operator service | Mac mini system daemon | to decide | zeo-rt | — | — | open |
| zeoconnect web-consumer and release-build | Mac mini agents | zeoconnect's server -01 (zeoconnect itself already runs there) | zeoconnect | — | Readback on connect.zeo.ac | open |
| zeoarchitect observer | Mac mini agent | Hetzner, or retire | zeoarchitect | — | — | open |
| zeo-org-governance | Mac mini process | to decide | zeo-rt | — | — | open |
| ollama | Mac mini (Homebrew) | development tool, stays | — | rebuildable | — | n/a |

## B. CI and staging (target: ENG-UK)

| Item | Today | Destination | Executor | Preservation | Acceptance test | Stage |
|---|---|---|---|---|---|---|
| zeo CI controller, servers, workers, deploy watch, supervise (7) | Mac mini agents; the ducktyper CI server keeps its 21 GiB runtime on ZeoWork | ENG-UK | zeo-rt | Runtime state rebuildable; logs are scratch | One CI run end to end on ENG-UK | D (plan) |
| Gate lanes, seat gates, render scratch | mixed | ENG-UK, bounded with expiry | zeo-rt-sched | scratch | — | — |

## C. Development sessions (target: Mac mini, nothing on the old drives)

| Item | Today | Destination | Executor | Preservation | Acceptance test | Stage |
|---|---|---|---|---|---|---|
| Seat launcher wrapper /Volumes/ZeoWork/bin/zclaude (about 40 panes) | Sets TMPDIR and CLAUDE_CODE_TMPDIR to /Volumes/ZeoWork/tmp/claude-<seat> | ZeoWorkCS, or the internal disk, then AIPEMedia1 per role | zeo-rt (reviewed launcher config) | Session state is in records | Seat resumes after reseat; zmsg and tools work | D (plan 19:00Z) |
| Codex wakers, 23 of 31 with an old-drive working directory | waker registry | new paths | zeo-rt-seats | — | Wake reaches the seat | D |
| Codex actors with their workspace on ZeoWork (zeo-rt-seats, dreamhuggers-expenses, dt-media-vault, others to be found) | ZeoWork | ZeoWorkCS worktrees (already cloned for some) | Runtime reseat | Data preserved (receipts) | Seat works in its new workspace | D |
| The Architect's session | TMPDIR on ZeoWork | same reseat round | zeo-rt | Records are in the org | Shell works with ZeoWork unmounted | D |
| The Architect's signer | moved 17:55Z, v7 on ZeoWorkCS | done | Architect | Envelopes copied | Production signing with v7 since 17:55Z | done |
| The operator page working copy | moved 17:28Z to ZeoWorkCS | app.zeo.ac later | Architect | Filed in the org | — | done |

## D. Data on the old drives (receipts by 20:00Z from every seat; silence is not evidence)

| Owner | Receipt | Only-copy items and destination | Runs from the old drives? |
|---|---|---|---|
| zeoconnect-ops | received 17:59Z | 259 files to ZeoWorkCS/zeoconnect-ops/zeowork-rescue-20261028 (holds production table dumps; do not publish) | no |
| zeocouncil | received 17:47Z | records 15,669 files to ZeoWorkCS/zeocouncil/archive; all commits on GitHub | session TMPDIR (row C) |
| dreamhuggers-expenses | received 17:48Z | 297 files with SHA256 | Codex workspace (row C) |
| dt-media-vault | received 17:53Z | 71 artifacts | Codex workspace (row C) |
| zeo-rt-seats | received 17:40Z | bundles and worktree patches | Codex workspace (row C) |
| Architect | own | 2.3 GB of records copied 17:4xZ to ZeoWorkCS (58 items to reconcile) | TMPDIR (row C) |
| all other seats | due 20:00Z | — | — |

## E. Drives

| Drive | Role | Next |
|---|---|---|
| AIPEMedia1 | development repositories and workspaces | No production stores, VM archives or unlimited caches |
| ZeoWork02 drive (container: old volume plus ZeoWorkCS) | Proposed: disposable CI and staging scratch on ENG-UK | Moving the physical drive is the operator's decision. ZeoWorkCS shares its hardware with the old volume. |
| ZeoWork (original) | Retire from active execution | No new allocations. Unreliable: dropped 28 Oct 00:03Z and 18:34Z. Erase after I, on the operator's go |

## F. Prove-independence test (stage I, before any erase)

Quiesce the affected workloads. Unmount ZeoWork, and the old ZeoWork02 volume, on purpose. Then exercise:
- every service's startup;
- the resumption of three seats, one Claude and two Codex;
- one development cycle;
- one CI cycle on ENG-UK.

Reconnect if anything breaks. Owner: zeo-rt, with the operator present for the unmount.
