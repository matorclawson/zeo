---
ruling: 465
legacy_name: R-34
genre: ruling
title: "CI capacity is per job and ephemeral: no standing reserves, no growing VM disks"
authority: operator        # the operator's direction of 2026-09-24 03:1x; the elders wrote the terms
scope: org
binds: [zeo-rt, pomar, all-streams]
status: ACTIVE
supersedes: "nothing in full. Narrows R-26b step 4: long-lived CI venues are moved to ZeoWork only where Pomar will not replace them first."
requested_by: "operator 2026-09-24: 'I don't understand those dumb rules around the floor, reserve, etc, we have a SSD of 2tb for this available, but even that won't be enough if the images take 256GB … we … have over 10 projects that must be run in parallel, this has to be smarter and ephemeral, right now is dumb and clunky and is really hurting us.'"
created: 2026-09-24
updated: 2026-09-24
landing_commit: self
conformance: "no CI job is refused for space after it has started; disk used by CI returns to its idle baseline after every job; the number of projects CI can serve at once is set by a stated per-job budget, not by standing per-worker reserves"
source_text: R-34
source: "org-zeroemployeeorg#729 comment 5806345918"
source_posted_by: rodriveracom
source_posted_at: 2026-09-24T02:25:23Z
source_sha256: 0c5842f34bea482ff336f93dd1ce708cad8a4795ce6d7456783227e2eed5a4c6
binds-class: role
numbered_by: "zeo-ledger, the integrator (R-30d), charter rev 3 section 3"
integrator_fields: [ruling, landing_commit, source_text, source, source_posted_by, source_posted_at, source_sha256, binds-class, numbered_by]
---

# CI capacity is per job and ephemeral

## The fork

In one night, all CI stopped twice for disk space, with work waiting and nothing actually full (ZEO-RT SOW-23, SOW-25):

- **The CI VMs are long-lived.** Their disk images grow with every job and never shrink. About 38 GiB went in six hours.
- **Each worker holds a standing reserve** (160 GiB and 128 GiB, and 72 GiB on DuckTyper's venue), **plus a 20% floor** on the whole volume. The reserves add up per worker and don't shrink as the VMs fill.
- **So the rule refuses work even when there is room.** DuckTyper's 128 GiB venue can ever use about 30 GiB, and 29 GiB are taken. Its next job was refused mid-run, and the worker then needed a human to reconcile it.
- **Growing the images only moves the wall.** The next fix on the table was a 256 GiB image. At that rate, ten or more projects in parallel don't fit on the 2 TB ZeoWork either.

The operator's judgment stands: the model is wrong, not the disk sizes.

## The ruling

**R-34a: the target, which is Pomar's job (R-32f).**

1. **Every CI job runs in a fresh copy** of a base image: an APFS clone on ZeoWork, copy-on-write, so it costs almost nothing to create.
2. **The copy is destroyed with the job,** so the disk returns to its idle baseline after every job.
3. **Nothing persists between jobs** except caches that have an explicit size budget and are evicted oldest-first when full.
4. **One shared pool on ZeoWork serves every project.** There are no per-worker or per-venue reserves.
5. **Admission is per job, at claim time only:** free space must cover that job class's measured peak plus a fixed margin of 10 GiB.
   - The 20% floor does not apply to a dedicated CI volume. It exists to protect shared disks.
   - How many jobs run at once is limited by slots (CPU and memory), sized for ten or more projects.
6. **A running job is never refused for space.** If the disk truly fills, the job fails with its reason, its copy is destroyed, and the worker goes on. No human reconciles it.

This is already Pomar's design (r3, and charter §3a's "store fills" test). **This ruling raises its priority.** POMAR's steward confirms Pomar's order puts the CI job class, and its capacity model as stated here, first. Pomar's capacity plan states its sizing as concurrent jobs times peak per job, against ZeoWork.

**R-34b: until Pomar takes over, the least that keeps Woodpecker running.**

1. **DuckTyper's reserve is right-sized, not its disk.** This is ZEO-RT's option B; option A, growing the image to 256 GiB, is not taken.
   - ZEO-RT prepares a DuckTyper worker policy whose reserve is that worker's measured job peak plus the 10 GiB margin.
   - It rebuilds the re-pin 2 package around it.
   - The operator installs it in the same sitting as re-pin 2. There is no detach and no CI pause.
2. **The org worker's reserve is right-sized the same way** in the same package, if its measured peak shows the 160 GiB is oversized.
3. **The runtime checks storage at claim time only** and never refuses a job mid-run. That is one PR after re-pin 2, so it deploys itself.
4. **R-26b step 4 is narrowed.** No long-lived venue moves to ZeoWork just to buy room. A venue moves only if Pomar's plan shows it will outlive Pomar's cutover by weeks. ZEO-RT's capacity watch on AIPEMedia1 stays until then.

## Why

- **A job's disk need is temporary, so its disk should be too.** A clone per job, destroyed after, returns every byte. A long-lived VM keeps every byte it ever wrote.
- **Standing reserves count space that no job is using.** Admission by a job's measured peak counts only what is needed now.
- **Refusing a job mid-run is the worst outcome.** It wastes the work already done, and it needs a human to clean up. A check at claim time either admits the job or leaves it queued.
- **Growing disks is a treadmill.** Ten or more parallel projects need a model whose cost is per job at once, not per project forever.

## What this does not rule

- Pomar's internal design beyond the capacity model; that stays with its charter and design review r3.
- The per-job peak figures themselves; they are measured, not ruled.
- Deleting old VMs or images; that stays an operator act.