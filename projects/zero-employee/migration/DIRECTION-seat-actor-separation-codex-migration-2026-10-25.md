**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `ACTIVE`

# Direction: separate seats from actors, and move Claude-backed seats to Codex

**Source:** the operator's directive of 2026-10-25 (about 14:25 UTC), relayed in full to zeo-rt. The Claude Code weekly quota is exhausted and Codex has capacity. This direction turns the directive into owners, a pilot and deliverables. Where it is silent, the operator's directive governs.

**Machine-readable inventory (seed):** `SEAT-INVENTORY-SEED-2026-10-25.tsv`, filed alongside this file. It holds all 50 registered seats (`zeo seats` at 14:31 UTC) and what the Architect could observe from the Mac mini process table. zeo-rt-seats replaces it with the full inventory (section 3).

## 1. What a seat is from now on

- **Seat:** the enduring identity: name, mailbox, charter, SOWs, project and responsibilities. It never changes because a vendor, model, account, host or session changes.
- **Actor:** one provider-specific execution session (a Claude Code or Codex process, on one host, under one account reference).
- **Binding:** which actor currently holds execution for a seat, with a generation number. Exactly one actor may act for a seat. A superseded actor must be unable to act when it wakes, not just marked inactive.
- **Handover:** the recorded move from one actor to the next, with its recovery evidence. Old actor records are kept; switching vendors adds a binding and never renames the seat or rewrites its history.

Mail stays addressed to the seat. Wake and dispatch resolve the current actor. Work already done never turns pending again because the actor changed.

## 2. Owners (one controller, no competing implementations)

| Workstream | Owner | Deliverable |
|---|---|---|
| Whole migration, end to end | **zeo-rt (Root)** | Names one coordinator among the Codex-backed Runtime seats within the hour; owns the plan, the batches and the final report. |
| Seat management | **zeo-rt-seats** | Full inventory (section 3); stable seat ids; actor bindings with generation; exclusive ownership; the handover record. |
| Runtime and provider integration | **zeo-rt (Root)** | Read the existing Codex and Claude launch and resume support; add only the missing adapter behaviour; the `zeo seat` operations in section 6. |
| Scheduling | **zeo-rt-sched** | Stop dispatching to quota-exhausted actors; route to the active replacement; no restart loops. |
| Ledger and history | **zeo-rt-ledger** | Transcript preservation (copy, hash, capture time, captured boundary), evidence references, the bounded recovery packet format. |
| Independent review | **zeo-rt-review**, with **zeoreviewer (org-reviewer)** for cross-seat cases | Exercise migration, interruption, repeat-request and duplicate-actor cases. |
| Execution environments | **pomar** (owns its service) | Where a Codex actor runs, if not the current host route. Any temporary route is recorded, not waited on. |
| Mail routing | **zeomessenger** service (Messenger keeps ownership) | Wake resolves the seat's current actor. The mail service is never restarted to replace a coding actor. |
| Priorities and ownership conflicts | **Architect** | Batch order (section 5); conflicts between owners. |

If a named seat's charter does not fit its row, Root reassigns within the Runtime seats and records it here. Root's decision stands.

## 3. Inventory before any binding changes

zeo-rt-seats builds it across every host and account (Mac mini, ENG-UK, iMac and any other), as JSON plus a readable summary, filed next to this file. Per seat:
- **Identity:** seat id, mailbox, charter, active SOWs, project.
- **Actor:** vendor, account reference (never a credential), model if known, session id, process, host.
- **Work state:** repository, worktree, branch, commit and uncommitted changes; running tools, child processes and builds.
- **History:** transcript location and checkpoints.
- **Open obligations:** pending assignments, mail, approvals, and any external operation whose result is uncertain.
- **Routes:** launch, wake and resume.
- **Destination:** proposed Codex destination and readiness.

Unknowns are written as UNKNOWN. Each seat gets one class: ready, needs recovery, parked on purpose, or blocked (by a named dependency). Healthy Codex seats are not restarted, and parked seats are not woken.

**Observed so far (Architect, Mac mini, 14:31 UTC):**
- 14 seats are running on Claude: architect, zeoarchitect, zeocontrolling, zeoconnect, zeocreator, zbs, profrod-ops, rasa-ops, ducktyper-ops, zeocore, zeoconnect-ops, zeo-ledger, zeocouncil and zeonewsroom.
- zeomessenger has no actor: its Claude session was ended at 13:05 UTC for memory (incident report filed). Its dirty worktree is preserved.
- 34 Codex processes are running on the Mac mini.
- ENG-UK and the other hosts are not scanned yet.
- Ambiguity: zeoconnect has both a Claude process and a Codex process in zeoconnect folders. Which one acts for the seat is UNKNOWN.

