---
sow: zeo-rt
rev: bj
n: 62
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-26
updated: 2026-09-26
supersedes: bi
requested_by: "R-40 amendment 1 §2 (#729 5849372288): 'ZEO-RT writes the design SOW, tonight or tomorrow, from live reads'"
status: RULING-REQUESTED
done_when: "the elders rule on §3's order; the controller fold (§3.1) is a merged PR; DuckTyper's first PR runs through the folded controller green on its exact head; server.ducktyper is retired by the operator with a readback; the agents move to Pomar with everything else"
restaufwand: "elders: read §2's correction and rule §3; ZEO-RT: the multi-policy controller PR after D-8; operator: the retirement of server.ducktyper at a DuckTyper pause"
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 0be07fa3
last_head_work_repo: 52469099
issue_first: true
next_three_acts:
  - "elders: read §2 (what DuckTyper's CI actually is) and rule §3 (fold the controller now, move the agents with Pomar)"
  - "ZEO-RT, after D-8: a PR letting one controller serve several policies"
  - "operator, at a DuckTyper pause: retire server.ducktyper after its first PR passes through the folded controller"
ledger:
  - claim: ducktyper-ci-read
    state: FINDING
    commit: zero-employee@52469099
    check: "read only, the runtime's side (R-40a1 §2.2): the two launchd jobs' ProgramArguments; DuckTyper's server policy and plan (non-secret fields); its worker policy (non-secret fields); ducktyper-pipelines.tsv (35 observed runs)"
---

# ZEO-RT-SOW-62: DuckTyper's CI under the runtime (R-40 amendment 1 §2)

**The reads were made read-only, on the runtime's side only.** Nothing in DuckTyper's repositories was read beyond what the runtime's own records hold, and no credential field was printed.

## 1. What runs today

| Job | What it is | Runtime root |
|---|---|---|
| `server.ducktyper.20260919` | `zeo ci server serve --policy ducktyper-production-20260919-v2`: **the runtime's own controller code**, a second instance | `/Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/server-runtime` |
| `worker.ducktyper.20260919` | `zeo ci worker serve`: the runtime's worker. It keeps Woodpecker **agent 2** (`zeo-woodpecker-agent-ducktyper.service`) alive in the VM `wp-linux-canary` (2 CPUs, 4 GiB; pool `zeo-canary-20260914`) | `~/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1` |
| `controller.org.20260920` | the same code, for zero-employee (Woodpecker repo 2, **agent 4** in `wp-linux-org`, 4 CPUs, 8 GiB) | `~/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime` |
| `server.orgrepo.20260923` | the same code, for the org records repository | `~/.local/share/zeo/org-repo-server-20260923/…` |

**DuckTyper's policy points at the same Woodpecker server as zero-employee's,** behind the same Funnel: Woodpecker repo 21, workflow `ducktyper`, check `ci/zeo/ducktyper`, `agent_id` 2.

**Its timings** (`ducktyper-pipelines.tsv`, 35 observed runs):
- median run **13 min 43 s**, worst **18 min 39 s**;
- 22 passed and 13 failed.

That is its baseline for R-40a1 §2.1's own target.

## 2. A correction to R-40a1 §2's premise

**DuckTyper doesn't run its own Woodpecker.** It runs:
- a **second instance of the runtime's controller**, with its own policy and state on ZeoWork;
- a **second agent**, in its own VM.

There is one Woodpecker, one codebase, and one controller instance per repository (there are three today). So what the operator felt as "a second CI system" is:
- **two extra processes** to keep alive, pause and reason about: `server.ducktyper` and `worker.ducktyper`;
- **a separate state folder** on ZeoWork, which the drive fix touches;
- **a separate VM,** `wp-linux-canary`.

It also shares everything zero-employee's CI depends on: the same Funnel and webhooks. That's why today's outage hit both. r13's Track B, the controller starting runs from GitHub reads, would serve both.

## 3. The design, in the order proposed

1. **Fold the controllers, after D-8.**
   - A PR lets one `zeo ci server serve` serve several policies: each cycle runs each policy's tick, with its own hold, report and notifications, exactly as today.
   - Then DuckTyper's policy is installed into the org controller's runtime root, and **one** process serves zero-employee and DuckTyper. The records repository can follow the same way; that's its owner's call.
   - `server.ducktyper` is retired by the operator at one of DuckTyper's pauses, after DuckTyper's first PR has passed through the folded controller green on its exact head. Its plist and state are archived, never deleted.
2. **Keep the agents separate until Pomar's CI class passes.**
   - **Merging agent 2 into agent 4 now would put DuckTyper's 14-minute runs into zero-employee's single-agent queue.** That works against R-40's 5-minute target, on the machine R-40 wants cooler.
   - Pomar's per-job VMs on the MacBook (R-40 §4.2) take both repositories' jobs. Then `worker.ducktyper`, `wp-linux-canary`, the org worker and `wp-linux-org` retire one at a time. **Nothing is migrated twice:** the agents move once, to Pomar.
3. **Nothing in DuckTyper's repositories changes** for step 1 (R-9). If Pomar's job class needs anything in DuckTyper's pipeline file, that is DuckTyper's stream's own PR.

**Which comes first:** step 1 (small, after D-8), then Pomar's CI class, which carries step 2.

**Rulings asked:**
- the correction in §2;
- the order in §3;
- one controller serving several policies.

## Update, 20:25Z: note r14 rules all three

**Note r14** (#729 5849497501): `elders-note-r14-as-received.txt`, sha256 `95c8389843d50e3e64f4a66647d895473159c0f4c7c4a06c241fefe4e13c75d9`.
- **The correction** is accepted. R-40a1 §2's direction stands; only its description changes.
- **The order** is approved.
- **One controller serving several policies** is approved, on four conditions:
  1. each policy stays exactly as it is;
  2. isolation, proven by a test with a broken policy beside a working one;
  3. the readback before retiring anything;
  4. installing the folded controller is a host step for the elders' read, and retiring `server.ducktyper` is the operator's act.
- **DuckTyper's baseline is on record:** 13 min 43 s median, 18 min 39 s worst, 13 of 35 runs red. A DuckTyper red after the fold is compared against it.

**Next:**
- the multi-policy PR, whose code may merge before D-8; installing it waits until after D-8;
- the deploy-watch re-pin step when #179 deploys;
- r12 §3 item 4's switch-on, as its own step.
