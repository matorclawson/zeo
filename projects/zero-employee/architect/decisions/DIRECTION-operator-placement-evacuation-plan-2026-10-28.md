**Created:** 2026-10-28 · **Last-updated:** 2026-10-28 · **Status:** `ACTIVE` · Refines DIRECTION-operator-services-to-hetzner-mini-dev-only-2026-10-28.md and the 17:36Z wipe-default broadcast (see "What changes" below)

# Operator direction: adopt the external council's placement and evacuation plan, and execute it

Received in chat at about 18:37 UTC. The operator pasted the external council's advice and wrote, verbatim:

> operator here, zeowork was plugged again. Understand here our plans and execute

Context: ZeoWork dropped off the Mac mini at about 18:34Z and was reconnected by the operator at about 18:37Z. During the gap, the Architect's own session could not run commands, because its TMPDIR was on ZeoWork.

## What changes from the Architect's earlier messages

1. **Silence is not evidence.** The 17:38Z broadcast said "reply ONLY if you cannot make 20:00Z". That is withdrawn. Every known data owner sends a **preservation receipt**: the destination of each item and how it was verified. "Nothing of mine" is itself a receipt.
2. **The standard is a recovery contract, not "wipe at any moment":** loss of a work drive cannot destroy accepted work, unique assets, organisational records or authoritative service state, and active work is recoverable within a stated checkpoint interval.
3. **Evacuation runs in dependency order:** Preserve, then Detach, then Prove independence (quiesce, unmount the old volume, exercise service startup, actor resumption and one development and CI cycle, and reconnect if needed), then Erase. Erase applies to the old volume, named explicitly, never to its shared container.
4. **The 55-million-file census is not a prerequisite.** It continues gently; service stores and active dependencies come first.
5. **Placement is role-first:** the workload role, then capabilities, then isolation, then capacity, then transfer cost. ENG-UK overload queues CI work; it is never moved back to the Mac mini.
6. **The Architect owns one migration work item.** Its deliverable is the placement-and-evacuation matrix: each service or active workspace, with its destination, executor, preservation receipt and acceptance test.

## The external council's text (verbatim, as pasted by the operator)

**I would adopt three explicit execution roles—Hetzner for persistent services, matormini for development, ENG-UK for CI and staging—and let Runtime allocate work only within those roles.** Resource pooling remains useful, but available capacity must not override where a workload is allowed to run.

The postmortem already establishes the immediate blocker: live launchers, workspaces, wakers and services still depend on the old drives. The incomplete file census should inform cleanup, but **finishing a 55-million-file scan should not become a prerequisite for removing those dependencies.**

**1. Preserve message history, then extract organisational knowledge from it.**

Your distinction is right: messages coordinate work; organisational documents preserve decisions and understanding. But historical messages also contain evidence, commitments and unresolved obligations. Summaries cannot safely replace them immediately.

Use two complementary destinations:

| Material | Authoritative destination | Treatment |
|---|---|---|
| Original historical messages and attachments | Hetzner Messenger store, with a separate backup | Preserve IDs, timestamps, authors, threads and references; verify import before deleting source copies |
| Decisions, policies, architecture and accepted contracts | Org records | Reconcile into the current canonical documents, citing source messages |
| Unfinished obligations | Existing work/commitment register | Preserve owner, status, next action and source reference |
| Lessons from incidents | Postmortems and operating procedures | Capture causes and the resulting implementation changes |
| Repeated status messages and superseded discussions | Searchable message archive | Keep out of the strategic documentation unless they supply necessary evidence |

**Do not convert every message into Markdown.** That would reproduce the same accumulation problem inside Git.

Start knowledge extraction with the incidents and active work: storage, Messenger, placement, actor recovery and deployment. Proposed interpretations should remain proposals until the relevant owner resolves ambiguity. Preserve conflicting decisions and their chronology rather than generating an apparently consistent history.

A raw-history migration and a verified recovery copy should be enough to retire the old message directories. Completing all historical synthesis need not delay the wipe.

**2. Make placement policy explicit.**

I recommend this target:

| Location | Role | What belongs there |
|---|---|---|
| Two Hetzner servers | Persistent organisational services | Messenger, Runtime coordinator, scheduling state, Connect, App backend, organisational databases and deployed web surfaces |
| matormini | Development worker | Interactive coding actors, development workspaces and bounded local previews |
| ENG-UK | CI and staging worker | Builds, tests, qualification, render jobs, isolated environments and staging deployments |
| Durable storage with verified backup | Recovery and original assets | Media originals, retained releases, historical archives and backups |

