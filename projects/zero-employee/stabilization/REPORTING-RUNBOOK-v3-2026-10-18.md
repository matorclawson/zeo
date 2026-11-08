**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE` · **Supersedes:** REPORTING-RUNBOOK-v2-2026-10-18.md (which superseded v1) · Source: DECISION-stabilization-directives-v2 item 9, restated by the operator at 17:2xZ.

# Stabilization reporting runbook (v3)

## Due
- **Report 02 was filed 2026-10-18 at about 17:30 UTC, at the operator's request.**
- **Report 03 is due Mon 2026-10-19 at 08:00 UTC.** After that, daily at 08:00 UTC during stabilization, as report NN+1.
- **The last report filed:** STABILIZATION-REPORT-02-2026-10-18.md. Start from its section 9.

## Trigger (honest statement)
- There is NO durable scheduled trigger today. `zeo` has no schedule verb, zeo-rt-sched is still in design, and building one is out of scope.
- **Who triggers:**
  1. The Architect session, if it is alive at 08:00 UTC.
  2. Any NEW Architect session at boot: the handover pointer (threads/HANDOVER-architect-runtime-*.md, newest first) names this runbook as task one when a report is due.
  3. The operator, by saying "brief" to the Architect.
- If no report has appeared by 09:00 UTC, the operator's prompt is the fallback. The brief is never described as scheduled until a durable trigger exists.

## Evidence locations (the org first, then the working copy)
- The org: https://github.com/rodriveracom/org-zeroemployeeorg/tree/records/zeo-ledger/projects/zero-employee/stabilization, plus projects/zero-employee/architect/decisions and architect/signatures.
- The working copy: /Volumes/ZeoWork/zeo-evidence/architect/threads/stabilization/ (scratch only, not the record).
- **Inputs:**
  - review-queue-v<N> (re-run as v<N+1> each day, from one snapshot);
  - portfolio-v<N> and its findings;
  - DECISION-REGISTER, DECISIONS-FROM-MEMORY and CONFLICT-TRIAGE;
  - SPAR-* verdicts;
  - the principals' stream statuses (zeonewsroom A, profrod-ops B, zeo-rt C);
  - operator RESULT lines (from the Architect's session record);
  - the council verdicts and the signature envelopes.

## Assembly (in order)
1. Re-run the review-queue snapshot as review-queue-v3 (one UTC time, exclusive states, tiers, waits). Report 02 used a lighter method (gh search of matorclawson open non-draft PRs in council lane repos: 30, median 2 h, oldest 73 h at 17:25Z), so state both numbers until v3 exists. Diff it against the previous day: waits reduced, items cleared.
2. Read the three principals' stream statuses, then verify every claimed milestone against gh, files or RESULT lines, labelled VERIFIED, SEAT-REPORTED or UNKNOWN.
3. Newsletter milestones M1 to M7, each with its state and evidence: connection, first download, cleaning, draft, HubSpot preview, test, approved send.
4. Teaching: ITAM 19 and 20 (gates, pin, load) and the masterclass (freeze, gates).
5. Decision compliance: conflicts resolved since yesterday, drift found, register entries linked to SOWs.
6. Operator actions remaining: one list, each a specific action with its link.
7. Write STABILIZATION-REPORT-<NN>-<date>.md in the 9 fixed sections. Send it to zeo-ledger to file in the org, verify the read-back sha256, and give the operator the org URL.

## Emphasis (the operator, 17:2xZ)
- Lead with DEMONSTRATED outcomes, reduced review waits, resolved decision conflicts, and the remaining operator actions.
- Keep VERIFIED, SEAT-REPORTED and UNKNOWN distinct.
- Never describe the brief as scheduled until a durable trigger exists, and do not build a scheduler for it.

## Lead order (operator directive v4 item 7, about 17:30Z; this overrides the 9-section order)
1. The deployment incident: resolved or still blocked, with evidence (INCIDENT-zeoconnect-016-rollback-v1). Confirmed user impact is reported separately from estimates.
2. The Gmail connection and the first real download (M1 and M2).
3. Monday's corrected teaching package, the read-aloud, and the operator's approval state (and Plan B's status).
4. HubSpot and mailing-list readiness (zeonewsroom's readiness table).
5. The first usable approval interfaces (owner, surface, SOW, milestone date, what he opens).
6. Decisions and obligations still without an owner or a next action.
Then:
- **Coordination:** the principals (A zeonewsroom, B profrod-ops, C zeo-rt) and the sparring sessions (spar-A1, A2, B, C), with evidence of each one's contribution since the last report.
- **Review queue:** review-queue-v3 onwards, ONE method every day. Merge and signature counts are supporting information only.
- **Labels:** keep operational evidence (VERIFIED) apart from seat assertions (SEAT-REPORTED) and UNKNOWN.
