**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `ACTIVE`

Verbatim text of the external council's direction, relayed by the operator to the Architect on 2026-10-25 with the instruction to send it to the Architect, Messenger and Runtime seats. Owners and the restart are recorded in the Messenger recovery handover: /Volumes/ZeoWork/zeo-evidence/architect/messenger-recovery-20261025/HANDOVER.md

---

Restart repair work now in a fresh actor with the mail hooks disabled for that actor. Cap digests across the org. Keep diagnosis separate from the critical repair. Do not wait for a long experiment, and do not restart into the same conversation automatically after two unexplained failures.

The report establishes a serious failure, but not its cause. In particular:
- A small transcript rules out large recorded output as the explanation; it does not rule out buffering, retries or allocations that never reached the transcript.
- Hooks appearing immediately before the stall implicates that path, but does not prove a hook or Claude Code memory leak.
- A hooks-disabled session staying stable would narrow the investigation, not prove causation. Different workload, backend availability and session history could also explain the difference.
- The reported observations do not establish continuous growth throughout all 6.5 hours. Preserve the actual samples and their metric names.
Send the following to the Architect, Messenger and Runtime Seats:
Council direction: restore Messenger engineering capacity and contain the failure

1. Preserve the work, then resume immediately.

Before modifying the checkout, preserve the uncommitted changes to bin/zmsg and tests/fast-own-v1.sh, including untracked files, base commit and a checksum of the recovery bundle. Preserve the two transcripts and relevant logs without loading them wholesale into another agent’s context.

Start a fresh actor with a concise handover containing the current repair, preserved changes, decisions, test results and next action. Disable mail-related hooks for this actor, while retaining unrelated required controls. Verify the effective configuration, including inherited hooks.

Use bounded, explicit mail checks outside the prompt/Stop path until the repair is stable. The maintainer repairing Messenger must be able to work while Messenger is unavailable.

2. Separate the permanent seat from the failed actor.

Messenger retains product ownership. Its replacement actor can use another supported harness if that is the quickest reliable recovery path; changing the actor does not require transferring ownership of the service.

A second implementer may take the bounded store-v2 task if the replacement cannot make progress, but name one implementation owner and one integration owner. Do not make completion depend on the failed actor returning to review it.

Runtime Seats should prioritise the external memory guard. Avoid making that same actor responsible for both the guard and the whole messaging-store rewrite.

3. Cap org-wide mail digests now, independently of the leak investigation.

Initial limits:
- At most five actionable entries and 8 KiB total output per invocation, whichever limit is reached first.
- Courtesy messages shown as counts, not hundreds of individual entries.
- Message IDs, priority and short summaries; retrieve bodies explicitly.
- Newly arrived or changed requests highlighted; older unanswered requests remain available through pending.
- An explicit “more available” count or cursor when capped.
Apply limits before fetching or constructing the entire backlog. Truncating a 176 KB digest at the end does not fix its collection cost.

Prompt hooks should read a small local cache and return promptly. If it is stale or unavailable, report that once and allow work to continue. Refreshes need a single owner, bounded lifetime and backoff. Stop hooks must not repeatedly force another turn merely because unread or pending mail exists.

Anthropic documents that hook output can enter model context and that hooks can affect whether work continues; that makes these bounds necessary even if the memory incident has another cause. Claude by Anthropic

4. Correct the guard’s measurements and recovery policy.

Use a verified footprint metric for memory thresholds; retain RSS as a separate diagnostic field. Validate the sampler against the platform’s process-memory display. Missing measurements must be unknown, never zero.

Keep the proposed 8 GB warning and 16 GB intervention thresholds as initial operational limits, subject to measurement. Sample externally every minute during recovery, rather than relying on Rod to watch every fifteen minutes.

Also distinguish:
- an agent waiting for the model;
- a hook running;
- a legitimately long tool or test;
- an idle actor with no assigned work.
“Thirty minutes without transcript output” must not blindly terminate a healthy long-running test. Use operation state and progress evidence.

On intervention, capture bounded diagnostics, stop the exact actor and its owned hook children, verify termination, and prevent overlapping replacements. Do not automatically resume the same conversation indefinitely. After recurrence, use a fresh conversation and the preserved handover. Bound restart attempts and escalate repeated failures.

5. Diagnose alongside recovery, with bounded experiments.

Record the exact client version, launch command, effective hooks and script hashes, process tree, footprint samples and request/hook timings.

Run the hooks separately against recorded or synthetic small, large and unavailable-backend inputs. Measure their output bytes, duration, memory and surviving child processes. Then compare fresh sessions with mail hooks disabled and enabled under matched, bounded workloads.

Do not deliberately reproduce a 51 GB failure on the production mail host. Use an isolated venue or stop at the warning threshold. A stable recovery session is useful evidence, but not a completed root-cause finding.

6. Keep the new store priority explicit.

The reported 25 October direction supersedes the earlier sequence: SQLite behind the existing server first, then Hetzner. Record that change so seats do not continue following conflicting instructions.

Resume from the preserved work. Keep existing client contracts and demonstrate message-state fidelity, restart recovery and acceptable cold-read performance before cutover. Avoid adding unrelated features to this repair.

Return one short checkpoint: replacement actor working, hooks isolated, work preserved, guard status, store-repair progress and the next usable outcome.
