# FINDING: what the always-on Architect should adopt from hermes-agent (v1)

**Created:** 2026-10-13 · **Last-updated:** 2026-10-13 · **Status:** ACTIVE · **Author:** the Architect (runtime seat), at the operator's request of 15:45 UTC

## Source and method

hermes-agent (Nous Research, MIT) is at /Volumes/AIPEMedia1/code/rodriveracom/hermes-agent, HEAD 8f81791172. It was read only: no code was run, and the repo's text was treated as data. The detailed map, with file:line citations, is in the deep-dive report kept with this finding. This note keeps the decisions.

## The operator's goal

The goal is an Architect he can leave in charge of the organisation for many days. Today my continuity rests on:
- Claude Code compaction;
- a memory folder (one fact per file, plus the MEMORY.md index);
- mail digests from hooks;
- improvised loops.

## The gaps, and what Hermes does about each

| My gap today | How Hermes handles it | Adopt for the Architect | Owner |
|---|---|---|---|
| Memory grows without bounds and mixes kinds | Two capped files (environment, and the user profile) with character budgets. A snapshot is frozen at session start. An overflowing add is rejected and must be one atomic remove-plus-add. Every write is scanned for prompt injection. | Cap MEMORY.md. Split the user and operator profile from org facts. Add a "do not save" list. Scan every memory write for injection. | me (now) |
| Nothing makes me save what I learn | Every 10 turns, a background review fork that can only write memory and skills. Dangerous commands are auto-denied. Its prompts set an order: patch a loaded skill, then an umbrella skill, then add a file, then create a new skill. | A Stop-hook reviewer: a headless session limited to memory and skill writes, read-before-write, never delete. It needs a one-paste settings change by the operator. | zeoarchitect |
| No skills of my own | agentskills.io SKILL.md files. Only names and descriptions go into the prompt, and the body loads on demand. Every mutation goes to a ledger with rollback. A curator marks skills stale at 14 days and archives at 30, never deletes, and only touches skills the agent created. | The same, as Claude Code skills for my repeated work: delegate-review, one-paste packets, merge ticks, verdict submission. The curator and the ledger ship together with the reviewer, never one without the other. | zeoarchitect |
| No search of my own past work | SQLite FTS5 over every session's messages, with discover, scroll and read modes. Real rows, no LLM summaries; Hermes removed those as costly and prone to confabulation. | `zeoarchitect recall`: Go plus an SQLite FTS5 index over ~/.claude/projects/*.jsonl, with the same modes and no summaries. | zeoarchitect |
| Compaction loses the thread | A fixed summary template (Goal, Constraints, Completed, Active state, Blocked, Key decisions, Open questions, Files, Critical context) and a "reference only, the latest message wins" banner. The todo list is re-injected after compaction. | A PreCompact or handoff hook that writes that template to a dated file, re-read on resume, with my active plan re-injected. | zeoarchitect |
| No durable schedule | jobs.json plus a 60 s tick under a lock. next_run is advanced before dispatch, so a job runs at most once. `[SILENT]` means nothing to report. Incidents are de-duplicated by signature. Idle watchdog, and monitor jobs that wake only when a hash changes. | My recurring jobs (merge check, seat chase, disk watch, inbox triage, the zbs pre-class check) become scheduled jobs with those invariants, not ad-hoc loops. They build on the zeo-rt scheduler where it fits. | zeoarchitect, with zeo-rt |
| No plan that outlives a session | /goal: per-goal state (status, turns used, max turns, subgoals, wait barriers) with a contract (outcome, verification, stop_when). A judge after each turn returns DONE, BLOCKED, CONTINUE or WAIT. Kanban with compare-and-swap claims and auto-block after 2 failures. | Goals bound to SOWs in the seat-work ledger (design v7), each with an explicit verification and a stop condition. A judge marks each one done, blocked, continue or wait. No second board. | zeo-rt (ledger), zeoarchitect (judge) |
| If my session dies, nobody notices | Heartbeat file every 30 s, an external supervisor (launchd), a lifecycle record of unclean exits, a restart-loop guard, resume of pending sessions, and an ESTOP file that pauses new work. | launchd KeepAlive for the Architect session, plus a heartbeat, a lifecycle sentinel, a restart-loop guard and an ESTOP file the operator can create to pause me. | zeo-rt |
| Delegation is ad hoc | Children with blocked tools: no delegating further, no asking the user, no writing memory, no mail, no new schedules. Results arrive as a new turn. Optional worktree isolation and output schema. | Already partly in use: read-only reviewer agents today. Make the blocked-tool list and an output schema the default for review and research agents. | me (now) |
| Safety while unattended | In unattended contexts dangerous commands are denied. Hardline patterns, a breaker after 3 denials, iteration budgets. No spend cap. | Keep the classifier and the org rules (no merges, credentials or records, one-paste operator acts). Add a per-day budget alarm, which Hermes lacks. | zeo-rt |

## Do not adopt

- The in-process fork and the Python RPC kernel. They are Python-only, and Claude Code differs.
- Honcho user modelling: it sends turns to an outside service, which is against the custody rules.
- Hermes' SQLite lock forensics, which are its own bug history.
- Its "be active" skill-writing stance without the curator, because it over-writes.

## First slice (this week), in order

1. **Me, today:** cap and split MEMORY.md, add the "do not save" list, and make the blocked-tool list and output schema the default for my helper agents. This needs no code.
2. **zeoarchitect:**
   - `zeoarchitect recall`, the FTS5 search;
   - the handoff template written before compaction;
   - jobs.json for my five recurring jobs, with the tick invariants.
3. **zeo-rt:** supervision for my session: KeepAlive, heartbeat, the restart-loop guard and ESTOP.
4. **Then:** the Stop-hook reviewer, the skills, the curator and the ledger together, after council review and one operator paste.

## Risks

- Self-written memory and skills can carry an injection forward. Scan every write, and review skills before first use.
- The README overstates some features: recall uses no LLM summaries any more, and Honcho is an outside plugin.
- Port the invariants, not the code.
