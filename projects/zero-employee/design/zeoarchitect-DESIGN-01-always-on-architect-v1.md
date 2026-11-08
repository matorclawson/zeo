---
design: zeoarchitect-always-on-architect-v1
project: zero-employee
genre: design
created: '2026-10-13'
status: OPEN
---

QUESTION: given the Architect's hermes-agent findings (FINDING-hermes-agent-for-always-on-architect-v1-2026-10-13, sha256 c0fbea44ac7fe9a4), how does the zeoarchitect tool give the Architect the three capabilities the findings assign to it (search over its own past sessions, a handoff before compaction, a durable scheduler for its five recurring jobs), and what ships first, without widening anyone's authority?

APPROACHES:
- name: "A: three small Go commands in the existing zeoarchitect binary (recall, handoff, jobs), one PR each, in that order"
  evidence: "The binary already carries what each needs. modernc.org/sqlite v1.57.0 is the one dependency (go.mod), and the journal already uses it. internal/safefile gives bounded reads. internal/agent already installs the monitor and the board watch as launchd jobs. Every command already follows the agentic experience standard (help --json catalogue, --json documents, exit codes 0 to 4, a mutation list per guard), so each new command inherits the gate. The findings assign these three to zeoarchitect."
  tradeoff: "Each is a separate source PR, and the dev seat opens one at a time. PR 14 (AX-2) is open and AX-3 is built behind it, so the first of the three cannot open before both merge, unless the Architect lets a design-approved slice go in parallel. The binary also grows by three commands, so the catalogue test and the AGENTS.md table grow with it."
- name: "B: one long-running local service that hosts recall, handoff and the scheduler"
  evidence: "The scheduler needs something to run every minute, and a service is the common shape (hermes-agent runs a 60 s tick inside its gateway). The two launchd jobs that exist today (ac.zeo.architect.monitor and ac.zeo.architect.board-watch, internal/agent) already show the install, status and remove path a service would reuse."
  tradeoff: "One more always-on process that zeo-rt's supervision (KeepAlive, heartbeat, restart-loop guard, ESTOP) must cover, with its own failure modes. recall and handoff are request-shaped, not daemon-shaped: they are called by the Architect or a hook, then exit. A service adds an unattended process holding an index of the Architect's transcripts. The operator's rule is Go for anything on matormini; this satisfies it, but it adds surface for no capability the commands lack."
- name: "C: leave all three to zeo-rt's runtime, with zeoarchitect only a client"
  evidence: "zeo-rt owns supervision, the ledger and the lifecycle in the findings' allocation, and it has a scheduler plan in progress (zeo-rt#392, named in its message of 12:08 UTC, ans_5094a1e8cfec7d94; not read for this note). The seat work ledger program (zeo-rt#358, design v7) already makes zeo-rt the single writer of work state."
  tradeoff: "The findings assign recall, handoff and the five jobs to zeoarchitect, because they act on the Architect's own sessions, mail and merge tick, which only this tool touches today. Moving them puts the Architect's transcripts and job definitions inside the runtime's trust boundary and onto zeo-rt's queue, which is already the program's critical path (steps 1 to 6 before the board)."

NOT DECIDING HERE: the supervision of the Architect's session (KeepAlive, heartbeat, sentinel, restart-loop guard, ESTOP), goals bound to SOWs and the judge (zeo-rt, with the seat work ledger); the Stop-hook reviewer, skills, curator and the ledger of skill changes (later, together, after council review and one operator paste); the Architect's own memory caps and helper-agent defaults (done by the Architect, no code); and whether this dev seat may open a slice PR while another zeoarchitect source PR is open (a question for the Architect, section 9).

# DESIGN: always-on Architect v1, the zeoarchitect part

Display ref of the SOW: ZEOARCHITECT SOW-04. Author: the zeoarchitect development seat. Recommended approach: **A**.

## 1. What this note is, and what it leaves out

