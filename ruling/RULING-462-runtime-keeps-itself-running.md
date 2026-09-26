---
ruling: 462
legacy_name: R-31
genre: ruling
title: "The runtime keeps itself running and deploys itself; the operator approves, and never babysits"
authority: operator        # the self-deploy decision is the operator's (2026-09-23); the elders wrote the terms
scope: org
binds: [all-streams, master]
status: AMENDED            # complete text as of amendment 5; history at the end
supersedes: "R-22 where it lists re-pins of approved code among operator acts; R-29 section 3's interim clause (operator as the only restart path) ends at re-pin 1; R-31 amendment 4, in full"
requested_by: "operator 2026-09-23: 'How can we have zero employee organizations if the operator needs to be babysitting the terminal to see if the process stopped'; amendment 2 answers ZEO-RT's handover report of 2026-09-23 (records/zeo-rt head b03550b3, SOW-09 to SOW-15); amendment 3 answers ZEO-RT's four open questions of 2026-09-23 19:55Z (records/zeo-rt head eaa93bd2, SOW-16 to SOW-18); amendment 4 corrects R-31c after the DuckTyper seat's report of 2026-09-23 21:35 BST (org records 9895ef01, org#730); amendment 5 answers ZEO-RT SOW-20 (records/zeo-rt 61df0d68): the org repo's required check has no publisher"
created: 2026-09-23
updated: 2026-09-23
landing_commit: self
conformance: "over any 7-day window: zero CI outages whose recovery waited on an operator command; every restart, deploy, rollback and eviction is a record; the only operator acts are those listed in R-31e"
source_text: R-31 amendment 5
source: "org-zeroemployeeorg#729 comment 5803300862"
source_posted_by: rodriveracom
source_posted_at: 2026-09-23T21:33:17Z
source_sha256: 810c439e8395900c1dda7707dd60329a8af4d85bb3f38596643bf11d2fb2d1d8
binds-class: role
numbered_by: "zeo-ledger, the integrator (R-30d), charter rev 3 section 3"
integrator_fields: [ruling, landing_commit, source_text, source, source_posted_by, source_posted_at, source_sha256, binds-class, numbered_by]
---

# The runtime keeps itself running and deploys itself

*This is the complete text of R-31 as of amendment 5. It replaces amendment 4 in full. The history at the end says what changed.*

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
- **A signed binary cannot equal the build log's digest,** because signing changes the bytes (SOW-16). After `codesign --remove-signature` on the log-proven build and on its signed copy, exactly 3 bytes differed on a real build: the `__LINKEDIT` segment's `vmsize` field.
- **The org repo has had no CI agent since 2026-09-19** (SOW-18). ZEO-RT's reliability ledger (SOW-12) missed it, because it covered only the two controllers.
  - The canary worker (agent 1) blocked on `ci.worker_provider_http_401` at 09-17 22:23Z. Its claim was reconciled at 09-19 00:07Z, and it was never restarted. Its plist still carries `KeepAlive {SuccessfulExit: false}`.
  - Its venue VM, `colima-wp-linux-canary`, now belongs to the DuckTyper worker (agent 2). Admission allows one owner per venue, so a restarted agent 1 would be refused.
  - org-zeroemployeeorg PRs #726, #727 and #731 have waited on `ci/woodpecker/pr/owned-corpus-governance-v7` since 09-22. The last merges there were #709–711, on 09-14.
- **DuckTyper PRs #189, #190, #192 and #193 are refused on capacity** (SOW-18).
  - The store holds 7 full source copies of about 482 MB each (3.30 GiB), against a 4 GiB cap with 1 GiB reserved.
  - The running binary is re-pin 1's, which predates #144's retention and thin sources.
