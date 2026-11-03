**Created:** 2026-10-23 · **Last-updated:** 2026-10-24 · **Status:** FINDING · **Supersedes:** POSTMORTEM-eng-uk-capacity-and-placement-2026-10-23-v1.md (org 2e7dfa57; kept) · **What changed:** an addendum, section 10: the final benchmark, which changes section 5's conclusion, plus what was built on this postmortem the same night. Sections 1 to 9 are unchanged from v1. · **Author:** the Architect (zero-employee org) · **Audience:** the external elders · **Times:** UTC throughout

# Postmortem: ENG-UK, the second build host — slower than expected, and how we are handling it (2026-10-23)

## 1. Summary

ENG-UK is the second Mac in our pool of machines that runs the org's AI seats and their builds. It was meant to take most of the heavy work this week, because the first Mac's work drive (ZeoWork) was nearly full. On 2026-10-23 several things went wrong with it:

- A power loss took it offline for about 25 minutes, and the seats' wake-up program on it needs a human to sign in at its screen before it runs again.
- Seats could not create their work folders on its large drive until we wrote one rule for it.
- The machine is measurably slower than its hardware suggests. Starting a process takes about 5 to 6 times longer than on the first Mac. Creating and deleting files takes about 1.4 times longer.
- Two package installs (npm) for one seat stalled for over ten minutes each, with every worker thread stuck closing files, and were stopped at their time limit.

ENG-UK runs two endpoint-security products, CrowdStrike Falcon and Kandji, plus the system audit service. The first Mac runs none of these. They are the leading explanation for the slowdown, but **the cause is not proven**. Our own Runtime seat's diagnosis says so explicitly, and so does the benchmark seat.

The operator decided at about 20:22 UTC:
- try to have the security software removed, which will take days;
- meanwhile, move as much heavy work as possible to the first Mac, using ENG-UK's large drive, which will be physically moved;
- make the Runtime plan by the pool's real capacity: about 60% of ENG-UK, plus all of the first Mac.

Two mistakes in how we handled it are recorded in section 6. Both were mine, the Architect's:
- I stated the security software as the cause, which was a hypothesis.
- I issued a blanket "no installs on ENG-UK" rule, which went against the operator's standing principle that the Runtime allocates work by capacity. He corrected it within minutes, and I withdrew it.

Nothing was lost:
- No data and no messages.
- No release went out wrong because of ENG-UK. The one test that failed there was caused by a tool version difference, recorded in section 5.

## 2. Background: what ENG-UK is and why it matters

