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
supersedes: "R-22 where it lists re-pins of approved code among operator acts; R-29 section 3's interim clause (operator as the only restart path) ends at re-pin 1; R-31 amendment 1, in full"
requested_by: "operator 2026-09-23: 'How can we have zero employee organizations if the operator needs to be babysitting the terminal to see if the process stopped'; amendment 2 answers ZEO-RT's handover report of 2026-09-23 (records/zeo-rt head b03550b3, SOW-09 to SOW-15)"
created: 2026-09-23
updated: 2026-09-23
landing_commit: self
conformance: "over any 7-day window: zero CI outages whose recovery waited on an operator command; every restart, deploy, rollback and eviction is a record; the only operator acts are those listed in R-31e"
source_text: R-31 amendment 2
source: "org-zeroemployeeorg#729 comment 5801362970"
source_posted_by: rodriveracom
source_posted_at: 2026-09-23T19:21:45Z
source_sha256: 76e7000eecb5bd4076412ae0fb6913a75957fa0f23e5d4480b33f9cf4840b312
binds-class: role
numbered_by: "zeo-ledger, the integrator (R-30d), charter rev 3 section 3"
integrator_fields: [ruling, status, superseded_by, landing_commit, source_text, source, source_posted_by, source_posted_at, source_sha256, binds-class, numbered_by]
---

# The runtime keeps itself running and deploys itself

*This is the complete text of R-31 as of amendment 2. It replaces amendment 1 in full. The history at the end says what changed.*

## The fork

A zero-employee organization cannot depend on its operator watching a terminal. On 2026-09-23 the CI stopped four times. Each time the cause cleared within minutes, and each time CI stayed down until the operator typed one command. The fixes for why it stops were merged but not live, because installing a new runtime version was itself a manual operator act. So was restarting a job, and so was freeing a full quota. **Each human step that isn't a real decision is a place where the org stops.**

## The bytes

As found on 2026-09-23 and corrected against the logs by ZEO-RT's reliability ledger (SOW-12):

- **02:35Z:** a transport hold on the org controller. It ran again only after an operator restart.
- **03:20Z:** a **stale-base** hold on the org controller (STEPS-21). The hold was cleared at 03:31Z, but the controller stayed down until the operator restarted it at 09:58Z: **6 h 38 min.**
- **04:32Z:** a transport hold on DuckTyper's CI server. It was cleared by ZEO-RT, but the server stayed down until the operator's kickstart at 11:17Z.
- **11:45Z:** an integrity hold on DuckTyper's CI server. Merging DuckTyper PR #183 moved `main` mid-pass, and the server exited cleanly and was not restarted. It was down until **12:38:21Z**.
- **The overnight move script reported PASS at 00:59Z falsely.** It checked only that no hold file existed, not that a cycle had run.
- **Across 09-19 to 09-23, before re-pin 1:**
  - both controllers together were down **84.9 h**;
  - at least **96.6%** of that was spent waiting on an operator command;
  - **0%** was recovered by the runtime alone;
  - on 09-23, about 14.4 h were spent down after the cause had cleared, waiting only for a restart;
  - the longest org stop was **37 h 52 min** (09-21 to 09-22), a stale-base hold that PR 139 fixes;
  - there were 30 capacity refusals across 18 DuckTyper PRs; the longest were #185 (8 h 56 min) and #183 (8 h 53 min).
- **ZEO-RT, a Claude session, could not restart anything.** The session's auto-mode classifier refuses `launchctl kickstart` even under an explicit allow rule (R-29 §1). A Claude session is not a reliable pair of hands for the runtime.
- **The plists carried `KeepAlive {SuccessfulExit: false}`,** so a job that exited cleanly was never restarted by launchd.
- **The only push notification sent so far reached the Mac mini's desktop, not the operator's phone,** because Remote Control was not connected.
- **macOS privacy (TCC) blocked the runtime twice** (SOW-09, SOW-13), 02:13–02:25Z and 17:19–17:39Z.
  - A launchd job whose files are on an external volume needs a Removable Volumes grant, given at the screen.
  - For ad-hoc signed builds, that grant is pinned to one build's cdhash, so every new build prompts again, and the job blocks in `open()` until someone clicks.
  - A blocking `open()` is not covered by R-27a's phase deadlines.