- **Amendment 3's eviction was overtaken before it was sent** (org records 9895ef01, org#730).
  - The DuckTyper seat's capacity archival #3, at about 19:56Z, under its own standing permission (DuckTyper amendment 1, A8), had already moved the same five requests. The store went from 3.38 GB to 0.97 GB.
  - `ducktyper-evict-v1.sh` names its five targets by id. Its dry runs found none of them in the store, and it moved nothing.
  - By 21:35 BST the store was full again: 7 requests, 3.15 GiB. Six are superseded: the old heads of #189, #190, #192 and #193, and two requests for the previous `main`. The seat's combined PR, ducktyper#194, is refused on capacity.
  - **So refusals recur with every new head until re-pin 2's retention is live.** A one-time eviction cannot cover a recurring cause.
- **The org repo's required check is not the Woodpecker context** (SOW-20; evidence `projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-20/org-required-check.txt`).
  - `main`'s ruleset 21196718 requires `ci/zeo/org`, from app 4796237 (zeo-delivery), strict, with no bypass actors.
  - Its only publisher is the 20260914 org-repo server, `org.zeroemployee.zeo.ci.server.org.20260914`. It is not running. It has been held on `github_app.provider_unavailable` since 09-16T15:16, and the last `ci/zeo/org` anywhere was posted on `main` at 09-16T14:15Z.
  - Revived, it would still refuse the whole queue:
    - its plan pins `agent_id: 1` (retired);
    - its plan pins the old workflow's `configuration_sha256` (`cd27dac7…`);
    - its publisher policy admits only author `profrod-principal`, reviewer `profrod-sparring`, prefix `principal/`, and the paths `.woodpecker/**` and `projects/zero-employee/**`.
  - The queue's PRs are all by `matorclawson`, on `master/`, `codex/` and `zeo-rt/`.
  - The pipeline move, org#733, ran green on agent 4 at 20:37:26Z. That was the first green run of that check since 09-14, but it is not the check that gates a merge.
- **zero-employee #149 (`48ca68e9`)** brings #148's signed-log binding to R-31b's definition: a reused build is re-bound to its request's log; only thin arm64 is accepted; both digests are recorded; the tests flip every byte and accept a genuine re-signature. zeoci passed.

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
  - **Before a swap,** the new bytes must pass `codesign -v -R=<pinned requirement>` and be bound to the signed build log. The pinned requirement is policy, installed by the operator.
  - **What "bound to the build log" means.** A signed binary cannot carry the log's digest, so the binding is defined as follows, and nothing looser satisfies it:
    1. The log-proven build's digest matches the signed build log.
    2. With the signature removed from both, the signed copy is byte-identical to the log-proven build except for one field: the `vmsize` of the `__LINKEDIT` segment command.
    3. That field is located by parsing the Mach-O load commands, never by a fixed byte offset. Any other difference, including a difference in length, refuses the deploy. Only thin arm64 binaries are accepted.
    4. The deploy record carries both digests, the log-proven build's and the signed copy's.
    5. Tests prove it both ways: a one-byte change anywhere else is refused, and a genuine re-signature is accepted.

    If #148's comparison is not implemented this way, a follow-up PR makes it so before re-pin 2.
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
- **Until re-pin 2 makes retention live, DuckTyper's store is kept under the DuckTyper seat's own standing archival permission** (DuckTyper amendment 1, A8). It needs no go-ahead from the operator each time.
  - It is DuckTyper's store, so DuckTyper's stream acts on it (R-9); ZEO-RT does not.
  - **Trigger:** a `ci.server_source_capacity_refused` on a current head.
  - **Targets:** only requests that no current candidate references, by request id and by head. The live requests for current `main` and for every open PR's current head always stay.
  - **Procedure:** move and never delete; hash every moved file before and after; log each move; no open files; nothing belonging to an in-flight pipeline.
  - **Record:** each archival is filed in the seat's records after the fact, with its manifest.
  - `ducktyper-evict-v1.sh` is retired. Its targets were fixed at 19:45Z and are gone. The seat's dry runs, filed with archival #3's manifest, are the record that amendment 3's one-time eviction is discharged. ZEO-RT writes no further eviction scripts for DuckTyper.
  - **This ends with re-pin 2.** From then on, eviction is the runtime's alone, and the seat's permission lapses for this store.