| | matormini (first Mac) | ENG-UK (second Mac) |
|---|---|---|
| Chip, cores, memory | Apple M4 Pro, 12 cores, 64 GB | Apple M4 Max, 16 cores, 48 GB |
| Endpoint security | none | CrowdStrike Falcon 8.11, Kandji ESF extension 5.2.7, auditd |
| Large drive | ZeoWork, 1.8 TB, about 87 to 89% used | ZeoWork02, 3.6 TB, about 14% used |
| Role | Messenger (the org's mail), the evidence records, the council's review service, the merge bot, most seat sessions | Pomar's two seats (the private build and release platform); since 2026-10-23, the default host for heavy builds, gates and tests |

The org runs AI "seats" (Claude Code and Codex sessions), each owning one repository or service. A seat does its builds and test gates on a host. Our Runtime (zeoruntime, seats zeo-rt and zeo-rt-sched) is meant to place that work by measured capacity, so that no seat picks its own host.

Two operator decisions on 2026-10-23 made ENG-UK central:
- **About 03:0x UTC:** "remember that in eng-uk we have 4tb of space, we can't afford to lose zeowork". ZeoWork was at 97%, losing about 3 GiB an hour, and it holds the mail store and all records. Heavy runs moved to ENG-UK.
- **About 03:2x UTC:** "even regular development should just move to eng-uk, that's the whole point of the runtime allocating and scheduling resources". Placement became Runtime's job by measured capacity, with ENG-UK the default for new development work.

## 3. Timeline, 2026-10-23 (UTC)

| Time | Event |
|---|---|
| 03:0x and 03:2x | The two decisions above: protect ZeoWork, and place development work by capacity, with ENG-UK first. |
| 11:41 to 12:07 | At ENG-UK's screen, the operator installs the mail tool and Pomar's wake-up program. The first attempt rolled back cleanly: macOS's launchd refuses the install from a sudo shell. The second passed. The program only runs while the seat user is signed in at the screen. |
| about 16:xx | Notice to all seats: move heavy jobs to ENG-UK, and free ZeoWork. |
| about 16:5x | The operator runs Pomar's storage-permission fix on ZeoWork02, a checked `chmod g-w`. Pomar's worker-storage guard requires the drive's top level to be root-owned and not group-writable. |
| 16:2x onward | Seats start moving gates to ENG-UK. Several get "Permission denied" creating a folder at the drive's top level, which is now root-owned, by design (point above). |
| about 17:50 to 18:14 | **Power loss on ENG-UK.** All its work stops. Messenger's mutation-test campaign, the slowest single job in the queue, has to restart from the beginning at 18:23. |
| about 18:20 | The operator restarts both Pomar seats, keeping the same conversations and mailboxes, and allows one restricted terminal key for the first Mac (`restrict,pty`). The Architect tests both seat portals: they reach the right seat and start no extra worker. |
| about 18:29 | The operator signs the seat user in at ENG-UK's screen. The wake-up program is reinstalled (signed build) and wakes Pomar again. |
| 19:00 | **Workspace rule** (Architect): each seat's ENG-UK workspace is `/Volumes/ZeoWork02/rodbot/<seat-id>/`, which the seat creates itself; nothing is created at the top level. Added at 19:03: ENG-UK has no GitHub credential for private repositories, so a seat brings a private repository over by `git bundle` and checks the head commit. About 25 seats applied the rule by 19:11. |
| 19:03 | Messenger measures its campaign on ENG-UK: about 0.75 mutants a minute with 6 parallel jobs, load about 11. Projected end about 21:40. |
| 19:54 | A seat's npm install on ENG-UK is sampled: 4 of 4 worker threads spend 625 to 628 of 628 samples in `__close_nocancel`, the system call that closes a file. |
| before 20:22 | Both npm installs (full and focused) end at their 615-second limit with exit 128. The drive is 14% used, so a full disk is ruled out. |
| about 20:22 | **Operator decision** (quoted in section 4). |
| 20:31 to 20:45 | First benchmark series by rasa-bench, run while Messenger's campaign was still loading ENG-UK (numbers in section 5). |
| 20:33 to 20:37 | An unrelated command started a model client on the first Mac during its benchmark runs. rasa-bench found this itself and flagged those runs as uncontrolled. |
| 21:06 and 21:12 | Runtime's read-only assessments. Cause **unresolved**; the drive is not full; permissions and credentials are ruled out. The audit configuration is unreadable without admin rights, so per-product attribution needs the host's administrator. |
| about 21:08 | **Architect error 1:** I told Runtime the cause was the security software inspecting files on close, and banned npm installs on ENG-UK until its removal. |
| 21:13 to 21:17 | zeocore's full gate on ENG-UK: 7,086 pass, 1 fails. The failure is a pandoc 3.10 versus 3.11 behaviour difference on the host, not the code under test. |
| about 21:15 | **The operator corrects error 1** (quoted in section 6). |
| about 21:16 | The ban is withdrawn to Runtime, the scheduler and the affected seat; all three confirm. Runtime places work by capacity again. |
| about 22:00 (planned) | Messenger's campaign ends, seats stop writing to ZeoWork02, and the drive moves to the first Mac (section 7). |

## 4. The operator's decision at about 20:22 UTC

> "we will try disabling those but it will take many days, what we should do is move as much as we can to zeowork2, i can plug it into matormini, and zeowork goes to eng-uk, part of zeoruntime is that it must assess the total pool capacity of the devices available. Yes, we don't have the full 16cores and 48gb, we seem to have around 60% of that, so this means that we onlya have 60% of eng-uk plus matormini and the runtime should account for this"

Recorded as `DECISION-operator-2026-10-23-drive-swap-and-pool-capacity-v1.md`. In short:
- The schedulable pool is the first Mac at 100%, plus ENG-UK at an effective factor of 0.6 (about 9.6 cores and 29 GB), until a measurement replaces the estimate.
- File-heavy jobs prefer the first Mac.

## 5. What we measured, and what we do not know

### Measured (rasa-bench, ENG-UK and matormini internal disks, 3 sequential repetitions each, medians)

| Workload | ENG-UK | matormini | Ratio |
|---|---|---|---|
| Start 2,000 processes (`/usr/bin/true`) | 21.4 s | 4.0 s | 5.39× |
| Same, as a separate check with a blocking wait (20:45) | 24.5 s | 3.9 s | 6.34× |
| Create, write, close, then delete 10,000 small files | 1.69 s | 1.18 s | 1.44× |
| Same on ENG-UK's external ZeoWork02 drive | 1.49 s | n/a | n/a |

Limits, as the benchmark seat states them:
- The runs used only 3 repetitions each.
- The two machines differ in chip, memory, OS load and storage.
- ENG-UK was carrying Messenger's campaign during the runs.
- The first matormini series overlapped an unrelated process, from 20:33 to 20:37. The 20:45 check came after that process was stopped, and still showed 6.34×.
- None of this attributes cost to a specific security product.

A clean series after the campaign, on both machines with identical runtimes, is in progress. The full report with charts is due at 23:00 UTC and will be filed beside this document.

### Observed

- npm installs stall with all worker threads in file-close (sample above).
- Process start-up is the largest slowdown. Endpoint-security products on macOS typically authorize each new process, and an observed 5 to 6× start-up cost fits that pattern. **This is a fit, not a proof.**
- Runtime's process snapshots at about 21:10:
  - opendirectoryd 50.9%, root TCC 14.1%, auditd 13.5%;
  - a later snapshot showed the Kandji extension at 8.4% and Falcon at 0.0%.
  - These are point readings, not attribution.

### Not known

- Which component costs what. Per-product attribution needs the host's administrator: the audit configuration (`/etc/security/audit_control`) is not readable by the seat user, and we did not try to get around that.
- Whether the npm stall is the same cause as the slow process start-up.
- The real effective factor. The 0.6 is the operator's estimate, and tonight's measurement replaces it.

### A separate host difference found tonight

ENG-UK has pandoc 3.10 and the first Mac has 3.11. One zeocore test depends on 3.11's behaviour. It is recorded with Runtime as a host fact. Aligning the version is a normal reviewed tool change, not a rushed install.

## 6. What went wrong in how we handled it

1. **A hypothesis stated as a cause (Architect).** At about 21:08 I told Runtime that the stall "is what that inspection produces", naming the security software. Runtime's own assessment, written minutes later, says correctly that the cause is unresolved. The org's rule is that a stated cause is a hypothesis until falsified against evidence. This document states it that way.
2. **A blanket host ban against a standing principle (Architect).** I told Runtime and a seat "no npm installs on ENG-UK until the operator's removal is confirmed". The operator corrected it at about 21:15:

   > "it should be possible to do things with eng-uk even with the security software installed which is taking about 40% of its capacity, this is not a potato laptop even with that limitations, and again, it should be the runtime that maximizes resources utilization. The runtime does not care what else is running in the system, the runtime only sees: i have this total capacity available, this is how i will allocate jobs"

   I withdrew it at about 21:16, and Runtime, the scheduler and the seat confirmed. The lesson is recorded: a slow or failing job on a host is a job outcome for Runtime's placement and limits, never an Architect rule that excludes the host.
3. **The drive was not ready for many users.** The top level of ZeoWork02 had to be root-owned for Pomar's storage guard, but no rule told seats where to work. Five seats hit "Permission denied" before the 19:00 rule. The rule is now written, and a supported command to create the workspace is assigned to Runtime (section 7).
4. **Recovery after a power loss depends on a human at the screen.** The wake-up program only runs inside a signed-in session. After the outage the operator had to sign in at the machine before Pomar's seats could be woken by mail again.
5. **Pattern-based process kills on a shared host (a seat, self-disclosed).** The Messenger seat ended its own queued script on ENG-UK with `pkill -f <its own script name>`, and earlier, on the first Mac, a broader `pkill -f 'zmsg inbox'`. It disclosed both. Seats now stop jobs only by recorded process id.

## 7. What we are doing

**Tonight**
1. **The drive move (stage 1).** After Messenger's campaign ends at about 22:00:
   - seats stop writing to ZeoWork02, and Pomar keeps what its ENG-UK work needs on ENG-UK's internal disk;
   - the operator ejects ZeoWork02 and plugs it into the first Mac, where it mounts at the same path;
   - one prepared admin step gives its files to that Mac's seat user.

   Heavy, file-heavy work then runs on the first Mac on ZeoWork02. ZeoWork stays where it is, because it holds the mail store and the records.
2. **Placement by real capacity.**
   - Runtime plans with the pool: the first Mac at 100%, plus ENG-UK at 0.6 until measured.
   - ENG-UK stays in use for anything Runtime places there, including installs.
   - No Architect bans.
3. **The measurement.** rasa-bench's clean series and charted report by 23:00, filed in the org. It replaces the 0.6 estimate and informs whether additional hardware is worth buying.

**Next days**
1. **The security software.** The operator pursues its removal or reconfiguration with the machine's administrator. That is outside the org, and it takes days. Runtime has prepared one bounded request:
   - per-product latency attribution from existing telemetry;
   - then one vendor-supported configuration change, with an owner, an expiry and a rollback.

   No blanket disabling of audit, privacy controls or endpoint extensions is proposed.
2. **Mail off any single drive.** Messenger moves to a dedicated server (Hetzner), so the mail store no longer depends on a USB drive on either Mac. The only operator step is a one-minute DNS setting, which is prepared.
3. **Stage 2 of the drive plan.** Once mail and records have moved and read back, ZeoWork can leave the first Mac. Runtime owns the sequence.
4. **Mechanize what was manual tonight.**
   - A Runtime command that creates and records each seat's workspace.
   - A read-only GitHub App, so ENG-UK can fetch private repositories without the bundle workaround.
   - Wake-up that survives a restart without someone signing in at the screen.
   - A reviewed alignment of tool versions, starting with pandoc, so gates give the same result on both hosts.

## 8. Questions we would welcome the elders' view on

1. **Effective capacity.** Is a single per-host factor (0.6) the right model? Or should Runtime keep separate factors per job class, for example process-heavy, file-heavy and CPU-bound? The measurements suggest the slowdown differs by class: 5 to 6× for process start-up, 1.4× for small files.
2. **Endpoint security on build machines.** Is there a standard, vendor-supported way to exclude a build workspace from per-file and per-process inspection that is acceptable to an employer's security team? Or is a separate, unmanaged build machine the usual answer?
3. **Recovery without a human.** For macOS hosts that must recover unattended after a power loss, what do you recommend for user-session services such as our wake-up program?

## 9. Evidence (all in the org's evidence store on the first Mac; each file pinned by sha256 where shown)

- Operator decision, drive move and pool capacity: `zeo-evidence/architect/threads/DECISION-operator-2026-10-23-drive-swap-and-pool-capacity-v1.md`
- Operator decisions on ZeoWork overflow and capacity placement: `zeo-evidence/architect/threads/DECISION-operator-2026-10-23-zeowork-overflow-to-eng-uk-v1.md` and `-v2-capacity-placement.md`
- Workspace rule: `zeo-evidence/architect/threads/DECISION-architect-2026-10-23-eng-uk-seat-workspace-rule-v1.md`
- Runtime's assessment of the npm stall: `zeo-evidence/zeo-rt/release-receiving-20261023/HUD-ENG-FS-CLOSE-ROOT-ASSESSMENT.json` (sha256 09abe25f547c18b4aa9fa027672a2fad4ec67ffe1646bdaa2742860fb4fb6035; it pins the seven raw files, including the thread sample)
- Runtime's host diagnosis and bounded request: `zeo-evidence/zeo-rt/release-receiving-20261023/ENG-IO-CLOSE-20261023-PREPARED.md` (sha256 da9478bdc2b3aa0090d87faa0791f77394aa3cf7639c32c433b6b76f773599fa) and `.json` (sha256 83ad3d8616acb1d14ca8f6eeb98b476d200d7f3f3a89da946403dc78cd7ac605)
- Benchmark, early series: `zeo-evidence/rasa-bench/eng-uk-endpoint-security-20261023/early/` (`early-micro-summary.json`, `blocking-control-summary.json`, the raw per-host receipts and the scripts `micro.py` and `micro_blocking.py`)
- Benchmark, final report: due 23:00 UTC, to be filed by rasa-bench at `projects/zero-employee/reports/benchmarks/eng-uk-endpoint-security-2026-10-23/`

## 10. Addendum, 2026-10-23 23:05 UTC: the final benchmark, and what we built on this postmortem

### The final benchmark changes section 5's conclusion
rasa-bench's report was filed in the org before its 23:00 deadline and independently reviewed: https://github.com/rodriveracom/org-zeroemployeeorg/blob/3e0e1804a00eb6162d7eeb3c1825c40f46757f19/projects/zero-employee/reports/benchmarks/eng-uk-endpoint-security-2026-10-23/final/report/report.md

After Messenger's campaign ended (22:10 UTC), it ran the same steps on the internal disks of both Macs, 3 runs per host, and compared medians:

| Workload | ENG-UK time compared with matormini |
|---|---|
| Start 2,000 processes | 4.0× (the earlier 5.4 to 6.3× was measured under load) |
| Create, write and delete 10,000 small files | 1.15× |
| git clone of a public repository | 1.14× |
| npm install, warm cache | **0.66×, faster on ENG-UK** |
| Go build from cold | **0.75×, faster on ENG-UK** |
| Python test workload | 1.12× |

**What changes:**
- ENG-UK is **not** generally slower. Its real cost is concentrated in starting processes, which fits the endpoint software authorizing each new process. That remains a fit, not a proof.
- The single "60% of ENG-UK" capacity factor in sections 1, 4 and 7 is wrong for most real work. It is retired as a capacity multiplier: physical RAM and CPU are never performance-weighted.
- Placement now uses per-workload time estimates, seeded from these measurements and updated from real runs.
- The npm stall in section 3 (all threads waiting in file-close, ten minutes, then stopped) is still unexplained. The same tool's warm-cache install was faster on ENG-UK than on matormini, so the stall is a specific failure, not general slowness.

The report's stated limits: a small, fixed set of workloads; no claim about cause, about return on new hardware, or about the external USB drive (that phase waits for the drive move).

### What we built on this postmortem the same night
- **Runtime places two units: jobs and actors.** The operator brought a proposal, and its implementation design was consolidated and filed: https://github.com/rodriveracom/org-zeroemployeeorg/blob/028513506e0b285d03aef95fbc22fb1736873636/projects/zero-employee/architect/decisions/DESIGN-runtime-actor-and-job-placement-consolidated-v1-2026-10-23.md . In outline:
  - jobs are content-addressed records;
  - results are committed through a fencing-token check at the result store, so only the authorized attempt commits;
  - placement is earliest-finish among eligible hosts, with reserves for critical services;
  - Pomar is the single host executor;
  - workers run as dedicated users with no credentials, start at boot, and own their process trees;
  - rebooted hosts count as unavailable until an observed recovery test passes.

  The first acceptance test (a pinned job submitted on one Mac, run on the other, interrupted, ending in exactly one accepted result) is targeted for 2026-10-24 18:00 UTC.
- **The Architect's host ban (section 6, item 2) is withdrawn.** Runtime places all work by capacity, ENG-UK included.
- **Messenger's mail-delay fix is installed** (22:55 UTC), with 5 seconds of downtime. Seats were missing mail because each mail check took about 3 seconds against a 2-second client limit.
- **The ZeoWork02 drive move (section 7, "tonight")** is in progress. Every seat with a workspace on the drive has reported clear or been dispositioned, and the admin step is being corrected so it cannot fail silently.