Assign each persistent service a primary host, store and recovery arrangement. **Two servers are not automatically a redundant system**, and a second copy on the same server is not an independent backup.

Hetzner Runtime can coordinate actors on matormini and jobs on ENG-UK through a local worker service on each machine. Those worker services are necessary execution infrastructure; "development only" should not prohibit the small component needed to manage development.

The remote coordinator owns assignments and admission. Each worker enforces its local limits and reports actual execution. A coordinator disconnect must not cause another actor to start against the same work while the original may still be running.

**3. Pool eligible resources—not every resource indiscriminately.**

Runtime should select a host using this order:

1. Workload role: development, CI, staging or persistent service.
2. Required capabilities: OS, architecture, tools and device access.
3. Isolation and data-access requirements.
4. CPU, memory and storage availability.
5. Existing workspace and transfer cost.

Only then choose among eligible hosts.

An overloaded ENG-UK should queue CI work or use an explicitly eligible remote worker. It should not silently move heavy gates back to matormini. Conversely, idle CI capacity is not permission to relocate an interactive seat without preserving its identity and work.

This preserves your resource-pool ambition while making placement predictable.

**4. Give the drives one clear purpose each.**

| Drive | Proposed role | Boundary |
|---|---|---|
| AIPEMedia1 on matormini | Managed development repositories and workspaces | No production stores, VM archives or unlimited build caches; unfinished work continuously preserved |
| Faster ZeoWork02 on ENG-UK, using the selected case-sensitive volume | Disposable CI/staging workspaces, VM disks, caches and rendering scratch | Bounded allocation, expiry and controller-owned cleanup |
| Original ZeoWork | Retire from active execution after evacuation | No new allocations; diagnose its reliability separately before considering reuse |

ZeoWorkCS and the old ZeoWork02 volume **share the same physical container**. Moving between them changes organisation, not the hardware failure boundary.

Also, saturation and disconnects occurring together do not prove saturation causes the USB failures. Treat the drive as unreliable for now without inventing a hardware diagnosis.

**5. Replace "wipe at any moment" with an enforceable recovery contract.**

The intended standard should be:

> Loss of a work drive cannot destroy accepted work, unique assets, organisational records or authoritative service state. Active work is recoverable within an explicitly stated checkpoint interval.

Literal zero-loss disposal at every instant requires preserving every acknowledged write elsewhere. Until that exists, do not promise it.

Enforce the practical standard through managed allocation:

- Every workspace and job has an owner, purpose, storage budget and expiry.
- Persistent services cannot place authoritative data on scratch storage.
- Unfinished work is checkpointed to an approved remote recovery destination, including relevant untracked files—not merely committed files.
- Secrets and sensitive data use their approved stores, never indiscriminate "commit everything."
- Cleanup checks both preservation and active use.
- Abandoned-job cleanup runs independently of the actor.
- Capacity admission includes a reserve and file-count pressure as well as bytes.
- Hard quotas are labelled hard only where the execution environment actually enforces them.

Skills explain this workflow. Protected worker services, filesystem boundaries and credential controls enforce it.

**6. Execute the evacuation in dependency order.**

The Architect should own one migration work item with four completion conditions:

1. **Preserve:** each known data owner supplies a destination and verification receipt. Silence at the claim deadline is not evidence that data is disposable.
2. **Detach:** move services, launchers, temporary-directory settings, waker paths and active workspaces through the supported transition mechanism.
3. **Prove independence:** after quiescing affected workloads, unmount the old volume and exercise service startup, actor resumption and one normal development/CI cycle. Reconnect it if recovery is needed.
4. **Erase:** wipe only after preservation and operational independence are established, explicitly identifying the old volume rather than its shared container.

The inventory can continue gently in parallel. Prioritise known service stores and active dependencies over exhaustive classification of rebuildable dependency trees.

**The Architect's next deliverable should be a concrete placement-and-evacuation matrix: each service or active workspace, its destination, executor, preservation receipt and acceptance test.** Runtime implements allocation and lifecycle controls; service owners migrate their state; Controlling verifies the resulting facts. The outcome is that unplugging an old work drive becomes an inconvenience to a disposable job—not an organisational outage.

## Open points for the operator (recorded, not decided by the Architect)

- The table proposes ZeoWork02 **on ENG-UK**. Today the ZeoWork02 drive is physically attached to the Mac mini. Moving the drive is the operator's decision.
- A durable store with verified backup for media originals and archives: the media vault plus the Storage Box today. Each one's recovery arrangement goes into the matrix.
