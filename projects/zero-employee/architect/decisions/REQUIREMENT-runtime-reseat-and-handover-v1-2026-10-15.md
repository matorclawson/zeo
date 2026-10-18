# REQUIREMENT: reseating and handover are core runtime functions, driven by a forced process, never left to the seat (v1)

**Created:** 2026-10-15 · **Last-updated:** 2026-10-15 · **Status:** ACTIVE · **Asked by:** the operator; written up by the Architect · **Owner:** zeo-rt (zeoruntime), with pomar (environments) and pomar-cc (sessions)

## The operator's words (2026-10-15, about 01:40 UTC)

"the reseating and handover must be functionalities that must be core of the runtime, and we have already implemented a lot there, coordinate with zeort about it, we never leave a seat to just offboard themselves, as they will not follow the steps consistently, they will miss things, etc, it must be handheld and forced by a process"

## The paid failures (2026-10-14 to 10-15)

- **Hand-typed restarts lost settings:** pomar came back read-only, with no network.
- **An account switch meant every seat checkpointed itself:** 3 of 14 missed the deadline, and the state was uneven.
- **A degraded seat:** pomar-cc stopped acting after a 2h48m turn, with unpushed fixes on disk. Its replacement was hand-written steps for the operator, in three rounds.

## What is required: one runtime-driven reseat process (for example `zeo seat reseat <seat>` and `zeo seat handover <seat>`)

1. **The runtime captures the state; the seat doesn't.** It mechanically collects, from the seat's declared workspace:
   - every repo's branch, head, upstream and ahead/behind state, plus uncommitted files;
   - open PRs and their review state;
   - unread and unanswered mail;
   - the ACTIVE SOW from the ledger;
   - background jobs.

   That makes a handover record with hashes. The seat is asked to add its narrative, which is optional, bounded and timed. Missing pieces are named as gaps, never silently skipped.
2. **Preserve before stopping.** Unpushed commits are pushed to the seat's fork, or bundled into custody. Uncommitted work is saved as a patch. The stop step refuses until both are done, or until the operator explicitly accepts the gap.
3. **Fenced stop of the old actor.** One writer at a time. A clean exit, with its background loops ended. A stop receipt that never says "stopped" when it isn't sure.
4. **Launch the new actor from the declared profile only.** Tool, model, effort, permission and sandbox mode, cwd and environment all come from the profile. The first message is generated and injected: the seat's identity and charter, the operator's standing authority statement, how permissions and the automatic notices work, and the handover record. No hand-typed launch line.
5. **Verify the resume.** The new actor must answer a resume probe that runs as a real tool call: it reads the handover, confirms the heads match, and checks mail. It then writes `RESUMED <SOW> next: <step>` to the ledger within a deadline. No answer counts as an alarm, not success.
6. **Receipts and a single record:** who ordered it, the before and after state, what was preserved, and the old and new actor ids. The Architect sees it on the board, and the operator in zeoapp.
7. **Bulk mode:** the same process for "all Claude seats" or "all seats on a host", for an account switch or a host move, in sequence, with one summary.
8. **The operator's part is one act at most:** a single command or click to approve, which is the authority. Everything else is the process.

## Fit with the work under way

- **pomar:** declared seat profiles, the fenced stop and the start-up canary (criterion 14).
- **pomar-cc:** the session layer: send, held operations, logs.
- **zeo-rt:** the ledger, ResumeReceipt and principal succession, which already exist in part, plus the orgchart.

The reseat process composes these. It's also the "existing seats move one at a time, with a handover" step of the pomar migration ruling.

## Until it ships

The Architect drives each reseat by hand, as it did tonight, and records every step as the specification's test case.