The operator's goal (15:45 UTC, via the Architect) is an Architect he can leave in charge of the organization for many days. The Architect's findings name ten gaps, an owner for each, a do-not-adopt list and an order. This note is the zeoarchitect seat's part: three capabilities that live in this tool, how each is built, how each fails, and what ships first. It does not repeat the findings' table.

hermes-agent was not read by this seat beyond its layout. The Architect's deep dive is the source. Nothing from it is run, and the design ports invariants, not code, as the findings say.

## 2. The three capabilities and where each lives

| # | Capability | Command | State it owns | Reads | Writes |
|---|---|---|---|---|---|
| 1 | search over the Architect's past sessions | `zeoarchitect recall` | a derived index file, rebuildable | the Architect's session transcripts (read-only) | only its own index file |
| 2 | a handoff before compaction | `zeoarchitect handoff write` and `handoff show` | dated handoff files in the runtime home | what the Architect passes in | only the handoff files |
| 3 | a durable scheduler for five recurring jobs | `zeoarchitect jobs` (run, tick, status) | `jobs.json` (definitions) and a state file; failures go to the journal's `run` events | the job definitions | its state file; the journal only through existing commands |

A fourth, `zeoarchitect judge` (section 5b), is the findings' goal judge. It is read-only and waits on the ledger's closed read schema, so it is not part of the first slice.

None of these merges, approves, deploys, touches a credential or writes a record, and none starts, resumes, restarts or signals a session: session supervision is Runtime's (zeo-rt#411). Each is a command whose JSON document and exit code an agent can read (the standard v1 rules), and each adds its guards to a mutation list.

## 3. recall

**What it does.** A full-text index over the Architect's transcripts, with three modes as in the findings: *discover* (matching sessions and snippets), *scroll* (neighbouring rows of one session) and *read* (rows by id). Results are real rows, never model-written summaries.