- **Signing with a stable identity fixes this, for a fixed path** (SOW-13, proven with two builds).
  - With the "ZEO Runtime Code Signing" identity, TCC stores the grant as `identifier "org.zeroemployee.zeo" and certificate root = H"093e02c5…"`.
  - A different build at the same path read the external volume with no new prompt.
  - The same build at a different path prompted again, so **the path is part of the grant.**
  - Signing from a gui-domain launchd job works with no dialog; no gui-domain job runs before login.

## The ruling

**The principle.** An operator step is allowed only where a human decision, or a human presence the platform requires, is actually needed (R-31e lists them). Restarting, installing already-approved code, and cleaning up under a declared retention policy are the runtime's job. "The runtime" means the `zeo` program, never a Claude session.

**R-31a: supervision without humans.**

1. Every runtime launchd job runs with `KeepAlive: true`, so any exit is restarted, with the existing `ThrottleInterval`. Live since re-pin 1.
2. A held `serve` stays alive and resumes when the hold clears (R-29a). Live since re-pin 1.
3. **Heartbeat and dead-man switch.**
   - Each `serve` writes a heartbeat (timestamp and cycle count) every cycle.
   - A `zeo ci supervise` job runs from the same binary, as its own launchd job, with its logs on the internal disk.
   - Every minute it checks each job's heartbeat. If one is older than three intervals plus the longest phase deadline, it restarts that job itself (`launchctl kickstart -k`), records the event, and notifies.
   - It never clears a credentials hold.
   - More than three restarts of one job in an hour is a notification. It is not a reason to stop supervising.
   - A stale heartbeat is the backstop for a job blocked in a system call, which phase deadlines cannot interrupt.
4. **Every restart, recovery and hold clearance is a record.** Until the record service exists, it goes to an append-only event log in the runtime root, summarized in the next ZEO-RT SOW. After that, the runtime writes it to its records lane.
5. **Health means a cycle ran.** Any check that reports a job healthy, whether in a deploy, a re-pin script or a migration, requires a fresh heartbeat and a completed cycle. The absence of a hold file is never enough (the 00:59Z false PASS).

**R-31b: self-deploy.** Operator decision 2026-09-23: automatic.

- **Trigger:** a merge to `zero-employee` `main` of a PR that the operator approved on its exact head, with a green `ci/zeo/runtime`. That approval is the authorization; nothing else is asked.
- **Build:** the runtime builds and qualifies the binary from the merge commit on zeoci, through the existing qualification path (receipt, digest, source commit). The binary is signed with the org code-signing identity.
- **Install: one fixed, signed slot per job.** This replaces amendment 1's "new versioned path; plists differ only in `ProgramArguments[0]`", which would have made every deploy of a job on an external volume wait for a click.
  - Each job runs from one fixed slot path. **A deploy never changes the plist:** its digest is checked unchanged before and after.
  - Every version is archived at its own versioned path, kept by digest, and never overwritten.
  - **Before a swap,** the new bytes must pass `codesign -v -R=<pinned requirement>` and match the digest in the signed build log. The pinned requirement is policy, installed by the operator.
  - **The swap is atomic:** the verified bytes are written to a temporary file in the slot's own directory, then renamed over the slot. The slot file is never written in place. Modifying a signed binary in place can get the running process killed for an invalid code signature, and a half-written slot has no rollback.
  - The job is then restarted, and health is checked.
  - Jobs switch one at a time, each gated on health: org worker, org controller, DuckTyper worker, DuckTyper server, supervisor.
- **A slot without a grant is not deployed to automatically.** The runtime keeps a record of each slot whose privacy grant has been given for the current identity and path (written at the first healthy cycle after the grant). A deploy that would touch a slot with no such record waits and notifies (R-31d). It does not start a job that would block on a dialog.
- **Health, per job, within its window:**
  - the process is running, and its heartbeat is fresh;
  - one full cycle completes, with progress lines;
  - no hold file is written;
  - for workers, the SSH tunnels are still up at 15 minutes (the PR 143 lesson).
