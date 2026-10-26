**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `ACTIVE`

Verbatim text of the operator's directive, given to the Architect at about 14:25 UTC on 2026-10-25. The Architect's owners, pilot and batch order are in DIRECTION-seat-actor-separation-codex-migration-2026-10-25.md.

---

Operator directive: separate seats from actors and migrate Claude-backed seats to Codex

We have exhausted our Claude Code weekly quota and have sufficient Codex capacity. Approximately 50 seats exist, likely more than half backed by Claude Code. Establish the actual inventory.

This is an immediate continuity task and an architectural correction. A seat must survive changes of vendor, model, account, process, host and session. Its responsibilities, mailbox, assignments and organisational identity must not depend on a particular Claude or Codex session.

You are authorised to implement and execute the migration through our existing review and deployment controls. Do not wait for Claude quota to return, require departing actors to produce handoffs, or make recovery depend on the complete future placement architecture.

**1. Ownership and work allocation**

Runtime root owns the migration end to end and names one coordinator among the available Codex-backed Runtime seats. The Architect coordinates organisational priorities and resolves ownership conflicts.

Divide implementation among the existing Runtime seats, adapting these assignments to their actual charters:

- Seat management: inventory, stable seat identity, actor bindings, exclusive ownership and handover.
- Runtime/provider integration: inspect existing Codex and Claude launch/resume support; implement the minimum missing adapter behaviour.
- Scheduling: stop repeatedly dispatching to quota-exhausted actors; route work to the active replacement.
- Ledger/history integration: transcript preservation, evidence references and portable recovery packets.
- Review: independently exercise migration, interruption and duplicate-actor cases.

Give each workstream a named owner and concrete deliverable. Avoid multiple seats implementing competing migration controllers. Involve Pomar for execution environments and Messenger for routing where necessary, without transferring their service ownership to Runtime.

**2. Inventory before changing bindings**

Generate a machine-readable inventory with a readable summary across all relevant hosts and accounts.

For each seat, identify:

- Stable seat ID, mailbox, charter, active SOWs and responsible project.
- Current actor's vendor, account reference, model if known, session ID, process and host.
- Repository, worktree, branch, commit and uncommitted changes.
- Running tools, child processes, builds and other operations that might continue independently.
- Session/transcript location and available checkpoints.
- Pending assignments, messages, approvals and external operations whose result is uncertain.
- Existing launch, wake and resume routes.
- Proposed Codex destination and readiness.

Use account references, never credentials. Mark unknowns explicitly. Classify seats as ready, needing recovery, intentionally parked or blocked by a specific dependency.

Do not restart healthy Codex seats unnecessarily or activate seats that were deliberately parked.

**3. Establish the minimum durable seat–actor contract**

Reuse existing Runtime contracts where possible. We need these concepts represented durably:

- Seat: enduring organisational identity and responsibility.
- Actor: one provider-specific execution session.
- Binding: which actor currently owns execution for a seat.
- Handover: the recorded transition between actors and its recovery evidence.

Preserve old actor records. Switching vendors creates a new actor binding; it does not rename the seat or overwrite its history.

Enforce at most one actor authorised to act for a seat. Use the existing ownership mechanism where adequate; otherwise implement a binding generation or equivalent check that prevents a superseded actor from acting when it wakes again. A record saying "inactive" is insufficient if the old process can still execute tools.

Messages remain addressed to the stable seat. Wake and dispatch routes resolve its current actor. Work already completed must not become pending merely because the actor changed.

**4. Recover context without requiring Claude**

The org records, repositories, Messenger state and local session files are recovery inputs. Inspect their actual formats and supported interfaces before choosing an implementation. Do not assume a Claude session file can be resumed directly by Codex.

Preserve original transcripts and relevant local state before transformation. Record source locations, hashes and capture times. For a growing transcript, use a consistent snapshot or record the captured boundary.

Build a bounded recovery packet for each seat containing:

- Identity, charter and current authoritative instructions.
- Current objective and acceptance criteria.
- Active SOWs, decisions, constraints and holds.
- Repository/worktree state, including dirty files and unfinished changes.
- Open PRs, review findings and relevant test evidence.
- Pending commitments, dependencies and unanswered asks.
- Last confirmed completed action.
- Any operation that may have executed without a recorded result.
- The next concrete action and links to supporting evidence.
- Uncertainties requiring inspection by the replacement.

