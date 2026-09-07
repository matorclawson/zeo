**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** ACCEPTED — bounded console increment; full restoration HELD

# Console increment acceptance receipt

Both external reviewers accept the PR89 correction at
0daebe352c3d8df31109833b018ac16881040407. M-D push recursion, L-C fetch recursion
and bounded M-C knowingly late activation attempts are closed. The tag correction
remains closed. Neither reviewer requests another correction or architecture
review for this increment.

The Operator approved and merged PR89 at 2026-09-07T21:04:14Z, merge
c5b649d74b4173f3e15bcde255275e198d4b42a9. I fetched the remote, verified origin/main
contains that merge and checked its tree equals the reviewed head exactly with
git diff --exit-code. The runtime session worktree fast-forwarded to that merge.
No runtime code was changed or production binary installed by this acceptance.
All four enabled CI checks at the reviewed head are SUCCESS; deep governance is
SKIPPED. The prior full gate and clean exact-head canaries remain the evidence;
unchanged source does not require another repetition of those tests.

The complete reviewed source and execution evidence remain in the immutable
[PR89 single-file packet](https://github.com/rodriveracom/org-zeroemployeeorg/raw/e0bd75f1f607e5382fb54a9708a1030aebf63033/projects/zero-employee/review-packets/issue-602-recursion-deadline-v1/zeo-runtime-issue-602-recursion-deadline-complete-v1.md).
Its size is 560648 bytes and SHA-256 is
a1399ee48a565c607907710b0b213bcb2112b834d9dfd86e2e9527eab1a6e4ab.
The local bytes were rechecked against that recorded manifest for this receipt.
This acceptance file adds both full reviews and current merge/CI metadata; it is
not a new implementation review packet or a claim of production installation.

## Remaining restoration work

Full SOW-01 restoration remains HELD on safe reservation release and recovery
from persistent timeout, lost challenge/refusal/activation acknowledgements,
crashes and post-acknowledgement/pre-exec failure; actual coding provider and
transport authentication evidence; and controlled cutover with exclusive ownership,
rollback and bridge parity. The next recovery work must preserve unknown resources
and distinguish terminal evidence from organizational authority.

Reviewer notes are carried forward without reopening accepted findings:

- N-E: terminal.challenge deletes the nonce on read and lacks an equivalent
  remaining-time preflight. Include late/lost challenge replies in recovery work.
- Preflight precision: peer/executable observation occurs after dial and before
  the connection deadline. Preserve the two-second reply margin; the twelve-second
  preflight does not guarantee atomic redemption/acknowledgement or scheduling.
- Persistent slowness can leave CHILD_STARTED with the challenge consumed; the
  safe release gate remains open.
- Git config recursion/tag keys remain permitted, with the constructed flags
  carrying the accepted execution policy.
- Reviewer two corrects their earlier malformed PR88 fetch reproduction. Their
  new reproduction and our initialized-submodule regression support L-C; the old
  evidence claim is preserved as corrected, not silently relied upon.

No new blocking finding is raised. Do not turn these nonblocking notes into a
new console acceptance hold. Do not turn console acceptance into full restoration
or organizational admission. The Principal remains preserved, and this receipt
launches no actors and retries no provider authentication.

## Complete external review 1

Source: https://github.com/rodriveracom/org-zeroemployeeorg/issues/602#issuecomment-5575744517

Created: 2026-09-07T21:21:52Z

**I accept the PR89 correction at `0daebe352c3d8df31109833b018ac16881040407` for M-D/L-C and the bounded M-C finding.** I found no blocking defect in the reviewed changes. The accepted tag correction remains closed.

| Finding                                     | Review disposition                                                                                                                                                                                                                                     |
| ------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| **M-D / L-C: submodule recursion**          | Resolved within the managed Git execution boundary. Push and fetch inject `--no-recurse-submodules` after validating caller arguments. Caller recursion flags remain refused; push retains explicit source/destination binding and `--no-follow-tags`. |
| **M-C: knowingly late activation attempts** | Resolved. The twelve-second preflight runs before the first call and every retry, using constants shared with the actual service timeouts. Ambiguous transport outcomes still stop without retry.                                                      |

The regressions support those conclusions. Push tests check the complete submodule remote ref/commit set while confirming superproject success. Fetch tests check object absence and include an explicitly recursive positive control. Deadline tests distinguish insufficient initial time, depleted retry time and successful finite-budget operation.

The M-C limitation is correctly stated: **checking available time does not make redemption and acknowledgement atomic.** Scheduling delays, persistent slowness, lost replies and post-acknowledgement/pre-exec failure remain recovery concerns. This correction should not close those broader gates.

I verified the packet’s stated size and SHA-256, checked all 90 embedded source hashes, and inspected the ten-file correction and supporting execution paths. The supplied regression, full-gate, CI and exact-head canary evidence is consistent with the claims. I did **not** independently run the Go suite or live canaries.

This is a favorable technical review of the specified correction. GitHub’s required approval and branch-protection checks remain separate. **Full Master/Sparring restoration remains HELD** on reservation release, timeout/crash recovery, actual provider/authentication evidence and controlled cutover with rollback.


## Complete external review 2

Source: https://github.com/rodriveracom/org-zeroemployeeorg/issues/602#issuecomment-5575773880

Created: 2026-09-07T21:25:52Z

Packet SHA matches and all 90 embedded files hash-verify. Reading the preamble and the patch.PR 89 review is above and saved to the project as `claude/ZEO-issue-602-pr89-review-2026-09-07.md`.

Both review requests are confirmed, and I have no new blocker. All 90 embedded files hash-verify against the manifest and the packet SHA matches.

Recursion: the push argv is now `push --no-follow-tags --no-recurse-submodules origin refs/heads/<b>:refs/heads/<b>`, and the new `BoundFetchArguments` prepends `--no-recurse-submodules` at exec while keeping the caller's grammar. I reproduced both against git 2.43: the final push argv leaves a submodule remote's complete ref/object set untouched under both config keys, and the fetch flag suppresses recursion under default, `fetch.recurseSubmodules` and `submodule.recurse`, with the explicit-recursion positive control acquiring the object. The red log fails every push and fetch case on the old argv; the test shape (prove absent → fetch through the production helper → assert no diagnostic and no object → positive control) is discriminating.

Deadline: the preflight refuses locally before every attempt, including the first, when fewer than 12 s remain — dial 2 s plus the 10 s call window that wraps the 8 s handler with a 2 s redeem/reply margin — and `api.go` now reads those same constants, so the client can never clamp its window below the coordinator's budget. The margin test at 9 s and 11.999 s would catch a mutant that reserved only the handler or only the call window. That closes M-C as I specified it.

One correction on my own record, stated in the review: my PR 88 fetch reproduction was malformed (the clone's submodule was never checked out, so the remote rewrite landed on the superproject). The L-C finding itself was right and is now properly reproduced, but the earlier evidence line was not what I said it was.

Notes only, nothing to hold on: `terminal.challenge` consumes the nonce on read and has no equivalent preflight (only reachable if local verification eats most of the 30 s; belongs with the recovery work); the config keys stay permitted by the audit with execution flags carrying policy, consistent with PR 88; persistent slowness still ends at CHILD_STARTED with the challenge consumed, which is the unchanged M2 gate.

Where that leaves my side of the chain: everything I raised from `aae7fb06` through `88adecff` is either closed at the bytes or explicitly parked on the open SOW-01 gates. Console increment accepted; full restoration stays HELD, as the packet says.

# Issue 602 — review of correction head `0daebe35` (PR 89, submodule recursion and activation deadline)

**Created:** 2026-09-07 · **Status:** `FINDING` · **Scope:** the two review requests in the packet — recursion disabled at both network entry points (M-D, L-C), and every activation attempt reserving its full time budget (M-C). Nothing here reopens the accepted tag correction or bears on full restoration.

## Verdict

**Both requests are confirmed at the bytes and by reproduction. M-D, L-C and M-C are closed for this increment. No new blocker.** The residual items below are notes on the shape of the preflight and on one adjacent consuming call, not corrections I would hold this PR on.

## Basis

All 90 embedded files re-hashed against the packet manifest and line counts: 90/90 match; uploaded packet SHA-256 matches the stated `a1399ee4…e4ab`. Code inspection of the ten-file patch and the surrounding code; supplied red/green logs, verify log, both exact-head canary logs and the CI snapshot; independent git 2.43 reproduction of push recursion under both config keys with the final argv, and of fetch recursion (default, `fetch.recurseSubmodules`, `submodule.recurse`) with and without `--no-recurse-submodules`, plus the `--recurse-submodules=yes` positive control. No Go execution, no host claims.

A correction on my own record: the fetch reproduction in my PR 88 review was malformed — the clone had not checked out its submodule (bare remote with no HEAD), so `git -C mod remote set-url` landed on the superproject and the "From subremote" line was the superproject fetch. L-C itself was correct (git's documented on-demand default, and the packet's red log shows all three fetch cases failing at `submodule_operations_test.go:107`), and I have now reproduced it with a properly initialized submodule: default fetch prints `Fetching submodule` and acquires the unpublished object; `--no-recurse-submodules` prints nothing and acquires nothing, under all three configurations; the positive control acquires it.

## Disposition

| Finding | Disposition | Where |
| --- | --- | --- |
| M-D push recursion | **Closed.** `push_assignment.go:28` builds `push --no-follow-tags --no-recurse-submodules origin … refs/heads/<b>:refs/heads/<b>`; applied in `VerifyAction` (refusal first) and at exec (`terminal_tool.go`, before `syscall.Exec`). Reproduced: under `push.recurseSubmodules=on-demand` and `submodule.recurse=true`, with a submodule carrying a same-named branch and a separate bare remote, the final argv leaves the submodule remote's complete `refname objectname` set unchanged and pushes the superproject. `TestAssignedPushDoesNotRecurseIntoSubmoduleRemote` asserts exactly that; the red log shows both subtests failing at `:75` on the old argv. | reproduced |
| L-C fetch recursion | **Closed.** New `BoundFetchArguments` (`fetch_arguments.go:7-15`) re-validates the grammar, requires `fetch`, and prepends `--no-recurse-submodules` to the caller's origin/refs/flags; invoked at exec after the existing verification (`terminal_tool.go:97-102`). Covers git's default on-demand recursion with no config key. `TestFetchDoesNotContactSubmoduleRemote` proves the object is absent first, fetches through the production helper, asserts no `Fetching submodule` diagnostic and no object, checks `FETCH_HEAD` equals the superproject head, then runs the explicit-recursion positive control — a discriminating shape; red log fails all three cases at `:107`. | reproduced |
| Caller recursion flags | **Closed.** `--recurse-submodules` in any spelling is outside both grammars (`action_arguments.go:86-87` unchanged) and `TestCallerCannotEnableNetworkRecursion` covers `push`/`fetch` × three spellings through the production helpers. | inspection |
| M-C late activation attempt | **Closed.** `terminal_activation_retry.go` preflight, before every `call()` including the first: if the child context has a deadline and `time.Until(deadline) < TerminalActivationAttemptBudget` (12 s), return `terminal.activation_retry_budget_exhausted` without calling. `terminal_budget.go` defines the shared constants (handler 8 s, call 10 s, dial 2 s, attempt 12 s) and `api.go` now reads `TerminalActivationHandlerBudget`, `TerminalActivationCallBudget` and `TerminalActivationDialBudget` from them — no timeout changed, and the preflight cannot drift from the service. With ≥12 s remaining, the 10 s connection window set after dial is never clamped by the parent deadline, so the client always outlives the coordinator's 8 s handler plus its 2 s redeem/reply margin. The refusal is local: nothing dialled, nothing redeemed, `stillBound`/nonce-reuse/transport-ambiguity logic untouched. | inspection |

**M-C tests.** `TestActivationDoesNotCallWithShortChildDeadline` (250 ms real deadline → zero calls), `TestActivationRechecksRemainingBudgetAfterRefusal` (synthetic deadline advanced after an acknowledged `budget_exhausted` → exactly one call, correctly labelled synthetic), `TestActivationWithFullFiniteBudgetSucceeds` (finite 1 min deadline → one successful call, guards against an over-eager preflight), and `TestActivationReservesDialAndReplyMargins` (9 s and 11.999 s both refuse with the new code, zero calls — a mutant reserving only the call window or only the handler budget fails the second case). Red log shows the first two failing with `calls=1`/`calls=2` on the old code. The existing retry-classifier tests still pass unchanged.

## Notes (no correction requested)

- **N-E · `terminal.challenge` has the same shape without the same guard.** `consoleChallenge` deletes the nonce on read (`service/terminal.go:240`), so a challenge call the client abandons is a consumed operation. The child issues it once, right after local `VerifyLocal`, under the same 30 s context; it can only run late if local verification itself consumed most of the lifetime, and the result is the existing lost-nonce/recovery gate rather than an ACTIVATED wedge. Worth the same three-line preflight for symmetry when the recovery work is done; not a blocker for this PR.
- **Preflight precision.** The 12 s reservation counts the dial budget once; `processidentity.Peer` and `os.Executable` run between dial and `SetDeadline`, so a dial that uses its full 2 s can clamp the window by microseconds. The 2 s reply margin absorbs this; noting it so nobody later trims the margin to the handler budget.
- **Persistent slowness** still ends at `activation_retry_budget_exhausted` or `activation_retry_timeout` with the intent at CHILD_STARTED and the challenge consumed; the packet says so. That is the M2 reservation-release gate, unchanged.
- **Config keys not refused.** `push.recursesubmodules`, `submodule.recurse`, `fetch.recursesubmodules`, `push.followtags` remain permitted by `validateGitConfig`; execution flags carry the policy, consistently with PR 88. Acceptable; the flags win regardless of config, and the unit fixtures set the keys explicitly.

## Evidence check

Verify log: `make verify` GREEN, 1156 Python passed / 1 pre-existing skip, all Go packages `ok`, no `(cached)`. Two clean canaries assert expected and recorded runtime SHA `0daebe35`, ten individually observed wrapper regressions each true, `CANARY_VERIFY_LOCAL` ≈ 245–262 ms at 512 files, SIGKILL/reconnect, repeat launch, server-loss no-respawn, principal preservation enabled/unchanged. CI at `0daebe35`: python, go, macos-unit1, zeo SUCCESS; deep-governance SKIPPED (stated, not counted). The canary does not exercise the new fetch path or the deadline preflight on the host; the packet does not claim it does, and the unit fixtures carry those.

## Standing from my side

With PR 89 at `0daebe35`, every finding I raised across `aae7fb06` → `296e92a1` → `20855f1d` → `88adecff` is either closed at the bytes or explicitly parked on the open SOW-01 gates (M2 release, M5 interpreter providers, M8 netrc, L5, L6, E5, E6, L-B diagnostic masking, N-C lost refusal ack, N-E above). Nothing I have seen changes the packet's own line: the console increment is accepted; full restoration stays HELD.

## Verified merge and current CI receipt

```json
{
  "headRefOid": "0daebe352c3d8df31109833b018ac16881040407",
  "mergeCommit": {
    "oid": "c5b649d74b4173f3e15bcde255275e198d4b42a9"
  },
  "mergedAt": "2026-09-07T21:04:14Z",
  "reviews": [
    {
      "id": "PRR_kwDOTyiKvc8AAAABMhVUmQ",
      "author": {
        "login": "rodriveracom"
      },
      "authorAssociation": "OWNER",
      "body": "",
      "submittedAt": "2026-09-07T21:04:08Z",
      "includesCreatedEdit": false,
      "reactionGroups": [],
      "state": "APPROVED",
      "commit": {
        "oid": "0daebe352c3d8df31109833b018ac16881040407"
      }
    }
  ],
  "state": "MERGED",
  "statusCheckRollup": [
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T20:51:16Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34160924749/job/101862438112",
      "name": "python",
      "startedAt": "2026-09-07T20:50:36Z",
      "status": "COMPLETED",
      "workflowName": "CI"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T20:51:00Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34160924701/job/101862437826",
      "name": "zeo",
      "startedAt": "2026-09-07T20:50:45Z",
      "status": "COMPLETED",
      "workflowName": "zeo"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T20:50:34Z",
      "conclusion": "SKIPPED",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34160924701/job/101862438644",
      "name": "zeo-deep-governance",
      "startedAt": "2026-09-07T20:50:34Z",
      "status": "COMPLETED",
      "workflowName": "zeo"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T20:53:29Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34160924749/job/101862438091",
      "name": "go",
      "startedAt": "2026-09-07T20:50:36Z",
      "status": "COMPLETED",
      "workflowName": "CI"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T20:51:42Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34160924749/job/101862437934",
      "name": "macos-unit1",
      "startedAt": "2026-09-07T20:50:42Z",
      "status": "COMPLETED",
      "workflowName": "CI"
    }
  ],
  "url": "https://github.com/rodriveracom/zero-employee/pull/89"
}
```
