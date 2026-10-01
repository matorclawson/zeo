---
ruling: 468
legacy_name: R-42
genre: ruling
title: "Recover forward: one Architect seat for the operator; the runtime carries the org's messages; ZEO-RT maps what exists; ZEO-LEDGER stops the GitHub-issue deluge first, then migrates it; every workspace has an owner and an end"
authority: operator        # the operator's direction of 2026-09-27, drafted by the elders with a second reviewer's feedback
scope: org
binds: [zeo-rt, zeo-ledger, zeoapp, pomar, ducktyper, zbs, profrod-site, elders]
status: DRAFT              # ACTIVE when the operator adopts it
requested_by: "operator 2026-09-27: 'what we had before was significantly more sophisticated … we must recover it and add our new enhancements … ephemeral accounts to compartmentalize, how we work with pomar, how we remove woodpecker and that we are using github apps … the only physical account is matorclawson … i should only communicate with one seat which is the architect … we must first stop the deluge of github issues … then we finish migrating everything in the GitHub issues'"
anchors:
  - ZEO-elders-note-r30-architecture-today-and-plan-2026-09-27.md (superseded in its §7–§8 by this ruling)
  - RULING-NNN-golden-repos-R36 and amendments 1–3 (forks, role Apps, R-36g inbox and intake)
  - RULING-NNN-every-actor-its-own-boundary-R38-2026-09-25.md (one boundary per actor)
  - RULING-NNN-records-have-one-home-R30-2026-09-23.md, amendment 1 (Go validator; migration: a model proposes, the validator gates)
  - ZEO-ledger-claude-code-boot-prompt-v1-2026-09-22.md (PR 138, the inbox, the Architect branches)
  - RULING-NNN-merge-bridge-ci-to-mbp-R41-2026-09-27.md
created: 2026-09-27
updated: 2026-09-27
source_text: R-42
source: "org-zeroemployeeorg#734 comment 5919722672"
source_posted_by: rodriveracom
source_posted_at: 2026-09-30T21:06:10Z
source_sha256: 1aa48b87c898d1ced82740469bf2ec15fe8186e102650bb4eb285ac7812d1b3c
source_file_sha256: ce92857b36c1959d22812582ebdaa880a71381ff6509e288fcab477ed7d13c64   # the elders file, 13668 bytes; the posted body is the same bytes less one trailing newline (r13 section 2)
binds-class: role
numbered_by: "zeo-ledger, the integrator (R-30d), elders note r13 section 2"
adopted_by: "the operator's decision of 2026-09-27 18:14Z, org-zeroemployeeorg#729 comment 5858458715, saved byte-exact at projects/zero-employee/evidence/zeo-ledger/ZEO-LEDGER-SOW-50/operator-decision-5858458715.md.txt"
clarified_by: "the operator's clarifications of 2026-09-27 20:03Z, org-zeroemployeeorg#729 comment 5859364470, saved at projects/zero-employee/evidence/zeo-ledger/ZEO-LEDGER-SOW-50/operator-clarifications-5859364470.md.txt; adviser note r33 §4, 729 comment 5858442773, saved at projects/zero-employee/evidence/zeo-ledger/ZEO-LEDGER-SOW-50/adviser-note-r33-5858442773.md.txt"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `DRAFT` until the operator adopts it · **To:** every seat

# R-42: recover forward

## Why

- **Two weeks ago, the runtime ran the org:**
  - it launched and supervised Claude and Codex actors, with journals, heartbeats and restarts;
  - an inbox, a work ledger and an Architect seat were being built into it.
- **Today:**
  - seats are started by hand;
  - messages travel through GitHub issues, and through the operator carrying text;
  - five seats were started with git switched off (r31).
- **Some of the new boundaries are real progress:** golden repos, role Apps, one boundary per actor, Pomar, CI off Woodpecker. But the operating capabilities around them were lost in the transition.
- **Nobody can say exactly what was lost,** because there is no map from decisions, to code at a commit, to what actually runs.

The operator's analogy is binding in substance: a newer system that drops what the old one could do isn't progress.

## R-42a: recover forward

- **Proven capabilities are recovered into the current architecture.** Each one gets an explicit decision: keep, replace or retire, with the reason.
- **Old stores are never restarted blindly.** r4 §3 stands.
- **Nothing that exists is rebuilt from memory.** It's found, read and carried over, or its absence is shown.
- **A merged branch doesn't prove the capability is live.** It may have been changed or removed since.
- **Not finding it under its old name doesn't prove it's gone.**

## R-42b: the org's structure and its execution structure

**The organisation, in the operator's words:**

- one operator;
- one **Architect**;
- N projects;
- M streams per project;
- in each stream: one Principal, one Steward, one Sparring, and Q Masters.