Separate authoritative instructions, observed facts and inferred summaries. Historical transcript text must not silently become current authority.

Read large transcripts incrementally. Index and extract relevant portions; do not load entire histories into one process or prompt. Keep raw history available for targeted retrieval, including prior tool outputs when needed. Exclude credentials and unrelated private material from handoff packets.

The incoming Codex actor must inspect the current worktree and relevant live state before relying on the summary.

**5. Implement a recoverable handover**

Implement the equivalent of:

prepare → quiesce → capture → start replacement paused → validate → activate → verify

Use existing lifecycle names if available.

For each seat:

1. Stop new dispatch to the departing actor.
2. Identify in-flight operations and child processes. Finish, stop or explicitly transfer them; do not leave them unowned.
3. Preserve the worktree and history. Never reset dirty files or discard untracked work to simplify migration.
4. Establish that the old actor cannot continue acting.
5. Start Codex with the correct seat identity, worktree, instructions and recovery packet, initially without permission to execute seat work.
6. Validate its identity and understanding of the current assignment.
7. Commit the new binding and enable its wake/dispatch route.
8. Verify that it receives a message and performs a bounded, useful next action.

Record checkpoints so an interrupted migration can be resumed safely. Re-running the migration must not create duplicate actors or repeat external operations.

If a send, merge, deployment or other side effect has an uncertain outcome, inspect the authoritative result before retrying.

Rollback means restoring a known safe binding and routing state. It must not reactivate a quota-exhausted or unsafe actor automatically. A safely paused seat is an acceptable failure state.

**6. Pilot, then migrate in controlled batches**

First prove the handover on one representative low-risk seat with real unfinished work. Then cover a seat with messaging obligations and a seat with a dirty worktree or unfinished PR.

Once those cases pass, migrate the remaining eligible Claude-backed seats in batches sized to observed host capacity. Codex quota availability does not imply unlimited memory, CPU or simultaneous startup capacity.

Prioritise seats blocking organisational recovery and current delivery. Maintain the existing separation between a coding seat's actor and the production service it maintains: replacing the Messenger actor must not restart or interrupt the mail service unnecessarily.

Use a working supported execution route now. Integrate with Pomar where ready; record any temporary route explicitly rather than waiting for an unbuilt dependency.

**7. Deliver reusable switching**

The migration must leave a supported operator or Runtime operation for:

- Inspecting a seat's current actor and provider availability.
- Preparing and validating a handover.
- Switching a seat to a specified available provider.
- Resuming or safely aborting an interrupted switch.
- Inspecting the transition history.

Treat quota exhaustion, authentication failure, process failure and host resource pressure as different conditions. Avoid restart loops and uncontrolled provider switching.

Implement explicit switching first. Automatic fallback may follow once the same handover path is proven, with an allowed-provider policy, capacity checks and bounded retries. Preserve the ability to switch back later; do not claim reverse switching is verified until it has been tested.

**8. Acceptance evidence**

"Codex started" is not sufficient. Demonstrate:

- The seat retains its identity, mailbox, charter and assignment.
- Its former actor cannot continue acting.
- Worktree changes and original history survive.
- The replacement can retrieve earlier evidence when needed.
- Wake routing reaches the replacement.
- Pending work resumes without duplicating completed actions.
- A migration interrupted midway can recover.
- Repeating the migration request is safe.
- At least one real useful action completes under the replacement.

Use focused tests for these failure modes alongside required repository checks. Do not turn this into a general redesign of every Runtime subsystem.

**9. Reporting and completion**

Within the first hour of starting, publish the inventory available so far, named workstream owners, pilot choice and concrete blockers. Do not delay the pilot for a polished organisation-wide report.

File the migration plan and rolling results as Markdown in the org records, with the machine-readable inventory alongside it. Share the GitHub URL with me.

Report:

- Claude-backed seats discovered.
- Seats migrated and verified on Codex.
- Seats intentionally parked.
- Failed or blocked migrations, each with an owner and next action.
- Seats whose state remains unknown.

Completion means every discovered Claude-backed seat is either verified on Codex or explicitly accounted for as parked or blocked, and the reusable switching mechanism is documented and demonstrated.

Proceed with discovery, implementation and the pilot now. Escalate only decisions genuinely reserved to me; resolve routine engineering choices within this mandate.