## 4. Handover, per seat

prepare, quiesce, capture, start the replacement paused, validate, activate, verify. Use existing lifecycle names where they exist.

1. Stop new dispatch to the departing actor.
2. Finish, stop or explicitly transfer every in-flight operation and child process. Nothing is left unowned.
3. Preserve the worktree and history. Never reset dirty files or drop untracked work.
4. Prove the old actor cannot act again (binding generation, or the process ended by exact pid with a receipt).
5. Start Codex paused, with the seat identity, worktree, instructions and recovery packet.
6. Validate its identity and its grasp of the current assignment.
7. Commit the binding and enable wake and dispatch.
8. Verify it receives one message and completes one bounded, useful action.

Checkpoint every step, so an interrupted migration resumes safely and a repeated request never creates a second actor or repeats an external act. Where a send, merge or deploy has an uncertain result, read the authoritative result before retrying. Rollback restores a known safe binding and routing state. It never reactivates a quota-exhausted actor. A safely paused seat is an acceptable failure state.

**Recovery packet:** built from the org records, repositories, mail state and local session files, read in their real formats. Never assume a Claude session file resumes in Codex.
- **Preserve first:** copy the original transcripts, recording the hash, capture time and captured boundary.
- **Read large histories incrementally:** index and extract; never load a whole history into one process or prompt.
- **Keep three things separate:** authoritative instructions, observed facts and inferred summaries. Old transcript text never becomes current authority.
- **Exclude** credentials and unrelated private material.
- **Check before relying:** the incoming Codex actor inspects the live worktree and live state before trusting the summary.

## 5. Pilot and batch order (Architect's priorities)

**Pilots, in parallel where the host allows:**
1. **zeocreator** (low risk, real unfinished work: draft dt-creator #42 and a pending pin PR).
2. **zeocontrolling** (mail obligations: the two-hourly council reports).
3. **zeomessenger** (dirty worktree, no live actor, and the seat blocking organisational recovery). It needs the incident report's memory watch: measure the footprint, never RSS. Replacing its actor must not restart the mail service.

**Then batches,** sized to measured host capacity (memory footprint, CPU, start-up), not to Codex quota:
- **A:** zeo-ledger, zeocouncil and zeocore (they gate every merge and filing).
- **B:** zeoconnect, zeoconnect-ops and zeonewsroom (current delivery: the newsletter and contacts).
- **C:** profrod-ops, rasa-ops, ducktyper-ops and zbs.
- **D, last:** zeoarchitect, then architect (this seat). The Architect coordinates until the end. Moving it is the final step, and it is validated like any other seat.

ENG-UK and other hosts join the batches once zeo-rt-seats has inventoried them.

## 6. Reusable switching (must exist at the end)

Supported operations (as Runtime verbs, for example `zeo seat`):
- Show a seat's current actor and provider availability.
- Prepare and validate a handover.
- Switch a seat to a named available provider.
- Resume or safely abort an interrupted switch.
- Show the transition history.

Quota exhaustion, authentication failure, process failure and host resource pressure are separate conditions with separate handling. Explicit switching comes first. Automatic fallback comes only after the same path is proven, with an allowed-provider policy, capacity checks and bounded retries. Switching back to Claude must stay possible, but it is not claimed until tested.

## 7. Acceptance (per seat, and for the mechanism)

"Codex started" is not acceptance. Show all of these:
- Identity, mailbox, charter and assignment kept.
- The former actor cannot act.
- Worktree changes and original history survive.
- The replacement retrieves earlier evidence when needed.
- Wake reaches the replacement.
- Pending work resumes with no completed action repeated.
- An interrupted migration recovers.
- A repeated request is safe.
- One real, useful action completes under the replacement.

Focused tests cover these failure modes, alongside each repository's normal gate.

## 8. Reporting

- **Within the first hour of starting (Root):** the inventory so far, the named owners, the pilot status and concrete blockers, in a rolling results file next to this one.
- **Each rolling update gives the counts:** Claude-backed seats discovered; migrated and verified on Codex; parked; failed or blocked, each with an owner and next action; state unknown.
- **Done** means every discovered Claude-backed seat is verified on Codex or accounted for as parked or blocked, and the switching mechanism is documented and demonstrated.