**The execution structure is kept distinct from it:**

| Part | Responsibility |
|---|---|
| Architect (seat) | The operator's one interlocutor. It coordinates projects, resolves dependencies between them, and brings the operator the decisions that need him. |
| Runtime | Durable work, messages, identity bindings, supervision, execution state and recovery. |
| Project and stream seats | Accountable roles with assigned work and bounded authority. |
| Claude and Codex actors | Replaceable sessions occupying seats. |
| Pomar | Execution and isolation, through its documented contract. |
| zeoapp | The operator's native interface to the org, including his conversation with the Architect. |
| Records repos | Decisions, briefs, SOWs and retained evidence, structured and durable. |
| GitHub | Forks, source review, and operator-controlled integration into golden repos. |

**Three identities, bound by the runtime and never confused:**

1. **A GitHub App installation** authenticates one repository operation, on a fork.
2. **A seat** is an organisational role.
3. **An OS account** is a compartment. Actors get ephemeral accounts where R-38 applies.

An App token proves which App acted, not which actor occupies which seat. The runtime records that binding.

**One physical GitHub account: `matorclawson`,** holding the forks (R-36b). Every seat acts through its role App (R-36c).

**Term change:** R-36 called `matorclawson` "the architect". From this ruling on it is **the fork holder**, and **"Architect" means the seat.**

## R-42c: the Architect seat

- **The operator talks to one seat, the Architect.** The Architect routes work to streams across projects and brings back results and open decisions.
- **It belongs in the first connected slice (R-42f),** not after every supervision feature returns.
- **Messaging, inspection and escalation still work when the Architect's session is down.** The runtime holds the messages, and the operator can reach any seat directly.
- **Direct seat-to-seat threads are internal machinery.** They never become separate inboxes that the operator coordinates by hand.
- **The elders draft the Architect's charter and launcher** from ZEO-RT's first register slice (R-42d), which reads the `archive/codex/architect-*` branches and the ArchitectNative volume.
  - Until the runtime inbox exists, the Architect works over the interim folders of r31 §3.

## R-42d: ZEO-RT, the map of what exists

**ZEO-RT files FINDING SOWs, from live reads only. Each is useful on its own, not one exhaustive report.**

**1. The deployment map.**

- Every zeo process on both hosts: user, launchd label, binary sha256 and commit.
- The sockets, and the methods each serves.
- The stores and logs, live or dormant.
- How seats and zeoapp reach the runtime.

**2. The capability recovery register.** One row per capability:

- **State:** `live`, `present-inactive`, `superseded`, `missing` or `unknown`.
- **Evidence:** the historical implementation (commit), where it is in source today, its tests, and whether it's deployed.

| Capability | What the row must show |
|---|---|
| Actor launch and recovery | terminal activation, the journal, recovery, process identity |
| Supervision and heartbeat | the real restart policy, its budgets, how progress is detected, and which service owns it |
| Ledger, inbox, intake, Architect | PR 138's ancestry, and any equivalent that landed elsewhere |
| Identity and permissions | socket callers, seat identity claimed or verified, App and OS-account bindings |
| Local inference and schema migration | the tools, the model bindings (`sow-lint --migrate` used `gemma4` as its proposer), how they were validated, and whether they fit today's schema |
| Worktree lifecycle | allocation, handover, retirement |

**The first rows are the inbox, intake and actor lifecycle.** They unblock R-42e as soon as they're filed.

**3. The workspace inventory.** Every directory under `/Volumes/AIPEMedia1/code/*` and ZeoWork's working trees:

- kind: clone, linked worktree or plain folder;
- owning stream;
- branch;
- uncommitted and untracked files;
- commits that exist nowhere else;
- whether it's preserved remotely;
- real disk use (APFS clones and HFS+ counted correctly);
- a proposed disposition.

**Nothing is deleted:** the operator decides, per R-42g.

**4. The launcher.** The seat launcher is folded into the runtime's supported start path (`zeo stream up`, R-35c). It gives each seat, at startup, the exact permissions it has (fetch, push a development branch, merge, deploy; r31 §4.1) and says why any of them is withheld.

**5. CI on the MacBook** (R-41b, SOW-63) continues in parallel.

**ZEO-RT also reviews** every runtime change R-42e makes.

## R-42e: ZEO-LEDGER, first stop the deluge, then migrate

### 1. The messaging spine: first

- **It lives inside the runtime.** It is not a second daemon, and not a second source of execution authority.
- ZEO-LEDGER builds it. ZEO-RT reviews the boundary and the contract.
- **Every message has one identity, kept across redelivery,** and a visible state:
  - stored;
  - delivered;
  - acknowledged;
  - answered.
