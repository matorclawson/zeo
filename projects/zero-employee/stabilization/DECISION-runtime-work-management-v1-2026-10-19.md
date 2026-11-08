**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** `ACTIVE` · **Source:** the operator's message to the Architect at about 01:18 UTC on 2026-10-19, recorded as binding. Written at 01:20 UTC.

# DECISION: Runtime work management: the board as the visible surface of next-task selection and claiming (v1)

## The operator's direction (condensed; his words where quoted)
"Bring back the board, but make it the visible surface of a durable work-management system inside Runtime. The missing capability is **automatic selection and acquisition of the next authorized task**." Agents make substantive judgments; Runtime handles the routine transitions. "The architect should own priorities and exceptions. Runtime should make the next authorized action discoverable and executable."

1. **Separate the objects, as linked records in the EXISTING store** (no five new document formats):

   | Object | Example |
   |---|---|
   | Product mission | reliable organizational communication |
   | Commitment | the existing register rows |
   | SOW | authorized scope and acceptance |
   | Work item | a bounded deliverable a seat can claim |
   | Attempt | one execution: session, worktree, commands, evidence, result |

   A SOW is not one exclusive assignment; it may hold several work items.
2. **Workflow states:**
   - BACKLOG
   - READY: authorized, specified, dependencies satisfied
   - ACTIVE: claimed
   - REVIEW: a named independent reviewer
   - INTEGRATION: merge, install or rollout
   - ACCEPTED: its completion evidence accepted
   - CANCELLED: with a reason

   **Blocked is an attribute** of unfinished work (blocker, owner, timestamp), never a place where work disappears.
3. **Readiness answers concrete questions:**
   - Is the scope authorized?
   - What result closes the item?
   - Are inputs and dependencies available?
   - Which roles may execute it?
   - Which execution class, resources or exclusive repo access does it need?

   Routine work uses the established profiles (EXEC-CLASS-1). Readiness must not recreate admission negotiations.
4. **A programmatic "what next?":** `next` (with its reason), `claim` (an atomic recheck and acquire, so no two seats start the same item), `block`, `submit` and `board`, all with `--json`. The command names are illustrative and his.
5. **When a seat pulls:**
   - at startup or recovery;
   - after submitting a deliverable;
   - after completing an item;
   - when an external blocker stops useful progress;
   - when a dependency resolves, at a safe checkpoint.

   Runtime detects an available seat that has eligible work but no active assignment, and sends ONE deduplicated notification. It never interrupts a busy seat. If a session is lost, Runtime keeps the assignment, marks execution uncertain, and never replays or reassigns while the old execution may still be running.
6. **Starvation and switching policy:**
   - one actively edited implementation item per seat;
   - an explicit checkpoint before switching away from blocked work;
   - bounded unfinished work, review queues included;
   - prefer finishing or unblocking existing work;
   - every continuing product keeps a ready backlog;
   - aging and protected capacity.

   Ordering: deadline and dependency impact, then agreed product allocation, then age, then fit. No opaque score.
7. **Replenishment is procedural.** Runtime detects missing direction (for example, no READY item, or a SOW that is design-only since a date). It assigns the maintainer to prepare the next item and the Architect to decide scope only where needed. **Accepted operator decisions create or link to commitments and work; a decision recorded only in a transcript is not incorporated.**
8. **Messenger lifecycle semantics:** "`--final` ends a thread" needs a precise contract. One participant finishing a reply must not close a multi-party SOW conversation or satisfy all its obligations. Message, conversation, work-item and SOW lifecycles get distinct semantics.
9. **Incremental delivery in the capability already underway:**
   1. import the existing SOWs and commitments, and show their states and gaps on a generated board;
   2. readiness, `next` and atomic `claim`;
   3. the agent startup and completion hooks;
   4. durable reconciliation (idle eligible seats, aging, empty ready queues, unresolved dependencies);
   5. the same state in zeoapp and the reports.

   **Pilot:** zeomessenger's hosting work (SOW-26) and SOW-25 threading. **Acceptance:** the seat discovers, claims and completes the next authorized item without his nudge; a restarted session resumes from durable state; another seat cannot duplicate its claim.

## The Architect's binding assignments (01:20 UTC)
- **Store:** the SAME shared store chosen in STORE-AUTHORITY-1, which zeo-rt owns. Work items and attempts are a later migration in its existing chain, after v3 (commitments). No new database file, no parallel register. SOW authority stays the authoring-lock markdown; work items reference SOW ids.
- **The design note** is due 06:00Z, from zeo-rt as architecture owner, with zeo-rt-ledger. It covers the record model and links; the state machine with the blocked attribute; the readiness fields; the atomic claim semantics (expected revision, BEGIN IMMEDIATE, the lost-session rule); the `next` ordering; and the reconciliation triggers. Council review follows.
- **Increment 1 (board)** rides the C14 milestone already due by 09:00Z: the board generated from the store, extended to list every SOW with its state and its explicit next action or gap (import from the authoring-lock SOW files, read-only).
- **Increments 2 and 3:**
  - zeo-rt-ledger implements `zeo work next`, `claim`, `block`, `submit` and `board`;
  - zeo-rt-seats wires the startup and completion hooks and the idle-eligible-seat detection, using the seat observer already in the same store;
  - zeo-rt-sched supplies the execution-class fit inside readiness.
  - The implementation PR with its receipt is due 2026-10-19 18:00Z.
- **Increment 4 and the pilot acceptance**, with zeomessenger SOW-25 and SOW-26: Tue 20 12:00Z.
- **zeomessenger** writes the lifecycle contract for `--final`: what closes a message, a conversation, a work item and a SOW. Due with the design note.
- **zeoapp** shows the same state later (increment 5), after the pilot is accepted.
- **Register:** row C21.