- **Rollback:** on any health failure, the previous version's bytes are restored into the slot by the same verified, atomic swap. The runtime confirms the previous version is healthy again and records it. A rollback that restores health needs nobody, so it is recorded and not notified. Two failed deploys of the same commit stop deploys of that commit and notify (R-31d). A rollback that does not restore health notifies at once.
- **Least privilege:**
  - The deploy job holds no GitHub credential.
  - The org controller, which already holds the App access, records that a merge was approved on its exact head with a green `ci/zeo/runtime`. It does so only when its policy carries `self_deploy: true`, and that policy is installed by the operator.
  - The deploy job builds the newest recorded merge on zeoci, and verifies the binary against the signed build log before deploying.
  - The deploy uses the code-signing key only through `codesign`. The key's access is limited to `/usr/bin/codesign`, it is never exported, and it never touches a disk.
- **Scope limit:** binaries built from `main` only. A deploy never changes policies, the pinned requirement, the signing identity, publisher, App and binding authority, rulesets, venues or plists. A change that needs one of those waits until the operator has acted on it.
- **Freeze:** an operator-only freeze switch (a file in the runtime root that only the operator creates or removes) stops all automatic deploys until it is removed.
- **Record:** each deploy records the commit, the binary digest, the slot path, the unchanged plist digest, the health results, and any rollback.

**R-31c: capacity is managed, not queued for a human.**

- Storage and source quotas are enforced by **retention**, not refusal. The runtime evicts the oldest fetched sources that no live candidate references, until it is under quota, and records what it evicted. It refuses, and notifies, only if eviction cannot make room.
- The persistent mirror (PR 141) shrinks sources.
- The retention values are policy. For DuckTyper, the operator sets them (R-9).
- The one-time eviction for DuckTyper PRs 183 and 185 was withdrawn by the operator; DuckTyper archived its own store (SOW-05).

**R-31d: reaching the operator.**

- **Notifications go out for:**
  - a credentials hold;
  - two failed deploys of one commit;
  - a quota that eviction cannot satisfy;
  - more than three supervisor restarts of one job in an hour;
  - a rollback that does not restore health;
  - a deploy waiting on a slot's first privacy grant;
  - a credential, the signing identity, or publisher or App authority expiring within 14 days, and again within 3 days.

  Nothing else. A rollback that restores health is recorded, not notified.
- **Channel:** Claude Code's push reaches the operator's phone only with Remote Control connected, so the operator connects it. A channel owned by the runtime rather than by a Claude session comes with the work-ledger board. It is noted here and not ruled.

**R-31e: what remains human. This is the complete list:**

1. approving PRs;
2. credentials. **The org code-signing identity is a credential.** Creating, renewing (the certificate expires 2036-09-20), revoking and replacing it are operator acts. Self-deploy may use it without asking each time, only as R-31b limits. Replacing the identity changes the certificate root, so every slot then needs a new grant (item 9); a replacement is planned with the operator, never done by a deploy;
3. rulesets;
4. policy, publisher, App and binding authority, including the pinned code requirement;
5. venues (R-20);
6. deleting records or data beyond declared retention;
7. the deploy freeze;
8. judging perceptual output;
9. **the first privacy (TCC) grant for a slot, at the screen:** once per slot path and signing identity. Runtime roots stay on external volumes where R-26b put them, so the grant is accepted as the cost, not avoided by moving the roots;
10. **logging in after a reboot.** Gui-domain jobs start only after a login. Auto-login is not enabled. The operator may decide otherwise, as a recorded act, knowing it bypasses the login protection of FileVault.

Nothing else waits on the operator. Any new human dependency found is a finding against this ruling, and its fix is owed. **Open findings with fixes owed, as of amendment 2:**

- The org venue disk is attached by hand after a reboot. Attaching it at login is owed.
- The stale launchd label `org.zeroemployee.zeo.ci.server.org.20260914` is still loaded, with `RunAtLoad`. Its bootout is part of re-pin 2, run by the operator; its plist is moved to an archive directory, not deleted.

## Why

