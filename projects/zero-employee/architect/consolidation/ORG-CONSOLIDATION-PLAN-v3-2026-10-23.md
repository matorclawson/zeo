**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** ACTIVE · **Supersedes:** ORG-CONSOLIDATION-PLAN-v2-2026-10-23.md (§§1b, 3c, 5, 6 and 7 revised; the rest of v2 stands) · **Decisions applied:** threads/DECISION-operator-2026-10-23-org-consolidation-decisions-v2.md (D1–D9, plus the operator's corrections) · **Owner:** the Architect

# Organization consolidation, v3: decisions applied, execution under way

## 0. Scope split (operator correction)

There are two separately scoped tracks, and the second doesn't delay the first.

**Track C: consolidation**, now:
- the single workspace;
- the vocabulary;
- reliable seat operation;
- the two decided product moves, dt-fetch and dt-creator, with compatibility checks.

**Track R: architectural restructuring**, later, case by case:
- each overlap in v2 §3c is resolved with its owners, on evidence: its existing consumers, the duplication or ownership problem, the intended interface and the migration cost;
- nothing is removed from ZeoCore by a naming exercise;
- ZeoCore stays a home for reusable capabilities.

**Withdrawn from v2:**
- the recommendations to remove ZeoCore's merger and connectors (now open Track R questions);
- dt-ffmpeg absorption (D9, deferred).

## 1. Execution status (as of about 13:2xZ)

| Item | Status | Owner |
|---|---|---|
| Inventory of all 49 sessions | DONE (`inventory/session-inventory-2026-10-23.md`) | Architect |
| Empty shell `93` closed, after verifying it held only zsh | DONE, 13:1xZ | Architect |
| zbs reproducible snapshot, branch reconciliation, recovery method (§2) | IN PROGRESS (`inventory/zbs-recovery-20261023/`) | Architect (read-only helper) |
| The nine unverified seats run a workspace check, preserving uncommitted work first (§3) | ASKED 13:18Z, awaiting each seat's next turn | each seat |
| Uncommitted work preserved: profrod-site-design (14 staged), zeoagenda (1 draft), the dt-animated-comics siblings, dt-hud | ASKED | each seat |
| Mail-outage account: unavailable, delayed or lost (§3) | ASKED 13:19Z | zeomessenger |
| Agenda, Scheduler, Runtime and Controlling boundary table (§4) | ASKED 13:19Z (60 min) | zeoagenda-maintainer, coordinating |
| dt-fetch: compatibility layer PR plus rename runbook (D5) | ASKED 13:20Z | zeofetch (dt-fetch-maintainer) |
| dt-creator: rename-in-place PR, PyPI re-bind, consumer checks (D8) | ASKED 13:20Z | zeocreator (dt-creator-maintainer) |
| One keychain shell kept as `util-keychain`; the dead `attach` and `zmsgprobe` sockets removed | NEXT (reversible) | Architect |
| The Messenger -02 shadow (PR 82): the council holds its verdict until the mutant re-run is ALL KILLED | BLOCKED on the mutant run | zeomessenger, council |

## 2. zbs: a reproducible recovery before retiring the duplicate (D3)

The seat is `dt-broadcastingstudio-maintainer` (the operator: "zbs stands for zeobroadcastingstudio"). Mailbox `zbs`, PARKED.

1. **Snapshot**, with both writers idle and confirmed:
   - the transcript copied, its sha256, size and mtime checked before and after;
   - git status, log, stash and worktree list;
   - the untracked files' hashes;
   - both panes captured.
2. **Reconciliation:** each branch since the fork point `829b2208` (10-20 at 03:58Z) is extracted for:
   - instructions received;
   - decisions;
   - SOWs;
   - mail sent and answered;
   - approvals;
   - commits and pushes;
   - files written;
   - open obligations.

   The output names what branch B (zeo2, to be retired) has that branch A (default, kept) lacks, and any conflicting actions. Tool-call counts are not the test.
3. **Handover:** a brief from the reconciliation is given to the retained process 48341 before anything is retired, and it confirms each pending item.
4. **Restart recovery:** "resume the same session id" is **not** used as a rollback, because that id points at a forked, interleaved history. The method being verified is a derived transcript containing only branch A's chain, under a new session id. It is structurally verified first (every parent resolves, a single leaf, all lines parse). Whether the CLI accepts it is tested only on a throwaway copy in a separate test project, and remains UNVERIFIED until then.
5. **Retire** zeo2/zbs only after 1 to 4, and after the retained copy has confirmed the handover. The snapshot is kept.

## 3. Storage findings, qualified

- **Seven affected seats have demonstrated useful work** since the remount (one even committed). They are profrod-site-designer, zeo-rt-ledger, zeo-rt-sched, zeo-rt-seats, zeoagenda-maintainer, zeofetch and zeoreviewer.
- **Nine remain unverified:** dt-animated-comics, dt-comic-slides, dt-hud, dt-library, dt-proofreader, pomar-guest, zeo-rt-pr, zeoconnect-integrations and zeoconnect-ui.
- **Each of the nine, on its next turn, checks** (asked):
  - repository access;
  - the intended worktree;
  - relative-path behaviour;
  - one authorized write in its own worktree.

  It preserves any uncommitted work first, on a WIP branch or with a tagged stash.
- **No recovery action** is taken on any seat before its uncommitted work is preserved.
- **"Five hours of mail" is not yet characterized.** What is known: the mail store lives on ZeoWork; zmsgd stayed up; no message reached my inbox in that window; and seats reported failed writes ("Invalid argument", "no mailbox"). Unknown: whether sends failed outright (service unavailable), were spooled and delivered later (delayed), or were accepted and lost. zeomessenger is asked for the zmsgd outcomes per verb, the client behaviour, any spool replay and the recovery status.
- **Storage gets its own treatment.** Isolated environments don't solve a shared-storage outage, so the -02 move and a backup and restore design for the mail store and evidence are separate work items. They are owned by zeomessenger for the mail store and by zeo-rt for evidence and storage placement.

## 4. The Agenda, Scheduler, Runtime and Messenger boundary (operator correction)

| Owner | Owns |
|---|---|
| **Agenda** | scheduling intent, recurrence rules, due occurrences, reminders, escalation policy |
| **Runtime Scheduler** | capacity, placement, execution admission |
| **Runtime** | the execution lifecycle; reports outcomes |
| **Messenger** | transport |

An occurrence **requests** execution through Runtime; it never grants itself execution authority.

**Three distinct objects:** an organizational commitment, a scheduled occurrence and a resource reservation. Each gets its owner from the existing contracts. zeoagenda-maintainer coordinates a joint table with zeo-rt, zeo-rt-sched and zeocontrolling: object and transition, owner, contract line, conflicts, and the smallest fix.

The v2 rows "commitments to zeoruntime" and "Agenda reminders only" are **withdrawn**.

## 5. Identity versus authentication versus authorization

- **The registry** (desired configuration, owned by zeoruntime-seats) defines the stable seat id and its configuration.
- **Selectors, not authenticators:** `ZMAIL_INSTANCE`, the tmux name and aliases select or locate that id. They do not authenticate it.
- **Credentials** are issued by their owning service: ZEOconnect for app and service identities, and the GitHub Apps for repository actions.
- **Authorization** is enforced by the service receiving the request: Messenger for mail scopes, the merger and council for merges, the Broker for provider actions.
- **Role lists** (merger seats, council lists) are generated from approved configuration. A display-name change never changes an authority.
- **Independent review** is enforced across the actual author and the actual reviewer, by agent session and account, not by seat name. A council-maintained change can't be approved by the same agent's council lane.

## 6. Pomar migration: gated on demonstrated readiness

The registry and the portals are **preparation**. For each seat, the migration gate is:
1. the supported agent and resume path, proven;
2. the workspace and pending work preserved, with a committed pause;
3. mailbox continuity (mail delivered and answered after the move);
4. the required credentials reachable from the new environment;
5. resources admitted by the Scheduler;
6. a written and tested recovery path back.

**The first migration** is one seat, proved by useful work (a real task completed and committed) before any expansion.

## 7. Revised implementation order (Track C)

| # | Step | Owner | Waits on |
|---|---|---|---|
| 1 | zbs: snapshot, reconcile, hand over, retire the duplicate (§2) | Architect with the zbs owner | the reconciliation and the handover confirmation |
| 2 | Nine seats verified; uncommitted work preserved (§3) | each seat | their next turn |
| 3 | The mail-outage account, plus the storage backup and restore design | zeomessenger; zeo-rt | none |
| 4 | Utilities renamed (`util-…`), dead sockets removed | Architect | none |
| 5 | The registry schema and its first file (desired configuration only) | zeoruntime-seats | none |
| 6 | Messenger: identity selected through the registry, aliases, a generated waker map (M1 to M3) | zeomessenger | PR 82 approved |
| 7 | Live tmux renames to the seat names; each seat's next real turn is the check | Architect with each seat | 6 |
| 8 | Default-socket seats into zeo2, at a committed pause, by a verified resume path (§2's lesson: verify per seat, never assume) | each seat; Runtime | 7 |
| 9 | ENG-UK portals; the observer view of observed state | zeoruntime-seats | 5 |
| 10 | dt-fetch, then dt-creator, with compatibility checks | dt-fetch-maintainer, dt-creator-maintainer | their PRs and runbooks |
| 11 | The first Pomar migration of one seat, against the §6 gate | Runtime with Pomar | 5, 9 |

**Track R** (overlaps, the dt-ffmpeg case, ZeoCore extractions) runs only on owner evidence and does not block any of these steps.
