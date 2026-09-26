---
sow: zeo-rt
rev: at
n: 46
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
supersedes: as
requested_by: "ruling r3 on SOW-44 §1–§2 and §8 build order 1 (the operator connection first, in its own PR); operator 2026-09-25: 'ok, continue then'"
status: PROGRESS
done_when: "the operator-connection PR is merged with its tests green and self-deployed; then the operator's steps 2–4 (SOW-45) are done with the §7 readbacks recorded"
restaufwand: "the zeoci gate (running), the PR and the operator's merge; then steps 2–4"
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-operator-connection-20260925
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 384645b8
last_head_work_repo: c365dc59
issue_first: true
next_three_acts:
  - "operator: merge #166 (auto-merge) once its check is green"
  - "ZEO-RT: confirm it self-deploys to every runtime daemon job"
  - "ZEO-RT: write step 2 (install the gateway and its forced command, root-owned; create the socket directory) from a fresh probe"
ledger:
  - claim: operator-connection
    state: PROGRESS
    commit: zero-employee@c365dc59
    check: "go test -race ./internal/service -run 'TestSeatIsRefusedOnBothSockets|TestOperatorSocketRefusesAnUnsafeDirectory'; go test -race ./cmd/zeo -run Gateway"
  - claim: committed-binary-defect
    state: FINDING
    commit: zero-employee@c57758b1
    check: "git cat-file -s c57758b1:zeo is 35449570; removed from the tree by c365dc59 and ignored as /zeo"
---

# ZEO-RT-SOW-46: the operator-connection PR (r3 §1–§2)

## What the PR does

- **The operator socket.**
  - Operator methods are served only on their own socket, when the daemon is started with `--operator-socket PATH --gateway-user zeo-gateway`. Without those flags, no operator method is served at all.
  - It admits a peer only if the **UID the kernel recorded for the socket** is `zeo-gateway`'s. That is the boundary.
  - Second check: the peer's **command name** must be `zeo`, and it must have an **`sshd` ancestor** within three generations (the forced command arrives only over SSH).
  - It serves only `operator.request`.
- **`zeo.sock` refuses every `operator.*` method,** whoever sends it.
  - The host's read-only track-change moves to `host.track-change`; its CLI is unchanged.
  - **`zeo operator request` is removed:** it let any local process act as the operator by naming a device.
- **The daemon's refusals.**
  - A gateway user that is root, or the runtime's own user, is refused, since either would let every seat through.
  - A socket directory that is not owned by the runtime user, or that group or others can write, is refused.
  - The daemon never creates or changes that directory: step 2 makes it.
- **The gateway** takes `--operator-socket` in place of `--runtime-root`.

## A deviation from r3, and why

**r3 §2.1 keeps "the check on the gateway's binary path … as a second check".** On macOS, a non-root process cannot read another user's executable path: the runtime runs as `rodbot`, and `KERN_PROCARGS2` refuses processes owned by other users. ZEO-RT's probe observed every non-`rodbot` process as `executable_unavailable`. So the existing `processidentity.Peer` would have refused every genuine `zeo-gateway` connection.

**What stands in for it.** The kernel gives any user a process's command name and parent (`kern.proc.pid`). The second check is therefore the command name plus the `sshd` ancestor.

**What stays exact.** The UID is taken from the socket's own credential (`LOCAL_PEERCRED`), not from a later look at the process, so it stays exact.

**For the elders.** If they want the full path, the options are to run the check as root, or to give up the second check. ZEO-RT recommends neither: the UID is the boundary r3 itself names.

## Tests

- **`TestSeatIsRefusedOnBothSockets`:**
  - on `zeo.sock`, `operator.request`, `operator.track-change` and any `operator.*` method are refused;
  - on the operator socket, a peer with the wrong UID is refused for `operator.request`, `hello` and `message.post`;
  - the right UID with the wrong command name is refused, and the right process without the `sshd` ancestor is refused;
  - no refused request reaches the handler;
  - the gateway is admitted, but only for `operator.request`.
- **`TestOperatorSocketRefusesAnUnsafeDirectory`:** a group-writable directory is refused, and so is a missing gateway setting.
- **Existing tests moved to the operator socket:** the operator, review-gateway and recovery-admission tests, and the gateway subprocess test.
- **The baseline, unchanged:** the full `internal/service` package fails the same nine host-environment tests on this branch and on main `3a65a565`, identical by name.

## A defect of ZEO-RT's: a 35 MB binary committed to main

- **What.** `c57758b1` (#163, the fork-side release tag) added `zeo`, a 35,449,570-byte macOS build of `cmd/zeo`. ZEO-RT ran `go build ./cmd/zeo` in that worktree without `-o`, and then `git add -A`. The gate passed, and the operator merged it.
- **Found when** this PR's worktree showed `D zeo` after ZEO-RT moved what it took for a stray build.
- **The fix.** This PR removes it from the tree and adds `/zeo` to `.gitignore`.
- **What remains.** The blob stays in main's history. Removing it would mean rewriting main, which is the operator's call and is not proposed.
- **From now on.** ZEO-RT builds only with `-o` into its scratch space, and stages by path, never with `git add -A`, in runtime worktrees.
- A search of every file added to main since 2026-09-24 found no other file over 1 MB.

## Update, 16:05Z: gated and opened as #166

- **zeoci PASSED:** request `0fbcb7e5…`, log `60883aeb…`, `make verify` GREEN.
- **In the Linux guest,** `TestSeatIsRefusedOnBothSockets` and `TestOperatorSocketRefusesAnUnsafeDirectory` each passed 5 of 5, and `TestGatewaySubprocessReconnectDoesNotOwnRuntime` 3 of 3.
- **Retired, published, and opened as #166.** The operator merges it, with auto-merge.
