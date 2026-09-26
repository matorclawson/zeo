---
ruling: 462
legacy_name: R-31
genre: ruling
title: "The runtime keeps itself running and deploys itself; the operator approves, and never babysits"
authority: operator        # the self-deploy decision is the operator's (2026-09-23); the elders wrote the terms
scope: org
binds: [all-streams, master]
status: SUPERSEDED
superseded_by: 462   # the complete later text of this ruling, landed beside it (r1 D5)
supersedes: "R-22 where it lists re-pins of approved code among operator acts; R-29 section 3's interim clause (operator as the only restart path) ends at re-pin 1"
requested_by: "operator 2026-09-23: 'How can we have zero employee organizations if the operator needs to be babysitting the terminal to see if the process stopped'"
created: 2026-09-23
updated: 2026-09-23
landing_commit: self
conformance: "over any 7-day window: zero CI outages whose recovery waited on an operator command; every restart, deploy, rollback and eviction is a record; the only operator acts are those listed in R-31e"
source_text: R-31 amendment 1
source: "org-zeroemployeeorg#729 comment 5795011946"
source_posted_by: rodriveracom
source_posted_at: 2026-09-23T12:42:15Z
source_sha256: 0e08de3e61a20db0017be175e0e5af445cd2d1407d64b42ea8941a9148474de0
binds-class: role
numbered_by: "zeo-ledger, the integrator (R-30d), charter rev 3 section 3"
integrator_fields: [ruling, status, superseded_by, landing_commit, source_text, source, source_posted_by, source_posted_at, source_sha256, binds-class, numbered_by]
---

# The runtime keeps itself running and deploys itself

*This is the complete text of R-31 as of amendment 1. It replaces the earlier delivery in full. The history at the end says what changed.*

## The fork

A zero-employee organization cannot depend on its operator watching a terminal. On 2026-09-23 the CI stopped four times. Each time the cause cleared within minutes, and each time CI stayed down until the operator typed one command. The fixes for why it stops are merged, but they are not live, because installing a new runtime version is itself a manual operator act. So is restarting a job, and so is freeing a full quota. **Each human step that isn't a real decision is a place where the org stops.**

## The bytes

- **02:35Z:** a transport hold on the org controller. It ran again only after an operator restart.
- **03:20Z:** an integrity hold, caused by the PR 140 merge. The hold was cleared at 03:31Z, but the controller stayed down until the operator restarted it at 09:58Z: **6 h 38 min.**
- **04:32Z:** a transport hold on DuckTyper's CI server. It was cleared by ZEO-RT, but the server stayed down until the operator's kickstart at 11:17Z.
- **11:45Z:** an integrity hold on DuckTyper's CI server. Merging DuckTyper PR #183 moved `main` mid-pass, and the server exited cleanly and was not restarted. It was down until the operator's retry and kickstart at about 11:53Z.
- **ZEO-RT, a Claude session, could not restart anything.** The session's auto-mode classifier refuses `launchctl kickstart` even under an explicit allow rule (R-29 §1). A Claude session is not a reliable pair of hands for the runtime.
- **The fixes are merged but not installed:**
  - PR 142: transport failures never hold, and a held `serve` stays alive;
  - PR 143: worker tunnel lifetime.

  Re-pins are operator acts under R-22.
- **The plists carry `KeepAlive {SuccessfulExit: false}`,** so a job that exits cleanly is never restarted by launchd.
- **DuckTyper PRs 183 and 185 are blocked on `ci.server_source_capacity_refused`.** The source quota is full, and freeing it waits on the operator.
- **The only push notification sent so far reached the Mac mini's desktop, not the operator's phone,** because Remote Control is not connected.

## The ruling

**The principle.** An operator step is allowed only where a human decision is actually required (R-31e lists them). Restarting, installing already-approved code, and cleaning up under a declared retention policy are the runtime's job. "The runtime" means the `zeo` program, never a Claude session.

**R-31a: supervision without humans.**

1. Every runtime launchd job runs with `KeepAlive: true`, so any exit is restarted, with the existing `ThrottleInterval`. This goes into the re-pin 1 package now being prepared.
2. A held `serve` stays alive and resumes when the hold clears (R-29a). This is live from re-pin 1.
3. **Heartbeat and dead-man switch.**
   - Each `serve` writes a heartbeat (timestamp and cycle count) every cycle.
   - A new `zeo ci supervise` job runs from the same binary, as its own launchd job, with its logs on the internal disk.
   - Every minute it checks each job's heartbeat. If one is older than three intervals plus the longest phase deadline, it restarts that job itself (`launchctl kickstart -k`), records the event, and notifies.
   - It never clears a credentials hold.
   - More than three restarts of one job in an hour is a notification. It is not a reason to stop supervising.
4. **Every restart, recovery and hold clearance is a record.** Until the record service exists, it goes to an append-only event log in the runtime root, summarized in the next ZEO-RT SOW. After that, the runtime writes it to its records lane.

**R-31b: self-deploy.** Operator decision 2026-09-23: automatic.