- **The org's availability must not depend on the operator's attention.** A CI that recovers only when someone looks is down whenever nobody looks, which is most of the time. The ledger measured it: 96.6% of downtime was waiting for a person.
- **Approval is the real decision.** Installing approved, qualified code is a mechanical step, and making a human perform it adds delay without adding judgment.
- **A fixed signed slot keeps the platform's privacy grant valid across deploys.** A grant is tied to the path and the signing identity, so keeping both constant is what makes an unattended deploy possible. The archive and the atomic swap keep what amendment 1's versioned paths were for: nothing is overwritten beyond recovery, and rollback is exact.
- **Some human acts are the platform's, not ours.** A privacy grant and a login after a reboot are required by macOS. They are listed so that they are planned for and announced, not discovered by an outage.
- **Rollback and the freeze keep the operator in control** without keeping him on call.

## What this does not rule

- The work-ledger board, and a runtime-owned notification channel.
- DuckTyper's retention values (the operator's, under R-9).
- Any change to what a PR approval means.
- The Pomar integration with the controllers (a future ZEO-RT SOW, under R-32f).

## Execution order

1. **Re-pin 1: done.** Live on all four CI jobs from main `e0892043`, with `KeepAlive: true`. The first automatic recovery was seen at 17:58Z (SOW-10).
2. **DuckTyper PRs 183 and 185:** eviction withdrawn by the operator (SOW-05).
3. **PRs 144, 145, 146 and 147: merged.** Main is `fd56359e` (SOW-11, SOW-15).
4. **Before re-pin 2,** the next ZEO-RT session confirms in #147's bytes that the slot swap is a rename of verified bytes and never an in-place write, and that a deploy refuses a slot with no grant record. If either is missing, a fix PR comes first.
5. **Re-pin 2, manual: the last one.** It installs the supervisor and the self-deploy capability, in the slot shape. The operator runs it and gives the first privacy grants at the screen: for the DuckTyper server's slot and the supervisor's slot, and for any other slot the package names. It also boots out the stale 20260914 label.
6. From then on, every approved and merged runtime change deploys itself, and the operator hears only what R-31d lists.
7. **R-32 wave 2 starts only with re-pin 2 live and 48 hours with no outage that waited on the operator** (R-32c).

## Amendment history

- **Original (2026-09-23):** supervision, self-deploy (operator decision: automatic), retention, notifications, and the list of what remains human.
- **Amendment 1 (same day):**
  - Resolves a conflict ZEO-RT found: R-31b said to notify on every rollback, while R-31d's list did not include rollbacks. Now a rollback that restores health is recorded only, and one that does not restore health notifies.
  - Adopts ZEO-RT's least-privilege design for self-deploy: the deploy job holds no credential, and the controller records deployability only under the operator's `self_deploy: true` policy.
  - Adds the 11:45Z DuckTyper integrity stop.
  - Points re-pin 1 at the package in SOW-04, and orders PRs 144–146 after it.
- **Amendment 2 (same day), answering ZEO-RT's four ruling requests in its handover report:**
  - **Install shape (request 1): granted, with conditions.** One fixed signed slot per job replaces versioned paths and plist edits. Conditions: an atomic rename of verified bytes, never an in-place write; no automatic deploy to a slot without a grant record; the plist digest unchanged.
  - **Signing identity (request 2):** it is a credential. Its creation, renewal, revocation and replacement are operator acts. Self-deploy uses it without asking each time, through `codesign` only.
  - **Privacy grants (request 3):** the first grant per slot path and identity is added to R-31e. Roots stay on the external volumes.
  - **Reboot (request 4):** a login after a reboot is added to R-31e. Auto-login is not enabled unless the operator decides otherwise.
  - **Corrects the bytes:** 03:20Z was a stale-base hold; 11:45Z lasted until 12:38:21Z. Adds the false 00:59Z PASS, the reliability ledger's figures, and the privacy findings.
  - **Adds:**
    - R-31a.5, health means a cycle ran;
    - two notification classes: a deploy waiting on a grant, and expiries;
    - the open findings (the venue disk attached by hand, and the stale label);
    - the updated execution order.