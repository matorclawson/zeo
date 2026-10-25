**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `ACTIVE`

Verbatim text the operator gave the Architect on 2026-10-25 at about 14:55 UTC, with the instruction to send the direction to the Architect, Messenger and Runtime. It follows COUNCIL-DIRECTION-messenger-recovery-2026-10-25.md. The Architect's response is the delta in projects/zero-employee/incidents/DELTA-messenger-causes-and-delivery-2026-10-25.md.

---

You’re right. These are **three separate problems**, and we have been letting them block one another. Switching to Codex restores an actor; it does not explain the memory failure, fix messaging performance or complete deployment.

**1. Why is the actor running out of memory?**

We still do not know. The second session’s small transcript makes “too much conversation history” an insufficient explanation. The stalled request, hooks, subprocesses and client buffering need investigation.

The replacement provides containment, but the checkpoint still says **no automatic memory sampling exists**. “I’ll watch it” recreates dependence on an attentive actor. A small external sampler should run now, independently of the full guard. Switching vendors is also not a controlled experiment: a stable Codex session would not prove what failed in Claude.

**2. Why is messaging slow?**

Here the reports already identify a concrete design problem: **finding one seat’s mail can require enumerating a shared directory containing roughly 97,000 message files**. Repeated polling, large digests and competing readers amplify that cost.

Text files themselves are not the fundamental mistake. The mistake is making normal mailbox access depend on scanning the organisation’s history.

We have accumulated mitigations—warming directories, caching listings, limiting simultaneous scans—without yet replacing that access pattern. The target should be:

- Indexed queries by mailbox and message sequence.
- Small metadata pages; message bodies fetched when opened.
- Incremental synchronisation from a durable cursor.
- Transactional message writes and retry deduplication.
- Notifications that tell a consumer something changed, followed by bounded retrieval.
- Read state, unanswered requests and work acceptance represented separately.

SQLite can support that design. **Putting the same full scans behind SQLite would not be enough.**

**3. Why is Hetzner still not deployed?**

The reported blockers have changed repeatedly: installer review, mutation tests, host access, an incorrectly assumed Mac-signing dependency, then a protected acceptance file. More recently, the sequence changed to **SQLite first, Hetzner second**.

That last change matters: production migration is now intentionally waiting for the storage repair. But it does not explain why an **isolated shadow deployment** cannot be completed. We need the actual remaining dependency, not another conditional “40 minutes after everything is ready.”

Send this to the Architect, Messenger and Runtime:

---

**Operator direction: resolve the causes and complete delivery**

The Codex replacement is recovery of engineering capacity. It does not close the memory incident, slow-mail incident or Hetzner deployment.

**A. Memory incident — Runtime owns diagnosis**

Start a lightweight external sampler before the replacement begins sustained work. Record timestamp, actor identity, process footprint, owned child processes and current operation. Keep its logs bounded. This must not wait for the full memory-guard release.

Preserve the Claude versions, effective hook configuration, transcripts and available process evidence. Investigate separately:

1. Hook execution and surviving subprocesses.
2. Digest collection and output volume.
3. Client/request behaviour while waiting.
4. Any repository-specific behaviour.

Use bounded reproductions outside the production mail workload. Report evidence supporting or contradicting each hypothesis. Do not mark the cause resolved merely because Codex stays stable.

**B. Slow mail — Messenger owns the storage repair**

Inspect the preserved listing-cache change and run its tests. Classify it explicitly as an emergency mitigation or part of the durable solution.

Implement the agreed SQLite store behind the existing service contract. Before expanding implementation, show the actual query/write design:

- What a mailbox listing reads and which index serves it.
- How pagination and incremental cursors work.
- How new messages, recipients, replies, read state and idempotency records commit consistently.
- How pending requests remain visible after reading and restart.
- How legacy writers are migrated or fenced so they cannot bypass the authoritative store.
- How backups, restoration and rollback preserve mutable state.

Normal mailbox reads must not enumerate every message or load every body. Show query plans and measurements on representative data.

As an initial performance target, demonstrate ordinary inbox/pending pages below one second at p95 under representative multi-seat load, with cold-start results reported separately. If that target is unsuitable, propose a measured alternative and explain why.

Deliver the digest cap immediately: five actionable entries, an 8 KiB output ceiling and courtesy counts. Bound collection work as well as final output. Keep mail hooks responsive when the service is unavailable.

**C. Hetzner — Runtime owns deployment, Messenger supplies the artifact**

Within the next checkpoint, establish the exact current state of the Linux payload, acceptance file, installation authority and target service.

Separate:

- **Shadow deployment:** isolated service, test mailbox, health/version, send/read and restart persistence.
- **Production cutover:** authoritative data migration, writer fencing, client routing, backup/restore and rollback.

Complete the shadow through existing authority wherever possible. If SQLite work genuinely blocks it, name the technical dependency. If there is no technical dependency but work was deferred for capacity, say that explicitly and assign a deployment owner.

If Rod must place the acceptance file, provide the complete prepared action and verification. Do not leave it described as “operator root needed.”

The Linux payload no longer requires the Mac keychain; stop carrying that superseded blocker forward.

**D. One coordinated delivery plan**

Keep one owner per outcome:

- Runtime: incident diagnosis and Hetzner deployment.
- Messenger: digest cap and authoritative store implementation.
- Runtime Seats: the full memory guard.

Do not wait until tomorrow evening to assess whether help is needed. After the replacement’s first working checkpoint, establish whether it has produced tested progress and allocate a second builder to a bounded task if necessary.

Publish one Markdown delta in the org, with a commit-pinned URL, containing:

1. What is running now.
2. What was measured.
3. What remains unknown.
4. The exact next delivery action and owner.
5. Whether the 27 October mail-performance and 29 October production-Hetzner targets are supported by an execution plan.

These dates are forecasts to substantiate, not reasons to defer work that is ready now.

---

The launch command’s safety description also needs precision: **starting the actor does not itself restart the mail service, but an actor launched with unrestricted execution can subsequently modify it.** The handover must specify the permitted recovery work and production-change boundaries; “engineering seat” alone does not enforce that separation.
