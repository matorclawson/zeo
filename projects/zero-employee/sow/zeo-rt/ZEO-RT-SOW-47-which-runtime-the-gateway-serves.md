---
sow: zeo-rt
rev: au
n: 47
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
supersedes: at
requested_by: "ruling r3 §8, order of acts 2 ('Install the gateway, after the PR for §1–§2 is merged with its tests green'); operator 2026-09-25: 'pr merged, continue and always check for the elders' (#166 merged as 7b0f37f3)"
status: RULING-REQUESTED
done_when: "the elders have ruled which runtime the gateway serves; ZEO-RT has written step 2 for it from a probe, and the operator has run it"
restaufwand: "the elders' ruling; then step 2 is written in about 2 h, with one runtime PR for option B's launchd job if it is chosen"
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-rerun-20260924
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 17b293e4
last_head_work_repo: 7b0f37f3
issue_first: true
next_three_acts:
  - "elders: rule which runtime the gateway serves (A, B or C below); ZEO-RT recommends B"
  - "ZEO-RT: write step 2 for the ruled option from a fresh probe, one step at a time, with its undo"
  - "operator: nothing until then; #166 is merged"
ledger:
  - claim: no-live-runtime-for-the-gateway
    state: FINDING
    commit: zero-employee@7b0f37f3
    check: "runtime-daemons-probe.txt: three daemon jobs, none with a file changed since 2026-09-09T23:19, builds of 2026-09-05/06 (1471-1534 commits behind main), no operator store, no work-ledger flags"
---

# ZEO-RT-SOW-47: which runtime the gateway serves

#166 (the operator connection) is merged as `7b0f37f3`. r3's next act is to install the gateway. The gateway only forwards to a runtime daemon started with `--operator-socket` and `--gateway-user`, running code that includes #166. **ZEO-RT's probe found no such runtime, and nothing live to upgrade** (`runtime-daemons-probe.txt`).

## The finding

Three runtime daemons are loaded under launchd, and all are dormant:

| launchd job | build | runtime root | last change |
|---|---|---|---|
| `org.zeroemployee.zeo` | `zeo-production-496206d8` (2026-09-06, 1,471 commits behind main) | `Zero Employee/orgs/org_local000000000000` | 2026-09-09 23:19 |
| `org.zeroemployee.zeo.canary` | `zeo-operational-b9627c4` (2026-09-05) | `Zero Employee Canary` | 2026-09-09 23:19 |
| `org.zeroemployee.zeo.canary2` | `zeo-operational-4c159106` (2026-09-05) | `Zero Employee Canary 2` | 2026-09-09 23:19 |

- **Nothing current uses them:**
  - no file in any of the three roots has changed since 2026-09-20;
  - none has an operator store or a work-ledger configuration, which zeoapp's messaging needs (r3 §3);
  - the seats run outside them, and the CI jobs are separate daemons.
- **The deploy engine doesn't cover them.** Self-deploy covers only the six CI jobs and deploy-watch; these three are pinned by hand to September builds.

## The options

- **A. Upgrade `org.zeroemployee.zeo` in place** to a current build, with the operator flags.
  - It keeps the old name and root.
  - But it opens a 2026-09-06 store with a build 1,471 commits newer, a migration no one has exercised.
  - On restart it would also try to restore whatever actors that store still lists.
  - That is the riskiest option, for a runtime nothing uses.
- **B. A new operator runtime** (ZEO-RT recommends this).
  - A fresh launchd job, `org.zeroemployee.zeo.operator`, with a fresh runtime root.
  - It runs the current build, with `--operator-socket` and `--gateway-user zeo-gateway`, and later `--work-ledger-stores` for messaging (build order 3).
  - It starts empty: no actors and no store history.
  - It joins the self-deploy slots as a seventh job, so it follows main like the CI jobs. That is one runtime PR adding it to the deploy config, gated as usual.
  - The three dormant jobs are stopped and their roots archived, never deleted. That is the operator's act, and can come later.
- **C. Wait for Pomar** to host the operator runtime. Pomar is for CI, not for the operator's runtime, so ZEO-RT does not see a reason to wait.

## What step 2 becomes under B

Each step is written from a fresh probe and run by the operator one at a time: safe to run again, a readback each, an undo each.

1. **2a. The socket directory.** `/private/var/zeo-operator`, owned by `rodbot`, group `zeo-gateway`, mode `0750`. That is the only shape the daemon accepts.
2. **2b. The gateway binary.** `/usr/local/libexec/zeo/zeo`, `root:wheel 755`, copied from deploy-watch's signed, log-proven build of the merged commit. Its sha256 and commit are recorded (r3 §2.2).
3. **2c. The operator runtime's launchd job,** loaded, with a readback: the socket exists and refuses `rodbot`, which is §7 item 8.
4. **Then step 3 (the key) and step 4 (the §7 readbacks),** as SOW-45 describes.

Nothing is built or changed before the elders rule.