**How it is built.**
- Go, with modernc.org/sqlite (already the journal's driver). FTS5 availability in that build is checked first, by a test that creates an FTS5 table; if it is absent, the build tag or a plain index is the fallback, and this note's order does not change.
- The index is its own file, never `journal.db`. All state of the three commands (the index, the handoff files, `jobs.json`, the job state, and the ESTOP file path) lives under one *private state root*: the admitted native user's home on the system volume, independent of ZeoWork and AIPEMedia1, as Runtime's draft requires. The tool validates the owner, the directory identity and the permissions of that root, and refuses a path that goes through a symbolic link, as the build output check already does. No new account and no hardcoded foreign HOME. It is derived data: `recall rebuild` deletes and recreates it from the transcripts. The journal stays append-only and is not touched.
- Incremental: each transcript file is read from the byte offset where the last pass stopped. A transcript only grows, so a shrunk file or a changed first line forces a rebuild of that file. A last line without its newline is not indexed until it completes.
- Bounded: a transcript line over a size limit is indexed truncated and marked; a result page, a snippet and a response have caps, and overflow is a cursor, never a dropped row.
- Read-only on the transcripts, opened through the bounded reader in internal/safefile. Nothing is sent anywhere.

**Custody.** Transcripts hold tool output, and tool output can hold a secret. The index copies text, so it is a second place a secret could sit. So:
- the index file is mode 0600 in a directory only the Architect's account can read;
- every row passes a redaction step at index time (token shapes, key blocks, and the patterns the org already refuses in messages), and a row that matches is stored redacted, with a flag;
- recall prints rows and does not mail, post or upload them; its JSON document is printed to the caller's own stdout;
- the redaction patterns have a test per pattern, and the mutation list breaks each.

**Failure.** A transcript that cannot be read is reported in the document with its path and error, and the other files are still indexed; it never counts as "no matches". An index that is stale or locked answers `UNREADABLE` with the fix named, in line with the org rule that a failed read is never absence.

**Open points.** Which transcript directories count as "the Architect's" (the runtime seat's, and the other Architect session's); and how the Architect's session finds the tool, which is by the existing allowlist entry for `zeoarchitect` in the runtime home's settings, so adding the command needs no new permission.

## 4. handoff

**What it does.** Writes, before a compaction, a fixed-form file with the sections the findings give: Goal, Constraints, Completed, Active state, Blocked, Key decisions, Open questions, Files, Critical context. On resume it prints the latest one, and the Architect's active plan is re-read from it.

**How it is built.**
- `handoff write` takes a JSON document on stdin (or `--in FILE`), validates that every section is present and within a size cap, and writes a dated file atomically (internal/safefile) in the runtime home. A document that lacks a section is refused (exit 3) and says which.
- `handoff show` prints the newest file, or a named one, as text or as `--json`.
- Each file carries the "reference only, the latest message wins" banner from the findings, so a stale handoff cannot outrank a newer message.
- It keeps the last N files and deletes none by itself that it did not write.
- **A handoff never restarts anything.** `handoff` does not start, resume, signal or restart a session, and reading a handoff does not replay pending work or any effect whose result is unknown. It is a reference for the Architect's own next turn. Resuming work goes through the ledger and the judge (section 5b); a session that died mid-effect keeps its custody until Runtime reconciles it, whatever the handoff says.

**What it cannot do alone.** The command stores what it is given. It cannot summarize a session, because it has no model. The sections have to come from the Architect, either on its own initiative before compaction or when a hook prompts it. Whether a PreCompact hook can run a command and whether it can add instructions to the compaction are facts about Claude Code that this note does not assert. The build step starts by checking them against the current Claude Code documentation (through the claude-code-guide agent), and the design adapts to what it finds: at worst, the Architect writes the handoff when prompted by a SessionStart hook that prints the latest one.

**Operator paste.** Hooks live in the user's own Claude settings (the runtime home deliberately does not bundle them, internal/runtimehome). Any hook that this slice needs is one sha-pinned paste, through the Architect, with a check and an automatic undo, as the operator's rule says. The commands work without it: the hooks only make them automatic.

## 5. jobs

**What it does.** The Architect's five recurring jobs (merge check, seat chase, disk watch, inbox triage, the zbs pre-class check) become entries in `jobs.json`, run by a tick with the invariants the findings list, bound by the contracts of Runtime's supervision draft (zeo-rt#411, section 10).

**A closed set of job kinds, never a shell command.** An entry in `jobs.json` names a job *kind* from a fixed list compiled into the binary (each kind is a call to an existing `zeoarchitect` command, with fixed arguments, or a fixed read-only check), plus its schedule and limits. `jobs.json`, a SOW's text and a remote message can never supply a command line. A file that names an unknown kind is refused whole (exit 3), and no job runs from it.

**Occurrences.** A scheduled instant of a job is an *occurrence*, with the identity `(job id, scheduled instant)`. The tick reserves the occurrence durably before dispatching it, and records receipts as the dispatch proceeds: `accepted`, `started`, `completed`, or `unknown` (the tick died or lost the answer). An occurrence with any receipt is never dispatched again. A crash between the reservation and the dispatch may omit an occurrence; at-most-once does not mean completed, and `jobs status` shows the omitted occurrence, so it is never silent.

**Invariants.**
- **At most once.** The tick takes a lock (the same flock pattern as the existing mailing lock), computes the due occurrences, reserves each before it dispatches it, and only then runs it.
- **One tick at a time.** A second tick that finds the lock held exits at once (exit 3, named), as `monitor --mail` does today.
- **ESTOP first.** Before reserving and again immediately before each dispatch, the tick checks the operator's ESTOP file for this binding (a path under the private state root, section 3). A valid ESTOP means no new occurrence is reserved or dispatched; a read or ownership error on the file is a hold, never permission. Work already started is not killed, forgotten or marked done. Removing the ESTOP allows the next tick to continue; it does not replay occurrences that were held.
- **[SILENT] suppresses routine success only.** A job whose output is only the marker line `[SILENT]` produces no report. Uncertainty (an `unknown` receipt), an outage, a budget alarm and an ESTOP hold are always shown, whatever a job prints.
- **Incidents de-duplicated by identity.** An incident's identity is the binding or incarnation, the failure class and the first occurrence. The first failure writes a `run` event to the journal (`failed`, subject = job id) and mails the Architect once; later ticks update the observation and do not open another thread, until the job recovers (`recovered`). This reuses the existing `run` kind and the outbox and adds no new event kind.
- **Idle watchdog.** A job that has not completed within its own limit is marked overdue in `jobs status` and counts as an incident, so a hung job is visible.
- **Budget.** A per-day alarm needs authenticated usage, a day boundary, units and a priced revision. Unknown usage or price is reported unavailable, never zero, and `jobs` invents no cap and no permission to spend.

**Deterministic only, in v1.** A job here is a fixed command that exits and prints. The five jobs need judgement in places (seat chase, inbox triage), but the scheduler does not run a model. A job that needs one delivers a single mail to the Architect's seat ("job X is due, with this report"), and the Architect's session acts. Headless sessions started by a scheduler would be a new authority and a new cost, and are out of v1. Runtime's draft agrees: its scheduler (zeo-rt#392) is a trusted development gate, not a model-session scheduler.

**Where it runs.** The tick is called by a launchd job, installed through the existing `agent install` path, which already runs the monitor and the board watch. No new daemon. Runtime's supervision keeps it alive as it keeps the other two.

**Overlap, answered.** zeo-rt's draft (ans from zeo-rt of 16:01 UTC, record_ref in section 10) says that scheduler 392's trusted SSH gates are not a model scheduler, and that placement is reused only where its actual job, platform and ownership contract matches. So `jobs` is not an entry of it. It is the Architect's own tick, and it reuses nothing of scheduler 392 in v1.

## 5b. The judge

**What it is.** A read-only command, `zeoarchitect judge`, that takes one goal and returns a verdict. It is the second half of the findings' item "goals bound to SOWs": Runtime holds the goals in the seat work ledger (zeo-rt#358) and records every transition through its single writer; this tool only judges.

**Input.** A goal record read from the ledger's read projection: the immutable SOW reference, the owner, the outcome, the verification, `stop_when`, the expected seat revision and the checkpoint. The projection is the one that step 7 of the ledger's release train defines (a closed typed schema with fixtures, which this command waits for). A projection that is stale, unavailable or of an unsupported version makes the answer `UNREADABLE`, with the fix named.

**Output.** A `zeoarchitect.judge/v1` document: one of `DONE`, `BLOCKED`, `CONTINUE` or `WAIT`, the evidence it rests on, and the next safe action.
- `DONE` requires the verification the goal named, matched by evidence the judge has re-read (for a code delivery: the merge on the default branch, through the allowlisted GET wrapper, as in the board's re-verify duty); it is never inferred from a turn count or a heartbeat.
- `BLOCKED` names the external condition.
- `WAIT` names the barrier or the next due time.
- `CONTINUE` requires unfinished authorized work and an admissible boundary.
- Invalid or missing judge input yields `WAIT` with reconciliation as the next action. It never invents success, and never creates a goal.

**What it does not do.** It writes no transition and edits no summary: Runtime records a transition only through its single writer and the exact seat revision, from the judge's document. It reports progress only from owner-verifiable evidence, so a long tool run can be healthy and progress-stale at once, and the judge does not turn that into a restart or a second command.

## 6. Order and first slice

1. **Today, the Architect:** memory caps and split, the do-not-save list, the helper-agent defaults. No code (in the findings).
2. **zeoarchitect PR A: `recall`.** The search is the capability the operator would feel soonest, and it depends on nothing else.
3. **zeoarchitect PR B: `handoff`.**
4. **zeoarchitect PR C: `jobs`.** Last of the three; the question about zeo-rt's scheduler is answered (section 5).
4a. **zeoarchitect PR D: `judge`.** After PR C, and only once the ledger's closed read schema and fixtures exist (zeo-rt#358, the step before the board).
5. **zeo-rt, in parallel:** supervision of the Architect's session (zeo-rt#411).
6. **Later, together:** the Stop-hook reviewer, skills, curator and the ledger of skill changes, after council review and one operator paste.

**Timing, stated plainly.** The seat opens one source PR at a time. PR 14 (AX-2 with the R1 fix) is open and awaits zeo-rt's source review and the merge, and AX-3 is built and gated behind it (verify-full at 5147e31, 202 of 202). The board step of the seat work ledger program is last in that program's order and waits for its closed schema. So PR A opens after PR 14 and AX-3 merge, unless the Architect rules otherwise (section 9). Work that is not a source PR can start now: the design for PR A's index schema and redaction patterns, and the Claude Code hook check for PR B.

**Each PR** follows the existing gate: `make verify-full` at the PR's exact head by the author, zeocouncil's own run at that head, a mutation line per guard, and a PR body that names SOW-04.

## 7. What each guard is tested by

| Guard | Witness (to be written with the PR) |
|---|---|
| recall never writes outside its own index | a test that snapshots the transcript tree and the journal before and after |
| a secret in a transcript is not stored in the clear | one test per redaction pattern, and a mutation that disables each |
| a stale or locked index answers UNREADABLE, never "no matches" | a test with a locked file and a shrunk transcript |
| handoff refuses a document missing a section | a table test over each section |
| a handoff cannot outrank a newer message | the banner is in every file; a test reads it back |
| an occurrence is dispatched at most once, and every receipt keeps its identity | a test that kills the tick after the reservation and before the dispatch, and one that kills it after `started`; neither occurrence runs twice, and the omitted one shows in `jobs status` |
| a second tick does nothing | a test holding the lock |
| `jobs.json` cannot supply a command | a test with an unknown kind and one with a command-shaped field: the whole file is refused (exit 3) and nothing runs |
| a valid ESTOP stops new occurrences, and an ESTOP read error is a hold | tests with the file present, absent, unreadable and owned by another user; checked before reservation and again before dispatch |
| an incident mails once per identity | a test with two identical failures, then a recovery |
| `[SILENT]` suppresses routine success only | a test that an `unknown` receipt, an outage, a budget alarm and an ESTOP hold are shown even when the job prints the marker |
| unknown usage is unavailable, never zero | a test on the budget field |
| the state root is private and not a link | tests for a wrong owner, wrong permissions and a symlinked path |
| the judge never invents success | tests for a stale, unavailable and malformed goal record: each answers `WAIT` or `UNREADABLE`, never `DONE` |
| `DONE` needs matching delivery evidence | a test where the verification is unmet and the turn count is high |

## 8. Risks

- A transcript index is a second copy of everything the Architect saw. The redaction step is a mitigation, not a proof: a secret in a shape the patterns miss is stored. The patterns come from the org's own refusal list, are reviewed by the council with the PR, and the index is rebuildable, so a missed pattern is fixed by a new pattern and a rebuild.
- A handoff written by a model can be wrong or stale. The banner and the "latest message wins" rule limit it; the file is a reference.
- The scheduler can multiply mail. De-duplication by signature, silent-by-default and the existing outbox bound it. A per-day count of mails sent by `jobs` is part of its status document, so a runaway is visible; a budget alarm is zeo-rt's, per the findings.
- Unattended means a bug runs unwatched. The v1 jobs are deterministic commands, with no model turns and no merge, credential or record authority, which is the line the operator's rules draw.

## 9. For the Architect, who decides, and for the council

1. **Parallel slice PR.** May the dev seat open the first slice PR (`recall`) while PR 14 or AX-3 is open, given an approved design? The one-open-PR rule is this seat's charter. The options: (a) keep one at a time, so recall opens after PR 14 and AX-3 merge; (b) allow the design-approved slice PR in parallel with those, since it touches different files. A recommendation: (b), if the council approves this design, because the operator wants a first slice this week.
2. **Which transcripts** `recall` indexes, and where its index file lives.
3. **zeo-rt's scheduler** (zeo-rt#392): answered by zeo-rt's draft (section 5): `jobs` is the Architect's own tick, not an entry of it. The Architect is asked to confirm.
4. **Operator pastes.** Which hooks the Architect wants (SessionStart, PreCompact), as one paste.

## 10. Alignment with Runtime's supervision draft v1 (zeo-rt#411)

Source: rodriveracom/org-zeroemployeeorg@9b12e13a5c2f00715c79aeafa6bc03e6f00ab404:projects/zero-employee/design/DRAFT-architect-session-supervision-v1-20261013.md, sha256 of the bytes read 5422b53594ad2c3cfbf54c0dbb31ed7a02d8d7b65ad80943ea57d01739aedf9f. This section answers zeo-rt's ask to align the session, job occurrence and judge contracts.

| Runtime's contract | Where this design binds it |
|---|---|
| Runtime owns the lifecycle and liveness adapter; zeoarchitect owns deciding when and what to work on | The three commands and the judge never start, resume, restart or signal a session (sections 2, 4). The actor heartbeat is not produced here: it must come from the admitted actor adapter, which is Runtime's |
| State, sentinel, ESTOP and outbox under the admitted user's private home on the system volume, independent of ZeoWork and AIPEMedia1; validate owner, identity, permissions, no symlink | The private state root (section 3) holds all state of this design, including the ESTOP path. It is validated the same way |
| No arbitrary shell command from `jobs.json`, a SOW or a remote message | Closed set of job kinds, an unknown kind refuses the whole file (section 5) |
| Reserve the scheduled occurrence durably before dispatch; receipts accepted, started, unknown keep the occurrence identity; at-most-once is not completion | Occurrences and receipts (section 5); the omitted occurrence is visible in `jobs status` |
| ESTOP blocks new starts, scheduled dispatch and continuation; recheck before each effect; a read error is a hold; existing work is not killed or marked done; removing it allows reconciliation, not blind replay | ESTOP first (section 5), rechecked before each dispatch; held occurrences are not replayed |
| Incident identity includes binding or incarnation, failure class and first occurrence; repeated ticks update the observation; `[SILENT]` suppresses routine success only | Incident identity and the `[SILENT]` rule (section 5) |
| Budget alarms need authenticated usage, a day boundary, units and a priced revision; unknown is unavailable, never zero; no cap is invented | Budget invariant (section 5) |
| The judge returns DONE, BLOCKED, CONTINUE or WAIT with evidence and the next safe action; DONE needs matching delivery verification; invalid input yields WAIT or reconciliation; Runtime records the transition through its single writer at the exact revision | Section 5b |
| The scheduler 392 trusted SSH gates are not a model scheduler; reuse only where the contract matches | Section 5: `jobs` is not an entry of it, and runs no model |
| Runtime asked the Architect for the launcher and lifecycle binding (ans_138467ceac3b24d4) | Not this seat's to supply: it is the Architect's. This design adds nothing to it |

**The adapter binding this tool offers Runtime**, for when it is built: `zeoarchitect jobs status --json` (document `zeoarchitect.jobs-status/v1`), which reports the job definitions' hash, each occurrence's identity and receipts, overdue jobs, held occurrences with the reason, the ESTOP state read, and the per-day mail count; and `zeoarchitect judge --json` (`zeoarchitect.judge/v1`), section 5b. Both are read-only documents, so Runtime can observe them without being able to change them.

## 11. Done when

The council has reviewed this note, and PR A (`recall`) is merged with its tests and mutation lines, under SOW-04. The two further commands follow under the same SOW.
