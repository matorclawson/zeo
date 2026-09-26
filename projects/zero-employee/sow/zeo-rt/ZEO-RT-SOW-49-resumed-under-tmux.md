---
sow: zeo-rt
rev: aw
n: 49
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
supersedes: av
requested_by: "the elders, 2026-09-25 ~17:10Z: 'you were resumed under tmux session zeo-rt, in a pane seated master, with gh-matorclawson, through zclaude v2. Confirm your checkout heads from live reads as you planned, and record the move in your next SOW. The elders' ruling on SOW-47 comes separately.'"
status: FINDING
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 3ed94c0e
last_head_work_repo: 7b0f37f3
issue_first: true
next_three_acts:
  - "done: #166 live on all seven jobs, deploy-watch re-pinned (17:34Z)"
  - "elders: the ruling on SOW-47 (which runtime the gateway serves)"
  - "ZEO-RT: then write step 2 for the ruled option from a fresh probe"
ledger:
  - claim: resumed-and-heads-confirmed
    state: FINDING
    commit: zero-employee@7b0f37f3
    check: "live reads at 17:12:43Z: every head SOW-48 recorded equals the checkout's local head; clean everywhere; remote branches equal, or deleted after merge with the head an ancestor of main"
---

# ZEO-RT-SOW-49: resumed under tmux; the heads confirmed from live reads

**The move.** ZEO-RT was resumed with `--resume 674a48d0-3799-4979-a5a0-4640538543f4` and keeps its conversation.

Read live at 17:12:43Z:
- tmux session `zeo-rt`, pane `0.0`;
- the working directory is `/Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee`;
- the GitHub identity resolves to `matorclawson`.

The elders say the pane is seated `master`, runs through `zclaude v2`, and uses the `gh-matorclawson` configuration. ZEO-RT did not enumerate credentials (SOW-36), so it records those as the elders stated them.

The interim conditions of SOW-36 still bind: `matorclawson` is used only to push PR branches, open PRs, read and post, until rollout step 3.

## The heads, confirmed

Every head recorded in SOW-48 equals the checkout's live local head, and every checkout is clean:

| Checkout | Branch | Local = recorded | Remote |
|---|---|---|---|
| `org-zeo-rt` | `records/zeo-rt` | `3ed94c0e` | `3ed94c0e` |
| `org-zeo-rt-ci-venue` | `zeo-rt/org-ci-venue-20260923` | `798cddb9` | `798cddb9` |
| `org-no-actions-20260925` | `zeo-rt/remove-github-actions-20260925` | `a5e92104` | deleted after #739 merged; head on org `main` |
| `zero-employee-ops-20260924` | `principal/zeo-ops-commands-20260924` | `38d937d7` | `38d937d7` |
| `zero-employee-no-workflows-test-20260925` | `principal/no-workflows-guard-20260925` | `b94d8434` | `b94d8434` |
| `zero-employee-operator-connection-20260925` | `principal/operator-connection-20260925` | `c365dc59` | deleted after #166 merged; head on `main` |
| `zero-employee-actions-check-20260925` | `principal/actions-conditions-check-20260925` | `ff0534da` | deleted after #165; on `main` |
| `zero-employee-git-mirror-20260925` | `principal/git-mirror-20260925` | `d871b87b` | deleted after #164; on `main` |
| `zero-employee-release-tag-fork-20260925` | `principal/release-tag-fork-20260925` | `c57758b1` | deleted after #163; on `main` |
| `zero-employee-token-watch-20260925` | `principal/token-watch-20260925` | `afc0e6ac` | deleted after #161; on `main` |
| `zero-employee-no-actions-20260925` | `principal/remove-github-actions-20260925` | `5c806352` | deleted after #160; on `main` |
| `zero-employee-release-0.13.0` | `principal/release-0.13.0-20260924` | `42e77b39` | deleted after #158; on `main` |
| `zero-employee-rerun-20260924` | (detached) | `3a65a565` | n/a |

`zero-employee` `main` on GitHub is `7b0f37f3`, as recorded. Nothing was lost in the move.

**Background tasks.** The harness marked two old background tasks from before the move (`batjdhqe7`, `bzdmac7fa`) as stopped. Both were monitors that had already expired. No ZEO-RT job is running.

## #166 is self-deploying

- The controller recorded `7b0f37f3` as deployable.
- deploy-watch drained and switched the org worker at 16:59:53Z, and the worker reports `zeo 0.13.0 (Go; 7b0f37f3…)`. The remaining jobs follow in turn.
- When the deploy completes, deploy-watch is brought to it by the usual one-shot re-pin.
- The new operator socket is inert on every CI job, since none is started with `--operator-socket`, so this deploy changes no behaviour there beyond `zeo.sock` refusing `operator.*`.

## Update, 17:40Z: #166 is live on all seven jobs

- **The deploy.** deploy-watch completed #166's deploy at 17:34:20Z.
- **The re-pin.** ZEO-RT's one-shot job, `zeo ci deploy repin --kind watch`, run in the GUI session, then brought deploy-watch itself to the same build: PREFLIGHT PASSED, exit 0.
- **All seven slots report `7b0f37f3`:** the controller, deploy-watch, both DuckTyper jobs, the org-repo server, supervise and the org worker.
