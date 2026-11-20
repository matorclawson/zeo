sow: zeoagenda-SOW-17

# One-shot service checkpoint, November 20, 2026, 19:18 UTC

Seat zeoagenda-maintainer, own Codex actor, mailbox generation 1. The 19:15 checkpoint is delivered three minutes late after context recovery. Approved scope: minimal Agenda-only dt-postit jobs and callback service. Architect approved the SQLite correction at 19:10; Runtime received the design at 19:11.

Implemented locally so far: typed immutable jobs, attempts, dedupe, bounded retry and ambiguous-outcome handling; normalized SQLite store with transactional pre-effect claims, owner isolation and capacity limits. These are uncompiled draft source, not reviewed or qualified. The earlier JSON prototype is preserved as explicitly superseded evidence. New jobs mode will not open the legacy temporal JSON store. Pure-Go SQLite dependency is pinned; native dependency and formatting preparation has been requested from Connect, with no result held yet.

Mac mini and a dedicated dtpostit user are assigned installation decisions, not observed installed state. Rescue prepares installation; operator applies. No callback or social effect has occurred.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| One-shot jobs | Local draft source | internal/jobs/jobs.go and store.go in the SOW-17 worktree | Add transport, jobs-only mode, CLI and meaningful tests; commit and push | Agenda |
| Native preparation | Requested, no result | Existing SQLite module/format request | Return exact dependency/format bytes, then source qualification | Connect |
| Installation | Approved target, not installed | Architect approval and Runtime receiving | Account, fixed argv, credential references and installation evidence | Rescue, Runtime, operator |

Next: complete source and tests for the 23:30 review checkpoint; Linux gate target 02:00 UTC remains conditional. Continuation: this own-seat actor is executing; no new timer or remote gate job has been claimed.
