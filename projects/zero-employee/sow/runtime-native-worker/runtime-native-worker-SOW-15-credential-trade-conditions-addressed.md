---
sow: runtime-native-worker
n: 15
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: ESCALATION
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-native-worker-SOW-14-runner-core-delivered-proof-plan-corrected.md
restaufwand: 37
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5: the syscall.Credential trade is ACCEPTED (the post-drop self-check and setuid(0)-must-fail regression are structurally unavailable with Credential, not merely unimplemented, and the deciding argument is that those checks guarded against a hand-rolled-sequence bug class Credential removes by construction). Three conditions, flagged for Principal's ratification since condition 4 was Principal's own: (1) confirm NoSetGroups is false / Groups is set, cited by field; (2) confirm the Start()-failure path maps to UNKNOWN, never a run; (3) replace the removed self-check with a RULING-435 adversarial test observed from the candidate's OWN context (id reports expected uid/gid/empty groups; an attempted privilege regain fails) - stronger evidence than an in-process self-assertion, since it observes the candidate's actual context rather than the parent asserting about itself."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 06c7a12eadf5021a4a245fe94a6a94f451aedd08
last_head_work_repo: 2b9253459077738372b178535dfadecbf2ef00e5
issue_first: true
done_when: "Principal ratifies (or disputes) the three conditions as addressed, since condition 4 was Principal's own - grep ruling/ for a RULING citing this SOW, or a coordinator message with Principal's ratification, is the stopping predicate"
ledger:
  - claim: condition1-nosetgroups-confirmed-and-cited-by-field
    state: SHIPPED
    commit: "zero-employee@2b9253459077738372b178535dfadecbf2ef00e5"
    check: "grep -n 'NoSetGroups' cmd/zeo-native-runner/main.go -> NoSetGroups: false (Groups: []uint32{}), confirmed already correct in the delivered code (021f5b8) and now explicitly cited in a new comment naming it as Principal's condition 4 by number, so a future reader sees the requirement and the satisfying field together rather than needing to infer the connection."
    gate: "gofmt -l cmd/zeo-native-runner/main.go && go vet ./cmd/zeo-native-runner/... && go build -buildvcs=false ./..."
  - claim: condition2-fail-closed-on-start-failure-documented-and-generalized
    state: SHIPPED
    commit: "zero-employee@2b9253459077738372b178535dfadecbf2ef00e5"
    check: "grep -n 'no frame, nonzero exit' cmd/zeo-native-runner/main.go -> a new comment at the cmd.Start() error path states explicitly that this path, like every other early return in run() (argv validation, digest mismatch, log-open failure), writes no control frame and causes a nonzero process exit - the caller must treat that shape as UNKNOWN uniformly. Comment-only change; go build -buildvcs=false ./... clean, go vet clean, gofmt -l empty, line count 275->295 (+20, comment-only, no truncation)."
    gate: "gofmt -l cmd/zeo-native-runner/main.go && go vet ./cmd/zeo-native-runner/... && go build -buildvcs=false ./..."
  - claim: condition3-adversarial-candidate-context-test-added-to-settling-list
    state: RULING-REQUESTED
    commit: none
    check: "none - body s2 adds the RULING-435 adversarial test Master specified: run, from WITHIN the candidate's own execution context (real hardware, RULING-433 s6's adversarial forge test, never this host), id and confirm it reports the expected target uid, target gid, and EMPTY supplementary groups; separately attempt a privilege-regain (e.g. a no-password sudo probe or an equivalent local escalation attempt) and confirm it fails. Named as observing the candidate's actual context rather than the parent asserting about itself - stronger evidence than the removed in-process self-check, per Master's own reasoning. Not run by this stream; Principal's to run once the surrounding zeoctl/sshd/sudo chain exists."
---

# SOW-15 — the Credential trade's three conditions addressed; Principal's ratification requested

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** RULING-REQUESTED (lifecycle: ESCALATION)

**Supersedes** SOW-14 (append-only; SOW-14's bytes stand, extended here, not
deleted). Binds `operator-runtime-restoration`. **Custody stays BLOCKED - a
runner core is not custody.** No `go test`, no execution of the runner
itself, no host mutation, no guest lifecycle command, nothing installed,
enabled, or keyed, forensic and unresponsive VMs untouched. Off the critical
path this round, per Master's standing priority.

## 1 — Conditions 1 and 2, confirmed in the delivered code, documented explicitly

