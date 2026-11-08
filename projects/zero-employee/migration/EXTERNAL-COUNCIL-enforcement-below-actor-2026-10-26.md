# External council: enforcement below the actor (workspaces, storage, publishing), and the Architect's disposition

Created: 2026-10-26 · Last-updated: 2026-10-26 · Status: DECISION-RECORD
Filed by the Architect at 2026-10-26T02:18Z (clock at write). The operator relayed this at about 02:17Z, in answer to the five lean rules A to E (FINDING-checkouts-prs-disk-census-2026-10-25.md). It replaces those five rules as the proposal.

## The feedback, verbatim

**You’re right: this needs enforcement below the actor.** Skills should explain the workflow; Runtime, workspace management and credential controls must enforce it.

The key boundary is straightforward: **an actor must not possess unrestricted access to both the host filesystem and GitHub credentials.** If it can run arbitrary shell commands under the same account that owns those resources, a wrapper command is only a convention. It can bypass it.

I recommend the following design, delivered incrementally so it does not become another prerequisite that stops all work.

**First, revise the five proposed rules.**

| Rule | Council recommendation |
|---|---|
| **A. One clone per seat/repository** | Use one **managed repository source per host and trust boundary**, with isolated workspaces assigned to work items. Support a small number of registered exceptions. Workspaces must survive actor replacement. |
| **B. Delete temporary copies after every run** | Automatically reclaim disposable environments, while retaining bounded failure evidence. Recovery archives require verification and a retention policy; they are not ordinary temporary files. |
| **C. One open PR per repository** | Replace this as the long-term default with limits on **active implementation work and integration capacity**. A repository shared by six seats should not necessarily have a limit of one PR. Retain the current rule until you explicitly replace it. |
| **D. Report copies and disk use** | Yes, but enforcement must operate during allocation and execution. A dashboard arriving later cannot prevent exhaustion. |
| **E. Move archives off AIPEMedia1** | Yes, with verified moves, updated references and retention budgets. Moving everything to ZeoWork02 buys time; it does not prevent accumulation there. |

Also, the census still labels `origin`, `ok`, `ff` and similar entries as “real repositories.” Correct that classification before assigning ownership or cleanup actions. **Checkout count, allocated bytes and irreplaceable work are different measures.**

**1. Make every workspace a managed resource.**

Runtime should own the assignment and lifecycle; Pomar should enforce the execution environment. Avoid building a second competing scheduler.

Every workspace needs a durable record:

- Workspace ID, stable seat ID and work-item/SOW reference.
- Repository identity, base revision and branch.
- Owning host/environment and active actor binding.
- Purpose: implementation, review, gate, reproduction or recovery.
- Storage budget, lifecycle state and retention policy.
- Preservation status and eventual cleanup receipt.

An actor switch changes the execution binding, not the workspace’s ownership or contents.

Expose this through your own commands. For example, the following are **proposed operations**, not claims about existing commands:

```text
zeo work start <work-item>
zeo work inspect
zeo gate run
zeo change submit
zeo work checkpoint
zeo work finish
```

The actor supplies intent. The service chooses permitted paths, creates the workspace, records ownership and enforces limits. It should not accept arbitrary host paths or shell fragments as substitutes for those operations.

**2. Enforce storage boundaries around the entire execution environment.**

A clone restriction alone will fail. An actor can create thousands of repositories with `git init`, copy directories, extract archives or generate large test artifacts.

The enforceable boundary is the writable environment:

- Actors write only inside their assigned workspace and bounded temporary storage.
- Shared repository sources and host infrastructure are not writable by actors.
- Each test or gate run receives its own disposable temporary area.
- Storage allocation and concurrent jobs are admitted against a host-wide reserve.
- Writes are constrained by an actual filesystem, volume or environment limit where supported.
- A host controller monitors remaining capacity and stops admitting new work before exhaustion.

**A directory with a size checked periodically is not a hard quota.** Pomar must demonstrate what its actual environment can enforce. Until it can, label the limit as monitored rather than guaranteed.

Include build output, package caches, logs, transcripts and retained test failures in the budget. Git directories are only one contributor.

Test teardown is useful, but it is not the final protection: teardown does not run after every crash. The environment controller must reclaim abandoned run storage independently.

**3. Remove direct publishing credentials from actors.**

This is how you prevent drift back to direct GitHub operations.

Keep GitHub publishing credentials in ZEOconnect. Give actors a supported publishing operation that validates:

- Current seat/actor binding.
- Registered workspace and authorised repository.
- Work-item/SOW coverage.
- Permitted branch and operation.
- Applicable validation and review requirements.
- Existing PR for that work item, so retries update rather than duplicate it.

The publishing service performs the operation and records its result. Actors receive a PR URL or structured failure, never a reusable GitHub credential.

Actors should not inherit credential-helper access, an SSH agent, host keychain access or authenticated CLI configuration capable of bypassing that service.

**Do not make the presence of `gh` the security boundary.** An actor could use Git, HTTP, a library or another binary. What matters is that none of those routes has credentials with publishing authority.

Read-only GitHub inspection may remain available. Private repository access also needs scoped provisioning that does not accidentally grant write authority.

**4. Protect against local bypass as well as GitHub bypass.**

There are three distinct guarantees:

| Deployment model | What it can honestly guarantee |
|---|---|
| Wrapper commands in the current shared account | Convenience, audit trails and detection; actors can still bypass them. |
| Separate constrained actor identity, protected services and scoped filesystem access | Stronger local separation, subject to verified operating-system controls. |
| Isolated actor environment with restricted mounts, credentials and network routes | Enforceable boundaries suited to autonomous operation. |

For the final model, block alternative network paths that would undermine the intended access policy. Denying one CLI while allowing unrestricted authenticated HTTP does not help.

The controller and publisher must run outside the actor’s writable environment. An actor must not be able to edit their policy, disable their guard or impersonate another seat through an environment variable.

This gives Pomar a concrete adoption milestone: **one real seat operates inside the enforced boundary and completes a normal delivery.**

**5. Make cleanup a lifecycle transition, not an unconditional deletion.**

“PR merged” is a cleanup trigger, not sufficient proof that every local byte can be discarded.

Before retiring an implementation workspace, establish:

- No running job still depends on it.
- No unresolved operation could still modify it.
- Relevant tracked, untracked and ignored work has been classified.
- Required work and evidence are preserved outside the disposable environment.
- The preserved state can be recovered.

Then retire it and record reclaimed allocated bytes.

For failed gates, retain compact logs and selected artifacts by default. Retain the full environment only when needed, with an owner, expiry and storage budget.

For old archives, verify transfer and recovery before deleting the source. An unmounted disk image or an old modification date does not establish that it is disposable.

**6. Enforce work-in-progress limits against actual work.**

A one-PR-per-repository rule can move unfinished work into hidden branches without reducing it.

I recommend explicit limits for:

- Active implementation items per seat.
- Concurrent jobs per host.
- Ready-for-review changes per project.
- Changes admitted to integration.
- Temporary workspaces and retained failures.
- Allocated storage.

Use a work-item identifier to associate branches, workspaces and PRs. Prevent duplicate submissions for the same deliverable.

Exceptions should be specific, recorded and time-bounded. Community submissions, incident repairs and records integration need explicit treatment rather than silently sharing the same counter.

**7. Deliver this in three increments.**

**Immediately: contain growth.**

Name Runtime as the accountable owner. Establish disk reserves, stop unregistered automatic clone creation in your maintained scripts, add per-run cleanup and expiration, and preserve existing unfinished work. Keep working seats productive.

**Next: prove the complete managed path with one seat.**

Implement allocation → execution → gate → publication → preservation → cleanup. Use a normal low-risk deliverable. Verify the actor can complete it using the supported commands.

**Then: prove bypass resistance and migrate in batches.**

Independent review should attempt:

- Direct GitHub publication through several clients.
- Access to host credentials or another workspace.
- Repository and artifact creation until the storage limit is reached.
- Modification of the workspace policy or ownership record.
- Publishing from a superseded actor.
- Abandoning a run and verifying automatic reclamation.
- Repeating submission after an interrupted response.
- Recovery after controller or host restart.

The acceptance criterion is **that prohibited operations fail at the enforcement boundary while ordinary authorised delivery succeeds**.

My recommendation is to approve this direction and assign Runtime, Pomar and ZEOconnect one shared milestone. Controlling measures compliance; it should not own enforcement. Skills document the commands and recovery procedures.

**Do not declare the system enforced until a seat with arbitrary shell access inside its assigned environment has tried—and failed—to bypass it.**

## Disposition

**Direction adopted.** The five lean rules are replaced by the council's revised table. Rule C (one open PR per repository) stays in force until a work-in-progress limit explicitly replaces it.

**One shared milestone, three owners.** zeo-rt is accountable. pomar enforces the execution environment. zeoconnect holds the publishing credentials and the publishing operation. zeocontrolling measures compliance and owns no enforcement. Skills document the commands. No second scheduler.

| Increment | What | Owner | Done when |
|---|---|---|---|
| 1. Contain growth, now | Disk reserves per host with a stop-admitting threshold. Maintained scripts stop creating unregistered clones. Per-run temporary areas with cleanup and expiry, plus a reaper for abandoned runs. Existing unfinished work is preserved. Seats keep working. | zeo-rt (reserves, reaper), each script owner (their scripts) | Reserves and reaper live on the Mac mini and ENG-UK, with one receipt each |
| 1b. Fix the census classification | `origin`, `ok`, `ff` and similar entries are not real repositories. Report checkout count, allocated bytes and irreplaceable work as separate measures. | zeocontrolling | Next INDEX |
| 2. One seat on the full managed path | Workspace record (ID, seat, work item, repository, base, branch, host, actor binding, purpose, budget, state, retention, preservation). Allocation, execution, gate, publication through zeoconnect, preservation, cleanup. One normal low-risk deliverable. | zeo-rt, pomar, zeoconnect | One deliverable merged through the supported commands only |
| 3. Bypass resistance, then batches | The council's eight independent bypass attempts. Then migrate seats in batches. | zeoreviewer attacks; zeo-rt, pomar, zeoconnect repair | Prohibited operations fail at the boundary while authorised delivery succeeds |

Honest labels until increment 3 passes: wrapper commands are convenience and audit only. A size checked periodically is a monitored limit, not a quota. Nothing is called enforced before a seat with arbitrary shell access has tried to bypass it and failed.
