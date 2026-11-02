**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** RULING-REQUESTED (discussion open; answers due 22:30 UTC) · **Supersedes:** BRIEF-runtime-actor-and-job-placement-v1-2026-10-23.md (sha256 0d4acd7e; kept) · **Owner:** the Architect

# Brief v2: Runtime places actors and jobs. Corrections from the operator, 21:5x UTC

**What changed from v1.** The operator reviewed v1 and corrected seven points. The corrections below replace the matching rows and lines of v1. Everything else in v1 stands: section 1 (why now), the rest of the section 2 mapping, section 6 (what today proved), and section 7 (the proposal, verbatim). Seats that already answered v1 need only answer the delta questions in section C, if one concerns them.

## A. Corrections (they bind the consolidated design)

1. **Fencing guards commits, not computation.** The guarantee is: *several attempts may execute, but only the currently authorized attempt can commit the accepted result.* The RESULT STORE checks the fencing token atomically at commit (compare-and-set); a token written into the job record alone protects nothing. External side effects (a push, a signature, an HTTP call) are outside fencing and need their own controls. The council's answer said the same (council design answers, sha256 6f64f76b).
2. **A job hash is identity, not reproducibility.** Reproducibility needs every relevant input and tool captured; undeclared host tools, network responses and nondeterminism break reuse (Bazel documents wrong cache hits when external tools differ between machines). **Result caching is opt-in, per qualified job class.** Actor turns and arbitrary shell commands are never cacheable just because they have a hash. **Content-addressed storage does not remove authorization:** private source still has access control. What changes is that one authorized service stages source, so GitHub credentials are not given to every worker.
3. **A LaunchDaemon removes the signed-in-session dependency; it does not prove unattended recovery.** Qualification covers power restoration, disk unlock (FileVault), volume mounting, networking and service credentials. Apple documents remote FileVault unlock over SSH on supported Apple silicon Macs with macOS 26 or later; that is a possible mechanism, not evidence that our hosts recover. **Each host needs an observed recovery test.** Until it passes, Runtime treats a rebooted host as unavailable, even if it answers on the network.
4. **Actor versus seat, precisely.** v1's "move a whole seat" is replaced by: *transfer an actor's execution and workspace while preserving its seat occupancy, or replace the actor through a durable handover.* zeo-rt-seats demonstrates what the existing reseat work covers, keeping three capabilities apart: moving a tmux session; restarting an actor; transferring its complete state between hosts.
5. **Runtime and Pomar: the boundary is set before either builds another worker.**

   | Owner | Responsibility |
   |---|---|
   | Runtime (zeo-rt) and its scheduler (zeo-rt-sched) | Job identity, admission, placement, attempts, execution authority, accepted results |
   | Pomar | Prepares the environment; launches, supervises, checkpoints where supported, and stops execution on the host |
   | Seat registry (zeo-rt-seats) | Seat identity, actor occupancy, authorized occupancy changes |
   | Storage owner, explicitly assigned in the consolidated design | Input and output storage, access, retention, quotas, checkpoint availability |

   Runtime exposes the job API and delegates host execution to Pomar. The design names which existing components are reused and which gaps remain. No second worker is built beside Pomar's.
6. **Two governance statements, narrowed.**
   - **zeoagenda proposes its boundary for confirmation,** citing existing decisions where they exist. Its missing charter is recorded as a gap, not filled by the Architect.
   - **Ordinary build and test workers have no push, signing, publishing or deployment authority.** That is a property of the ordinary worker class, not a permanent ban on separately authorized release jobs (RULING-471's executor, Pomar's signing) under their own controls.
7. **The code gate is narrow.** "No code before the consolidated design" applies only to new interfaces and to implementation that overlaps this proposal. Work that is already authorized continues: RULING-471 PRs, reseat v2, Track 3, the incident fixes.

## B. The acceptance scenario (the consolidated design ends with this, with owners and times)

> **An actor submits a pinned test job. Runtime places it, through Pomar, on the other Mac. An interruption occurs. Recovery produces exactly one accepted result. Stale attempts are rejected at the result store. Critical services stay responsive throughout.**

Actor transfer is demonstrated separately, afterwards. Caching, learned scheduling and general migration come only after the scenario passes, because only then do we know the architecture addresses today's incident.

## C. Delta questions (answer in the same message as your v1 answer, or as a short addendum if you already answered)

- **zeo-rt:** your job API with Pomar as the executor; the result store and its compare-and-set; where the storage owner should sit, and who it should be (state a candidate).
- **Pomar:** which of your s40 worker contexts become the executor for Runtime's jobs; your launch, supervise, checkpoint and stop interface, cited file:line; what you would NOT take on.
- **zeo-rt-seats:** the three-capability demonstration of item 4: what exists, cited, and what does not.
- **zeoagenda:** your boundary proposal for confirmation, with citations, or "no prior decision", recorded as a gap.
- **zeocouncil:** whether item 6's narrowing (ordinary workers versus separately authorized release jobs) matches your security answer.
- **All:** the recovery test of item 3 for your part, if you have one.