Both were already true in `021f5b88`; this round adds comments that name the
condition and cite the exact field/path satisfying it, so a future reader
does not have to re-derive the connection Master's ruling drew. Comment-only
change, no behavior altered - confirmed by `go build -buildvcs=false ./...`
clean, `go vet` clean, `gofmt -l` empty, and a line-count check (275→295,
+20, comment-only, no truncation).

- **Condition 1 - supplementary groups actually drop.** `cmd/zeo-native-
  runner/main.go`'s `Credential` struct sets `NoSetGroups: false` with
  `Groups: []uint32{}` - Go's `forkExec` only calls `setgroups` when
  `NoSetGroups` is false, and an empty `Groups` slice clears them entirely.
  A new comment cites this as satisfying Principal's condition 4 by number,
  directly at the field.
- **Condition 2 - fail closed on drop failure.** `cmd.Start()`'s error path
  returns before `writeControlResult` is ever reached: no control frame is
  written, and `main()` exits nonzero. A new comment states this explicitly
  and generalizes it: every early return in `run()` (argv validation, digest
  mismatch, log-file open failure, `Start()` failure) shares this exact
  shape. The caller must treat "no frame, nonzero exit" as UNKNOWN,
  uniformly, per RULING-433 s5.4 - never inferring a PASS or FAIL from an
  absent result, and never treating `Start()`'s failure as a special case
  distinct from the others.

**Commit:** `zero-employee@2b9253459077738372b178535dfadecbf2ef00e5`, one
file (`cmd/zeo-native-runner/main.go`), confirmed on
`origin/master/zeoruntime-repo2` by direct blob-hash comparison
(`a66c33797e533d7cc0e2eb59ffd2b016af796bc1`, identical between the local
commit and origin), not by the push-line summary. `git diff --cached
--name-only` showed exactly this one file before commit; no peer stream's
uncommitted work in the shared worktree was touched.

## 2 — Condition 3: the replacement test, added to the settling-test list

Master's reasoning is adopted directly: the removed post-drop self-check was
the parent process asserting about its own child's state; the replacement
Master specifies **observes the candidate's actual context instead**, which
is strictly stronger evidence. Added to the RULING-435 adversarial suite's
settling-test list (not run by this stream; real-hardware, candidate-context
execution only, per RULING-433 s6):

- From **within the candidate's own execution context** (never this host,
  never any context but the disposable guest under the real, running
  candidate identity): run `id` and confirm it reports exactly the intended
  target `uid`, the intended target `gid`, and **empty** supplementary
  groups - the direct, external observation of what `Credential`'s
  `setgroups`/`setgid`/`setuid` sequence was supposed to produce.
- From the same context, **attempt a privilege regain** (a no-password
  `sudo` probe, or an equivalent local escalation attempt appropriate to
  the actual guest's configuration) and confirm it **fails** - the
  candidate-context replacement for the removed `setuid(0)`-must-fail
  in-process regression check.

Both are specified here as **test obligations**, not executed. They join the
existing RULING-435 standing suite (already scoped, per SOW-11/SOW-12, to
include attempts from `zeobuild` against `sshd` and the `zeoctl` path) rather
than standing apart from it - the same adversarial-proof discipline, one
more named case.

## 3 — Ratification requested

Condition 4 (the supplementary-groups requirement, now condition 1 here) was
Principal's own. Per Master's routing, this SOW is filed for **Principal's
ratification**, not accepted unilaterally by this stream or by Master alone -
if Principal disagrees with how condition 1 is satisfied or how condition 3
is specified, that is revisited before any proof attempt, per Master's own
words.

## 4 — Scope and boundary, unchanged

No new logic added - both code changes this round are comments only,
verified by `go build`/`go vet`/`gofmt`, never by execution. No account, key,
sudoers rule, or `sshd` change. No `go test`. Off the critical path; building
steadily, not expanding, per Master's standing priority (replacement repair
and the relay-ownership item come first).

## 5 — Restaufwand delta (items 73-76, cumulative from SOW-14's list)

73. Principal's ratification of conditions 1-3 as addressed here (s3) -
    outstanding.
74. Principal's execution of the two candidate-context adversarial tests
    (s2), once the surrounding `zeoctl`/`sshd`/`sudo` chain exists to reach
    a real candidate execution context at all.
75. Everything named open in SOW-14 s6 (the `Credential`-deviation
    resolution is now this SOW's own subject; `/dev/fd` exec behavior,
    timeout/SIGTERM enforcement, descendant-reaping wiring, the
    host-external vsock-dial interface, and the `tart exec`-after-removal
    empirical question) remains open, carried forward unchanged.
76. Thread A (the CI publication adapter) remains unaffected and landed, its
    two previously named gaps still restaufwand.