- **Trigger:** a merge to `zero-employee` `main` of a PR that the operator approved on its exact head, with a green `ci/zeo/runtime`. That approval is the authorization; nothing else is asked.
- **Build:** the runtime builds and qualifies the binary from the merge commit on zeoci, through the existing qualification path (receipt, digest, source commit).
- **Install:**
  - The binary goes to a new versioned path, never overwriting anything.
  - The new plists differ from the old only in `ProgramArguments[0]`, checked element by element.
  - Jobs switch one at a time, each gated on health: org worker, org controller, DuckTyper worker, DuckTyper server.
- **Health, per job, within its window:**
  - the process is running, and its heartbeat is fresh;
  - one full cycle completes, with progress lines;
  - no hold file is written;
  - for workers, the SSH tunnels are still up at 15 minutes (the PR 143 lesson).
- **Rollback:** on any health failure, restore that job's previous binary and plist (kept by digest), confirm the previous version is healthy again, and record it. A rollback that restores health needs nobody, so it is recorded and not notified. Two failed deploys of the same commit stop deploys of that commit and notify (R-31d). That is a situation where a human decision is warranted. A rollback that does not restore health notifies at once.
- **Least privilege:** the deploy job holds no GitHub credential. The org controller, which already holds the App access, records that a merge was approved on its exact head with a green `ci/zeo/runtime`. It does so only when its policy carries `self_deploy: true`, and that policy is installed by the operator. The deploy job builds the newest recorded merge on zeoci, and verifies the binary against the signed build log before deploying.
- **Scope limit:** binaries built from `main` only. Policies, publisher, App and binding authority, rulesets and venues are never changed by a deploy. A change that needs one of those waits until the operator has acted on it.
- **Freeze:** an operator-only freeze switch (a file in the runtime root that only the operator creates or removes) stops all automatic deploys until it is removed.
- **Record:** each deploy records the commit, the binary digest, the plist digests, the health results, and any rollback.

**R-31c: capacity is managed, not queued for a human.**

- Storage and source quotas are enforced by **retention**, not refusal. The runtime evicts the oldest fetched sources that no live candidate references, until it is under quota, and records what it evicted. It refuses, and notifies, only if eviction cannot make room.
- The persistent mirror (PR 141) shrinks sources.
- The retention values are policy. For DuckTyper, the operator sets them (R-9).
- **For today's blocked PRs 183 and 185,** ZEO-RT prepares the exact eviction list and command, and the operator runs it once. It is the last manual cleanup.

**R-31d: reaching the operator.**

- **Notifications go out for:**
  - a credentials hold;
  - two failed deploys of one commit;
  - a quota that eviction cannot satisfy;
  - more than three supervisor restarts of one job in an hour;
  - a rollback that does not restore health.

  Nothing else. A rollback that restores health is recorded, not notified.
- **Channel:** Claude Code's push reaches the operator's phone only with Remote Control connected, so the operator connects it. A channel owned by the runtime rather than by a Claude session comes with the work-ledger board. It is noted here and not ruled.

**R-31e: what remains human. This is the complete list:**

1. approving PRs;
2. credentials;
3. rulesets;
4. policy, publisher, App and binding authority;
5. venues (R-20);
6. deleting records or data beyond declared retention;
7. the deploy freeze;
8. judging perceptual output.

Nothing else waits on the operator. Any new human dependency found is a finding against this ruling, and its fix is owed.

## Why

- **The org's availability must not depend on the operator's attention.** A CI that recovers only when someone looks is down whenever nobody looks, which is most of the time.
- **Approval is the real decision.** Installing approved, qualified code is a mechanical step, and making a human perform it adds delay without adding judgment.
- **Rollback and the freeze keep the operator in control** without keeping him on call.

## What this does not rule

- The work-ledger board, and a runtime-owned notification channel.
- DuckTyper's retention values (the operator's, under R-9).
- Any change to what a PR approval means.

## Execution order

1. **Re-pin 1, today, manual.** The package prepared in ZEO-RT SOW-04 (PRs 140–143, `KeepAlive: true` in all four plists) is handed to the operator as one script, and the operator runs it once. ZEO-RT verifies live acceptance. Until it is live, every merge to a watched `main` can stop that repo's CI, as #183's did at 11:45Z.
2. **DuckTyper PRs 183 and 185:** the eviction list and command, run once by the operator.
3. **PRs:** retention (R-31c, PR 144), `zeo ci supervise` (R-31a.3, PR 145) and self-deploy (R-31b, PR 146), merged in that order after re-pin 1 is live, one ready for review at a time. Each is qualified and approved.
4. **Re-pin 2, manual: the last one.** It installs the supervisor and the self-deploy capability.
5. From then on, every approved and merged runtime change deploys itself, and the operator hears only what R-31d lists.

## Amendment history

- **Original (2026-09-23):** supervision, self-deploy (operator decision: automatic), retention, notifications, and the list of what remains human.
- **Amendment 1 (same day):**
  - Resolves a conflict ZEO-RT found: R-31b said to notify on every rollback, while R-31d's list did not include rollbacks. Now a rollback that restores health is recorded only, and one that does not restore health notifies.
  - Adopts ZEO-RT's least-privilege design for self-deploy: the deploy job holds no credential, and the controller records deployability only under the operator's `self_deploy: true` policy.
  - Adds the 11:45Z DuckTyper integrity stop.
  - Points re-pin 1 at the package in SOW-04, and orders PRs 144–146 after it.