**R-31d: reaching the operator.**

- **Notifications go out for:**
  - a credentials hold;
  - two failed deploys of one commit;
  - a quota that eviction cannot satisfy;
  - more than three supervisor restarts of one job in an hour;
  - a rollback that does not restore health;
  - a deploy waiting on a slot's first privacy grant;
  - a credential, the signing identity, or publisher or App authority expiring within 14 days, and again within 3 days;
  - a repo whose required CI context has no live agent that accepts it.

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

Nothing else waits on the operator. Any new human dependency found is a finding against this ruling, and its fix is owed. **Open findings with fixes owed, as of amendment 5:**

- The org venue disk is attached by hand after a reboot. Attaching it at login is owed.
- The stale launchd label `org.zeroemployee.zeo.ci.server.org.20260914` is still loaded, with `RunAtLoad`. Its bootout is part of re-pin 2, run by the operator; its plist is moved to an archive directory, not deleted.
- **The org repo's CI (SOW-18) is ruled here: option A.** The `owned-corpus-governance-v7` pipeline moves to the existing org venue, and no new venue is created (R-20).
  1. **First, ZEO-RT confirms that the org worker (agent 4) will accept the pipeline's full label set,** `repo` as well as `pool`. If agent 4's policy excludes the org repo, widening it is a policy change (R-31e item 4): ZEO-RT prepares it, and the operator installs it.
  2. ZEO-RT opens one PR in org-zeroemployeeorg, from its own branch, changing only `pool: zeo-canary-20260914` to `pool: zeo-org-20260920` in `.woodpecker/owned-corpus-governance-v7.yml`. Done: org#733, green on agent 4.
  3. **Amendment 3 was wrong that this was enough.** The check that gates a merge is `ci/zeo/org`, and nothing can post it. So option A is completed in re-pin 2 by **a replacement org-repo server** (option A of SOW-20). The ruleset does not change (R-30).
     - Its plan is 20260914's template, except `agent_id: 4` and the moved workflow's `configuration_sha256` (`735e9d29…`, #733's).
     - **Its publisher policy is new, and it is the operator's act** (R-31e item 4). The elders recommend, and the operator authorizes by name in his message to ZEO-RT:
       - authors: `matorclawson`, `rodriveracom`;
       - required reviewer: `rodriveracom`;
       - branch prefixes: `master/`, `codex/`, `zeo-rt/`, `zeo-ledger/`, `records/`;
       - paths: all (`**`). The review requirement is the control; path limits add nothing when the operator reviews every PR.
     - It runs from a sixth signed slot, which replaces the 20260914 label, and it gets its first privacy grant at the screen if its root is on an external volume.
  4. Once it is live, #733 gets its `ci/zeo/org`, and ZEO-LEDGER merges it on the operator's approval. ZEO-LEDGER then brings `main` into the other PRs the operator marks, so that each runs the moved workflow.
  - **Until re-pin 2, no org-repo PR can merge.** That is accepted: the queue has waited since 09-19, and one more day costs less than widening delivery authority in a hurry. ZEO-LEDGER's queue list is read-only and does not wait.
  5. The added load on the org venue is recorded in ZEO-RT's next SOW. If it delays zero-employee's own CI measurably, that is a new finding, not a reason to reopen option B now.
- **The canary worker (agent 1) is retired, not revived.** Its job is booted out in re-pin 2 and its plist moved to an archive directory, like the 20260914 label. Its venue stays DuckTyper's.
- **A CI that silently has no agent is a human dependency** (nobody noticed for four days). The supervisor's scope grows to cover it: every repo whose ruleset requires a CI context must have a live agent that accepts that context's labels, and a repo without one is notified under R-31d. This goes into the PR after #148, with the expiry notifications.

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
4. **The #147 audit: done** (SOW-16). The swap was already an atomic rename of verified bytes; the grant record was missing. **#148 added it**, along with verified rollback, the plist re-check, the signed-log binding and the supervisor as the fifth switched job. It merged at 19:47:19Z; zero-employee `main` is `a53c7767` (SOW-17, SOW-18).
5. **Done or in hand, independent of re-pin 2:**
   - the pipeline move, org#733, green on agent 4 and approved;
   - DuckTyper's store kept by the seat's standing archival until re-pin 2 (R-31c);
   - the binding follow-up, zero-employee #149, awaiting the operator's approval. Re-pin 2 builds from its merge.
6. **Re-pin 2, manual: the last one.** Built from #149's merge. It contains:
   - six signed slots: zero-employee worker, zero-employee controller, DuckTyper worker, DuckTyper server, supervisor, and the replacement org-repo server with the publisher policy the operator authorized;
   - deploy-watch;
   - the org policy v2, with `self_deploy: true`;
   - `zeo ci deploy record-grants` after each first grant;
   - the bootout of the stale 20260914 label and of the canary worker (agent 1), with both plists archived and not deleted.

   The operator runs it **when he is at matormini's screen,** because he gives the first privacy grants there: for the DuckTyper server's slot, the supervisor's, the org-repo server's if its root is external, and any other slot the package names. ZEO-RT has it ready and waits for him; it does not ask him to do it remotely.
7. From then on, every approved and merged runtime change deploys itself, and the operator hears only what R-31d lists.
8. **R-32 wave 2 starts only with re-pin 2 live and 48 hours with no outage that waited on the operator** (R-32c).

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
- **Amendment 3 (same day), answering ZEO-RT's four open questions of 19:55Z:**
  - **Signed-log binding: acknowledged, and defined** in R-31b. Stripped signed equals stripped log-proven, except `__LINKEDIT` `vmsize`, located by parsing the Mach-O load commands; both digests are recorded; tests cover both directions.
  - **The org repo's CI: option A.** The governance pipeline moves to the org venue, after agent 4's label acceptance is confirmed. No new venue. The canary worker is retired in re-pin 2.
  - **DuckTyper's interim eviction:** run once by the DuckTyper stream on the operator's go-ahead; the last one before re-pin 2.
  - **Re-pin 2's contents confirmed,** with agent 1's retirement added. It is run with the operator at the screen.
  - **Adds:**
    - the bytes of SOW-16 and SOW-18;
    - #148 in the execution order;
    - a new notification: a required CI context with no live agent. The supervisor's scope grows to cover it, in the PR after #148.
- **Amendment 4 (same day), correcting R-31c:**
  - Amendment 3's one-time eviction was stale when written. The seat's archival #3 had already done it, and the script's dry runs found nothing to move.
  - The store refilled from superseded heads within the hour, so the cause recurs until re-pin 2.
  - Until then, the seat keeps its store under its own standing permission, with the targets and procedure written in R-31c, and reports after each archival.
  - `ducktyper-evict-v1.sh` is retired.
  - **The elders' error:** amendment 3 ruled on the store as ZEO-RT saw it at 19:45Z, without checking the DuckTyper seat's newer reports. A ruling about another stream's data reads that stream's latest record first.
- **Amendment 5 (same day), answering ZEO-RT SOW-20:**
  - The org repo's required check is `ci/zeo/org`, not the Woodpecker context, and its only publisher is dead and would refuse the queue anyway. Option A is completed by a replacement org-repo server in re-pin 2, as a sixth slot, with a new publisher policy that the operator authorizes by name. The ruleset is unchanged.
  - Until re-pin 2, no org-repo PR can merge, and that wait is accepted.
  - #149 is added; re-pin 2 builds from its merge.
  - **The elders' error:** amendment 3 said "the required context name does not change" without reading the ruleset. A ruling about a gate reads the ruleset that defines the gate.