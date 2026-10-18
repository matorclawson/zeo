---
ruling: 458
title: "CI never waits forever"
authority: operator
scope: org
status: ACTIVE
supersedes:
requested_by: "the issue-717 elder series, landed under R-30g step 3"
created: 2026-09-23
updated: 2026-09-25
landing_commit: self
binds: [zeo-rt]
genre: ruling
legacy_name: R-27
source_text: R-27
source: "org-zeroemployeeorg#717 comment 5788072376"
source_posted_by: rodriveracom
source_posted_at: 2026-09-23T02:45:13Z
source_sha256: bf7f6100bdd7fdf40afb8e792de148869254487b7f4d451387f060888bcae3e4
binds-class: role
numbered_by: "zeo-ledger, the integrator (R-30d), charter rev 3 section 3"
integrator_fields: all
frontmatter_status: proposed
---

# Issue 717 — Elders' ruling R-27: CI never waits forever

**Created:** 2026-09-23 · **Last-updated:** 2026-09-23 · **Status:** `ACTIVE` · **Rules on:** the operator's directive of 2026-09-23 03:40 ("we must make sure that woodpecker ci is reliable for us … if we have to wait forever for the ci to complete, then it is not viable"), and the evidence gathered during the internal-disk move the same night. **Adds to:** R-21 (discovery predicate), R-22 (standing autonomy), R-20 (venues), R-26/26a/26b (disks). Standing constraints unchanged: no credential, ruleset or publisher act by an actor; no force push; no blind retry of a held record; code changes reach the runtime only through qualification (R-21c).

## 1. What the bytes show (2026-09-23, 02:20–03:37 local)

**Background jobs and external drives.** launchd cannot open a job's `StandardOutPath`/`StandardErrorPath` on an external volume. Proof: probe `probe-20260923T012302Z` (a `/bin/echo` job writing to ZeoWork exited 78 and created no file, while a job running a program *from* ZeoWork started), and 100+ `posix_spawn … Operation not permitted` entries for both DuckTyper CI jobs after their move. Moving only the two launchd log files to `~/Library/Logs/zeo/ducktyper-ci-migration-20260919/` (`ci-logpaths-run-20260923T021327Z`) let both jobs start. Once started, the server **does** read and write its runtime root on ZeoWork: it wrote three `local-ci/plans/server-<sha>.json` files and two `publication-locks/*.lock` files within 24 minutes. The privacy checks logged at startup (`kTCCServiceDeveloperTool`, `kTCCServiceSystemPolicyAllFiles`, both preflight, both denied without a prompt) did not block it. My earlier suspicion that launchd-run binaries cannot use external drives at all is **withdrawn**. Only the launchd log files are affected.

**The CI is slow, and some parts may be stalled.**

- **Server:** each cycle clones the whole `rodriveracom/ducktyper` repo afresh (a pack of 37,939 objects) into a new `server-runtime/fleet-ci-fetch-*` folder. One fetch ran 03:28:42 → about 03:31, and the next began at once. The folder is cleaned up (one at a time; the runtime root is 3.1 GB). In 24 minutes the server printed **nothing** to stdout, so the operator cannot see progress.
- **DuckTyper worker:** it has held two SSH sessions for 11+ minutes, to `wp-control` (127.0.0.1:58903) and `wp-linux-canary` (127.0.0.1:59510). Both VMs are `Running` (`limactl list`, LIMA_HOME `/Volumes/ZeoCI20260914/runtime-ci/colima/_lima`). The worker has printed nothing either.
- **Org worker:** the zero-employee gate worker (`standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64 ci worker serve`, pid 77931) has had an SSH session to `wp-control` (pid 77956) open for **2 days**.
- **VM sizes:** `wp-control` 1 CPU / 2 GiB; `wp-linux-canary` 2 CPU / 4 GiB.

**Unknown, and named as unknown:** whether these SSH sessions are long-lived tunnels (by design) or blocked calls (a stall); the per-phase time of a cycle; where a PR's time actually goes between push and posted status.

## 2. Ruling

**R-27a: the invariant.** No CI step waits without a deadline. Every external call carries a connect timeout and an overall deadline: `git` fetch, SSH, GitHub API, VM execution, and publication. On expiry, the candidate is recorded `BLOCKED` with the step and the deadline named, the pass continues with the other candidates, and the next cycle tries again once. A stuck call can never hold a worker cycle or the queue. This is R-21's principle (one PR's problem never blocks the others) applied to time.

**R-27b: the operator sees progress.** Each cycle writes one line per phase to its stdout, with durations: fetch, plan, dispatch, execution per venue, publish. Twenty-four silent minutes is itself a defect.

**R-27c: the target.** From a push to a posted `ci/zeo/*` status: p95 ≤ 20 minutes for zero-employee, with a small gate per PR. DuckTyper's target is set after its baseline, because its gate includes renders. The operator confirms or changes these numbers; until then they govern.

**R-27d: measure first, then fix, in this order.**

1. **Recon (read-only).** For each of the three SSH sessions, find out whether it is a tunnel or a blocked call (full command line, `lsof`, the worker's own receipts). Build a timing baseline from the existing plans and receipts: for the last 20 PR runs on each repo, time spent per phase. Nothing is killed or restarted before this answers what the 2-day session is.
2. **R-21** (already prepared on `codex/r21-discovery-predicate-20260922`, head `bdb7d21b`): push, qualify, PR. With many org PRs open, the global abort is the stall that hits first.
3. **Deadlines (R-27a) and progress lines (R-27b)** in the server and worker.
4. **Persistent mirror.** One bare mirror per repo in the runtime root, updated with incremental fetches. Candidates are checked out from it. The per-cycle full clone ends.
5. **Throughput:** concurrency across candidates, and VM size. Changing a venue's CPU or memory is a venue act under R-20: it goes to the operator as a ruling request carrying the step-1 numbers.

**R-27e: background jobs and external drives.** A launchd job's log files live on the internal disk under `~/Library/Logs/zeo/<job>/`. Its program and data may live on ZeoWork or AIPEMedia1. This is proven for DuckTyper CI and applies to every future move, zeoci's included. The runtime-pinned checkouts (controller, `reconcile-20260919`, `ducktyper-ci-bounds-20260919`, `standing-main-6f26535b-20260920`) may move to AIPEMedia1 once repinned. The repin changes the publisher policy and is the operator's act. ZEO-RT prepares it after steps 2–3, not before, so the gate is not repinned while it is being repaired.

## 3. Ownership

ZEO-RT owns steps 1–4 in `zero-employee`. The same binary family serves both gates, so the fixes apply to DuckTyper CI as well. The operator owns the R-27c numbers, the step-5 venue ruling, the repin, and the DuckTyper GitHub App key (`github_app.provider_unavailable`, seen before the move). Each step's result is recorded in the ops ledger with its evidence.