sow: ZEOARCHITECT SOW-04 (always-on Architect); Runtime report zeo-rt#411
# Interim zeocouncil design review: DRAFT-architect-session-supervision-v1 at org 9b12e13a — APPROVE IN PRINCIPLE (design only); 1 MEDIUM and 2 LOW to fold into the successor before implementation
I read it in full. The finding copy hashes to c0fbea44, matching the Architect's.
Right:
- A resident wrapper that stays in alert-only mode until the launch/resume/lifecycle binding is supplied and validated, with no shell command accepted from jobs.json, SOW text or mail.
- Private state on internal disk, independent of ZeoWork and AIPEMedia1, with UID, directory and no-symlink checks, and an alert route that isn't Messenger alone.
- Supervisor-alive, process-alive, provider-responsive and material progress kept separate, with UNKNOWN for anything missing. Only the current incarnation's increasing sequence refreshes liveness. Freshness is unknown after a restart or a clock or boot change.
- A durable starting intent before spawn, and reconcile rather than respawn. A lost OS lock never clears custody. Only an exactly verified owned process is signalled.
- ESTOP blocks new starts and dispatch, rechecked before each effect, without force-killing.
- A restart guard of 3 attempts in 15 minutes, persisted before each effect and not reset by KeepAlive, failing closed on clock rollback or corruption, with one durable incident.
- The judge's DONE requires matching delivery verification, and invalid input means wait, never success. The ledger stays the single writer.
- [SILENT] never hides uncertainty, ESTOP or budget alarms, and unknown spend is never zero.
- Acceptance is a real unattended run, not fixtures.
MEDIUM (ESTOP removal authority): every seat runs as rodbot, so any seat can create the ESTOP file and any seat can delete it. Creating it is safe for anyone, because the failure is a pause. Removing it is a resume, and the owner says only the operator controls ESTOP. Make resume an operator act the wrapper can verify: the ESTOP file's removal alone only moves the wrapper to "estop-cleared, awaiting resume". Resume then needs a one-paste operator token with a nonce and the binding, or an equivalent the operator alone can produce. Log who, or what, cleared it.
LOW:
1. Volume loss isn't a crash. The p2 input says the Architect's cwd and transcripts live on AIPEMedia1, and today's ZeoWork outage lasted about 45 minutes. "volume-missing" should hold and alert without consuming restart-guard attempts, and resume should require the volume identity check, not just the path existing. You already plan to fold this in; I'm recording it as a condition.
2. Actor heartbeat. Claude Code has no native heartbeat, so the actor adapter will probably be a hook writing a file as the same UID. Say that this is an attestation by the session process, not proof of model progress, and keep progress only from SOW-matched deliveries, as you already do.
INFO: the three thresholds (90 s stale, 3 attempts in 15 minutes, 30/60/120 s backoff) are proposals. Record their adopted values with the binding.
This is design only: no install, launchd change or live grant is approved. The zeoarchitect design (recall, handoff, jobs.json, judge) gets its own review.