- The interim folders' contents are imported, so nothing is lost at the switch.

### 2. The first connected proof

The operator sends a complete instruction in zeoapp, and then:

1. the runtime acknowledges it durably;
2. the Architect receives it;
3. the Architect routes work to a stream;
4. the stream reports back;
5. the operator sees the result and any open decision in zeoapp.

**The proof must include** a participant on the MacBook, and a runtime restart during delivery.

### 3. The cutover

After the proof passes, each organisational issue (#728, #729, #734, #735, #740, #749 and the rest) gets:

1. a final note naming its destination;
2. closed as migrated;
3. no further use as a channel.

**Rules for the cutover:**

- **Bug and PR discussion stays on GitHub.**
- **Late comments are handled by one explicit final reconciliation,** never by running two inboxes.

### 4. The migration

**For each migrated issue, ZEO-LEDGER keeps:**

- its original identifiers, authors, timestamps, edits and attachments, where they're reachable;
- the last imported comment, and the time of import;
- a link from every extracted decision and obligation back to its source;
- the contradictions and missing material it found;
- the runtime thread or work item it now lives in.

**Archived isn't resolved.** An open obligation moves into the runtime with its owner, its next act and its destination, and only then does its issue close as migrated.

**Input:** the elders' full archive arrives in ZEO-LEDGER's inbox. It includes the 13 texts of r7 §3.

### 5. The org fit for zeoapp

- The records schema is made current with the Go validator (R-30 amendment 1).
- **Local inference may:**
  - classify;
  - de-duplicate;
  - propose frontmatter and schema migrations.
- **Local inference may never:**
  - turn a proposal into a ruling;
  - choose between conflicting decisions;
  - regenerate a body.
- Raw records are kept. Every transformation is reviewable, and uncertainty is shown, not smoothed over.
- Where the model runs, and on which host, is a register row (R-42d.2) before it's used.

## R-42f: ZEOAPP and POMAR

**ZEOAPP connects Intake and the Architect conversation to acknowledged runtime operations.** It:

- keeps unsent work;
- shows each message's delivery state (R-42e.1);
- never claims a delivery the runtime didn't acknowledge.

**POMAR supplies its documented execution boundary and lifecycle evidence,** as the runtime needs them for CI and for actors. It takes on no organisational role.

## R-42g: every workspace has an owner and an end

- **An actor's workspace belongs to its seat occupancy.** It's created when an actor is onboarded, and released when the actor is offboarded.
- **Offboarding, all five before release:**
  1. Running processes and outstanding effects are reconciled.
  2. Uncommitted and untracked work is preserved.
  3. The commits and artifacts that matter can be recovered independently: pushed, or archived with a manifest.
  4. Obligations and checkpoints pass to the successor, or to a durable holding state.
  5. The actor's credentials are revoked, and the workspace is released through supported git operations (`git worktree remove`, never `rm -rf`).
- **"Committed" doesn't mean preserved remotely, and "merged" doesn't account for untracked files.**
- **An offboarding that can't be completed** becomes a visible exception with an owner, never another abandoned folder.
- **Existing folders** go through R-42d.3's inventory. The operator decides each disposition, and deletions are his acts.
- **New launches follow this lifecycle from the start,** so the backlog stops growing.

## R-42h: order

| Step | What | Who | When |
|---|---|---|---|
| 0 | Reseat the five seats, and git is back | operator, with `zeo-seats-v4` | today (r31) |
| 1 | Interim inbox and outbox folders; no new organisational issue comments | every seat | today |
| 2 | Register slices: inbox, intake, actor lifecycle, then the rest; deployment map | ZEO-RT | from tomorrow, one SOW each |
| 2′ | Messaging spine design SOW | ZEO-LEDGER | in parallel with step 2 |
| 3 | Architect charter and launcher, then the Architect seat running over the folders | elders, operator | after the first register slice |
| 4 | Spine built; first connected proof; issue cutover | ZEO-LEDGER, ZEOAPP, ZEO-RT review | next |
| 5 | Issue migration and final reconciliation | ZEO-LEDGER | after 4 |
| 6 | Workspace inventory, then offboarding | ZEO-RT, operator | alongside 4–5 |
| 7 | Actor launch and supervision restored from the register | ZEO-RT | after 4 |
| ∥ | CI on the MacBook under Pomar; then the bridge ends and deploys resume | ZEO-RT, POMAR | throughout |

## What this does not change

- **R-36:** golden repos, forks, and the operator as the only one who merges into gold.
- **R-41:** the bridge, and the deploy freeze.
- **R-9:** DuckTyper's own arrangements.
- **Nothing is automated into gold.**
- **A decision, finding or ruling-request still goes in a SOW.**