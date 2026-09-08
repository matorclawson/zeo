**Created:** 2026-09-08 | **Status:** PR92 and PR93 merged; elders corrections closed; full restoration open

# Issue602 self-contained acceptance and attribution closeout

PR93 merged at 185e37fdc4c1b74bd9e8d889497fe791470d42c1 on
2026-09-08T01:56:36Z. Its approved and tested head was
edc73d0c5da1651568e31a65ba452debcee836cb. The merge has the identical source
tree. Both elders close the requested corrections and retain pending-cancellation
acceptance. No additional runtime correction or review round was requested.

One elder correctly found the prior flat file incomplete: its companion 121-source
manifest and the final PR93 attribution/CI were outside the file. This revision
contains that evidence INSIDE the file. It preserves the complete 787970-byte prior
packet, then embeds the authoritative current 121-source manifest, full PR93
merge/approval/CI receipt, both new elder comments, and the offline verifier.
The manifest source offsets are relative to the retained source region, whose
absolute offset, length and SHA256 are provided in the inline evidence.

Raw Git commit and directory-tree objects bind the embedded source bytes to the
approved PR93 head and its identical merged tree. They also permit checking all
ten cancellation files for equality between reviewed94ee8896 and finalPR92head5fcba6cf.
The verifier checks Git object hashes and walks directory entries itself; it needs
only this Markdown file and Python standard library, not Git or repository access.
Copy its final Python code block to a file and run it with this Markdown as argument.
These checks establish byte consistency and Git-object attribution. They do not
independently authenticate GitHub receipts or rerun the reported CI/canaries.

All old status statements in the retained packet are historical. In particular,
PR93 former REVIEW_REQUIRED status is superseded by the embedded approved merge.
Historical canaries retain their stated94ee8896 scope. The final local gate is for
the source tree committed as edc73d0; no new runtime test execution is claimed here.

Current source and runtime behavior have not changed. Full restoration remains
open on post-activation recovery/retirement, process-crash/acknowledgement coverage,
real provider/transport authentication and controlled cutover/rollback. Same-UID
cross-seat pending cancellation and ACTIVATED-without-child retention remain explicit.
Claude login completion remains unanswered; no failed authentication check was retried.
No production actor or journal was changed. This closes packet attribution; it does
not claim Master and Sparring are restored or request another acceptance round.

## Complete prior packet retained as historical evidence

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** PR92 bounded implementation ACCEPTED; full restoration remains open

# PR92 acceptance and precise evidence correction

Both external reviewers accept the pending-cancellation implementation reviewed
at 94ee8896f19d81e9691aae36869a656e7424cd59, with no blocking code defect.
Their complete comments are preserved below. One nonblocking documentation
correction is implemented at 1f6589eb855e0de588eb3ecbadf877f73f20c0b6: the tests
inject error returns at hooks after successful storage operations. They do not
interrupt the process or force write, sync or link system calls to fail.
The complete corrected document and exact patch are included in this file.
Full verification exposed an existing launchd test-fixture defect: under this
shell's umask077, mkdir0755 created a safe0700 directory, so the unsafe-directory
test correctly observed admission and incorrectly failed. Before the fix, the
same test passed under022; a direct filesystem probe observed0700 under077.
The fixture now explicitly chmods0755 and asserts that mode before Install.
The launchd race suite passes under both masks. The full gate was rerun after
this correction. Both the failed first log and successful logs are appended.
No runtime behavior changed, and no new technical acceptance round is requested.
The final correction commit is supplied in the companion source manifest.
This guide supersedes the initial v1 draft, which preceded the fixture discovery.

The Operator merged PR92 on 2026-09-08 at 00:01:47Z, merge
39284d881a7ee2a71cbc7b84e6f90e64a6ea2c93. Its final head
5fcba6cfde4270df82ac367ac9263b5797ba47e5 integrates PR91 via 019d998,
adding the app console fixes from cd50216. The ten-file pending-cancellation
implementation is unchanged from the reviewed head; the final head and merge
have identical trees. All four required checks on that final head passed;
deep governance was SKIPPED. The separate Operator approval and successful merge
resolve the PR92 integration constraint recorded in SOW24 and the older packet.
They do not retroactively turn an issue review into a GitHub approving review.

This flat file retains the entire previously reviewed 652328-byte packet, then
appends all complete changed or additional source files from the PR91 integration
and these documentation/test corrections, plus the complete launchd package. A companion manifest points to exact byte
ranges for the complete CURRENT sources, each checked against Git objects.
Historical source sections are clearly separated from their current replacements.
Historical canaries remain evidence at 94ee8896. The new local full-gate log is
included at the end and applies to the final correction source tree identified
in the manifest. PR92 CI applies to 5fcba6c.

The second review's linked attachment returned HTTP 404 when fetched directly.
Its complete issue comment is preserved; no unseen attachment content is claimed.
The second reviewer describes O_EXCL append protection: the actual implementation
creates the temporary file exclusively, then publishes the event using an exclusive
hard link. The review is retained verbatim, with that mechanism qualified here.

Accepted scope: explicit pending permission revocation; same journal lock as
redemption; permanent old-ID and nonce fences; idempotent receipt and safe replay;
fresh target/workspace reservation reuse; preservation of active and unknown
processes. Cancellation does not stop execution or establish target vacancy.

Remaining restoration: post-activation recovery and retirement, the complete
process-crash and acknowledgement matrix, actual provider and transport evidence,
and controlled cutover/rollback including old readers refusing CANCELLED journals.
The same-UID API remains a cooperative operator boundary: a seat process can call
cancel-pending against another pending seat. It is not per-seat effect authority.
An ACTIVATED launch without a surviving child still retains its reservation.
No production actor or journal has been changed by this acceptance/correction.
The previous Claude authentication failure remains unresolved; the login-completion
question has no answer, and no failed authentication operation was retried.

Standing Operator Judge Dredd execution authority remains active. This receipt
closes the PR92 review response; it does not claim restored Master and Sparring.


# External review 1

Source: https://github.com/rodriveracom/org-zeroemployeeorg/issues/602#issuecomment-5577522694
Created: 2026-09-08T01:07:18Z

**Accept the bounded pending-cancellation implementation at `94ee8896f19d81e9691aae36869a656e7424cd59`.** I found no blocking code defect in the ten-file cancellation unit.

| Review focus                   | Disposition                                                                                                                                                                                                         |
| ------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Cancellation versus redemption | Both acquire the same journal lock and reread current state. Cancellation prevents redemption; successful redemption makes cancellation refuse, including subsequent recovery states retaining activation evidence. |
| Permanent ID/nonce fences      | Cancellation releases only target/workspace reservations. Old IDs cannot restart, old nonce hashes remain reserved, and generic `Advance` cannot manufacture cancellation.                                          |
| Replay and repeat calls        | Replay checks cancellation eligibility and preserves binding, provider and verification evidence. Repeated cancellation returns the existing event.                                                                 |
| Active or unknown execution    | Cancellation performs no process or tmux mutation. Fresh launch still uses occupied-name refusal; an older creation completing late cannot redeem its cancelled intent. Authority remains `NONE`.                   |

The supplied tests support this scope: separate-store races, an otherwise-valid unexpired nonce, reservation reuse, authenticated-socket execution and active-provider preservation. The canaries demonstrate cancellation through the actual CLI followed by fresh reservation use.

**One evidence wording correction:** `docs/terminal-pending-cancellation-20260907.md` calls the fault tests “process-interruption tests.” They inject error returns at hooks after storage operations; they do not interrupt the process or force the underlying write/sync/link syscall to fail. Change that sentence to match the packet’s accurate qualification. This does not block the bounded implementation acceptance.

I verified the packet’s **652,328 bytes and stated SHA-256**, and all **112 embedded source hashes**. I inspected the correction and supporting journal, launch and socket paths. Go is unavailable here, so execution results and live canaries remain supplied evidence, not independently rerun results.

**Pending reservation revocation is accepted; full restoration remains HELD.** Post-activation recovery, crash/acknowledgement handling, actual provider/authentication and controlled cutover—including `CANCELLED` journal compatibility and rollback—remain open. This technical review does not itself satisfy GitHub’s separate approving-review requirement.



# External review 2

Source: https://github.com/rodriveracom/org-zeroemployeeorg/issues/602#issuecomment-5577525637
Created: 2026-09-08T01:07:41Z

All 112 files hash-verify. Now the patch and the store internals.PR 92 review is above and saved to the project as `claude/ZEO-issue-602-pr92-review-2026-09-07.md`. All 112 embedded files hash-verify and the packet SHA matches.

On the three foci: no blocker.

Atomicity holds because `CancelPending` takes the same `launch.lock` flock that `Redeem` and `Advance` take, reads the current event from disk under it, and appends through the same path; `Redeem` requires CHILD_STARTED and cancel requires `canCancel`, so whichever commits first makes the other refuse. The 32-trial race test uses two separate `Store` instances, which means separate open-file descriptions and real flock contention rather than the in-process mutex. The O_EXCL append is an independent second guard against a lockless double writer. The coordinator clears its cached nonce/proof only on a nil result, so a losing cancel leaves the winner's proof intact.

Fences are permanent by construction: a nonce hash ever seen is refused in `Begin` regardless of state, an old ID can only return its own CANCELLED event, `Advance` refuses `next == Cancelled` so `CancelPending` is the only writer, `allowed(Cancelled, *)` is false everywhere, and replay refuses a CANCELLED event whose predecessor was not cancellable. The test walks all four eligible states past expiry and checks each fence, plus the unexpired-nonce case.

Preservation is enforced through `canCancel` requiring empty `Verification` and `Provider`; since only `Redeem` sets `Verification`, a RECOVERY_REQUIRED reached after activation is not cancellable while one reached from pre-creation drift is. Nothing is signalled or deleted; a still-alive cancelled child fails the state checks and exits, and a lingering tmux session correctly blocks the next launch into a cancellable RECOVERY_REQUIRED. Both canaries at `94ee8896` show the CLI cancel twice, one event, fresh launch reusing the reservation, and refusal against the active provider.

Two notes for the next unit rather than this one. `cancel-pending` sits behind the same-UID boundary like every `terminal.*` method, so a provider process inside a seat can revoke any pending launch, including another seat's; that is the documented cooperative model and bounded to pending, but it is the first revoking operation reachable from inside a seat. And the ACTIVATED-without-child wedge from my M-C is correctly refused here, so it keeps its reservation until the post-activation stop/recovery unit lands. The journal-compatibility caveat is real: older readers fail closed on CANCELLED.

One governance line for the record: this is a technical finding, not the separate GitHub approval the branch rule requires — that decision stays with the operator.

[issue-602-pr92-review-2026-09-07.md](https://github.com/user-attachments/files/31932121/issue-602-pr92-review-2026-09-07.md)


## PR92 merge and final-head checks

```json
{"headRefOid":"5fcba6cfde4270df82ac367ac9263b5797ba47e5","mergeCommit":{"oid":"39284d881a7ee2a71cbc7b84e6f90e64a6ea2c93"},"mergedAt":"2026-09-08T00:01:47Z","reviews":[{"id":"PRR_kwDOTyiKvc8AAAABMiCTig","author":{"login":"rodriveracom"},"authorAssociation":"OWNER","body":"","submittedAt":"2026-09-07T23:58:10Z","includesCreatedEdit":false,"reactionGroups":[],"state":"APPROVED","commit":{"oid":"5fcba6cfde4270df82ac367ac9263b5797ba47e5"}}],"state":"MERGED","statusCheckRollup":[{"__typename":"CheckRun","completedAt":"2026-09-07T23:59:01Z","conclusion":"SUCCESS","detailsUrl":"https://github.com/rodriveracom/zero-employee/actions/runs/34171777986/job/101893307996","name":"python","startedAt":"2026-09-07T23:58:23Z","status":"COMPLETED","workflowName":"CI"},{"__typename":"CheckRun","completedAt":"2026-09-07T23:59:27Z","conclusion":"SUCCESS","detailsUrl":"https://github.com/rodriveracom/zero-employee/actions/runs/34171777971/job/101893307888","name":"zeo","startedAt":"2026-09-07T23:58:30Z","status":"COMPLETED","workflowName":"zeo"},{"__typename":"CheckRun","completedAt":"2026-09-07T23:58:21Z","conclusion":"SKIPPED","detailsUrl":"https://github.com/rodriveracom/zero-employee/actions/runs/34171777971/job/101893308551","name":"zeo-deep-governance","startedAt":"2026-09-07T23:58:21Z","status":"COMPLETED","workflowName":"zeo"},{"__typename":"CheckRun","completedAt":"2026-09-08T00:01:35Z","conclusion":"SUCCESS","detailsUrl":"https://github.com/rodriveracom/zero-employee/actions/runs/34171777986/job/101893307997","name":"go","startedAt":"2026-09-07T23:58:23Z","status":"COMPLETED","workflowName":"CI"},{"__typename":"CheckRun","completedAt":"2026-09-07T23:59:24Z","conclusion":"SUCCESS","detailsUrl":"https://github.com/rodriveracom/zero-employee/actions/runs/34171777986/job/101893307902","name":"macos-unit1","startedAt":"2026-09-07T23:58:28Z","status":"COMPLETED","workflowName":"CI"}],"url":"https://github.com/rodriveracom/zero-employee/pull/92"}

```

## Historical reviewed packet, preserved in full

The following packet is historical evidence at 94ee8896. Its then-open merge and review status is superseded by the acceptance above. The current-source replacements after it include the final PR91 integration and the documentation correction; its original canaries remain scoped to 94ee8896.

# Current follow-up head: 94ee8896f19d81e9691aae36869a656e7424cd59

PR: https://github.com/rodriveracom/zero-employee/pull/92

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** Implemented recovery unit; full restoration HELD

# Pending console cancellation and reservation recovery

The Operator reaffirmed Judge Dredd authority: Principal decides and executes
restoration work directly. Both prior reviews accepted the console increment at
0daebe35; those full reviews are retained below as the scope baseline, not as
acceptance of this NEW cancellation unit. PR89 merged at c5b649d. PR90 subsequently merged native console observation work
at 91da4f8; the pending-cancellation branch integrates that trunk in 94ee8896.
The patch below uses 91da4f8 as its base and isolates the ten-file cancellation
change. Complete current source also includes the newly landed observation code.

## Concrete operation

`zeo terminal cancel-pending --runtime-root /absolute/private/runtime --id launch-id`

The prior runtime reserved every target/workspace forever, including failed
unactivated launches. A timeout or lost challenge therefore could not be recovered
with a new launch ID. This unit introduces explicit pending cancellation. It
appends CANCELLED using the same cross-process journal lock as Redeem. Eligible
states are INTENDED, TARGET_RESERVED, CHILD_STARTED and RECOVERY_REQUIRED only
when activation verification and provider evidence have never been recorded.
Expiry does not prevent cancellation. If activation wins first, cancel refuses.

Cancelled IDs and nonce hashes remain permanently reserved. Only target/workspace
claims may be reused by a fresh ID/spec/nonce. Same-ID retries cannot respawn;
late old Advance and Redeem operations refuse. Generic Advance cannot bypass the
special cancellation method. Journal replay verifies the transition and empty
prior activation/provider evidence. Repeat cancellation returns the same event.
The API clears cached pending nonce/proof after a successful or replayed receipt.

This is revocation of pending permission, not physical cleanup. No process, pane,
session, checkout or organizational binding is signalled, deleted or adopted.
A late old tmux creation may finish, but its cancelled child cannot activate. An
occupied target still causes the normal new-session refusal and is preserved.
Post-activation histories, including stopped providers, retain reservations and
need the subsequent explicit stop/recovery unit. Cancellation grants no authority.

The API uses the existing authenticated same-UID operator-socket boundary, not
per-seat effect authority. It is explicitly operator-invoked. Unknown fields and
nonce/spec parameters refuse. A cancelled status is NOT_ACTIVATED, never a false
running or identity-verification claim.

## Behavioral evidence

- Cancellation of each pending state after expiry; fresh target/workspace reuse;
  permanent old-ID and nonce refusal; replay without another event.
- A specifically unexpired nonce with valid timestamps/proof still cannot redeem
  after cancellation, and a late old launcher cannot advance.
- Cancellation racing Redeem across separate Store instances: exactly one winner
  in each of 32 trials, with the final state CANCELLED or ACTIVATED.
- Activation and post-activation recovery/stopped states refuse cancellation and
  retain their reservations.
- Injected write/sync/link/directory-sync errors: before linking, the prior state
  and reservation remain; after linking, committed cancellation is reconciled,
  old redemption refuses and a fresh reservation succeeds. These are injected
  error returns, not a separate SIGKILL at every filesystem instruction or a
  power-loss durability proof. The broader crash matrix remains open.
- Real authenticated Unix socket cancellation, idempotent receipt, cache clearing,
  invalid-parameter and unauthenticated-call refusal, and unchanged caller process.
- Both live canaries seed a pending predecessor with the exact target/workspace,
  cancel through the actual clean binary CLI twice, verify one durable event, then
  successfully launch a fresh console. Cancellation of the active provider is
  refused and its exact record/process stays unchanged. Existing reconnect,
  coordinator SIGKILL, no-respawn and Principal-preservation checks still run.

The full local gate is rerun after integrating trunk, including the additional
unexpired-nonce regression. Final CI checks cover the complete submitted tree.
Both canaries use a clean binary at that same head. All logs are embedded;
source offsets/hashes are checked against the Git objects.

## Deployment and remaining work

Older runtime readers do not understand CANCELLED and fail closed. Do not mix
old and new binaries against a journal containing this state; the production
cutover/rollback gate must account for journal compatibility. Tests and canaries
use isolated journals; no production actor or journal was changed here.

Next work remains post-activation stop/recovery, complete crash/acknowledgement
coverage, actual provider and transport/authentication evidence, and controlled
cutover with rollback/bridge parity. The historical Claude login checkpoint is
still a credential fact to resolve, not an execution-permission request. Pending
cancellation makes the pre-activation reservation recoverable without pretending
those other gates are complete.

Review focus: cancellation versus redemption atomicity, replay/reuse fences and
preservation of active or unknown processes. The decision is already filed in
SOW-21 under the Operator's standing execution authority. GitHub's separate
required-review/check rules remain platform constraints on integration.

Automatic merge was attempted and GitHub refused because it is disabled for the
repository. The current account has WRITE permission; it cannot change that
setting or satisfy the one-separate-approval rule itself. This is a platform
constraint, not a renewed request to authorize implementation.


## Full external review: external-review-1-v1.md

**I accept the PR89 correction at `0daebe352c3d8df31109833b018ac16881040407` for M-D/L-C and the bounded M-C finding.** I found no blocking defect in the reviewed changes. The accepted tag correction remains closed.

| Finding                                     | Review disposition                                                                                                                                                                                                                                     |
| ------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| **M-D / L-C: submodule recursion**          | Resolved within the managed Git execution boundary. Push and fetch inject `--no-recurse-submodules` after validating caller arguments. Caller recursion flags remain refused; push retains explicit source/destination binding and `--no-follow-tags`. |
| **M-C: knowingly late activation attempts** | Resolved. The twelve-second preflight runs before the first call and every retry, using constants shared with the actual service timeouts. Ambiguous transport outcomes still stop without retry.                                                      |

The regressions support those conclusions. Push tests check the complete submodule remote ref/commit set while confirming superproject success. Fetch tests check object absence and include an explicitly recursive positive control. Deadline tests distinguish insufficient initial time, depleted retry time and successful finite-budget operation.

The M-C limitation is correctly stated: **checking available time does not make redemption and acknowledgement atomic.** Scheduling delays, persistent slowness, lost replies and post-acknowledgement/pre-exec failure remain recovery concerns. This correction should not close those broader gates.

I verified the packet’s stated size and SHA-256, checked all 90 embedded source hashes, and inspected the ten-file correction and supporting execution paths. The supplied regression, full-gate, CI and exact-head canary evidence is consistent with the claims. I did **not** independently run the Go suite or live canaries.

This is a favorable technical review of the specified correction. GitHub’s required approval and branch-protection checks remain separate. **Full Master/Sparring restoration remains HELD** on reservation release, timeout/crash recovery, actual provider/authentication evidence and controlled cutover with rollback.



## Full external review: external-review-2-v1.md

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


## Complete current source

### Source: `.github/workflows/ci.yml`

SHA-256: `a7da76040c0a76fe31b7a5edb6bc1a96940fc6829a282c687746b0b291ef1b1a`. Full file, 62 original lines.

```text
name: CI

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]
    types: [opened, synchronize, reopened, ready_for_review]

concurrency:
  group: ci-${{ github.event.pull_request.number || github.run_id }}
  cancel-in-progress: ${{ github.event_name == 'pull_request' }}

jobs:
  python:
    if: ${{ github.event_name != 'pull_request' || github.event.pull_request.draft == false }}
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - uses: astral-sh/setup-uv@v5
        with:
          enable-cache: true
      - name: Sync
        run: uv sync --group dev

      - name: Monorepo project registry
        run: make verify-projects

      - name: Python verification and distribution coexistence
        run: make verify-python

  go:
    if: ${{ github.event_name != 'pull_request' || github.event.pull_request.draft == false }}
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - uses: actions/setup-go@v5
        with:
          go-version: "1.27.0"
          cache: true
      - name: Go verification and portable crash recovery
        run: make verify-go

  macos-unit1:
    if: ${{ github.event_name != 'pull_request' || github.event.pull_request.draft == false }}
    runs-on: macos-14
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - uses: actions/setup-go@v5
        with:
          go-version: "1.27.0"
          cache: true
      - name: Require Apple Silicon
        run: test "$(uname -m)" = "arm64"
      - name: Real launchd Unit 1 gate
        run: make go-unit1-gate-macos
```

### Source: `.github/workflows/zeo.yml`

SHA-256: `b4b5c4c1040b914bdc5b591a36df0f6ee5abd79686528e8f77ccf6f71b9df848`. Full file, 168 original lines.

```text
name: zeo

on:
  pull_request:
    types: [opened, synchronize, reopened, ready_for_review]
  push:
    branches: [main]
  workflow_dispatch:
    inputs:
      deep_governance:
        description: "Run explicit changed-file SOW/ruling validation"
        required: false
        type: boolean
        default: false

concurrency:
  group: zeo-${{ github.event.pull_request.number || github.run_id }}
  cancel-in-progress: ${{ github.event_name == 'pull_request' }}

jobs:
  zeo:
    name: zeo
    if: ${{ github.event_name != 'pull_request' || github.event.pull_request.draft == false }}
    runs-on: ubuntu-slim
    timeout-minutes: 5
    steps:
      - name: Checkout
        uses: actions/checkout@v4
        with:
          fetch-depth: 0

      - name: Install uv
        uses: astral-sh/setup-uv@v5
        with:
          enable-cache: true

      - name: Install zero-employee (zeo) from checkout
        run: uv tool install .

      - name: ZEO CLI smoke
        run: uv tool run --from zero-employee zeo --version

      - name: Required changed-governance gate
        env:
          NO_COLOR: "1"
        run: |
          set -euo pipefail
          if [ "${{ github.event_name }}" = "pull_request" ]; then
            BASE="${{ github.event.pull_request.base.sha }}"
            HEAD="${{ github.event.pull_request.head.sha }}"
            RANGE="${BASE}...${HEAD}"
          elif [ "${{ github.event_name }}" = "workflow_dispatch" ]; then
            git fetch origin main
            BASE="$(git merge-base origin/main HEAD)"
            RANGE="${BASE}...HEAD"
          else
            BEFORE="${{ github.event.before }}"
            if [ -z "$BEFORE" ] || [ "$BEFORE" = "0000000000000000000000000000000000000000" ]; then
              git fetch origin main
              BASE="$(git merge-base origin/main HEAD)"
              RANGE="${BASE}...HEAD"
            else
              RANGE="${BEFORE}...${{ github.sha }}"
            fi
          fi

          CHANGED=$(uv run python scripts/changed_governance.py --range "$RANGE")
          if [ -z "$CHANGED" ]; then
            echo "No changed sow/ or ruling/ .md files in this range."
            exit 0
          fi

          echo "Files to check:"
          echo "$CHANGED"
          echo ""

          COMMIT_CHECK_PATHS=()
          while IFS= read -r f; do
            [ -z "$f" ] && continue
            [ -f "$f" ] || continue
            COMMIT_CHECK_PATHS+=("$f")
          done <<< "$CHANGED"

          if [ "${#COMMIT_CHECK_PATHS[@]}" -gt 0 ] && ! uv run zeo --commit-check "${COMMIT_CHECK_PATHS[@]}"; then
            echo "One or more sow/ruling files failed zeo --commit-check." >&2
            exit 1
          fi

          echo ""
          echo "Required CI validated changed SOW/ruling files. The manual deep gate remains available through workflow dispatch."

  zeo-deep-governance:
    name: zeo-deep-governance
    if: ${{ github.event_name == 'workflow_dispatch' && inputs.deep_governance }}
    runs-on: ubuntu-latest
    timeout-minutes: 10
    steps:
      - name: Checkout
        uses: actions/checkout@v4
        with:
          fetch-depth: 0

      - name: Install uv
        uses: astral-sh/setup-uv@v5
        with:
          enable-cache: true

      - name: Install zero-employee (zeo) from checkout
        run: uv tool install .

      - name: Corpus-wide integrity check (ruling/SOW n-collisions)
        run: |
          if [ -f "claude-md/CLAUDE.md" ]; then
            uv tool run --from zero-employee zeo --commit-check-corpus
          else
            echo "No claude-md/CLAUDE.md marker — this repo is not a zeo corpus root, nothing to check."
          fi

      - name: Per-file commit-check (changed sow/ and ruling/ files)
        env:
          NO_COLOR: "1"
        run: |
          set -euo pipefail
          if [ "${{ github.event_name }}" = "pull_request" ]; then
            BASE="${{ github.event.pull_request.base.sha }}"
            HEAD="${{ github.event.pull_request.head.sha }}"
            RANGE="${BASE}...${HEAD}"
          elif [ "${{ github.event_name }}" = "workflow_dispatch" ]; then
            git fetch origin main
            BASE="$(git merge-base origin/main HEAD)"
            RANGE="${BASE}...HEAD"
          else
            BEFORE="${{ github.event.before }}"
            if [ -z "$BEFORE" ] || [ "$BEFORE" = "0000000000000000000000000000000000000000" ]; then
              git fetch origin main
              BASE="$(git merge-base origin/main HEAD)"
              RANGE="${BASE}...HEAD"
            else
              RANGE="${BEFORE}...${{ github.sha }}"
            fi
          fi

          CHANGED=$(uv run python scripts/changed_governance.py --range "$RANGE")

          if [ -z "$CHANGED" ]; then
            echo "No sow/ or ruling/ .md files changed in this range — nothing to lint."
            exit 0
          fi

          echo "Files to check:"
          echo "$CHANGED"
          echo ""

          FAILED=0
          while IFS= read -r f; do
            [ -z "$f" ] && continue
            [ -f "$f" ] || continue
            echo "-- checking $f --"
            if ! uv tool run --from zero-employee zeo --commit-check "$f"; then
              echo "-- FAILED: $f --"
              FAILED=1
            fi
          done <<< "$CHANGED"

          if [ "$FAILED" -ne 0 ]; then
            echo "One or more sow/ruling files failed zeo --commit-check." >&2
            exit 1
          fi
```

### Source: `.release/operator-console-feasibility.md`

SHA-256: `897ac12f1831d8f26a2731ebdd10a0cdd2620908f3c40d0d90b7f3e6f10d5e5d`. Full file, 6 original lines.

```text
kind: minor

Add an opt-in native Operator console feasibility build and runtime-owned,
explicitly admitted read-only tmux snapshots. Unmapped panes stay hidden;
replacement, expiry and withdrawal refuse content. This is not interactive
terminal support and does not confer seat authority or credential verification.
```

### Source: `.release/seat-profile-verification.md`

SHA-256: `4ceede0f27bf6b34af36ae85f1c3b31a19cec8f59024987d036f4ec693248cc4`. Full file, 8 original lines.

```text
# Verify explicit host credential profiles

kind: minor

Add terminal profile-check with pinned host files, bounded authentication evidence,
fresh process-local identity settings and explicit workspace verification. Refuse
unsafe filesystem paths, identity drift and local Git authentication overrides;
do not infer HTTPS permission, actor activation or organizational authority.
```

### Source: `.release/terminal-accepted-followups.md`

SHA-256: `fde5984f1cc5817959f3be6583159963116b812ae1445c6b9a650d94016cd98b`. Full file, 8 original lines.

```text
# Bind console pushes and retry non-consuming activation refusals

kind: patch

Restrict console pushes to the assigned branch with explicit source/destination
refs, retry acknowledged pre-redemption activation refusals while the binding
remains valid, remove redundant status walks, and use kernel cwd. Canary logs now
report individually observed regressions and measured local verification time.
```

### Source: `.release/terminal-action-identity.md`

SHA-256: `e91bbc8e0eb596b2fb4a47a4e0cd42b14b8692e22eaf00b305d03e9d5a34bf9e`. Full file, 11 original lines.

```text
# Recheck console identity at the Git action boundary

kind: minor

Install per-console Git and GitHub CLI entry points that rebuild the pinned
credential environment, require a descendant of the activated provider, and
recheck workspace, branch, remote-routing and profile identity before execution.
Network operations refresh API and SSH authentication before final revalidation.
Console spec v2 adds a remote-routing digest; v1 specs require explicit replanning.
This cooperative command boundary does not grant effect authority or sandbox
same-user processes. Unsupported identity overrides and signing policies refuse.
```

### Source: `.release/terminal-activation-journal.md`

SHA-256: `b2431b830f476bd1c31a73c254f4a38cf92558a40bc19f8abdf2ee1388fb886c`. Full file, 7 original lines.

```text
# Journal single-use terminal launcher activation

kind: no-user-change

Add kernel process/Unix-peer identity and an append-only, process-fenced activation
journal with exclusive target/workspace reservations and single-use nonce redemption.
These internal components do not yet launch providers or grant actor authority.
```

### Source: `.release/terminal-commit-option-clusters.md`

SHA-256: `bbad47f067ccea7974248a095ad594ad8a82f128dfdd0419e2498ba14000fc8d`. Full file, 7 original lines.

```text
# Refuse compact commit author overrides

kind: patch

Reject attached and clustered Git commit options that can reuse another commit's
author, including -CHEAD, -cHEAD and -aCHEAD. The console command guard accepts only
known message/file short-option forms and standalone supported flags.
```

### Source: `.release/terminal-console-canary-readiness.md`

SHA-256: `468b71a7cc3d12c6215f4430c0363f78801ff7736fec05c7699cb88bb6e37967`. Full file, 8 original lines.

```text
# Distinguish process observation from console readiness in the live canary

kind: no-user-change

Wait for the disposable provider's explicit startup acknowledgement and tmux's
session-changed event before exercising client detach. Inspect joined scrollback
for terminal assertions instead of assuming the initial screen remains visible.
Runtime process status still reports observed execution, not provider readiness.
```

### Source: `.release/terminal-inspection-cli.md`

SHA-256: `c5911d70c97d369b4cb6806cc16081cea5142984eda402a3ac8e1eb824c50faa`. Full file, 7 original lines.

```text
# Inspect inherited tmux seats from the runtime CLI

kind: minor

Expose terminal inspect, plan and status using explicit socket selection and
executable provenance. Plans persist only terminal evidence; current status
refuses changed panes and never grants actor or credential authority.
```

### Source: `.release/terminal-no-follow-tags.md`

SHA-256: `e2307bfb0bd15126da20ddda4428db22bcb5b4a51610899b10d77cfac70335b2`. Full file, 7 original lines.

```text
# Disable automatic tag publication from console pushes

kind: patch

Force tag following off for assigned-branch pushes even when Git configuration
enables it. Regression coverage checks the complete remote ref set with a
reachable annotated tag, an ambiguous lightweight tag and a foreign upstream.
```

### Source: `.release/terminal-operator-console.md`

SHA-256: `5919d7c77bec628d0433882dc193bdc3d65d90c4a510f2b44e2e68cf7ea7b862`. Full file, 10 original lines.

```text
# Launch explicitly configured operator consoles

kind: minor

Wire private pinned console specifications to the runtime coordinator. Launches
reserve targets and workspaces before creating a new tmux session, authenticate
the launcher using kernel peer identity, deliver a single-use challenge outside
tmux metadata, and record provider process evidence separately from activation.
Status reconciles an already activated provider after coordinator interruption;
no terminal operation admits an actor or automatically retries an ambiguous spawn.
```

### Source: `.release/terminal-os-process-start.md`

SHA-256: `d5204e2636a04e9b371becb6ef5b7fddcce8adda850899e9d582e4f6c9372085`. Full file, 9 original lines.

```text
# Use actual OS process start evidence for tmux inventory

kind: breaking

Replace the nonexistent tmux pane_created format with OS process-start observations
and bracket collection to reject server, topology or process drift. Terminal
observation and adoption-plan v2 explicitly name pane_process_started_at and
second-precision OS evidence. Historical v1 schemas and fixtures are preserved;
old records require a fresh v2 observation instead of inferred migration.
```

### Source: `.release/terminal-pending-cancellation.md`

SHA-256: `b33fe3d9d024c4c5c89d6ca2d553dd9e495ae2e5144d3d265a4ee0d52e642a26`. Full file, 7 original lines.

```text
# Cancel unactivated console launches durably

kind: patch

Add terminal cancel-pending to revoke a pending launch and release its target and
workspace reservation for a fresh intent. Cancellation races atomically with
activation, preserves the old ID and nonce, and never kills terminal resources.
```

### Source: `.release/terminal-recursion-and-deadline.md`

SHA-256: `0bdebeb35e5828abe98bd2d1dd59e1cde58f246d14ddf08cf1715fe239523272`. Full file, 7 original lines.

```text
# Contain console network commands and activation retry timing

kind: patch

Disable submodule recursion in constructed push and fetch commands so they reach
only the audited origin. Refuse activation attempts when the remaining child
lifetime cannot fit the existing full dial and request window.
```

### Source: `.release/terminal-review-corrections.md`

SHA-256: `6dc685a126f367d73d94fea0f48a924e20b08930f633bf20782236d136f80867`. Full file, 8 original lines.

```text
---
kind: patch
---

Correct operator-console action guards for exact options, actual repository cwd,
configured push behavior and read-only gh scope. Reuse fresh launch authentication
for local activation, check build revision before nonce delivery, support linked
worktrees, and bind uncached live-canary evidence to the reviewed runtime revision.
```

### Source: `Makefile`

SHA-256: `f5aade22f374eb282daf3f212e4cfaa92b07d24d59f6ac2ba504d1b91a464316`. Full file, 356 original lines.

```text
# ============================================================
# sovereignagents — zeo Makefile
# ============================================================

GREEN  := $(shell tput -Txterm setaf 2 2>/dev/null || echo "")
YELLOW := $(shell tput -Txterm setaf 3 2>/dev/null || echo "")
WHITE  := $(shell tput -Txterm setaf 7 2>/dev/null || echo "")
BLUE   := $(shell tput -Txterm setaf 4 2>/dev/null || echo "")
RED    := $(shell tput -Txterm setaf 1 2>/dev/null || echo "")
RESET  := $(shell tput -Txterm sgr0 2>/dev/null || echo "")

SHELL := /bin/bash

VENV_NAME := .venv
REPO_ROOT := $(shell pwd)
PYTHON := $(REPO_ROOT)/$(VENV_NAME)/bin/python
UV := $(shell command -v uv 2>/dev/null || echo "uv")

# APP-V0 never reads a secret from Make. The transaction contains only
# non-secret identifiers and governed receipts; the private key stays in the
# macOS Keychain. Use an absolute path so a wrong checkout cannot select an
# unintended file.
APP_V0_TRANSACTION ?=
APP_V0_CONFIRM ?=
CI_USAGE_ROOT ?= $(HOME)/.local/share/zeo
CI_USAGE_SNAPSHOT ?=
CI_USAGE_DATE ?=

SRC := src/zero_employee
TESTS := tests

.DEFAULT_GOAL := help

help: ## Show this help menu
	@echo ""
	@echo "${YELLOW}zero-employee — Development & Governance Guide${RESET}"
	@echo ""
	@echo "${YELLOW}Setup:${RESET}"
	@echo "  ${GREEN}make setup${RESET}             - Full dev setup (venv + editable install + dev deps)"
	@echo "  ${GREEN}make check-env${RESET}         - Verify virtual environment & imports"
	@echo ""
	@echo "${YELLOW}THE GATE (run before every commit):${RESET}"
	@echo "  ${GREEN}make verify${RESET}            - Umbrella gate (project registry + active projects)"
	@echo "  ${GREEN}make verify-projects${RESET}   - Validate monorepo project topology"
	@echo "  ${GREEN}make verify-runtime${RESET}    - zeo-runtime gate (Python + Go)"
	@echo "  ${GREEN}make verify-app${RESET}        - Build and test the frontend-only voice POC"
	@echo "  ${GREEN}make verify-python${RESET}     - Python format, lint, tests, and distribution"
	@echo "  ${GREEN}make verify-go${RESET}         - Go format, vet, race tests, and crash gate"
	@echo "  ${GREEN}make meeting-runtime-test${RESET} - Focused meeting ledger, protocol, and socket tests"
	@echo "  ${GREEN}make verify-full${RESET}       - Clean caches + reinstall + full verify"
	@echo ""
	@echo "${YELLOW}Individual Checks:${RESET}"
	@echo "  ${GREEN}make format${RESET}            - Auto-fix code formatting (ruff)"
	@echo "  ${GREEN}make format-check${RESET}      - Check formatting only"
	@echo "  ${GREEN}make lint${RESET}              - Run ruff linting checks"
	@echo "  ${GREEN}make typecheck${RESET}         - Run mypy type checking"
	@echo "  ${GREEN}make test${RESET}              - Run pytest suite via uv"
	@echo "  ${GREEN}make dogfood${RESET}           - Run zeo on sovereignagents corpus"
	@echo ""
	@echo "${YELLOW}Tool Installation:${RESET}"
	@echo "  ${GREEN}make install-tool${RESET}      - Install zeo globally via uv tool"
	@echo ""
	@echo "${YELLOW}APP-V0 GitHub delivery:${RESET}"
	@echo "  ${GREEN}make app-v0-help${RESET}       - Print the safe activation sequence"
	@echo "  ${GREEN}make app-v0-build${RESET}      - Build the local Go delivery binary"
	@echo "  ${GREEN}make app-v0-daemon-status${RESET} - Report launchd state without changing it"
	@echo "  ${GREEN}make app-v0-preflight APP_V0_TRANSACTION=/absolute/path.json${RESET}"
	@echo "                            - Check local prerequisites without contacting GitHub"
	@echo ""
	@echo "${YELLOW}CI usage measurement:${RESET}"
	@echo "  ${GREEN}make ci-usage-help${RESET}       - Print the safe CI-C2 receipt walkthrough"
	@echo "  ${GREEN}make ci-usage-record CI_USAGE_SNAPSHOT=/absolute/path.json${RESET}"
	@echo "  ${GREEN}make ci-usage-show CI_USAGE_DATE=YYYY-MM-DD${RESET}"
	@echo ""
	@echo "${YELLOW}Clean:${RESET}"
	@echo "  ${GREEN}make clean-caches${RESET}      - Remove test/lint caches and pyc files"
	@echo "  ${GREEN}make clean${RESET}             - Remove build artifacts and caches"
	@echo "  ${GREEN}make clean-all${RESET}         - Remove build artifacts and .venv"
	@echo ""
	@awk 'BEGIN {FS = ":.*## "} /^[a-zA-Z0-9_.-]+:.*## / {printf "  ${YELLOW}%-20s${GREEN}%s${RESET}\n", $$1, $$2}' $(MAKEFILE_LIST)
	@echo ""

.PHONY: env
env: ## Create virtual environment using uv
	@echo "${BLUE}Creating virtual environment with uv...${RESET}"
	# --clear: never prompt when .venv already exists. An interactive "replace it?"
	# confirmation during `make verify-full` leaves leftover keystrokes (e.g. typing
	# "yes" when only "y" is consumed) in the shell buffer as a bogus next command.
	@$(UV) venv --clear $(VENV_NAME)
	@echo "${GREEN}✓ Virtual environment created in $(VENV_NAME)${RESET}"

.PHONY: install
install: ## Install zeo in editable mode, plus the dev dependency group
	@echo "${BLUE}Installing zero-employee in editable mode...${RESET}"
	@if [ ! -d "$(VENV_NAME)" ]; then $(MAKE) --no-print-directory env; fi
	@$(UV) pip install -e . --python $(PYTHON)
	@$(UV) pip install --group dev --python $(PYTHON)
	@echo "${GREEN}✓ zeo installed${RESET}"

.PHONY: hooks
hooks: ## Activate the tracked git hooks in .githooks (survives a fresh clone)
	@echo "${BLUE}Activating tracked git hooks...${RESET}"
	@git config core.hooksPath .githooks
	@chmod +x .githooks/* 2>/dev/null || true
	@echo "${GREEN}✓ core.hooksPath = .githooks (pre-commit: format+lint, pre-push: tests + changed governance files)${RESET}"

.PHONY: setup
setup: ## Create environment and install all dependencies
	@echo "${BLUE}Setting up zeo development environment...${RESET}"
	@$(MAKE) --no-print-directory env
	@$(MAKE) --no-print-directory install
	@$(MAKE) --no-print-directory hooks
	@$(MAKE) --no-print-directory check-env

.PHONY: check-env
check-env: ## Verify virtual environment is active and zero_employee is importable
	@echo "${BLUE}Checking environment...${RESET}"
	@if [ ! -f "$(PYTHON)" ]; then echo "${RED}Virtual environment not found at $(PYTHON). Run 'make setup'.${RESET}"; exit 1; fi
	@$(PYTHON) --version
	@$(PYTHON) -c "import zero_employee; print(f'OK: zero_employee at {zero_employee.__file__}')" || (echo "${RED}Import failed — run 'make setup'${RESET}" && exit 1)
	@echo "${GREEN}✓ Environment check passed${RESET}"

.PHONY: verify
verify: verify-projects verify-runtime ## Umbrella verification gate: topology + every ACTIVE project
	@echo ""
	@echo "${GREEN}=== make verify GREEN (registry + active projects) ===${RESET}"

.PHONY: verify-projects
verify-projects: ## Validate projection-only project manifests and path ownership
	@$(UV) run python scripts/check_project_registry.py

.PHONY: verify-runtime
verify-runtime: verify-python verify-go ## zeo-runtime gate: Python compatibility plus Go runtime

.PHONY: verify-app
verify-app: app-test app-build ## Build and test the frontend-only ZEO voice POC
	@echo "${GREEN}=== make verify-app GREEN ===${RESET}"

.PHONY: app-build app-test app-local-voice app-local-voice-models app-local-summary-model app-local-summary-test app-local-voice-test app-recording-transcriber-test app-live-speech-test protocol-check
app-build: ## Build the native ZEO app without launching it
	@NO_LAUNCH=1 ./app/ZEOPlayground/build-playground.sh

app-test: ## Run deterministic voice-command and architecture checks
	@./app/ZEOPlayground/test-playground.sh

app-local-voice: ## Build pinned llama.cpp and the native NeuCodec decoder
	@./app/ZEOPlayground/build-local-voice.sh

app-local-voice-models: ## Fetch gated NeuTTS weights and verify upstream digests
	@./app/ZEOPlayground/prepare-local-voice.sh

app-local-summary-model: ## Fetch the pinned local meeting-summary model
	@./app/ZEOPlayground/prepare-local-summary.sh

app-local-summary-test: ## Exercise llama.cpp summary generation against a grounded meeting fixture
	@./app/ZEOPlayground/test-local-summary.sh

app-local-voice-test: ## Verify native binaries, linkage, refusal and installed model digests
	@./app/ZEOPlayground/test-local-voice.sh

app-recording-transcriber-test: ## Exercise macOS 26 long-form transcription on a local audio fixture
	@./app/ZEOPlayground/test-recording-transcriber.sh

app-live-speech-test: ## Stream audio buffers through the macOS 26 long-form transcription channel
	@./app/ZEOPlayground/test-live-speech-transcriber.sh

protocol-check: ## Frontend POC has no runtime protocol adapter
	@! rg -n 'URLSession|zeo\.surface-spec|zeo\.surface-moment' app/ZEOPlayground

.PHONY: verify-python
verify-python: ## Python format, lint, tests, wheel/sdist isolation, and installed entry point
	@echo "${BLUE}Running Python doctrine gate...${RESET}"
	@echo ""
	@echo "${BLUE}[1/5] format-check${RESET}"
	@$(MAKE) --no-print-directory format-check
	@echo ""
	@echo "${BLUE}[2/5] lint${RESET}"
	@$(MAKE) --no-print-directory lint
	@echo ""
	@echo "${BLUE}[3/5] release-fragment${RESET}"
	@$(UV) run python scripts/check_release_fragment.py
	@echo ""
	@echo "${BLUE}[4/5] test${RESET}"
	@$(MAKE) --no-print-directory test
	@echo ""
	@echo "${BLUE}[5/5] Python distribution coexistence${RESET}"
	@$(UV) run python scripts/check_python_distribution.py
	@echo ""
	@echo "${GREEN}=== make verify-python GREEN ===${RESET}"

.PHONY: build-go
build-go: ## Build the Go product binary without replacing Python zeo on PATH
	@mkdir -p bin
	@go build -o bin/zeo ./cmd/zeo

.PHONY: app-v0-help app-v0-build app-v0-daemon-install app-v0-daemon-start app-v0-daemon-stop app-v0-daemon-status app-v0-preflight app-v0-integrate
app-v0-help: ## Print the APP-V0 activation and canary sequence
	@echo ""
	@echo "${YELLOW}APP-V0 safe path${RESET}"
	@echo "  1. Read docs/github-app-delivery.md completely."
	@echo "  2. Run: make app-v0-build"
	@echo "  3. Run once: make app-v0-daemon-install"
	@echo "  4. Run: make app-v0-daemon-start"
	@echo "  5. Verify: make app-v0-daemon-status"
	@echo "  6. Complete the documented GitHub App and Keychain ceremony."
	@echo "  7. Obtain a machine-generated, secret-free transaction JSON. Do not hand-author it."
	@echo "  8. Run: make app-v0-preflight APP_V0_TRANSACTION=/absolute/path.json"
	@echo "  9. Canary only: make app-v0-integrate APP_V0_TRANSACTION=/absolute/path.json APP_V0_CONFIRM=MERGE_EXACT_HEAD"
	@echo " 10. Require the two App checks only after the canary is independently certified."
	@echo ""
	@echo "The integrate target can merge a PR. The preflight target cannot."

app-v0-build: build-go ## Build bin/zeo for APP-V0 without installing or starting anything
	@echo "${GREEN}APP-V0 binary ready at $(REPO_ROOT)/bin/zeo${RESET}"

app-v0-daemon-install: app-v0-build ## Install the local launchd definition; does not start it
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}APP-V0 daemon installation requires macOS${RESET}"; exit 1)
	@./bin/zeo daemon install
	@echo "${GREEN}launchd definition installed; run make app-v0-daemon-start${RESET}"

app-v0-daemon-start: app-v0-build ## Start or restart the installed ZEO launchd service
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}APP-V0 daemon start requires macOS${RESET}"; exit 1)
	@./bin/zeo daemon start
	@./bin/zeo daemon status

app-v0-daemon-stop: app-v0-build ## Stop the ZEO launchd service without deleting its state
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}APP-V0 daemon stop requires macOS${RESET}"; exit 1)
	@./bin/zeo daemon stop
	@./bin/zeo daemon status

app-v0-daemon-status: app-v0-build ## Read launchd installed/loaded/running state; never mutates it
	@./bin/zeo daemon status

app-v0-preflight: app-v0-build ## Check local APP-V0 prerequisites; never contacts GitHub or merges
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}APP-V0 production activation requires macOS${RESET}"; exit 1)
	@test -x /usr/bin/security || (echo "${RED}macOS Keychain command not found${RESET}"; exit 1)
	@test -n "$(APP_V0_TRANSACTION)" || (echo "${RED}Set APP_V0_TRANSACTION to an absolute transaction JSON path${RESET}"; exit 1)
	@case "$(APP_V0_TRANSACTION)" in /*) ;; *) echo "${RED}APP_V0_TRANSACTION must be an absolute path${RESET}"; exit 1;; esac
	@test -f "$(APP_V0_TRANSACTION)" || (echo "${RED}Transaction file not found: $(APP_V0_TRANSACTION)${RESET}"; exit 1)
	@python3 scripts/check_app_v0_transaction.py "$(APP_V0_TRANSACTION)"
	@./bin/zeo daemon status | python3 -c 'import json,sys; s=json.load(sys.stdin); assert s == {"installed": True, "loaded": True, "running": True}, f"daemon is not ready: {s}"'
	@echo "${GREEN}APP-V0 local preflight passed; GitHub installation and live authority are still verified by the integrate command${RESET}"

app-v0-integrate: app-v0-preflight ## CAN MERGE: execute one exact-head governed delivery transaction
	@test "$(APP_V0_CONFIRM)" = "MERGE_EXACT_HEAD" || (echo "${RED}Refusing: set APP_V0_CONFIRM=MERGE_EXACT_HEAD after reading the canary checklist${RESET}"; exit 1)
	@./bin/zeo delivery integrate --file "$(APP_V0_TRANSACTION)"

.PHONY: ci-usage-help ci-usage-build ci-usage-record ci-usage-show
ci-usage-help: ## Print the CI usage receipt walkthrough
	@sed -n '1,240p' docs/ci-usage.md

ci-usage-build: build-go ## Build the local binary used for CI usage receipts
	@echo "${GREEN}CI usage binary ready at $(REPO_ROOT)/bin/zeo${RESET}"

ci-usage-record: ci-usage-build ## Validate and persist one provider-neutral daily CI snapshot
	@test -n "$(CI_USAGE_SNAPSHOT)" || (echo "${RED}Set CI_USAGE_SNAPSHOT to a JSON file${RESET}"; exit 1)
	@./bin/zeo ci usage record --runtime-root "$(CI_USAGE_ROOT)" --file "$(CI_USAGE_SNAPSHOT)"

ci-usage-show: ci-usage-build ## Show persisted CI usage receipts for one UTC day
	@test -n "$(CI_USAGE_DATE)" || (echo "${RED}Set CI_USAGE_DATE to YYYY-MM-DD${RESET}"; exit 1)
	@./bin/zeo ci usage show --runtime-root "$(CI_USAGE_ROOT)" --date "$(CI_USAGE_DATE)"

.PHONY: verify-go meeting-runtime-test
meeting-runtime-test: ## Verify meeting protocol, ledger, authority, replay, and Unix-socket API
	@go test -count=1 ./internal/meetings ./internal/service

verify-go: ## Go format, vet, race tests, and portable Unit 1 crash gate
	@echo "${BLUE}Running Go Unit 1 gate...${RESET}"
	@test -z "$$(gofmt -l cmd contracts internal)" || (echo "${RED}Go files require gofmt${RESET}"; gofmt -l cmd contracts internal; exit 1)
	@go vet ./...
	@go test -count=1 -race ./...
	@echo "${GREEN}=== make verify-go GREEN ===${RESET}"

.PHONY: go-unit1-gate
go-unit1-gate: verify-go ## Portable Unit 1 gate

.PHONY: go-unit1-gate-macos
go-unit1-gate-macos: build-go ## Real macOS launchd, UDS, permission, restart, and fencing gate
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}go-unit1-gate-macos requires macOS${RESET}"; exit 1)
	@ZEO_RUN_LAUNCHD_TEST=1 ZEO_TEST_BINARY="$(REPO_ROOT)/bin/zeo" go test -count=1 -v ./internal/service/launchd -run TestRealLaunchdSmoke
	@echo "${GREEN}=== make go-unit1-gate-macos GREEN ===${RESET}"

.PHONY: verify-full
verify-full: ## Full gate: clean caches + fresh install + verify
	@echo "${BLUE}Running FULL verification (fresh install)...${RESET}"
	@$(MAKE) --no-print-directory clean-caches
	@$(MAKE) --no-print-directory setup
	@$(MAKE) --no-print-directory verify
	@echo ""
	@echo "${GREEN}=== make verify-full GREEN ===${RESET}"

.PHONY: format
format: ## Format code with ruff
	@echo "${BLUE}Formatting code with ruff...${RESET}"
	@if $(UV) run ruff --version >/dev/null 2>&1; then $(UV) run ruff format $(SRC) $(TESTS); $(UV) run ruff check --fix $(SRC) $(TESTS); else echo "${YELLOW}ruff not found, skipping format${RESET}"; fi

.PHONY: format-check
format-check: ## Check formatting only
	@echo "${BLUE}Checking formatting with ruff...${RESET}"
	@if $(UV) run ruff --version >/dev/null 2>&1; then $(UV) run ruff format --check $(SRC) $(TESTS); else echo "${YELLOW}ruff not found, skipping format-check${RESET}"; fi

.PHONY: lint
lint: ## Run ruff linter
	@echo "${BLUE}Running ruff linter...${RESET}"
	@if $(UV) run ruff --version >/dev/null 2>&1; then $(UV) run ruff check $(SRC) $(TESTS); else echo "${YELLOW}ruff not found, skipping lint${RESET}"; fi

.PHONY: typecheck
typecheck: ## Run mypy strict type checking
	@echo "${BLUE}Running mypy...${RESET}"
	@if $(UV) run mypy --version >/dev/null 2>&1; then $(UV) run mypy $(SRC); else echo "${YELLOW}mypy not found, skipping typecheck${RESET}"; fi

.PHONY: test
test: ## Run test suite via uv pytest
	@echo "${BLUE}Running pytest suite via uv...${RESET}"
	@$(UV) run pytest -q

.PHONY: dogfood
dogfood: ## Run zeo against sovereignagents sows repo
	@echo "${BLUE}Dogfooding zeo...${RESET}"
	@if [ -d "../sovereignagents-sows" ]; then $(UV) run zeo ../sovereignagents-sows; elif [ -d "../org" ]; then $(UV) run zeo ../org; else echo "${YELLOW}No target corpus found at ../sovereignagents-sows or ../org${RESET}"; fi

.PHONY: check-base-fresh
check-base-fresh: ## branch-gates (RULING-324): fail if HEAD's merge-base with origin/main is behind main's tip
	@$(UV) run zeo check-base-fresh .

.PHONY: install-tool
install-tool: ## Install zeo CLI globally via uv tool
	@echo "${BLUE}Installing zero-employee as global uv tool...${RESET}"
	@$(UV) tool install --force .
	@echo "${GREEN}✓ zeo installed as global uv tool${RESET}"

.PHONY: clean-caches
clean-caches: ## Clear test, lint, and Python bytecode caches
	@echo "${BLUE}Clearing caches...${RESET}"
	@rm -rf .coverage .mypy_cache .pytest_cache .ruff_cache
	@find . -type d -name "__pycache__" -not -path "./$(VENV_NAME)/*" -exec rm -rf {} + 2>/dev/null || true
	@find . -type f -name "*.pyc" -not -path "./$(VENV_NAME)/*" -delete 2>/dev/null || true
	@echo "${GREEN}✓ Caches cleared${RESET}"

.PHONY: clean
clean: clean-caches ## Remove build artifacts and caches
	@echo "${BLUE}Cleaning build artifacts...${RESET}"
	@rm -rf build/ dist/ *.egg-info src/*.egg-info
	@echo "${GREEN}✓ Clean complete${RESET}"

.PHONY: clean-all
clean-all: clean ## Remove build artifacts and virtual environment
	@echo "${BLUE}Removing virtual environment...${RESET}"
	@rm -rf $(VENV_NAME)
	@echo "${GREEN}✓ Clean all complete${RESET}"

.PHONY: verify-console
verify-console: ## Opt-in native Operator console feasibility and isolated real tmux proof
	@ZEO_RUN_CONSOLE_VIEW_TEST=1 go test -race -count=1 ./internal/consoleview ./internal/service
	@./app/ZEOPlayground/build-operator-console-v2.sh
	@./app/ZEOPlayground/test-operator-console-v1.sh
```

### Source: `app/ConsoleRenderer/.gitignore`

SHA-256: `acc718146d21aae829cba1761475e05de39d73209d83af2ab8487a74843cead0`. Full file, 2 original lines.

```text
.build/
.swiftpm/
```

### Source: `app/ConsoleRenderer/Package.resolved`

SHA-256: `c40c6de624e82a8c3ba97618836cd35de2b601678728230849a5ef446686cec3`. Full file, 23 original lines.

```text
{
  "originHash" : "5256afbeb8b3b17d5f0f5161676a55c548e37779a84454a30c0144dbc2d0ed12",
  "pins" : [
    {
      "identity" : "swift-argument-parser",
      "kind" : "remoteSourceControl",
      "location" : "https://github.com/apple/swift-argument-parser",
      "state" : {
        "revision" : "6a52f3251125d74daf04fcbd5e6f08a75d074382",
        "version" : "1.8.2"
      }
    },
    {
      "identity" : "swiftterm",
      "kind" : "remoteSourceControl",
      "location" : "https://github.com/migueldeicaza/SwiftTerm.git",
      "state" : {
        "revision" : "5d14406844143538cd8f8851d2d8a67c1fe443e5"
      }
    }
  ],
  "version" : 3
}
```

### Source: `app/ConsoleRenderer/Package.swift`

SHA-256: `5256afbeb8b3b17d5f0f5161676a55c548e37779a84454a30c0144dbc2d0ed12`. Full file, 16 original lines.

```text
// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "ZEOConsoleRenderer",
    platforms: [.macOS(.v14)],
    products: [.library(name: "ZEOConsoleRenderer", type: .dynamic, targets: ["ZEOConsoleRenderer"])],
    dependencies: [
        .package(url: "https://github.com/migueldeicaza/SwiftTerm.git",
                 revision: "5d14406844143538cd8f8851d2d8a67c1fe443e5")
    ],
    targets: [.target(name: "ZEOConsoleRenderer", dependencies: [
        .product(name: "SwiftTerm", package: "SwiftTerm")
    ])],
    swiftLanguageModes: [.v5]
)
```

### Source: `app/ConsoleRenderer/Sources/ZEOConsoleRenderer/ConsoleScreen.swift`

SHA-256: `a7b24ef4174aeb33fb295ffdf7c3778cd0b3a715d2b3c5052731be3ea7415c0b`. Full file, 52 original lines.

```text
import AppKit
import SwiftTerm

/// Render snapshots only. All terminal-originated effects and input are denied.
public final class ConsoleScreen: NSView, TerminalViewDelegate {
    private let terminal = TerminalView(frame: .zero, font: .monospacedSystemFont(ofSize: 13, weight: .regular))
    private var lastScreen = Data()
    private var lastColumns = 0
    private var lastRows = 0

    public override init(frame: NSRect) {
        super.init(frame: frame)
        terminal.terminalDelegate = self
        addSubview(terminal)
    }
    required init?(coder: NSCoder) { nil }

    public override func layout() {
        super.layout()
        terminal.frame = bounds
        if lastColumns > 0, lastRows > 0 {
            terminal.getTerminal().resize(cols: lastColumns, rows: lastRows)
        }
    }

    public func display(screen: Data, columns: Int, rows: Int, cursorX: Int, cursorY: Int) {
        guard screen != lastScreen || columns != lastColumns || rows != lastRows else { return }
        lastScreen = screen
        lastColumns = columns
        lastRows = rows
        terminal.getTerminal().resize(cols: columns, rows: rows)
        // Reset local state: snapshots are observations, not a lossless stream.
        // Do not accumulate repeated snapshots as fictitious scrollback.
        let reset = Array("\u{1b}c\u{1b}[?25l".utf8)
        terminal.feed(byteArray: reset[...])
        // tmux returns LF-separated rows, whereas a terminal LF preserves column.
        let normalized = Array(String(decoding: screen.last == 10 ? Data(screen.dropLast()) : screen, as: UTF8.self).replacingOccurrences(of: "\n", with: "\r\n").utf8)
        terminal.feed(byteArray: normalized[...])
    }

    public func sizeChanged(source: TerminalView, newCols: Int, newRows: Int) {}
    public func setTerminalTitle(source: TerminalView, title: String) {}
    public func hostCurrentDirectoryUpdate(source: TerminalView, directory: String?) {}
    public func send(source: TerminalView, data: ArraySlice<UInt8>) {}
    public func scrolled(source: TerminalView, position: Double) {}
    public func requestOpenLink(source: TerminalView, link: String, params: [String: String]) {}
    public func bell(source: TerminalView) {}
    public func clipboardCopy(source: TerminalView, content: Data) {}
    public func clipboardRead(source: TerminalView) -> Data? { nil }
    public func iTermContent(source: TerminalView, content: ArraySlice<UInt8>) {}
    public func rangeChanged(source: TerminalView, startY: Int, endY: Int) {}
}
```

### Source: `app/ZEOPlayground/OperatorConsole.swift`

SHA-256: `f197c807019e79573ea926c552fbc8dcd7c93d85db15e5da2bd94eb3cb867e9a`. Full file, 245 original lines.

```text
#if ZEO_OPERATOR_CONSOLE
import SwiftUI
import AppKit
import Darwin
import ZEOConsoleRenderer

struct ConsoleSeat: Decodable, Identifiable, Sendable {
    let id: String
    let organization: String
    let project: String
    let seat: String
    let expires_at: String
    let access: String
}

struct ConsoleSnapshot: Decodable, Sendable {
    let id: String
    let observed_at: String
    let columns: Int
    let rows: Int
    let cursor_x: Int
    let cursor_y: Int
    let screen: Data
}

enum ConsoleSocket {
    struct Failure: Error, LocalizedError {
        let message: String
        var errorDescription: String? { message }
    }

    /// A local Unix socket only. The selected runtime is in the same-user trust
    /// domain. This does not authenticate a human or grant organizational access.
    static func call<T: Decodable & Sendable>(_ socketPath: String, method: String,
                                              id: String? = nil) throws -> T {
        let fd = Darwin.socket(AF_UNIX, SOCK_STREAM, 0)
        guard fd >= 0 else { throw Failure(message: "Cannot open the runtime connection.") }
        defer { Darwin.close(fd) }
        var timeout = timeval(tv_sec: 3, tv_usec: 0)
        var one: Int32 = 1
        setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &timeout, socklen_t(MemoryLayout.size(ofValue: timeout)))
        setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &timeout, socklen_t(MemoryLayout.size(ofValue: timeout)))
        setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, &one, socklen_t(MemoryLayout.size(ofValue: one)))
        var address = sockaddr_un()
        address.sun_family = sa_family_t(AF_UNIX)
        address.sun_len = UInt8(MemoryLayout<sockaddr_un>.size)
        let path = Array(socketPath.utf8) + [0]
        guard path.count <= MemoryLayout.size(ofValue: address.sun_path) else {
            throw Failure(message: "The runtime socket path is too long.")
        }
        withUnsafeMutableBytes(of: &address.sun_path) { $0.copyBytes(from: path) }
        let connected = withUnsafePointer(to: &address) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) {
                Darwin.connect(fd, $0, socklen_t(MemoryLayout<sockaddr_un>.size))
            }
        }
        guard connected == 0 else { throw Failure(message: "Runtime unavailable. Reconnect when it is running.") }
        var uid: uid_t = 0
        var gid: gid_t = 0
        guard getpeereid(fd, &uid, &gid) == 0, uid == getuid() else {
            throw Failure(message: "Runtime belongs to a different local user.")
        }
        let requestID = UUID().uuidString
        let params: [String: String] = id.map { ["id": $0] } ?? [:]
        let body = try JSONSerialization.data(withJSONObject: [
            "api_version": 1, "request_id": requestID, "method": method, "params": params
        ])
        var length = UInt32(body.count).bigEndian
        var packet = withUnsafeBytes(of: &length) { Data($0) }
        packet.append(body)
        try packet.withUnsafeBytes { raw in
            var offset = 0
            while offset < raw.count {
                let written = Darwin.write(fd, raw.baseAddress!.advanced(by: offset), raw.count - offset)
                if written < 0 && errno == EINTR { continue }
                guard written > 0 else { throw Failure(message: "Runtime connection interrupted.") }
                offset += written
            }
        }
        func read(_ count: Int) throws -> Data {
            var bytes = [UInt8](repeating: 0, count: count)
            try bytes.withUnsafeMutableBytes { raw in
                var offset = 0
                while offset < count {
                    let received = Darwin.read(fd, raw.baseAddress!.advanced(by: offset), count - offset)
                    if received < 0 && errno == EINTR { continue }
                    guard received > 0 else { throw Failure(message: "Runtime connection interrupted.") }
                    offset += received
                }
            }
            return Data(bytes)
        }
        let header = try read(4)
        let size = header.reduce(0) { ($0 << 8) | Int($1) }
        guard size > 0 && size <= 1 << 20 else { throw Failure(message: "Runtime response exceeded its limit.") }
        let data = try read(size)
        guard let envelope = try JSONSerialization.jsonObject(with: data) as? [String: Any],
              envelope["api_version"] as? Int == 1, envelope["request_id"] as? String == requestID else {
            throw Failure(message: "Runtime response did not match this request.")
        }
        if let error = envelope["error"] as? [String: String] {
            let detail = error["message"] ?? ""
            let explanation: String
            switch detail {
            case "console.endpoint_changed": explanation = "The admitted process changed. Its replacement is not admitted to this view."
            case "console.admission_expired": explanation = "This console's viewing permission has expired."
            case "console.admission_changed", "console.admission_unavailable": explanation = "This console's admission was withdrawn or changed."
            case "console.geometry_changed": explanation = "The pane changed size during capture. Reconnect to refresh."
            case "console.unsafe_store", "console.invalid_admission": explanation = "The runtime console configuration needs repair."
            default: explanation = "This console is unavailable. Check its admission and reconnect."
            }
            throw Failure(message: explanation)
        }
        guard let result = envelope["result"] else { throw Failure(message: "Runtime response is incomplete.") }
        return try JSONDecoder().decode(T.self, from: JSONSerialization.data(withJSONObject: result))
    }
}

@MainActor
struct OperatorConsoleWindow: View {
    @AppStorage("operatorConsoleRuntimeRoot") private var root = ""
    @State private var seats: [ConsoleSeat] = []
    @State private var selected: String?
    @State private var snapshot: ConsoleSnapshot?
    @State private var message = "Choose an explicitly configured runtime folder."
    @State private var revision = UUID()
    @State private var paused = false

    private var socketPath: String { root + "/service/zeo.sock" }

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Operator consoles").font(.headline)
                Text("Read-only feasibility").foregroundStyle(.secondary)
                Spacer()
                Button("Choose Runtime…", action: chooseRuntime)
                Button("Reconnect") { revision = UUID() }
            }.padding()
            HSplitView {
                List(seats, selection: $selected) { seat in
                    VStack(alignment: .leading) {
                        Text(seat.seat).font(.headline)
                        Text("\(seat.organization) / \(seat.project)").font(.caption)
                        Text(String(seat.id.suffix(8))).font(.caption2).foregroundStyle(.secondary)
                    }.tag(seat.id)
                }.frame(minWidth: 210, idealWidth: 240)
                VStack(alignment: .leading) {
                    if let snapshot {
                        ConsoleScreenView(snapshot: snapshot)
                            .accessibilityLabel("Read-only terminal snapshot")
                        HStack {
                            Text("Observed \(snapshot.observed_at) · \(snapshot.columns) × \(snapshot.rows)")
                            Spacer()
                            Toggle("Pause updates to select text", isOn: $paused)
                        }.font(.caption)
                    } else {
                        ContentUnavailableView("No console displayed", systemImage: "terminal",
                                               description: Text(message))
                    }
                }.padding(12).frame(minWidth: 550)
            }
            HStack {
                Text(message)
                Spacer()
                Text("Input disabled · Seat authority and credentials unverified")
            }.font(.caption).foregroundStyle(.secondary).padding()
        }
        .frame(minWidth: 850, minHeight: 550)
        .task(id: root + revision.uuidString) {
            snapshot = nil; seats = []; selected = nil
            guard !root.isEmpty else { return }
            let socket = socketPath
            do {
                let loaded: [ConsoleSeat] = try await Task.detached {
                    try ConsoleSocket.call(socket, method: "console.list")
                }.value
                guard !Task.isCancelled else { return }
                seats = loaded
                selected = seats.first?.id
                message = seats.isEmpty ? "No admitted panes. Unmapped panes are hidden." : "Select an admitted seat."
            } catch {
                guard !Task.isCancelled else { return }
                message = error.localizedDescription
            }
        }
        .task(id: (selected ?? "") + root + revision.uuidString) {
            snapshot = nil; paused = false
            guard let id = selected else { return }
            let socket = socketPath
            while !Task.isCancelled {
                do {
                    let observed: ConsoleSnapshot = try await Task.detached {
                        try ConsoleSocket.call(socket, method: "console.snapshot", id: id)
                    }.value
                    guard !Task.isCancelled, selected == id, observed.id == id else { return }
                    guard observed.columns > 0, observed.columns <= 1000, observed.rows > 0,
                          observed.rows <= 500, observed.screen.count <= 256 << 10 else {
                        throw ConsoleSocket.Failure(message: "Console observation exceeded its limits.")
                    }
                    if !paused { snapshot = observed }
                    message = paused ? "Display paused. Admission is still checked." : "Screen snapshots only; closing this window leaves the actor running."
                    try await Task.sleep(for: .seconds(1))
                } catch {
                    guard !Task.isCancelled else { return }
                    snapshot = nil
                    message = error.localizedDescription
                    return // No silent successor attachment or indefinite stale display.
                }
            }
        }
    }

    private func chooseRuntime() {
        let panel = NSOpenPanel()
        panel.canChooseDirectories = true
        panel.canChooseFiles = false
        panel.allowsMultipleSelection = false
        panel.message = "Choose the runtime folder containing service/zeo.sock and its explicit console admissions."
        if panel.runModal() == .OK, let url = panel.url {
            root = url.resolvingSymlinksInPath().path
            revision = UUID()
        }
    }
}

private struct ConsoleScreenView: NSViewRepresentable {
    let snapshot: ConsoleSnapshot
    func makeNSView(context: Context) -> ConsoleScreen { ConsoleScreen(frame: .zero) }
    func updateNSView(_ view: ConsoleScreen, context: Context) {
        view.display(screen: snapshot.screen, columns: snapshot.columns, rows: snapshot.rows,
                     cursorX: snapshot.cursor_x, cursorY: snapshot.cursor_y)
    }
}

struct OperatorConsoleCommands: Commands {
    @Environment(\.openWindow) private var openWindow
    var body: some Commands {
        CommandMenu("Operator") {
            Button("Open Consoles") { openWindow(id: "operator-consoles") }
                .keyboardShortcut("k", modifiers: [.command, .shift])
        }
    }
}
#endif
```

### Source: `app/ZEOPlayground/ZEOPlaygroundApp.swift`

SHA-256: `679f859a297d8292206f8874d3b104305e4805a04845bfe88df474bc56580e42`. Full file, 94 original lines.

```text
import SwiftUI

// A0-P / BUILD-1 — learning instrumentation, NOT product.
//
// NON-PRECEDENT (refusals 41-43): parses no zeo.surface-spec/v1 or
// zeo.surface-moment/v1 bytes; claims no component-registry conformance;
// uncitable as precedent. No protocol decoder exists in this target.
//
// No network or credential. Voice notes and meeting transcripts persist only
// as ordinary local files under the person's Documents/ZEO folder.

@main
@MainActor
struct ZEOPlaygroundApp: App {
    @StateObject private var meeting: MeetingCapture
    @StateObject private var meetingNotes: MeetingNotesLibrary
    @StateObject private var firstRun: FirstRunStore
    @State private var launchAction: FirstMeetingAction?

    init() {
        let store = MeetingStore()
        _meeting = StateObject(wrappedValue: MeetingCapture(store: store))
        _meetingNotes = StateObject(wrappedValue: MeetingNotesLibrary(meetingStore: store))
        _firstRun = StateObject(wrappedValue: FirstRunStore())
    }

    var body: some Scene {
#if ZEO_OPERATOR_CONSOLE
        Window("Operator consoles", id: "operator-consoles") {
            OperatorConsoleWindow()
        }.defaultSize(width: 1100, height: 720)
#endif
        // VQ-1 §2: the 13-inch MacBook window (1280×800 point size) is the
        // proof surface — the hero sequence must compose there, not merely
        // at whatever size .contentSize happens to shrink-wrap to. The
        // window still resizes freely (minWidth/minHeight keep it usable
        // smaller), but it now OPENS at the actual proof size instead of
        // opening at content-fit and leaving the 1280×800 claim unverified.
        WindowGroup("ZEO", id: "main") {
            ZEOAppRoot(
                firstRun: firstRun,
                meeting: meeting,
                meetingNotes: meetingNotes,
                launchAction: $launchAction
            )
                .frame(minWidth: 620, minHeight: 680)
                .frame(idealWidth: 1280, idealHeight: 800)
        }
        .windowResizability(.contentSize)
        .defaultSize(width: 1280, height: 800)
        .commands {
#if ZEO_OPERATOR_CONSOLE
            OperatorConsoleCommands()
#endif
            CommandMenu("Meeting") {
                Button("Record a Meeting") {
                    NotificationCenter.default.post(name: .zeoRecordMeeting, object: nil)
                }
                .keyboardShortcut("r", modifiers: [.command, .shift])
                Button("Import Recording…") {
                    NotificationCenter.default.post(name: .zeoImportRecording, object: nil)
                }
                .keyboardShortcut("o", modifiers: [.command])
                Divider()
                Button("Speak to Zeo") {
                    NotificationCenter.default.post(name: .zeoSpeak, object: nil)
                }
                .keyboardShortcut("z", modifiers: [.command, .shift])
            }
        }
    }
}

@MainActor
private struct ZEOAppRoot: View {
    @ObservedObject var firstRun: FirstRunStore
    @ObservedObject var meeting: MeetingCapture
    @ObservedObject var meetingNotes: MeetingNotesLibrary
    @Binding var launchAction: FirstMeetingAction?

    var body: some View {
        if firstRun.isComplete {
            MeetingWorkspace(
                capture: meeting,
                library: meetingNotes,
                launchAction: $launchAction
            )
        } else {
            FirstRunView(store: firstRun) { action in
                launchAction = action
            }
        }
    }
}
```

### Source: `app/ZEOPlayground/build-operator-console-v1.sh`

SHA-256: `b0d4974ebf34d97d14cf0281e94306da86a40f8248d70a3b8285fbb861f8b718`. Full file, 30 original lines.

```text
#!/bin/bash
# Console feasibility build. Keeps the ordinary app and its build path intact.
set -euo pipefail
cd "$(dirname "$0")/../.."
NO_LAUNCH=1 ./app/ZEOPlayground/build-playground.sh
swift build --package-path app/ConsoleRenderer -c release --product ZEOConsoleRenderer --disable-automatic-resolution
renderer="$(swift build --package-path app/ConsoleRenderer -c release --show-bin-path)"
operator_app="app/build/ZEOOperator.app"
rm -rf "$operator_app"
cp -R app/build/ZEOPlayground.app "$operator_app"
mkdir -p "$operator_app/Contents/Frameworks" "$operator_app/Contents/Resources/ThirdPartyLicenses"
cp "$renderer/libZEOConsoleRenderer.dylib" "$operator_app/Contents/Frameworks/"
cp -R "$renderer/SwiftTerm_SwiftTerm.bundle" "$operator_app/"
cp app/ConsoleRenderer/.build/checkouts/SwiftTerm/LICENSE "$operator_app/Contents/Resources/ThirdPartyLicenses/SwiftTerm-MIT.txt"
swiftc -O -warnings-as-errors -D ZEO_OPERATOR_CONSOLE \
  -target arm64-apple-macos14.0 \
  -I "$renderer/Modules" -L "$renderer" -lZEOConsoleRenderer \
  -Xlinker -rpath -Xlinker @executable_path/../Frameworks \
  -framework SwiftUI -framework AppKit -framework AVFoundation -framework Speech \
  -framework ScreenCaptureKit -framework CoreMedia -framework CryptoKit \
  -o "$operator_app/Contents/MacOS/ZEOPlayground" \
  app/ZEOPlayground/*.swift app/ZEOPlayground/Experience/*.swift \
  app/ZEOPlayground/Voice/*.swift app/ZEOPlayground/Meeting/*.swift
/usr/libexec/PlistBuddy -c 'Set :CFBundleIdentifier org.zeroemployee.zeo.operator-feasibility' "$operator_app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleName ZEO Operator' "$operator_app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleDisplayName ZEO Operator' "$operator_app/Contents/Info.plist"
codesign --force --sign - "$operator_app/Contents/Frameworks/libZEOConsoleRenderer.dylib"
codesign --force --sign - --entitlements app/ZEOPlayground/ZEOPlayground.entitlements "$operator_app"
codesign --verify --deep --strict "$operator_app"
echo "Built: $operator_app — Operator > Open Consoles. Read-only snapshots."
```

### Source: `app/ZEOPlayground/build-operator-console-v2.sh`

SHA-256: `1a8efeacedc767fcc9d77e33237f2373b12ef90ff80d25717a06a93ffdb0b0e5`. Full file, 32 original lines.

```text
#!/bin/bash
# Console feasibility build, v2: resources belong under Contents/Resources.
# Supersedes v1, whose root resource placement failed macOS signing.
# The wrapper uses CoreText; the optional upstream Metal renderer is not enabled.
set -euo pipefail
cd "$(dirname "$0")/../.."
NO_LAUNCH=1 ./app/ZEOPlayground/build-playground.sh
swift build --package-path app/ConsoleRenderer -c release --product ZEOConsoleRenderer --disable-automatic-resolution
renderer="$(swift build --package-path app/ConsoleRenderer -c release --show-bin-path)"
operator_app="app/build/ZEOOperator.app"
rm -rf "$operator_app"
cp -R app/build/ZEOPlayground.app "$operator_app"
mkdir -p "$operator_app/Contents/Frameworks" "$operator_app/Contents/Resources/ThirdPartyLicenses"
cp "$renderer/libZEOConsoleRenderer.dylib" "$operator_app/Contents/Frameworks/"
cp -R "$renderer/SwiftTerm_SwiftTerm.bundle" "$operator_app/Contents/Resources/"
cp app/ConsoleRenderer/.build/checkouts/SwiftTerm/LICENSE "$operator_app/Contents/Resources/ThirdPartyLicenses/SwiftTerm-MIT.txt"
swiftc -O -warnings-as-errors -D ZEO_OPERATOR_CONSOLE \
  -target arm64-apple-macos14.0 \
  -I "$renderer/Modules" -L "$renderer" -lZEOConsoleRenderer \
  -Xlinker -rpath -Xlinker @executable_path/../Frameworks \
  -framework SwiftUI -framework AppKit -framework AVFoundation -framework Speech \
  -framework ScreenCaptureKit -framework CoreMedia -framework CryptoKit \
  -o "$operator_app/Contents/MacOS/ZEOPlayground" \
  app/ZEOPlayground/*.swift app/ZEOPlayground/Experience/*.swift \
  app/ZEOPlayground/Voice/*.swift app/ZEOPlayground/Meeting/*.swift
/usr/libexec/PlistBuddy -c 'Set :CFBundleIdentifier org.zeroemployee.zeo.operator-feasibility' "$operator_app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleName ZEO Operator' "$operator_app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleDisplayName ZEO Operator' "$operator_app/Contents/Info.plist"
codesign --force --sign - "$operator_app/Contents/Frameworks/libZEOConsoleRenderer.dylib"
codesign --force --sign - --entitlements app/ZEOPlayground/ZEOPlayground.entitlements "$operator_app"
codesign --verify --deep --strict "$operator_app"
echo "Built: $operator_app — Operator > Open Consoles. Read-only snapshots."
```

### Source: `app/ZEOPlayground/test-operator-console-v1.sh`

SHA-256: `7ea0cacd448abdd451b87c5563229da9dedfdfbf83c19f68e276686a5e71cd35`. Full file, 57 original lines.

```text
#!/bin/bash
# Full native socket/renderer smoke against a disposable, synthetic tmux server.
set -euo pipefail
cd "$(dirname "$0")/../.."
mkdir -p build/console-feasibility
go build -o build/console-feasibility/zeo ./cmd/zeo
renderer="$(swift build --package-path app/ConsoleRenderer -c release --show-bin-path)"
swiftc -parse-as-library -D ZEO_OPERATOR_CONSOLE -warnings-as-errors \
  -target arm64-apple-macos14.0 \
  -I "$renderer/Modules" -L "$renderer" -lZEOConsoleRenderer \
  -Xlinker -rpath -Xlinker "$renderer" \
  -framework SwiftUI -framework AppKit \
  app/ZEOPlayground/OperatorConsole.swift app/ZEOPlaygroundTests/ConsoleSocketSmoke.swift \
  -o build/console-feasibility/native-smoke
python3 - <<'PY'
import datetime, json, os, pathlib, shutil, subprocess, tempfile, time
repo = pathlib.Path.cwd()
binary = repo / 'build/console-feasibility/zeo'
tmux = shutil.which('tmux')
assert tmux, 'tmux required'
with tempfile.TemporaryDirectory(prefix='zeo-view-native-', dir='/tmp') as scratch:
    root = pathlib.Path(scratch).resolve()
    socket = str(root / 'tmux.sock')
    server_identity = None
    runtime = None
    def run(*args):
        return subprocess.check_output([tmux, '-S', socket, '-f', '/dev/null', *args], text=True).strip()
    try:
        pane = run('new-session', '-d', '-s', 'fixture', '-x', '100', '-y', '32', '-P', '-F', '#{pane_id}',
                   '/bin/sh', '-c', "printf '\033[32mADMITTED-CANARY λ\033[0m\\nNative ZEO console feasibility\\nSynthetic data only. Input disabled.\\n'; exec /bin/sleep 120")
        server_identity = run('display-message', '-p', '#{pid}:#{start_time}')
        run('split-window', '-d', '-t', pane, '/bin/sh', '-c', "printf 'UNMAPPED-SECRET\\n'; exec /bin/sleep 120")
        time.sleep(0.1)
        expires = (datetime.datetime.now(datetime.timezone.utc) + datetime.timedelta(minutes=10)).isoformat(timespec='seconds')
        admission = subprocess.check_output([str(binary), 'console-view', 'admit', '--runtime-root', str(root),
            '--tmux', tmux, '--socket', socket, '--pane', pane, '--organization', 'synthetic-org',
            '--project', 'console-feasibility', '--seat', 'Synthetic seat', '--evidence', 'owned fixture',
            '--entitlement', 'owned synthetic data', '--expires', expires], text=True)
        assert json.loads(admission)['pane'] == pane
        with (repo/'build/console-feasibility/runtime.log').open('w') as log:
            runtime = subprocess.Popen([str(binary), 'daemon', 'run', '--runtime-root', str(root)], stdout=log, stderr=log)
            for _ in range(100):
                if (root/'service/zeo.sock').exists(): break
                assert runtime.poll() is None, 'runtime stopped during startup'
                time.sleep(0.05)
            else: raise AssertionError('runtime socket did not appear')
            subprocess.run([str(repo/'build/console-feasibility/native-smoke'), str(root/'service/zeo.sock'),
                            str(repo/'build/console-feasibility/native.png')], check=True, timeout=20)
            runtime.terminate(); runtime.wait(timeout=10); runtime=None
        assert run('display-message', '-p', '-t', pane, '#{pane_dead}') == '0', 'runtime shutdown killed actor'
        print('PASS native transport and runtime shutdown preserve test actor')
    finally:
        if runtime is not None:
            runtime.terminate(); runtime.wait(timeout=10)
        if server_identity is not None and run('display-message', '-p', '#{pid}:#{start_time}') == server_identity:
            run('kill-server')
PY
```

### Source: `app/ZEOPlaygroundTests/ConsoleSocketSmoke.swift`

SHA-256: `58910bab3b459e9ec9f912ffd190d508978afb01da4ce9b77578313b7c77c0c3`. Full file, 39 original lines.

```text
#if ZEO_OPERATOR_CONSOLE
import Foundation
import AppKit
import ZEOConsoleRenderer

@main
struct ConsoleSocketSmoke {
    @MainActor
    static func main() throws {
        guard CommandLine.arguments.count == 3 else { fatalError("socket and PNG destination required") }
        let socket = CommandLine.arguments[1]
        let rows: [ConsoleSeat] = try ConsoleSocket.call(socket, method: "console.list")
        guard rows.count == 1, let row = rows.first, row.organization == "synthetic-org" else {
            fatalError("native client did not read the runtime-owned admission")
        }
        let snapshot: ConsoleSnapshot = try ConsoleSocket.call(socket, method: "console.snapshot", id: row.id)
        let text = String(decoding: snapshot.screen, as: UTF8.self)
        guard snapshot.id == row.id, text.contains("ADMITTED-CANARY"), text.contains("λ"), !text.contains("UNMAPPED-SECRET") else {
            fatalError("native socket crossed pane scope or lost UTF-8")
        }
        _ = NSApplication.shared
        let window = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 1000, height: 600),
                              styleMask: [.titled], backing: .buffered, defer: false)
        let view = ConsoleScreen(frame: NSRect(x: 0, y: 0, width: 1000, height: 600))
        window.contentView = view
        window.orderFront(nil)
        view.layoutSubtreeIfNeeded()
        view.display(screen: snapshot.screen, columns: snapshot.columns, rows: snapshot.rows,
                     cursorX: snapshot.cursor_x, cursorY: snapshot.cursor_y)
        RunLoop.current.run(until: Date().addingTimeInterval(0.2))
        guard let bitmap = view.bitmapImageRepForCachingDisplay(in: view.bounds) else { fatalError("no render") }
        view.cacheDisplay(in: view.bounds, to: bitmap)
        guard let png = bitmap.representation(using: .png, properties: [:]) else { fatalError("no PNG") }
        try png.write(to: URL(fileURLWithPath: CommandLine.arguments[2]))
        window.orderOut(nil)
        print("PASS native client → runtime Unix socket → admitted tmux pane → SwiftTerm renderer; perceptual verdict pending")
    }
}
#endif
```

### Source: `cmd/zeo/console_view.go`

SHA-256: `e1965172ed658a64c79dad6df557db559ce9a6947a1bd245f2d469c776e9d331`. Full file, 43 original lines.

```go
package main

import (
	"context"
	"errors"
	"flag"
	"github.com/zeroemployeeorg/zero-employee/internal/consoleview"
	"time"
)

func consoleViewCommand(args []string) error {
	if len(args) == 0 || args[0] != "admit" {
		return errors.New("usage: zeo console-view admit --runtime-root PATH --tmux PATH --socket PATH --pane %ID --organization ID --project ID --seat LABEL --evidence REFERENCE --entitlement REFERENCE --expires RFC3339")
	}
	f := flag.NewFlagSet("console-view admit", flag.ContinueOnError)
	var a consoleview.Admission
	root := f.String("runtime-root", "", "exact runtime root")
	f.StringVar(&a.Tmux, "tmux", "", "absolute tmux executable")
	f.StringVar(&a.Socket, "socket", "", "exact existing server socket")
	f.StringVar(&a.Pane, "pane", "", "exact existing pane ID")
	f.StringVar(&a.Organization, "organization", "", "admitted organization")
	f.StringVar(&a.Project, "project", "", "admitted project")
	f.StringVar(&a.Seat, "seat", "", "display label; not seat authority")
	f.StringVar(&a.Evidence, "evidence", "", "independent evidence of endpoint organization")
	f.StringVar(&a.Entitlement, "entitlement", "", "existing operator data entitlement reference")
	expires := f.String("expires", "", "expiry RFC3339, at most 24 hours")
	if err := f.Parse(args[1:]); err != nil {
		return err
	}
	if f.NArg() != 0 {
		return errors.New("console.unexpected_arguments")
	}
	var err error
	a.ExpiresAt, err = time.Parse(time.RFC3339, *expires)
	if err != nil {
		return errors.New("console.invalid_expiry")
	}
	a, err = (consoleview.Store{Root: *root}).Admit(context.Background(), a)
	if err != nil {
		return err
	}
	return writeBufferedJSON(a)
}
```

### Source: `cmd/zeo/main.go`

SHA-256: `1e3d6d2e7fcd62cfa716fff81183e1d9742786922413ba90b31df7fd5c73f4fe`. Full file, 668 original lines.

```go
package main

import (
	"context"
	"encoding/json"
	"errors"
	"flag"
	"fmt"
	"os"
	"os/signal"
	"path/filepath"
	"strings"
	"syscall"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
	"github.com/zeroemployeeorg/zero-employee/internal/migrate"
	"github.com/zeroemployeeorg/zero-employee/internal/service"
	"github.com/zeroemployeeorg/zero-employee/internal/service/launchd"
)

func main() {
	if err := run(os.Args[1:]); err != nil {
		fmt.Fprintln(os.Stderr, "zeo:", err)
		var commandExit commandExitError
		if errors.As(err, &commandExit) {
			os.Exit(commandExit.code)
		}
		os.Exit(1)
	}
}

func run(args []string) error {
	if tool := filepath.Base(os.Args[0]); tool == "git" || tool == "gh" {
		return terminalTool(tool, args)
	}
	if len(args) == 0 {
		return errors.New("usage: zeo daemon <run|install|start|stop|status>")
	}
	switch args[0] {
	case "daemon":
		return daemon(args[1:])
	case "debug":
		return debug(args[1:])
	case "migrate":
		return migrateCommand(args[1:])
	case "organization":
		return organizationCommand(args[1:])
	case "actor":
		return actorCommand(args[1:])
	case "console-view":
		return consoleViewCommand(args[1:])
	case "terminal":
		return terminalCommand(args[1:])
	case "autonomy":
		return autonomyCommand(args[1:])
	case "capability":
		return capabilityCommand(args[1:])
	case "knowledge":
		return knowledgeCommand(args[1:])
	case "delivery":
		return deliveryCommand(args[1:])
	case "ci":
		return ciCommand(args[1:])
	case "evaluate", "persist-authorization", "prepare-merge", "certify-post-merge":
		return governanceCommand(args)
	case "--version", "version":
		fmt.Println("zeo-go unit2a")
		return nil
	default:
		return fmt.Errorf("unknown command %q", args[0])
	}
}

func actorCommand(args []string) error {
	if len(args) < 2 {
		return errors.New("usage: zeo actor <admission|session|endpoint|control> <prepare|allocate-codex|launch|status|list>")
	}
	switch args[0] + "." + args[1] {
	case "admission.reserve":
		flags := flag.NewFlagSet("actor admission reserve", flag.ContinueOnError)
		root := flags.String("runtime-root", "", "exact organization runtime root")
		path := flags.String("file", "", "absolute secret-free production reservation request")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if !filepath.IsAbs(*root) || !filepath.IsAbs(*path) {
			return errors.New("actor admission reserve requires absolute --runtime-root and --file")
		}
		request, err := lifecycle.LoadProductionReservationRequest(*path)
		if err != nil {
			return err
		}
		if request.RuntimeRoot != *root {
			return errors.New("actor admission reserve runtime root mismatch")
		}
		return callActor(*root, "lifecycle.admission.reserve", request)
	case "admission.prepare":
		flags := flag.NewFlagSet("actor admission prepare", flag.ContinueOnError)
		root := flags.String("runtime-root", "", "exact organization runtime root")
		path := flags.String("file", "", "absolute secret-free production triad admission plan")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if !filepath.IsAbs(*root) || !filepath.IsAbs(*path) {
			return errors.New("actor admission prepare requires absolute --runtime-root and --file")
		}
		plan, err := lifecycle.LoadProductionAdmissionPlan(*path)
		if err != nil {
			return err
		}
		if err := plan.VerifyCodexAllocation(); err != nil {
			return err
		}
		if plan.RuntimeRoot != *root {
			return errors.New("actor admission prepare runtime root mismatch")
		}
		if err := plan.VerifyReservation(); err != nil {
			return err
		}
		data, err := json.Marshal(plan)
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "admission.apply":
		flags := flag.NewFlagSet("actor admission apply", flag.ContinueOnError)
		root := flags.String("runtime-root", "", "exact organization runtime root")
		path := flags.String("file", "", "absolute independently reviewed production triad admission plan")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if !filepath.IsAbs(*root) || !filepath.IsAbs(*path) {
			return errors.New("actor admission apply requires absolute --runtime-root and --file")
		}
		plan, err := lifecycle.LoadProductionAdmissionPlan(*path)
		if err != nil {
			return err
		}
		if plan.RuntimeRoot != *root {
			return errors.New("actor admission apply runtime root mismatch")
		}
		return callActor(*root, "lifecycle.admission.apply", plan)
	case "session.allocate-codex":
		flags := flag.NewFlagSet("actor session allocate-codex", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		allocationID := flags.String("allocation", "", "exact codexallocation idempotency identity")
		worktree := flags.String("worktree", "", "absolute worktree for the fresh Codex thread")
		approvalPolicy := flags.String("approval-policy", "", "explicit Codex app-server approval policy")
		sandbox := flags.String("sandbox", "", "explicit Codex app-server sandbox mode")
		requestedAtText := flags.String("requested-at", "", "exact RFC3339 allocation intent time")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *allocationID == "" || !filepath.IsAbs(*worktree) || *approvalPolicy == "" || *sandbox == "" || *requestedAtText == "" {
			return errors.New("actor session allocate-codex requires --allocation, --requested-at, --approval-policy, --sandbox, and absolute --worktree")
		}
		requestedAt, err := time.Parse(time.RFC3339Nano, *requestedAtText)
		if err != nil {
			return errors.New("actor session allocate-codex --requested-at must be RFC3339")
		}
		intent := lifecycle.CodexAllocationIntent{SchemaVersion: lifecycle.SchemaVersion, AllocationID: *allocationID, Worktree: *worktree, ApprovalPolicy: *approvalPolicy, Sandbox: *sandbox, RequestedAt: requestedAt.UTC()}
		return callActor(*root, "lifecycle.codex.allocate", intent)
	case "endpoint.launch":
		flags := flag.NewFlagSet("actor endpoint launch", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		provider := flags.String("provider", "", "exact provider: claude-code or codex")
		endpointID := flags.String("endpoint", "", "exact endpoint id")
		controllerID := flags.String("controller", "", "exact controller id")
		organizationID := flags.String("organization", "", "organization id")
		projectID := flags.String("project", "", "project id")
		seat := flags.String("seat", "", "stable seat")
		bindingID := flags.String("binding", "", "occupied binding id")
		runtimeID := flags.String("runtime", "", "runtime id recorded by the occupied binding")
		bindingRoot := flags.String("binding-root", "", "absolute Unit 2D-I binding journal root")
		capsuleID := flags.String("capsule", "", "launch-bound identity capsule")
		externalSubject := flags.Int64("external-subject", 0, "numeric external subject recorded by the binding")
		declaredSeats := flags.String("declared-seats", "", "comma-separated governed project seats")
		epoch := flags.Uint64("epoch", 0, "binding lease epoch")
		worktree := flags.String("worktree", "", "absolute actor worktree")
		agent := flags.String("agent", "", "installed Claude agent name")
		sessionID := flags.String("provider-session", "", "exact provider session UUID")
		ownership := flags.Duration("ownership-ttl", 0, "exact controller ownership lease")
		contextWindow := flags.Int64("context-window-tokens", 0, "governed context capacity; required when provider does not report it")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *provider == "" || *endpointID == "" || *controllerID == "" || *organizationID == "" || *projectID == "" || *seat == "" || *bindingID == "" || *runtimeID == "" || *bindingRoot == "" || *capsuleID == "" || *externalSubject <= 0 || *declaredSeats == "" || *epoch == 0 || *worktree == "" || *sessionID == "" || *ownership <= 0 {
			return errors.New("actor endpoint launch requires exact organization, project, seat, binding, runtime, binding-root, capsule, external-subject, epoch, and worktree facts")
		}
		if !filepath.IsAbs(*worktree) || !filepath.IsAbs(*bindingRoot) {
			return errors.New("actor endpoint worktree and binding-root must be absolute")
		}
		now := time.Now().UTC()
		endpoint := lifecycle.ActorEndpoint{
			SchemaVersion: lifecycle.SchemaVersion, EndpointID: *endpointID, OrganizationID: *organizationID,
			ProjectID: *projectID, Seat: *seat, BindingID: *bindingID, LeaseEpoch: *epoch, RuntimeID: *runtimeID,
			BindingRoot: *bindingRoot, DeclaredSeats: strings.Split(*declaredSeats, ","), CapsuleID: *capsuleID, ExternalSubjectID: *externalSubject,
			Provider: lifecycle.Provider(*provider), ProviderSessionID: *sessionID, Mode: lifecycle.ModeManagedStdio,
			ControllerID: *controllerID, Generation: 1, Worktree: *worktree, Agent: *agent,
			Capabilities: lifecycle.EndpointCapabilities{InjectIdleTurn: lifecycle.CapabilitySupported, ObserveAcceptance: lifecycle.CapabilitySupported, ObserveConsumption: lifecycle.CapabilitySupported, ObserveContext: lifecycle.CapabilitySupported, SteerActiveTurn: lifecycle.CapabilityUnknown, TerminateSession: lifecycle.CapabilitySupported},
			State:        lifecycle.EndpointActive, RegisteredAt: now, OwnershipExpiresAt: now.Add(*ownership), ContextWindowTokens: *contextWindow,
		}
		return callActor(*root, "lifecycle.endpoint.register", endpoint)
	case "endpoint.list":
		flags := flag.NewFlagSet("actor endpoint list", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.endpoint.list", map[string]any{})
	case "roster.show":
		flags := flag.NewFlagSet("actor roster show", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.roster", map[string]any{})
	case "context.observe":
		flags := flag.NewFlagSet("actor context observe", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		endpoint := flags.String("endpoint", "", "managed endpoint id")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *endpoint == "" {
			return errors.New("actor context observe requires --endpoint")
		}
		return callActor(*root, "lifecycle.context.observe", map[string]any{"endpoint_id": *endpoint})
	case "control.issue":
		flags := flag.NewFlagSet("actor control issue", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		endpoint := flags.String("endpoint", "", "managed endpoint id")
		kind := flags.String("kind", string(lifecycle.CommandStatusProbe), "lifecycle command kind")
		authority := flags.String("authority", "", "exact policy or decision reference")
		instruction := flags.String("instruction", "", "bounded instruction")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *endpoint == "" || *authority == "" || *instruction == "" {
			return errors.New("actor control issue requires --endpoint --authority and --instruction")
		}
		return callActor(*root, "lifecycle.control.issue", map[string]any{"endpoint_id": *endpoint, "kind": lifecycle.CommandKind(*kind), "authority_ref": *authority, "instruction": *instruction})
	case "control.status":
		flags := flag.NewFlagSet("actor control status", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		commandID := flags.String("command", "", "lifecycle command id")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *commandID == "" {
			return errors.New("actor control status requires --command")
		}
		return callActor(*root, "lifecycle.control.status", map[string]any{"command_id": *commandID})
	case "control.list":
		flags := flag.NewFlagSet("actor control list", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.control.list", map[string]any{})
	case "rotation.create":
		flags := flag.NewFlagSet("actor rotation create", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		file := flags.String("file", "", "rotation plan JSON")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *file == "" {
			return errors.New("actor rotation create requires --file")
		}
		data, err := os.ReadFile(*file)
		if err != nil {
			return err
		}
		var plan lifecycle.RotationPlan
		if err := json.Unmarshal(data, &plan); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.rotation.create", plan)
	case "rotation.status":
		flags := flag.NewFlagSet("actor rotation status", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		rotation := flags.String("rotation", "", "rotation id")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *rotation == "" {
			return errors.New("actor rotation status requires --rotation")
		}
		return callActor(*root, "lifecycle.rotation.status", map[string]any{"rotation_id": *rotation})
	case "rotation.list":
		flags := flag.NewFlagSet("actor rotation list", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.rotation.list", map[string]any{})
	case "supervision.create":
		flags := flag.NewFlagSet("actor supervision create", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		file := flags.String("file", "", "supervision policy JSON")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *file == "" {
			return errors.New("actor supervision create requires --file")
		}
		data, err := os.ReadFile(*file)
		if err != nil {
			return err
		}
		var policy lifecycle.SupervisionPolicy
		if err := json.Unmarshal(data, &policy); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.supervision.create", policy)
	case "supervision.status":
		flags := flag.NewFlagSet("actor supervision status", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		policyID := flags.String("policy", "", "supervision policy id")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *policyID == "" {
			return errors.New("actor supervision status requires --policy")
		}
		return callActor(*root, "lifecycle.supervision.status", map[string]any{"policy_id": *policyID})
	case "supervision.list":
		flags := flag.NewFlagSet("actor supervision list", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.supervision.list", map[string]any{})
	default:
		return fmt.Errorf("unknown actor command %q", strings.Join(args[:2], " "))
	}
}

func callActor(root, method string, params any) error {
	data, err := json.Marshal(params)
	if err != nil {
		return err
	}
	response, err := service.Call(context.Background(), filepath.Join(root, "service", "zeo.sock"), service.RequestEnvelope{APIVersion: service.APIVersion, RequestID: domain.MustNewID("request"), Method: method, Params: data})
	if err != nil {
		return err
	}
	if response.Error != nil {
		return fmt.Errorf("%s: %s", response.Error.Code, response.Error.Message)
	}
	encoded, err := json.Marshal(response.Result)
	if err != nil {
		return err
	}
	fmt.Println(string(encoded))
	return nil
}

func migrateCommand(args []string) error {
	if len(args) == 0 {
		return errors.New("usage: zeo migrate <inspect|apply|recover|rollback|rebuild-projection|gc>")
	}
	switch args[0] {
	case "inspect":
		flags := flag.NewFlagSet("migrate inspect", flag.ContinueOnError)
		corpus := flags.String("corpus", ".", "Python ZEO corpus root or descendant")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON snapshot")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate inspect arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate inspect currently requires --json")
		}
		snapshot, err := migrate.Inspect(migrate.Options{CorpusRoot: *corpus})
		if err != nil {
			return err
		}
		data, err := migrate.WriteJSON(snapshot)
		if err != nil {
			return err
		}
		fmt.Print(string(data))
		if migrate.HasBlockingDiagnostics(snapshot) || !snapshot.Readiness.Applicable {
			return fmt.Errorf("migrate inspect readiness %s with %d blocking diagnostic(s)", snapshot.Readiness.Result, snapshot.Readiness.BlockingDiagnostics)
		}
		return nil
	case "apply":
		flags := flag.NewFlagSet("migrate apply", flag.ContinueOnError)
		snapshotPath := flags.String("snapshot", "", "Unit 2A migrate inspect snapshot JSON")
		source := flags.String("source", "", "Python ZEO corpus root to re-inspect before applying")
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON apply result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate apply arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate apply currently requires --json")
		}
		result, err := migrate.Apply(migrate.ApplyOptions{SnapshotPath: *snapshotPath, SourceRoot: *source, TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "recover":
		flags := flag.NewFlagSet("migrate recover", flag.ContinueOnError)
		snapshotPath := flags.String("snapshot", "", "Unit 2A migrate inspect snapshot JSON")
		source := flags.String("source", "", "Python ZEO corpus root to re-inspect before recovering")
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON recovery result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate recover arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate recover currently requires --json")
		}
		result, err := migrate.Recover(migrate.ApplyOptions{SnapshotPath: *snapshotPath, SourceRoot: *source, TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "rollback":
		flags := flag.NewFlagSet("migrate rollback", flag.ContinueOnError)
		snapshotPath := flags.String("snapshot", "", "Unit 2A migrate inspect snapshot JSON")
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON rollback result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate rollback arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate rollback currently requires --json")
		}
		result, err := migrate.Rollback(migrate.RollbackOptions{SnapshotPath: *snapshotPath, TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "rebuild-projection":
		flags := flag.NewFlagSet("migrate rebuild-projection", flag.ContinueOnError)
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON rebuild result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate rebuild-projection arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate rebuild-projection currently requires --json")
		}
		result, err := migrate.RebuildProjection(migrate.RebuildProjectionOptions{TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "gc":
		flags := flag.NewFlagSet("migrate gc", flag.ContinueOnError)
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON GC result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate gc arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate gc currently requires --json")
		}
		result, err := migrate.CollectGenerations(migrate.GCOptions{TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	default:
		return fmt.Errorf("unknown migrate command %q", args[0])
	}
}

func daemon(args []string) error {
	if len(args) == 0 {
		return errors.New("usage: zeo daemon <run|install|start|stop|status>")
	}
	action := args[0]
	flags := flag.NewFlagSet("daemon "+action, flag.ContinueOnError)
	root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
	label := flags.String("label", "org.zeroemployee.zeo", "launchd service label")
	plist := flags.String("plist", "", "launchd plist path")
	debugMode := flags.Bool("debug", false, "enable experimental debug RPCs")
	claudePermissionMode := flags.String("claude-permission-mode", "", "explicit Claude Code permission mode for managed endpoints")
	if err := flags.Parse(args[1:]); err != nil {
		return err
	}
	executable, err := os.Executable()
	if err != nil {
		return err
	}
	config := launchd.Config{Label: *label, Executable: executable, RuntimeRoot: *root, PlistPath: *plist, Debug: *debugMode, SearchPath: os.Getenv("PATH"), ClaudePermissionMode: *claudePermissionMode}
	manager := launchd.New(config)
	switch action {
	case "run":
		ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
		defer cancel()
		return (&service.Coordinator{RuntimeRoot: *root, Debug: *debugMode, Executable: executable, ClaudePermissionMode: *claudePermissionMode}).Run(ctx)
	case "install":
		return manager.Install()
	case "start":
		return manager.Start(context.Background())
	case "stop":
		return manager.Stop(context.Background())
	case "status":
		status, err := manager.Status(context.Background())
		if err != nil {
			return err
		}
		data, _ := json.Marshal(status)
		fmt.Println(string(data))
		return nil
	default:
		return fmt.Errorf("unknown daemon command %q", action)
	}
}

func debug(args []string) error {
	if len(args) == 0 {
		return errors.New("debug command required")
	}
	switch args[0] {
	case "child-hold":
		flags := flag.NewFlagSet("debug child-hold", flag.ContinueOnError)
		token := flags.String("token", "", "execution token")
		identity := flags.String("identity", "", "identity file")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if *token == "" || *identity == "" {
			return errors.New("child-hold requires --token and --identity")
		}
		return holdChild(*token, *identity)
	case "seed":
		flags := flag.NewFlagSet("debug seed", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		state := flags.String("state", string(domain.StateRunning), "organizational execution state")
		spawn := flags.Bool("spawn-child", false, "spawn a synthetic child (RUNNING only)")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		params, _ := json.Marshal(map[string]any{"state": *state, "spawn_child": *spawn})
		response, err := service.Call(context.Background(), filepath.Join(*root, "service", "zeo.sock"), service.RequestEnvelope{
			APIVersion: service.APIVersion,
			RequestID:  domain.MustNewID("request"),
			Method:     "debug.seed",
			Params:     params,
		})
		if err != nil {
			return err
		}
		if response.Error != nil {
			return fmt.Errorf("%s: %s", response.Error.Code, response.Error.Message)
		}
		data, _ := json.Marshal(response.Result)
		fmt.Println(string(data))
		return nil
	case "execute":
		flags := flag.NewFlagSet("debug execute", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		mode := flags.String("mode", "complete", "fake runtime mode: complete, fail, or block")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		params, _ := json.Marshal(map[string]any{"mode": *mode})
		response, err := service.Call(context.Background(), filepath.Join(*root, "service", "zeo.sock"), service.RequestEnvelope{
			APIVersion: service.APIVersion,
			RequestID:  domain.MustNewID("request"),
			Method:     "debug.execute",
			Params:     params,
		})
		if err != nil {
			return err
		}
		if response.Error != nil {
			return fmt.Errorf("%s: %s", response.Error.Code, response.Error.Message)
		}
		data, _ := json.Marshal(response.Result)
		fmt.Println(string(data))
		return nil
	default:
		return fmt.Errorf("unknown debug command %q", args[0])
	}
}

func holdChild(token, identityPath string) error {
	if err := os.MkdirAll(filepath.Dir(identityPath), 0o700); err != nil {
		return err
	}
	file, err := os.OpenFile(identityPath, os.O_CREATE|os.O_EXCL|os.O_WRONLY, 0o600)
	if err != nil {
		return err
	}
	data, _ := json.Marshal(map[string]any{
		"schema_version": 1,
		"token":          token,
		"pid":            os.Getpid(),
		"started_at":     time.Now().UTC(),
	})
	if _, err := file.Write(append(data, '\n')); err != nil {
		file.Close()
		return err
	}
	if err := file.Sync(); err != nil {
		file.Close()
		return err
	}
	if err := file.Close(); err != nil {
		return err
	}
	ctx, cancel := signal.NotifyContext(context.Background(), syscall.SIGTERM, syscall.SIGINT)
	defer cancel()
	<-ctx.Done()
	return nil
}

func defaultRuntimeRoot() string {
	home, err := os.UserHomeDir()
	if err != nil {
		home = os.TempDir()
	}
	return filepath.Join(home, "Library", "Application Support", "Zero Employee", "orgs", "org_local000000000000")
}
```

### Source: `cmd/zeo/terminal.go`

SHA-256: `3bbc3c31affd73f15153d4fdb178266adfd3bf67dd084d767d0720da96ac26a2`. Full file, 110 original lines.

```go
package main

import (
	"context"
	"encoding/json"
	"errors"
	"flag"
	"io"
	"os"
	"path/filepath"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/terminal"
)

// terminalCommand inspects infrastructure and launches explicit operator consoles.
// Console state never registers an actor or grants organizational authority.
func terminalCommand(args []string) error {
	if len(args) > 0 && args[0] == "prepare-console" {
		return prepareConsole(args[1:])
	}
	if len(args) > 0 && (args[0] == "launch" || args[0] == "console-status" || args[0] == "cancel-pending" || args[0] == "child") {
		return terminalConsoleCommand(args)
	}
	if len(args) > 0 && args[0] == "profile-check" {
		return terminalProfileCheck(args[1:])
	}
	return runTerminalCommand(args, terminal.Inspector{
		Runner: terminal.ExecRunner{}, Now: time.Now,
	}, os.Stdout)
}

func runTerminalCommand(args []string, inspector terminal.Inspector, out io.Writer) error {
	if len(args) == 0 {
		return errors.New("usage: zeo terminal <inspect|plan|status> --socket <absolute socket> [--runtime-root <absolute root>]")
	}
	if args[0] != "inspect" && args[0] != "plan" && args[0] != "status" {
		return errors.New("terminal.command_unknown")
	}
	flags := flag.NewFlagSet("terminal "+args[0], flag.ContinueOnError)
	socket := flags.String("socket", "", "explicit canonical tmux socket")
	root := flags.String("runtime-root", "", "canonical terminal journal root; required for plan and status")
	sessions := flags.String("sessions", "", "comma-separated expected session names; required for plan")
	planID := flags.String("plan", "", "persisted adoption plan identity; required for status")
	maximumAge := flags.Duration("max-age", 30*time.Second, "observation freshness, in whole seconds")
	if err := flags.Parse(args[1:]); err != nil {
		return err
	}
	if flags.NArg() != 0 || !filepath.IsAbs(*socket) || filepath.Clean(*socket) != *socket {
		return errors.New("terminal.explicit_socket_required")
	}
	if *maximumAge < time.Second || *maximumAge%time.Second != 0 {
		return errors.New("terminal.maximum_age_invalid")
	}
	if (*root != "" && (!filepath.IsAbs(*root) || filepath.Clean(*root) != *root)) || (args[0] != "inspect" && *root == "") {
		return errors.New("terminal.explicit_root_required")
	}
	switch args[0] {
	case "inspect":
		if *sessions != "" || *planID != "" {
			return errors.New("terminal.inspect_options_invalid")
		}
	case "plan":
		if *sessions == "" || *planID != "" {
			return errors.New("terminal.expected_sessions_required")
		}
	case "status":
		if *planID == "" || *sessions != "" {
			return errors.New("terminal.plan_identity_required")
		}
	}
	inspector.Socket = *socket
	ctx, cancel := context.WithTimeout(context.Background(), 15*time.Second)
	defer cancel()
	observation, err := inspector.Inspect(ctx)
	if err != nil {
		return err
	}
	store := terminal.Store{Root: *root}
	var result any
	switch args[0] {
	case "inspect":
		if *root != "" {
			if _, err := store.PersistObservation(observation); err != nil {
				return err
			}
		}
		result = observation
	case "plan":
		plan, err := terminal.BuildAdoptionPlan(observation, strings.Split(*sessions, ","), inspector.Now().UTC(), *maximumAge)
		if err != nil {
			return err
		}
		if _, err := store.PersistObservation(observation); err != nil {
			return err
		}
		if _, err := store.PersistPlan(plan); err != nil {
			return err
		}
		result = plan
	case "status":
		status, err := store.Status(*planID, observation, inspector.Now().UTC())
		if err != nil {
			return err
		}
		result = status
	}
	return json.NewEncoder(out).Encode(result)
}
```

### Source: `cmd/zeo/terminal_activation_budget_test.go`

SHA-256: `d9ab7e5466b5975b32c587d5789ff1211e0e9ed6078ea13b68e3b2374fb7e6a5`. Full file, 70 original lines.

```go
package main

import (
	"context"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/service"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
)

func TestActivationDoesNotCallWithShortChildDeadline(t *testing.T) {
	ctx, cancel := context.WithTimeout(context.Background(), 250*time.Millisecond)
	defer cancel()
	calls := 0
	_, err := requestTerminalActivation(ctx, func() (service.ResponseEnvelope, error) {
		calls++
		return service.ResponseEnvelope{Result: terminalactivation.Event{State: terminalactivation.Activated}}, nil
	}, func() bool { return true })
	if calls != 0 || err == nil {
		t.Fatalf("short child budget issued activation: calls=%d err=%v", calls, err)
	}
}

type advancingDeadlineContext struct {
	context.Context
	deadline time.Time
}

func (c *advancingDeadlineContext) Deadline() (time.Time, bool) { return c.deadline, true }
func TestActivationRechecksRemainingBudgetAfterRefusal(t *testing.T) {
	ctx := &advancingDeadlineContext{Context: context.Background(), deadline: time.Now().Add(time.Minute)}
	calls := 0
	_, err := requestTerminalActivation(ctx, func() (service.ResponseEnvelope, error) {
		calls++
		if calls == 1 {
			// Simulate time spent in a non-consuming attempt without a long wall-clock test.
			ctx.deadline = time.Now().Add(250 * time.Millisecond)
			return service.ResponseEnvelope{Error: &service.ErrorEnvelope{Code: "terminal.activation_budget_exhausted"}}, nil
		}
		return service.ResponseEnvelope{Result: terminalactivation.Event{State: terminalactivation.Activated}}, nil
	}, func() bool { return true })
	if calls != 1 || err == nil {
		t.Fatalf("late retry issued activation: calls=%d err=%v", calls, err)
	}
}

func TestActivationWithFullFiniteBudgetSucceeds(t *testing.T) {
	ctx, cancel := context.WithTimeout(context.Background(), time.Minute)
	defer cancel()
	calls := 0
	event, err := requestTerminalActivation(ctx, func() (service.ResponseEnvelope, error) {
		calls++
		return service.ResponseEnvelope{Result: terminalactivation.Event{State: terminalactivation.Activated}}, nil
	}, func() bool { return true })
	if err != nil || calls != 1 || event.State != terminalactivation.Activated {
		t.Fatalf("full child budget refused: %d %v", calls, err)
	}
}
func TestActivationReservesDialAndReplyMargins(t *testing.T) {
	for _, duration := range []time.Duration{service.TerminalActivationHandlerBudget + time.Second, service.TerminalActivationAttemptBudget - time.Millisecond} {
		ctx, cancel := context.WithTimeout(context.Background(), duration)
		calls := 0
		_, err := requestTerminalActivation(ctx, func() (service.ResponseEnvelope, error) { calls++; return service.ResponseEnvelope{}, nil }, func() bool { return true })
		cancel()
		if err == nil || err.Error() != "terminal.activation_retry_budget_exhausted" || calls != 0 {
			t.Fatalf("margins not reserved for %s: %d %v", duration, calls, err)
		}
	}
}
```

### Source: `cmd/zeo/terminal_activation_retry.go`

SHA-256: `3e1abadc2dc8d6faf904c935321ecb9b4fc439b27b7855501309014d25894209`. Full file, 58 original lines.

```go
package main

import (
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/service"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
	"time"
)

func retryableActivationState(current terminalactivation.Event, intended terminalactivation.Intent, peer processidentity.Identity, nonce string, now time.Time) bool {
	h := sha256.Sum256([]byte(nonce))
	return current.State == terminalactivation.ChildStarted && current.Intent == intended && current.Binding.Child == peer && current.Intent.ExpiresAt.After(now) && current.Intent.NonceHash == hex.EncodeToString(h[:]) && processidentity.Verify(peer) == nil
}

// Retry only an explicit pre-redemption refusal, never an ambiguous transport
// outcome. The closure reuses the delivered nonce; no second challenge is fetched.
func requestTerminalActivation(ctx context.Context, call func() (service.ResponseEnvelope, error), stillBound func() bool) (terminalactivation.Event, error) {
	for {
		if ctx.Err() != nil {
			return terminalactivation.Event{}, errors.New("terminal.activation_retry_timeout")
		}
		// Do not manufacture transport ambiguity by starting an attempt whose
		// complete dial/request window cannot fit inside the child lifetime.
		if deadline, ok := ctx.Deadline(); ok && time.Until(deadline) < service.TerminalActivationAttemptBudget {
			return terminalactivation.Event{}, errors.New("terminal.activation_retry_budget_exhausted")
		}
		response, err := call()
		if err != nil {
			return terminalactivation.Event{}, errors.New("terminal.activation_outcome_unresolved")
		}
		if response.Error == nil {
			data, err := json.Marshal(response.Result)
			var event terminalactivation.Event
			if err != nil || json.Unmarshal(data, &event) != nil {
				return event, errors.New("terminal.activation_receipt_invalid")
			}
			return event, nil
		}
		switch response.Error.Code {
		case "terminal.activation_budget_exhausted", "terminal.activation_verification_retryable", "terminal.child_not_recorded":
			if !stillBound() {
				return terminalactivation.Event{}, errors.New("terminal.activation_retry_state_changed")
			}
		default:
			return terminalactivation.Event{}, errors.New("terminal.activation_refused")
		}
		select {
		case <-ctx.Done():
			return terminalactivation.Event{}, errors.New("terminal.activation_retry_timeout")
		case <-time.After(50 * time.Millisecond):
		}
	}
}
```

### Source: `cmd/zeo/terminal_activation_retry_test.go`

SHA-256: `a9a524ae5e1b0b20979f8ffd1cd39db0300d30c91c8f02f3fbfb3d898d06afa5`. Full file, 91 original lines.

```go
package main

import (
	"context"
	"errors"
	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/service"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
	"os"
	"testing"
	"time"
)

func TestActivationRetriesOnlyExplicitNonconsumingRefusals(t *testing.T) {
	for _, code := range []string{"terminal.activation_budget_exhausted", "terminal.activation_verification_retryable"} {
		t.Run(code, func(t *testing.T) {
			calls := 0
			event, err := requestTerminalActivation(context.Background(), func() (service.ResponseEnvelope, error) {
				calls++
				if calls == 1 {
					return service.ResponseEnvelope{Error: &service.ErrorEnvelope{Code: code}}, nil
				}
				return service.ResponseEnvelope{Result: terminalactivation.Event{State: terminalactivation.Activated}}, nil
			}, func() bool { return true })
			if err != nil || calls != 2 || event.State != terminalactivation.Activated {
				t.Fatalf("safe retry failed: %d %v", calls, err)
			}
		})
	}
	for _, scenario := range []string{"transport", "identity", "state_changed", "deadline"} {
		t.Run(scenario, func(t *testing.T) {
			ctx, cancel := context.WithCancel(context.Background())
			defer cancel()
			calls := 0
			_, err := requestTerminalActivation(ctx, func() (service.ResponseEnvelope, error) {
				calls++
				if scenario == "transport" {
					return service.ResponseEnvelope{}, errors.New("lost receipt")
				}
				code := "terminal.activation_budget_exhausted"
				if scenario == "identity" {
					code = "terminal.child_changed"
				}
				if scenario == "deadline" {
					cancel()
				}
				return service.ResponseEnvelope{Error: &service.ErrorEnvelope{Code: code}}, nil
			}, func() bool { return scenario != "state_changed" })
			if err == nil || calls != 1 {
				t.Fatalf("unsafe retry for %s: %d %v", scenario, calls, err)
			}
		})
	}
}

func TestRetryRequiresSameLiveBindingIntentNonceAndLifetime(t *testing.T) {
	peer, err := processidentity.Observe(os.Getpid())
	if err != nil {
		t.Fatal(err)
	}
	nonce, hash, err := terminalactivation.Nonce()
	if err != nil {
		t.Fatal(err)
	}
	now := time.Now().UTC()
	intent := terminalactivation.Intent{ID: "retry", NonceHash: hash, ExpiresAt: now.Add(time.Minute)}
	event := terminalactivation.Event{State: terminalactivation.ChildStarted, Intent: intent, Binding: terminalactivation.Binding{Child: peer}}
	if !retryableActivationState(event, intent, peer, nonce, now) {
		t.Fatal("valid retry refused")
	}
	for _, scenario := range []string{"state", "intent", "binding", "nonce", "expiry"} {
		current := event
		supplied := nonce
		at := now
		switch scenario {
		case "state":
			current.State = terminalactivation.Activated
		case "intent":
			current.Intent.ID = "other"
		case "binding":
			current.Binding.Child.Birth += "-replaced"
		case "nonce":
			supplied = "other"
		case "expiry":
			at = now.Add(time.Minute)
		}
		if retryableActivationState(current, intent, peer, supplied, at) {
			t.Fatalf("unsafe retry state accepted: %s", scenario)
		}
	}
}
```

### Source: `cmd/zeo/terminal_console.go`

SHA-256: `cfd77c70ea0562643fc184f36cba818cc2cc86467c9690cc85cc253b2e4028d1`. Full file, 183 original lines.

```go
package main

import (
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"flag"
	"os"
	"path/filepath"
	"strings"
	"syscall"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/service"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
)

func terminalConsoleCommand(args []string) error {
	flags := flag.NewFlagSet("terminal "+args[0], flag.ContinueOnError)
	root := flags.String("runtime-root", "", "explicit coordinator runtime root")
	spec := flags.String("spec", "", "private console launch specification")
	id := flags.String("id", "", "recorded console launch id")
	if err := flags.Parse(args[1:]); err != nil {
		return err
	}
	if flags.NArg() != 0 || !filepath.IsAbs(*root) || filepath.Clean(*root) != *root {
		return errors.New("terminal.explicit_runtime_root_required")
	}
	switch args[0] {
	case "launch":
		if *spec == "" || *id != "" {
			return errors.New("terminal.launch_options_invalid")
		}
		return callActor(*root, "terminal.launch", service.TerminalRequest{SpecFile: *spec})
	case "cancel-pending":
		if *id == "" || *spec != "" {
			return errors.New("terminal.cancel_options_invalid")
		}
		return callActor(*root, "terminal.cancel-pending", service.TerminalRequest{ID: *id})
	case "console-status":
		if *id == "" || *spec != "" {
			return errors.New("terminal.status_options_invalid")
		}
		return callActor(*root, "terminal.status", service.TerminalRequest{ID: *id})
	case "child":
		if *id == "" || *spec != "" || strings.ContainsAny(*id, "/\\.\x00\r\n") {
			return errors.New("terminal.child_options_invalid")
		}
		return terminalChild(*root, *id)
	}
	return errors.New("terminal.console_command_unknown")
}

func terminalChild(root, id string) error {
	if err := (buildidentity.ExecutableSource{}).Current().Validate(); err != nil {
		return errors.New("terminal.clean_child_build_required")
	}
	spec, specDigest, err := terminalactivation.LoadSpec(filepath.Join(root, "terminal-activation", id+".spec"))
	if err != nil {
		return err
	}
	if spec.ID != id {
		return errors.New("terminal.child_spec_mismatch")
	}
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	profile, err := spec.VerifyLocal(ctx)
	if err != nil {
		return err
	}
	peer, err := processidentity.Observe(os.Getpid())
	if err != nil {
		return errors.New("terminal.child_identity_unavailable")
	}
	// Refuse a replaced runtime build before requesting or consuming its nonce.
	journal, err := terminalactivation.NewStore(filepath.Join(root, "terminal-activation"))
	if err != nil {
		return err
	}
	state, stateErr := journal.Status(id)
	journal.Close()
	if stateErr != nil || state.Intent.SpecDigest != specDigest || state.Intent.RuntimeReleaseSHA != (buildidentity.ExecutableSource{}).Current().Revision {
		return errors.New("terminal.activation_runtime_mismatch")
	}
	nonce, err := terminalChallenge(ctx, root, id)
	if err != nil {
		return err
	}
	params, err := json.Marshal(service.TerminalRequest{ID: id, Nonce: nonce})
	if err != nil {
		return errors.New("terminal.child_request_invalid")
	}
	receipt, err := requestTerminalActivation(ctx, func() (service.ResponseEnvelope, error) {
		return service.Call(ctx, filepath.Join(root, "service", "zeo.sock"), service.RequestEnvelope{APIVersion: service.APIVersion, RequestID: domain.MustNewID("request"), Method: "terminal.activate", Params: params})
	}, func() bool {
		journal, err := terminalactivation.NewStore(filepath.Join(root, "terminal-activation"))
		if err != nil {
			return false
		}
		defer journal.Close()
		current, err := journal.Status(id)
		return err == nil && retryableActivationState(current, state.Intent, peer, nonce, time.Now().UTC())
	})
	if err != nil {
		return err
	}
	if receipt.State != terminalactivation.Activated || receipt.Intent.ID != id || receipt.Intent.SpecDigest != specDigest || receipt.Intent.ProfileDigest != profile.Digest || receipt.Binding.Child != peer || receipt.Authority != "NONE" || !receipt.Intent.ExpiresAt.After(time.Now().UTC()) || !receipt.Verification.ExpiresAt.After(time.Now().UTC()) {
		return errors.New("terminal.activation_receipt_mismatch")
	}
	nonceDigest := sha256.Sum256([]byte(nonce))
	if receipt.Intent.NonceHash != hex.EncodeToString(nonceDigest[:]) {
		return errors.New("terminal.activation_nonce_mismatch")
	}
	if receipt.Intent.RuntimeReleaseSHA != (buildidentity.ExecutableSource{}).Current().Revision {
		return errors.New("terminal.activation_runtime_mismatch")
	}
	// One last local check after acknowledgement. No nonce is passed into the
	// provider environment or arguments, and exec preserves the bound PID/birth.
	if processidentity.Verify(peer) != nil || seatprofile.ValidateExecutable(spec.Provider) != nil || profile.Profile.Validate() != nil {
		return errors.New("terminal.child_preexec_drift")
	}
	if err := installConsoleTools(root, id); err != nil {
		return err
	}
	env := consoleEnvironment(profile.Profile, root, id)
	for _, key := range []string{"TMUX", "TMUX_PANE", "TERM", "COLORTERM"} {
		if value := os.Getenv(key); value != "" {
			env = append(env, key+"="+value)
		}
	}
	env = append(env, "ZEO_TMUX_SEAT="+profile.Profile.Seat, "ZEO_TMUX_ACCOUNT="+profile.Profile.Account)
	current, err := profile.Profile.CaptureWorkspace(ctx, seatprofile.ExecRunner{}, seatprofile.Workspace{Path: spec.Workspace.Worktree.Path, Branch: spec.Workspace.Branch, Head: spec.Workspace.Head}, true)
	if err != nil || current != spec.Workspace {
		return errors.New("terminal.workspace_changed")
	}
	directory, err := spec.Workspace.OpenDirectory()
	if err != nil {
		return err
	}
	defer directory.Close()
	if err := directory.Chdir(); err != nil {
		return errors.New("terminal.workspace_unavailable")
	}
	if err := syscall.Exec(spec.Provider.Path, append([]string{spec.Provider.Path}, spec.Arguments...), env); err != nil {
		return errors.New("terminal.provider_exec_failed")
	}
	return nil
}

func terminalChallenge(ctx context.Context, root, id string) (string, error) {
	params, _ := json.Marshal(service.TerminalRequest{ID: id})
	for {
		response, err := service.Call(ctx, filepath.Join(root, "service", "zeo.sock"), service.RequestEnvelope{APIVersion: service.APIVersion, RequestID: domain.MustNewID("request"), Method: "terminal.challenge", Params: params})
		if err != nil {
			return "", errors.New("terminal.challenge_outcome_unresolved")
		}
		if response.Error != nil {
			if response.Error.Code != "terminal.child_not_recorded" {
				return "", errors.New("terminal.challenge_refused")
			}
			select {
			case <-ctx.Done():
				return "", errors.New("terminal.child_recording_timeout")
			case <-time.After(50 * time.Millisecond):
				continue
			}
		}
		var challenge struct {
			Nonce string `json:"nonce"`
		}
		data, _ := json.Marshal(response.Result)
		if json.Unmarshal(data, &challenge) != nil || len(challenge.Nonce) != 64 {
			return "", errors.New("terminal.challenge_invalid")
		}
		return challenge.Nonce, nil
	}
}
```

### Source: `cmd/zeo/terminal_prepare.go`

SHA-256: `d7cd824e74a0f83427fc392c9f2bc6b8b18434290ef76d14f306f90e0298ebb9`. Full file, 111 original lines.

```go
package main

import (
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"flag"
	"io"
	"os"
	"path/filepath"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
)

func prepareConsole(args []string) error {
	flags := flag.NewFlagSet("terminal prepare-console", flag.ContinueOnError)
	profilePath := flags.String("profile", "", "private host profile")
	workspace := flags.String("workspace", "", "canonical assigned worktree")
	branch := flags.String("branch", "", "assigned worktree branch")
	provider := flags.String("provider", "", "canonical pinned provider executable")
	tmux := flags.String("tmux", "", "canonical pinned tmux executable")
	id := flags.String("id", "", "unique launch id")
	session := flags.String("session", "", "desired new session name on the runtime socket")
	output := flags.String("output", "", "new private host spec file")
	if err := flags.Parse(args); err != nil {
		return err
	}
	if !filepath.IsAbs(*output) || filepath.Clean(*output) != *output || *id == "" || *session == "" {
		return errors.New("terminal.prepare_options_invalid")
	}
	if err := seatprofile.ValidatePrivateDirectory(filepath.Dir(*output)); err != nil {
		return errors.New("terminal.spec_directory_unsafe")
	}
	profile, err := seatprofile.Load(*profilePath)
	if err != nil {
		return err
	}
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	snapshot, err := profile.Profile.CaptureWorkspace(ctx, seatprofile.ExecRunner{}, seatprofile.Workspace{Path: *workspace, Branch: *branch}, true)
	if err != nil {
		return err
	}
	providerRef, err := executableReference(*provider)
	if err != nil {
		return err
	}
	tmuxRef, err := executableReference(*tmux)
	if err != nil {
		return err
	}
	spec := terminalactivation.ConsoleSpec{Schema: "zeo.operator-console-spec/v2", ID: *id, Mode: "OPERATOR_CONSOLE", Session: *session, ProfileFile: *profilePath, ProfileDigest: profile.Digest, Workspace: snapshot, Tmux: tmuxRef, Provider: providerRef, Arguments: flags.Args()}
	if _, _, err := spec.Verify(ctx); err != nil {
		return err
	}
	data, err := json.Marshal(spec)
	if err != nil {
		return errors.New("terminal.spec_encoding_failed")
	}
	file, err := os.OpenFile(*output, os.O_CREATE|os.O_EXCL|os.O_WRONLY, 0o600)
	if err != nil {
		return errors.New("terminal.spec_output_exists_or_unavailable")
	}
	if _, err := file.Write(data); err != nil {
		file.Close()
		return errors.New("terminal.spec_write_failed")
	}
	if err := file.Sync(); err != nil {
		file.Close()
		return errors.New("terminal.spec_write_failed")
	}
	if err := file.Close(); err != nil {
		return errors.New("terminal.spec_write_failed")
	}
	parent, err := os.Open(filepath.Dir(*output))
	if err != nil {
		return errors.New("terminal.spec_sync_failed")
	}
	err = parent.Sync()
	parent.Close()
	if err != nil {
		return errors.New("terminal.spec_sync_failed")
	}
	digest := sha256.Sum256(data)
	return json.NewEncoder(os.Stdout).Encode(map[string]string{"id": spec.ID, "spec_digest": hex.EncodeToString(digest[:]), "authority": "NONE"})
}

func executableReference(path string) (seatprofile.FileReference, error) {
	if !filepath.IsAbs(path) || filepath.Clean(path) != path {
		return seatprofile.FileReference{}, errors.New("terminal.executable_path_invalid")
	}
	file, err := os.Open(path)
	if err != nil {
		return seatprofile.FileReference{}, errors.New("terminal.executable_unavailable")
	}
	hasher := sha256.New()
	n, err := io.Copy(hasher, io.LimitReader(file, 1024*1024*1024+1))
	file.Close()
	if err != nil || n > 1024*1024*1024 {
		return seatprofile.FileReference{}, errors.New("terminal.executable_unavailable")
	}
	ref := seatprofile.FileReference{Path: path, SHA256: hex.EncodeToString(hasher.Sum(nil))}
	if err := seatprofile.ValidateExecutable(ref); err != nil {
		return seatprofile.FileReference{}, err
	}
	return ref, nil
}
```

### Source: `cmd/zeo/terminal_profile.go`

SHA-256: `0bb28e4cc7bca7ec75e2d7071323fc660014df4916aee7e5e4d71e862b829de3`. Full file, 45 original lines.

```go
package main

import (
	"context"
	"encoding/json"
	"errors"
	"flag"
	"os"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
)

func terminalProfileCheck(args []string) error {
	flags := flag.NewFlagSet("terminal profile-check", flag.ContinueOnError)
	path := flags.String("profile", "", "private host profile manifest")
	workspace := flags.String("workspace", "", "exact canonical worktree to verify")
	branch := flags.String("branch", "", "expected worktree branch")
	head := flags.String("head", "", "optional expected worktree commit")
	if err := flags.Parse(args); err != nil {
		return err
	}
	if flags.NArg() != 0 || *path == "" || ((*workspace == "") != (*branch == "")) || (*head != "" && *workspace == "") {
		return errors.New("terminal.profile_check_options_invalid")
	}
	loaded, err := seatprofile.Load(*path)
	if err != nil {
		return err
	}
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	if *workspace != "" {
		if err := loaded.Profile.VerifyWorkspace(ctx, seatprofile.ExecRunner{}, seatprofile.Workspace{Path: *workspace, Branch: *branch, Head: *head}, true); err != nil {
			return err
		}
	}
	verification, err := loaded.Verify(ctx, seatprofile.ExecRunner{}, time.Now().UTC())
	if err != nil {
		return err
	}
	if *workspace != "" {
		verification.Authorship = "GIT_IDENT_VERIFIED"
	}
	return json.NewEncoder(os.Stdout).Encode(verification)
}
```

### Source: `cmd/zeo/terminal_test.go`

SHA-256: `ce8e6815f38e02eb982c6c980d0dcb209e424ce7ebdc3bbf0eaca8ba76db2248`. Full file, 140 original lines.

```go
package main

import (
	"bytes"
	"context"
	"encoding/json"
	"fmt"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/terminal"
)

type terminalCLIRunner struct {
	t      *testing.T
	socket string
	pid    int
	calls  int
}

func (r *terminalCLIRunner) Run(_ context.Context, name string, args ...string) ([]byte, error) {
	r.calls++
	if name != "tmux" || len(args) < 3 || args[0] != "-S" || args[1] != r.socket {
		r.t.Fatalf("unscoped execution: %s %v", name, args)
	}
	switch args[2] {
	case "display-message":
		return []byte("700\x1f1788780000\n"), nil
	case "list-sessions":
		return []byte("$0\x1freview\n"), nil
	case "list-panes":
		var lines []string
		for n, seat := range []string{"master", "principal", "sparring", "steward"} {
			lines = append(lines, fmt.Sprintf("$0\x1freview\x1f@0\x1f%%%d\x1f%s\x1f0\x1f%d\x1f\x1f/dev/ttys%d\x1fzsh\x1f/work\x1fteam", n, seat, r.pid+n, n))
		}
		return []byte(strings.Join(lines, "\n") + "\n"), nil
	default:
		r.t.Fatalf("tmux mutation: %v", args)
		return nil, nil
	}
}

func (r *terminalCLIRunner) ProcessStartedAt(_ context.Context, _ int) (time.Time, error) {
	return time.Unix(1788780000, 0).UTC(), nil
}

func terminalCLIFixture(t *testing.T) (terminal.Inspector, *terminalCLIRunner, string) {
	t.Helper()
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	runner := &terminalCLIRunner{t: t, socket: filepath.Join(root, "tmux.sock"), pid: 800}
	return terminal.Inspector{
		Runner: runner, Now: func() time.Time { return time.Unix(1788780060, 0).UTC() },
		BuildIdentitySource: buildidentity.SourceFunc(func() buildidentity.Identity {
			return buildidentity.Identity{Revision: strings.Repeat("a", 40), Available: true}
		}),
	}, runner, root
}

func TestTerminalCLIPlanStatusAndChangedPaneRefusal(t *testing.T) {
	inspector, runner, root := terminalCLIFixture(t)
	var out bytes.Buffer
	base := []string{"--socket", runner.socket, "--runtime-root", root}
	args := append([]string{"plan"}, base...)
	args = append(args, "--sessions", "review")
	if err := runTerminalCommand(args, inspector, &out); err != nil {
		t.Fatal(err)
	}
	var plan terminal.AdoptionPlan
	if err := json.Unmarshal(out.Bytes(), &plan); err != nil {
		t.Fatal(err)
	}
	if len(plan.Entries) != 4 || plan.ProcessDisposition != terminal.ProcessPreserve {
		t.Fatalf("unexpected plan: %+v", plan)
	}
	for _, entry := range plan.Entries {
		if entry.Disposition != terminal.DispositionAdopt || entry.CredentialState != terminal.CredentialUnknown || entry.ControlState != terminal.ControlUnknown {
			t.Fatalf("invented activation: %+v", entry)
		}
	}
	args = append([]string{"status"}, base...)
	args = append(args, "--plan", plan.PlanID)
	out.Reset()
	if err := runTerminalCommand(args, inspector, &out); err != nil {
		t.Fatal(err)
	}
	runner.pid++
	out.Reset()
	if err := runTerminalCommand(args, inspector, &out); err == nil || out.Len() != 0 {
		t.Fatalf("changed pane accepted: %v %s", err, out.String())
	}
	entries, err := os.ReadDir(root)
	if err != nil || len(entries) != 1 || entries[0].Name() != "terminal" {
		t.Fatalf("unexpected non-terminal effect: %v %v", entries, err)
	}
}

func TestTerminalCLIRefusesBeforeQuery(t *testing.T) {
	for _, args := range [][]string{
		nil, {"launch"}, {"inspect"}, {"inspect", "--socket", "relative"},
		{"plan", "--socket", "/canonical/socket"},
		{"status", "--socket", "/canonical/socket", "--runtime-root", "/canonical/root"},
		{"inspect", "--socket", "/canonical/socket", "extra"},
		{"inspect", "--socket", "/canonical/socket", "--max-age", "1ns"},
	} {
		t.Run(strings.Join(args, " "), func(t *testing.T) {
			inspector, runner, _ := terminalCLIFixture(t)
			var out bytes.Buffer
			if err := runTerminalCommand(args, inspector, &out); err == nil || runner.calls != 0 || out.Len() != 0 {
				t.Fatalf("invalid input queried tmux: %v %d %s", err, runner.calls, out.String())
			}
		})
	}
}

func TestTerminalCLIInspectWithoutRootHasNoJournalEffect(t *testing.T) {
	inspector, runner, root := terminalCLIFixture(t)
	var out bytes.Buffer
	if err := runTerminalCommand([]string{"inspect", "--socket", runner.socket}, inspector, &out); err != nil {
		t.Fatal(err)
	}
	entries, err := os.ReadDir(root)
	if err != nil || len(entries) != 0 {
		t.Fatalf("inspect wrote files: %v %v", entries, err)
	}
	inspector.BuildIdentitySource = buildidentity.SourceFunc(func() buildidentity.Identity {
		return buildidentity.Identity{Revision: strings.Repeat("a", 40), Available: true, Modified: true}
	})
	runner.calls = 0
	out.Reset()
	if err := runTerminalCommand([]string{"inspect", "--socket", runner.socket}, inspector, &out); err == nil || runner.calls != 0 || out.Len() != 0 {
		t.Fatalf("dirty executable queried tmux: %v %d", err, runner.calls)
	}
}
```

### Source: `cmd/zeo/terminal_tool.go`

SHA-256: `b1fe2073a1d3f13673dfbebf3857d87b1274cea444aea561e3f4a91fa71f59e3`. Full file, 174 original lines.

```go
package main

import (
	"context"
	"errors"
	"os"
	"path/filepath"
	"strings"
	"syscall"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
)

// Called only when the runtime binary is invoked through its generated git/gh
// tool entry points. Environment selects a record, never supplies authority.
func terminalTool(tool string, args []string) error {
	root, id := os.Getenv("ZEO_TERMINAL_RUNTIME_ROOT"), os.Getenv("ZEO_TERMINAL_LAUNCH_ID")
	if !filepath.IsAbs(root) || filepath.Clean(root) != root || id == "" || strings.ContainsAny(id, "/\\.\x00\r\n") {
		return errors.New("terminal.tool_context_required")
	}
	store, err := terminalactivation.NewStore(filepath.Join(root, "terminal-activation"))
	if err != nil {
		return err
	}
	defer store.Close()
	event, err := store.Status(id)
	if err != nil {
		return err
	}
	build := (buildidentity.ExecutableSource{}).Current()
	if build.Validate() != nil || build.Revision != event.Intent.RuntimeReleaseSHA {
		return errors.New("terminal.tool_runtime_mismatch")
	}
	if event.State != terminalactivation.Activated && event.State != terminalactivation.ProviderStarted {
		return errors.New("terminal.tool_activation_required")
	}
	spec, digest, err := terminalactivation.LoadSpec(filepath.Join(root, "terminal-activation", id+".spec"))
	if err != nil || digest != event.Intent.SpecDigest {
		return errors.New("terminal.tool_spec_changed")
	}
	provider := event.Binding.Child
	provider.Executable = spec.Provider.Path
	if processidentity.Verify(provider) != nil || !descendsFrom(provider) {
		return errors.New("terminal.tool_process_unbound")
	}
	cwd, err := syscall.Getwd()
	if err != nil {
		return errors.New("terminal.tool_workspace_unavailable")
	}
	loaded, err := seatprofile.Load(spec.ProfileFile)
	if err != nil || loaded.Digest != spec.ProfileDigest {
		return errors.New("terminal.tool_profile_changed")
	}
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	directory, err := loaded.Profile.OpenActionDirectory(ctx, seatprofile.ExecRunner{}, spec.Workspace, cwd)
	if err != nil {
		return err
	}
	defer directory.Close()
	if err := loaded.VerifyAction(ctx, seatprofile.ExecRunner{}, spec.Workspace, tool, args); err != nil {
		return err
	}
	if tool == "gh" || args[0] == "fetch" || args[0] == "push" {
		if _, err := loaded.Verify(ctx, seatprofile.ExecRunner{}, time.Now().UTC()); err != nil {
			return err
		}
		// Network observation cannot make an earlier workspace check fresh.
		if err := loaded.VerifyAction(ctx, seatprofile.ExecRunner{}, spec.Workspace, tool, args); err != nil {
			return err
		}
	}
	path := loaded.Profile.Git.Path
	if tool == "gh" {
		path = loaded.Profile.GH.Path
	}
	confirmed, err := loaded.Profile.OpenActionDirectory(ctx, seatprofile.ExecRunner{}, spec.Workspace, cwd)
	if err != nil {
		return err
	}
	defer confirmed.Close()
	before, e1 := directory.Stat()
	after, e2 := confirmed.Stat()
	if e1 != nil || e2 != nil || !os.SameFile(before, after) || directory.Chdir() != nil {
		return errors.New("terminal.tool_workspace_changed")
	}
	if tool == "git" && args[0] == "push" {
		args, err = seatprofile.BoundPushArguments(spec.Workspace.Branch, args)
		if err != nil {
			return err
		}
	}
	if tool == "git" && args[0] == "fetch" {
		args, err = seatprofile.BoundFetchArguments(args)
		if err != nil {
			return err
		}
	}
	env := consoleEnvironment(loaded.Profile, root, id)
	if tool == "gh" {
		repository, err := loaded.Profile.ActionRepository(ctx, seatprofile.ExecRunner{}, cwd)
		if err != nil {
			return err
		}
		env = append(env, "GH_REPO=github.com/"+repository, "GH_HOST=github.com")
	}
	if err := syscall.Exec(path, append([]string{path}, args...), env); err != nil {
		return errors.New("terminal.tool_exec_failed")
	}
	return nil
}

func descendsFrom(expected processidentity.Identity) bool {
	pid := os.Getppid()
	for n := 0; n < 64 && pid > 1; n++ {
		current, err := processidentity.Observe(pid)
		if err != nil {
			return false
		}
		if current.PID == expected.PID {
			return current == expected
		}
		if current.ParentPID == pid {
			return false
		}
		pid = current.ParentPID
	}
	return false
}

func consoleEnvironment(profile seatprofile.Profile, root, id string) []string {
	env := profile.Environment()
	for n, value := range env {
		if strings.HasPrefix(value, "PATH=") {
			env[n] = "PATH=" + filepath.Join(root, "terminal-tools", id) + ":/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin" + ":" + filepath.Join(profile.Home, ".local", "bin")
		}
	}
	return append(env, "ZEO_TERMINAL_RUNTIME_ROOT="+root, "ZEO_TERMINAL_LAUNCH_ID="+id)
}

func installConsoleTools(root, id string) error {
	parent := filepath.Join(root, "terminal-tools")
	if err := os.Mkdir(parent, 0700); err != nil && !errors.Is(err, os.ErrExist) {
		return errors.New("terminal.tools_unavailable")
	}
	if seatprofile.ValidatePrivateDirectory(parent) != nil {
		return errors.New("terminal.tools_unsafe")
	}
	dir := filepath.Join(parent, id)
	if err := os.Mkdir(dir, 0700); err != nil && !errors.Is(err, os.ErrExist) {
		return errors.New("terminal.tools_unavailable")
	}
	if seatprofile.ValidatePrivateDirectory(dir) != nil {
		return errors.New("terminal.tools_unsafe")
	}
	executable, err := os.Executable()
	if err != nil {
		return errors.New("terminal.tools_unavailable")
	}
	for _, tool := range []string{"git", "gh"} {
		path := filepath.Join(dir, tool)
		if err := os.Symlink(executable, path); err != nil {
			target, readErr := os.Readlink(path)
			if readErr != nil || target != executable {
				return errors.New("terminal.tools_conflict")
			}
		}
	}
	return nil
}
```

### Source: `contracts/contracts_test.go`

SHA-256: `b3e7d47892fa4ee9912edba661adbb9daf270bc5da929e8abde0433759ff770c`. Full file, 452 original lines.

```go
package contracts

import (
	"bytes"
	"encoding/json"
	"os"
	"path/filepath"
	"reflect"
	"strings"
	"testing"

	"github.com/santhosh-tekuri/jsonschema/v6"
	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/governance"
	"github.com/zeroemployeeorg/zero-employee/internal/migrate"
	"github.com/zeroemployeeorg/zero-employee/internal/organization"
	"github.com/zeroemployeeorg/zero-employee/internal/providers"
	"github.com/zeroemployeeorg/zero-employee/internal/service"
	"github.com/zeroemployeeorg/zero-employee/internal/terminal"
)

func TestSchemasAndFixturesAreValidJSON(t *testing.T) {
	matches, err := filepath.Glob("*.schema.json")
	if err != nil {
		t.Fatal(err)
	}
	if len(matches) != 35 {
		t.Fatalf("schema count=%d, want 35", len(matches))
	}
	fixtures, err := filepath.Glob("fixtures/*.json")
	if err != nil {
		t.Fatal(err)
	}
	if len(fixtures) != 36 {
		t.Fatalf("fixture count=%d, want 36", len(fixtures))
	}
	for _, path := range append(matches, fixtures...) {
		data, err := os.ReadFile(path)
		if err != nil {
			t.Fatal(err)
		}
		if !json.Valid(data) {
			t.Fatalf("%s is not valid JSON", path)
		}
	}
}

func TestFixturesConformToGoContractSurface(t *testing.T) {
	decodeFixture(t, "execution-request-v1.json", &domain.ExecutionRequest{})
	decodeFixture(t, "execution-receipt-v1.json", &domain.ExecutionReceipt{})
	decodeFixture(t, "capability-probe-v1.json", &providers.Capabilities{})
	decodeFixture(t, "unix-api-request-v1.json", &service.RequestEnvelope{})
	decodeFixture(t, "governance-receipt-v1.json", &governance.Receipt{})
	decodeFixture(t, "governance-session-v1.json", &governance.Session{})
	decodeFixture(t, "governance-policy-v1.json", &governance.Policy{})
	decodeFixture(t, "governance-merge-settings-evidence-v1.json", &governance.MergeSettingsEvidence{})
	decodeFixture(t, "governance-prepare-merge-record-v1.json", &governance.PrepareMergeRecord{})
	decodeFixture(t, "governance-review-evidence-v1.json", &governance.ReviewEvidence{})
	decodeFixture(t, "governance-post-merge-evidence-v1.json", &governance.PostMergeEvidence{})
	decodeFixture(t, "governance-post-merge-record-v1.json", &governance.PostMergeRecord{})
	decodeFixture(t, "governance-authorization-v1.json", &governance.Authorization{})
	decodeFixture(t, "organization-project-v1.json", &organization.Project{})
	decodeFixture(t, "organization-binding-event-v1.json", &organization.BindingEvent{})
	decodeFixture(t, "organization-binding-receipt-v1.json", &organization.Receipt{})
	decodeFixture(t, "organization-cutover-receipt-v1.json", &organization.CutoverReceipt{})
	decodeFixture(t, "organization-work-packet-v1.json", &organization.WorkPacket{})
	decodeFixture(t, "organization-delivery-session-v1.json", &organization.DeliverySession{})
	decodeFixture(t, "organization-attempt-v1.json", &organization.Attempt{})
	decodeFixture(t, "organization-occupancy-event-v1.json", &organization.OccupancyEvent{})
	decodeFixture(t, "terminal-observation-v2.json", &terminal.Observation{})
	decodeFixture(t, "terminal-adoption-plan-v2.json", &terminal.AdoptionPlan{})
}

func TestFixturesValidateAgainstJSONSchemas(t *testing.T) {
	pairs := map[string]string{
		"execution-request.schema.json":                  "execution-request-v1.json",
		"execution-receipt.schema.json":                  "execution-receipt-v1.json",
		"capability-probe.schema.json":                   "capability-probe-v1.json",
		"coordinator-lease.schema.json":                  "coordinator-lease-v1.json",
		"unix-api-envelope.schema.json":                  "unix-api-request-v1.json",
		"migrate_inspect.schema.json":                    "migrate-inspect-ready-v1.json",
		"migrate_apply_result.schema.json":               "migrate-apply-result-v1.json",
		"migrate_rollback_result.schema.json":            "migrate-rollback-result-v1.json",
		"migrate_generation_manifest.schema.json":        "migrate-generation-manifest-v1.json",
		"migrate_generation_receipt.schema.json":         "migrate-generation-receipt-v1.json",
		"migrate_governance_index.schema.json":           "migrate-governance-index-v1.json",
		"migrate_authority_bundle.schema.json":           "migrate-authority-bundle-v1.json",
		"migrate_projection_rebuild_result.schema.json":  "migrate-projection-rebuild-result-v1.json",
		"migrate_gc_result.schema.json":                  "migrate-gc-result-v1.json",
		"governance_receipt.schema.json":                 "governance-receipt-v1.json",
		"governance_session.schema.json":                 "governance-session-v1.json",
		"governance_policy.schema.json":                  "governance-policy-v1.json",
		"governance_merge_settings_evidence.schema.json": "governance-merge-settings-evidence-v1.json",
		"governance_prepare_merge_record.schema.json":    "governance-prepare-merge-record-v1.json",
		"governance_review_evidence.schema.json":         "governance-review-evidence-v1.json",
		"governance_post_merge_evidence.schema.json":     "governance-post-merge-evidence-v1.json",
		"governance_post_merge_record.schema.json":       "governance-post-merge-record-v1.json",
		"governance_authorization.schema.json":           "governance-authorization-v1.json",
		"organization_project.schema.json":               "organization-project-v1.json",
		"organization_binding_event.schema.json":         "organization-binding-event-v1.json",
		"organization_binding_receipt.schema.json":       "organization-binding-receipt-v1.json",
		"organization_cutover_receipt.schema.json":       "organization-cutover-receipt-v1.json",
		"organization_work_packet.schema.json":           "organization-work-packet-v1.json",
		"organization_delivery_session.schema.json":      "organization-delivery-session-v1.json",
		"organization_attempt.schema.json":               "organization-attempt-v1.json",
		"organization_occupancy_event.schema.json":       "organization-occupancy-event-v1.json",
		"terminal_observation.schema.json":               "terminal-observation-v2.json",
		"terminal_adoption_plan.schema.json":             "terminal-adoption-plan-v2.json",
		"terminal_observation_v1.schema.json":            "terminal-observation-v1.json",
		"terminal_adoption_plan_v1.schema.json":          "terminal-adoption-plan-v1.json",
	}
	for schemaPath, fixturePath := range pairs {
		schemaData, err := os.ReadFile(schemaPath)
		if err != nil {
			t.Fatal(err)
		}
		var schemaDocument any
		if err := json.Unmarshal(schemaData, &schemaDocument); err != nil {
			t.Fatal(err)
		}
		compiler := jsonschema.NewCompiler()
		compiler.AssertFormat()
		if err := compiler.AddResource(schemaPath, schemaDocument); err != nil {
			t.Fatalf("add schema %s: %v", schemaPath, err)
		}
		schema, err := compiler.Compile(schemaPath)
		if err != nil {
			t.Fatalf("compile schema %s: %v", schemaPath, err)
		}
		fixtureData, err := os.ReadFile(filepath.Join("fixtures", fixturePath))
		if err != nil {
			t.Fatal(err)
		}
		var fixture any
		if err := json.Unmarshal(fixtureData, &fixture); err != nil {
			t.Fatal(err)
		}
		if err := schema.Validate(fixture); err != nil {
			t.Fatalf("%s does not validate against %s: %v", fixturePath, schemaPath, err)
		}
	}
	for _, fixturePath := range []string{"migrate-inspect-ready-v1.json", "migrate-inspect-blocked-v1.json"} {
		assertFixtureValidates(t, "migrate_inspect.schema.json", fixturePath)
	}
	assertFixtureMutationRejected(t, "migrate_inspect.schema.json", "migrate-inspect-ready-v1.json", func(document map[string]any) {
		document["unexpected"] = true
	})
	assertFixtureMutationRejected(t, "migrate_inspect.schema.json", "migrate-inspect-ready-v1.json", func(document map[string]any) {
		document["readiness"].(map[string]any)["result"] = "MAYBE"
	})
	assertFixtureMutationRejected(t, "migrate_inspect.schema.json", "migrate-inspect-ready-v1.json", func(document map[string]any) {
		document["seats"].([]any)[0].(map[string]any)["unexpected"] = true
	})
	assertFixtureMutationRejected(t, "migrate_apply_result.schema.json", "migrate-apply-result-v1.json", func(document map[string]any) {
		document["target_state"] = "MAYBE"
	})
	assertFixtureMutationRejected(t, "migrate_rollback_result.schema.json", "migrate-rollback-result-v1.json", func(document map[string]any) {
		document["target_state"] = "CURRENT"
	})
	assertFixtureMutationRejected(t, "migrate_generation_receipt.schema.json", "migrate-generation-receipt-v1.json", func(document map[string]any) {
		document["state"] = "CLOSED"
	})
	assertFixtureMutationRejected(t, "migrate_authority_bundle.schema.json", "migrate-authority-bundle-v1.json", func(document map[string]any) {
		document["unexpected"] = true
	})
	assertFixtureMutationRejected(t, "governance_receipt.schema.json", "governance-receipt-v1.json", func(document map[string]any) {
		document["diagnostics"].([]any)[0].(map[string]any)["detail"] = "/Users/operator/secret"
	})
	assertFixtureMutationRejected(t, "governance_session.schema.json", "governance-session-v1.json", func(document map[string]any) {
		document["author"].(map[string]any)["credential_path"] = "/Users/operator/.config/gh"
	})
	assertFixtureMutationRejected(t, "governance_policy.schema.json", "governance-policy-v1.json", func(document map[string]any) {
		document["allow_dirty"] = true
	})
	assertFixtureMutationRejected(t, "governance_review_evidence.schema.json", "governance-review-evidence-v1.json", func(document map[string]any) {
		document["raw_api_payload"] = "token"
	})
	assertFixtureMutationRejected(t, "governance_review_evidence.schema.json", "governance-review-evidence-v1.json", func(document map[string]any) {
		delete(document, "submitted_at")
	})
	assertFixtureMutationRejected(t, "governance_review_evidence.schema.json", "governance-review-evidence-v1.json", func(document map[string]any) {
		document["submitted_at"] = "not-a-timestamp"
	})
	assertFixtureMutationRejected(t, "governance_post_merge_evidence.schema.json", "governance-post-merge-evidence-v1.json", func(document map[string]any) {
		document["default_branch_head"] = "/Users/operator/private"
	})
	assertFixtureMutationRejected(t, "governance_post_merge_record.schema.json", "governance-post-merge-record-v1.json", func(document map[string]any) {
		document["receipt"].(map[string]any)["diagnostics"] = []any{map[string]any{"code": "provider.token"}}
	})
	assertFixtureMutationRejected(t, "governance_authorization.schema.json", "governance-authorization-v1.json", func(document map[string]any) {
		document["git"].(map[string]any)["repository_path"] = "/Users/operator/private"
	})
	assertFixtureMutationRejected(t, "organization_project.schema.json", "organization-project-v1.json", func(document map[string]any) {
		document["seats"].([]any)[0] = "integrator"
	})
	assertFixtureMutationRejected(t, "terminal_observation.schema.json", "terminal-observation-v2.json", func(document map[string]any) {
		document["panes"].([]any)[0].(map[string]any)["provider"] = "codex"
	})
	assertFixtureMutationRejected(t, "terminal_adoption_plan.schema.json", "terminal-adoption-plan-v2.json", func(document map[string]any) {
		document["entries"].([]any)[0].(map[string]any)["credential_state"] = "VERIFIED"
	})
	assertFixtureMutationRejected(t, "governance_authorization.schema.json", "governance-authorization-v1.json", func(document map[string]any) {
		delete(document["review"].(map[string]any), "submitted_at")
	})
	assertFixtureMutationRejected(t, "governance_authorization.schema.json", "governance-authorization-v1.json", func(document map[string]any) {
		document["review"].(map[string]any)["submitted_at"] = "not-a-timestamp"
	})
}

func assertFixtureValidates(t *testing.T, schemaPath string, fixturePath string) {
	t.Helper()
	schemaData, err := os.ReadFile(schemaPath)
	if err != nil {
		t.Fatal(err)
	}
	var schemaDocument any
	if err := json.Unmarshal(schemaData, &schemaDocument); err != nil {
		t.Fatal(err)
	}
	compiler := jsonschema.NewCompiler()
	compiler.AssertFormat()
	if err := compiler.AddResource(schemaPath, schemaDocument); err != nil {
		t.Fatalf("add schema %s: %v", schemaPath, err)
	}
	schema, err := compiler.Compile(schemaPath)
	if err != nil {
		t.Fatalf("compile schema %s: %v", schemaPath, err)
	}
	fixtureData, err := os.ReadFile(filepath.Join("fixtures", fixturePath))
	if err != nil {
		t.Fatal(err)
	}
	var fixture any
	if err := json.Unmarshal(fixtureData, &fixture); err != nil {
		t.Fatal(err)
	}
	if err := schema.Validate(fixture); err != nil {
		t.Fatalf("%s does not validate against %s: %v", fixturePath, schemaPath, err)
	}
}

func assertFixtureMutationRejected(t *testing.T, schemaPath string, fixturePath string, mutate func(map[string]any)) {
	t.Helper()
	schemaData, err := os.ReadFile(schemaPath)
	if err != nil {
		t.Fatal(err)
	}
	var schemaDocument any
	if err := json.Unmarshal(schemaData, &schemaDocument); err != nil {
		t.Fatal(err)
	}
	compiler := jsonschema.NewCompiler()
	compiler.AssertFormat()
	if err := compiler.AddResource(schemaPath, schemaDocument); err != nil {
		t.Fatalf("add schema %s: %v", schemaPath, err)
	}
	schema, err := compiler.Compile(schemaPath)
	if err != nil {
		t.Fatalf("compile schema %s: %v", schemaPath, err)
	}
	fixtureData, err := os.ReadFile(filepath.Join("fixtures", fixturePath))
	if err != nil {
		t.Fatal(err)
	}
	var fixture map[string]any
	if err := json.Unmarshal(fixtureData, &fixture); err != nil {
		t.Fatal(err)
	}
	mutate(fixture)
	if err := schema.Validate(fixture); err == nil {
		t.Fatalf("mutated %s unexpectedly validated against %s", fixturePath, schemaPath)
	}
}

func TestGoJSONFieldsMatchSchemaProperties(t *testing.T) {
	assertSchemaFields(t, "execution-request.schema.json", domain.ExecutionRequest{}, true)
	assertSchemaFields(t, "execution-receipt.schema.json", domain.ExecutionReceipt{}, true)
	assertSchemaFields(t, "capability-probe.schema.json", providers.Capabilities{}, true)
	assertSchemaFields(t, "unix-api-envelope.schema.json", service.RequestEnvelope{}, false)
	assertSchemaFields(t, "migrate_inspect.schema.json", migrate.Snapshot{}, false)
	assertSchemaFields(t, "migrate_apply_result.schema.json", migrate.ApplyResult{}, true)
	assertSchemaFields(t, "migrate_rollback_result.schema.json", migrate.RollbackResult{}, true)
	assertSchemaFields(t, "migrate_generation_manifest.schema.json", migrate.GenerationManifest{}, true)
	assertSchemaFields(t, "migrate_generation_receipt.schema.json", migrate.ApplyReceipt{}, true)
	assertSchemaFields(t, "migrate_governance_index.schema.json", migrate.GovernanceIndex{}, true)
	assertSchemaFields(t, "migrate_authority_bundle.schema.json", migrate.AuthorityBundle{}, true)
	assertSchemaFields(t, "governance_receipt.schema.json", governance.Receipt{}, true)
	assertSchemaFields(t, "governance_session.schema.json", governance.Session{}, true)
	assertSchemaFields(t, "governance_policy.schema.json", governance.Policy{}, true)
	assertSchemaFields(t, "governance_merge_settings_evidence.schema.json", governance.MergeSettingsEvidence{}, true)
	assertSchemaFields(t, "governance_prepare_merge_record.schema.json", governance.PrepareMergeRecord{}, true)
	assertSchemaFields(t, "governance_review_evidence.schema.json", governance.ReviewEvidence{}, true)
	assertSchemaFields(t, "governance_post_merge_evidence.schema.json", governance.PostMergeEvidence{}, true)
	assertSchemaFields(t, "governance_post_merge_record.schema.json", governance.PostMergeRecord{}, true)
	assertSchemaFields(t, "governance_authorization.schema.json", governance.Authorization{}, true)
	assertSchemaFields(t, "organization_project.schema.json", organization.Project{}, true)
	assertSchemaFields(t, "organization_binding_event.schema.json", organization.BindingEvent{}, false)
	assertSchemaFields(t, "organization_binding_receipt.schema.json", organization.Receipt{}, true)
	assertSchemaFields(t, "organization_cutover_receipt.schema.json", organization.CutoverReceipt{}, true)
	assertSchemaFields(t, "organization_work_packet.schema.json", organization.WorkPacket{}, true)
	assertSchemaFields(t, "organization_delivery_session.schema.json", organization.DeliverySession{}, false)
	assertSchemaFields(t, "organization_attempt.schema.json", organization.Attempt{}, false)
	assertSchemaFields(t, "organization_occupancy_event.schema.json", organization.OccupancyEvent{}, false)
	assertSchemaFields(t, "terminal_observation.schema.json", terminal.Observation{}, true)
	assertSchemaFields(t, "terminal_adoption_plan.schema.json", terminal.AdoptionPlan{}, true)
	if service.APIVersion != 1 {
		t.Fatalf("Go APIVersion=%d drifted from schemas", service.APIVersion)
	}
}

func TestGovernanceNestedGoJSONFieldsMatchSchemaDefinitions(t *testing.T) {
	assertSchemaDefinitionFields(t, "governance_receipt.schema.json", "diagnostic", governance.Diagnostic{})
	assertSchemaDefinitionFields(t, "governance_session.schema.json", "identity", governance.ReviewIdentity{})
	assertSchemaDefinitionFields(t, "governance_authorization.schema.json", "git", governance.GitState{})
	assertSchemaDefinitionFields(t, "governance_authorization.schema.json", "merge_settings", governance.MergeSettingsEvidence{})
	assertSchemaDefinitionFields(t, "governance_post_merge_record.schema.json", "evidence", governance.PostMergeEvidence{})
	assertSchemaDefinitionFields(t, "governance_post_merge_record.schema.json", "receipt", governance.Receipt{})
}

func TestMigrateNestedGoJSONFieldsMatchSchemaDefinitions(t *testing.T) {
	for name, model := range map[string]any{
		"readiness":            migrate.Readiness{},
		"corpus":               migrate.CorpusIdentity{},
		"git":                  migrate.GitFacts{},
		"git_governance":       migrate.GitGovernanceFacts{},
		"counts":               migrate.Counts{},
		"document":             migrate.Document{},
		"identity":             migrate.Identity{},
		"status":               migrate.StatusFacts{},
		"relations":            migrate.Relations{},
		"governance":           migrate.GovernanceFields{},
		"presence_string":      migrate.StringValue{},
		"presence_any":         migrate.AnyValue{},
		"document_git":         migrate.DocumentGitFacts{},
		"seat":                 migrate.SeatIdentity{},
		"session":              migrate.SessionIdentity{},
		"collision":            migrate.Collision{},
		"tombstone":            migrate.Tombstone{},
		"reference_validation": migrate.ReferenceCheck{},
		"unknown_artifact":     migrate.UnknownArtifact{},
		"excluded_local_state": migrate.ExcludedLocalState{},
		"diagnostic":           migrate.Diagnostic{},
	} {
		assertSchemaDefinitionFields(t, "migrate_inspect.schema.json", name, model)
	}
}

func TestTerminalNestedGoJSONFieldsMatchSchemaDefinitions(t *testing.T) {
	assertSchemaDefinitionFields(t, "terminal_observation.schema.json", "server", terminal.ServerIdentity{})
	assertSchemaDefinitionFields(t, "terminal_observation.schema.json", "session", terminal.SessionObservation{})
	assertSchemaDefinitionFields(t, "terminal_observation.schema.json", "pane", terminal.PaneObservation{})
	assertSchemaDefinitionFields(t, "terminal_adoption_plan.schema.json", "server", terminal.ServerIdentity{})
	assertSchemaDefinitionFields(t, "terminal_adoption_plan.schema.json", "pane_reference", terminal.PaneReference{})
	assertSchemaDefinitionFields(t, "terminal_adoption_plan.schema.json", "entry", terminal.AdoptionPlanEntry{})
}

func assertSchemaDefinitionFields(t *testing.T, schemaPath string, definitionName string, model any) {
	t.Helper()
	data, err := os.ReadFile(schemaPath)
	if err != nil {
		t.Fatal(err)
	}
	var schema struct {
		Definitions map[string]struct {
			Properties map[string]json.RawMessage `json:"properties"`
			Required   []string                   `json:"required"`
		} `json:"$defs"`
	}
	if err := json.Unmarshal(data, &schema); err != nil {
		t.Fatal(err)
	}
	definition, ok := schema.Definitions[definitionName]
	if !ok {
		t.Fatalf("%s lacks $defs.%s", schemaPath, definitionName)
	}
	assertJSONFieldsMatchProperties(t, schemaPath+"#/$defs/"+definitionName, model, definition.Properties, definition.Required)
}

func assertSchemaFields(t *testing.T, schemaPath string, model any, exact bool) {
	t.Helper()
	data, err := os.ReadFile(schemaPath)
	if err != nil {
		t.Fatal(err)
	}
	var schema struct {
		Properties map[string]json.RawMessage `json:"properties"`
		Required   []string                   `json:"required"`
	}
	if err := json.Unmarshal(data, &schema); err != nil {
		t.Fatal(err)
	}
	if exact {
		assertJSONFieldsMatchProperties(t, schemaPath, model, schema.Properties, schema.Required)
		return
	}
	modelType := reflect.TypeOf(model)
	for index := 0; index < modelType.NumField(); index++ {
		tag := modelType.Field(index).Tag.Get("json")
		name := bytes.Split([]byte(tag), []byte(","))[0]
		if len(name) == 0 || string(name) == "-" {
			continue
		}
		if _, ok := schema.Properties[string(name)]; !ok {
			t.Errorf("%s lacks property for Go field %s", schemaPath, name)
		}
	}
}

func assertJSONFieldsMatchProperties(t *testing.T, label string, model any, properties map[string]json.RawMessage, requiredNames []string) {
	t.Helper()
	modelType := reflect.TypeOf(model)
	goFields := make(map[string]bool)
	for index := 0; index < modelType.NumField(); index++ {
		tag := modelType.Field(index).Tag.Get("json")
		name := bytes.Split([]byte(tag), []byte(","))[0]
		if len(name) == 0 || string(name) == "-" {
			continue
		}
		if _, ok := properties[string(name)]; !ok {
			t.Errorf("%s lacks property for Go field %s", label, name)
		}
		goFields[string(name)] = !strings.Contains(tag, ",omitempty")
	}
	for property := range properties {
		if _, ok := goFields[property]; !ok {
			t.Errorf("%s property %s has no Go field", label, property)
		}
	}
	required := make(map[string]bool, len(requiredNames))
	for _, name := range requiredNames {
		required[name] = true
		if _, ok := goFields[name]; !ok {
			t.Errorf("%s requires %s without a Go field", label, name)
		}
	}
	for name, goRequired := range goFields {
		if goRequired && !required[name] {
			t.Errorf("%s does not require non-optional Go field %s", label, name)
		}
	}
}

func decodeFixture(t *testing.T, name string, target any) {
	t.Helper()
	data, err := os.ReadFile(filepath.Join("fixtures", name))
	if err != nil {
		t.Fatal(err)
	}
	if err := json.Unmarshal(data, target); err != nil {
		t.Fatalf("%s: %v", name, err)
	}
}
```

### Source: `contracts/fixtures/terminal-adoption-plan-v2.json`

SHA-256: `fa18f885cdf5263bb58eccc25329d22d6d58681028caaea27e816eee84c1266c`. Full file, 74 original lines.

```text
{
  "schema": "zeo.terminal-adoption-plan/v2",
  "plan_id": "adoptionplan_90f89dca578860351266b8c9be311644243134cd09f27b9679350b16f182776e",
  "observation_id": "observation_46792c3a96556e12ba601c50deae9bc6ea7140c2a6b9bb2e07d845d4ce2c2048",
  "source": {
    "socket": "/private/tmp/tmux-501/default",
    "pid": 37351,
    "server_started_at": "2026-05-28T20:26:40Z"
  },
  "planned_at": "2026-09-07T10:01:00Z",
  "maximum_age_seconds": 300,
  "expected_sessions": ["zeoruntime"],
  "process_disposition": "PRESERVE",
  "entries": [
    {
      "session_name": "zeoruntime",
      "seat_tag": "master",
      "seat_tag_authority": "OBSERVED_METADATA",
      "disposition": "CREATE_REQUIRED",
      "reason": "expected tagged pane is absent",
      "panes": [],
      "lifecycle_state": "OBSERVED_UNMANAGED",
      "identity_assurance": "TMUX_PANE_PID_AND_OS_START_SECONDS",
      "credential_state": "UNKNOWN",
      "control_state": "UNKNOWN"
    },
    {
      "session_name": "zeoruntime",
      "seat_tag": "principal",
      "seat_tag_authority": "OBSERVED_METADATA",
      "disposition": "ADOPT",
      "reason": "live inherited pane identity is observable; preserve without control",
      "panes": [
        {
          "session_id": "$9",
          "window_id": "@9",
          "window_name": "team",
          "pane_id": "%33",
          "pane_pid": 26991,
          "pane_process_started_at": "2026-09-07T09:00:00Z",
          "pane_tty": "/dev/ttys037"
        }
      ],
      "lifecycle_state": "OBSERVED_UNMANAGED",
      "identity_assurance": "TMUX_PANE_PID_AND_OS_START_SECONDS",
      "credential_state": "UNKNOWN",
      "control_state": "UNKNOWN"
    },
    {
      "session_name": "zeoruntime",
      "seat_tag": "sparring",
      "seat_tag_authority": "OBSERVED_METADATA",
      "disposition": "CREATE_REQUIRED",
      "reason": "expected tagged pane is absent",
      "panes": [],
      "lifecycle_state": "OBSERVED_UNMANAGED",
      "identity_assurance": "TMUX_PANE_PID_AND_OS_START_SECONDS",
      "credential_state": "UNKNOWN",
      "control_state": "UNKNOWN"
    },
    {
      "session_name": "zeoruntime",
      "seat_tag": "steward",
      "seat_tag_authority": "OBSERVED_METADATA",
      "disposition": "CREATE_REQUIRED",
      "reason": "expected tagged pane is absent",
      "panes": [],
      "lifecycle_state": "OBSERVED_UNMANAGED",
      "identity_assurance": "TMUX_PANE_PID_AND_OS_START_SECONDS",
      "credential_state": "UNKNOWN",
      "control_state": "UNKNOWN"
    }
  ]
}
```

### Source: `contracts/fixtures/terminal-observation-v2.json`

SHA-256: `3a2c6ccf03c2486b53d1fbfb702755993a7d95a7f2b33a6371d937fde5e5da24`. Full file, 33 original lines.

```text
{
  "schema": "zeo.terminal-observation/v2",
  "observation_id": "observation_46792c3a96556e12ba601c50deae9bc6ea7140c2a6b9bb2e07d845d4ce2c2048",
  "observing_runtime_release_sha": "8fb65ba8b7750fe7b1114e7cdbc3ffdcce2f95ef",
  "observed_at": "2026-09-07T10:00:00Z",
  "source": {
    "socket": "/private/tmp/tmux-501/default",
    "pid": 37351,
    "server_started_at": "2026-05-28T20:26:40Z"
  },
  "sessions": [
    {
      "session_id": "$9",
      "session_name": "zeoruntime"
    }
  ],
  "panes": [
    {
      "session_id": "$9",
      "session_name": "zeoruntime",
      "window_id": "@9",
      "window_name": "team",
      "pane_id": "%33",
      "seat_tag": "principal",
      "dead": false,
      "pane_pid": 26991,
      "pane_process_started_at": "2026-09-07T09:00:00Z",
      "pane_tty": "/dev/ttys037",
      "current_command": "codex",
      "current_path": "/workspace/org"
    }
  ]
}
```

### Source: `contracts/terminal_adoption_plan.schema.json`

SHA-256: `fee8db1f17d2439dd97b8f3b713e27ecda822f696cdd8b471685cd4686468085`. Full file, 62 original lines.

```text
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://zeroemployee.org/contracts/terminal_adoption_plan.schema.json",
  "title": "TerminalAdoptionPlan",
  "type": "object",
  "required": ["schema", "plan_id", "observation_id", "source", "planned_at", "maximum_age_seconds", "expected_sessions", "process_disposition", "entries"],
  "properties": {
    "schema": { "const": "zeo.terminal-adoption-plan/v2" },
    "plan_id": { "type": "string", "pattern": "^adoptionplan_[0-9a-f]{64}$" },
    "observation_id": { "type": "string", "pattern": "^observation_[0-9a-f]{64}$" },
    "source": { "$ref": "#/$defs/server" },
    "planned_at": { "type": "string", "format": "date-time" },
    "maximum_age_seconds": { "type": "integer", "minimum": 1 },
    "expected_sessions": { "type": "array", "minItems": 1, "uniqueItems": true, "items": { "type": "string", "minLength": 1 } },
    "process_disposition": { "const": "PRESERVE" },
    "entries": { "type": "array", "minItems": 1, "items": { "$ref": "#/$defs/entry" } }
  },
  "$defs": {
    "server": {
      "type": "object",
      "required": ["socket", "pid", "server_started_at"],
      "properties": {
        "socket": { "type": "string", "pattern": "^/", "minLength": 2 },
        "pid": { "type": "integer", "minimum": 1 },
        "server_started_at": { "type": "string", "format": "date-time" }
      },
      "additionalProperties": false
    },
    "pane_reference": {
      "type": "object",
      "required": ["session_id", "window_id", "window_name", "pane_id", "pane_pid", "pane_process_started_at", "pane_tty"],
      "properties": {
        "session_id": { "type": "string", "pattern": "^\\$[0-9]+$" },
        "window_id": { "type": "string", "pattern": "^@[0-9]+$" },
        "window_name": { "type": "string" },
        "pane_id": { "type": "string", "pattern": "^%[0-9]+$" },
        "pane_pid": { "type": "integer", "minimum": 1 },
        "pane_process_started_at": { "type": "string", "format": "date-time" },
        "pane_tty": { "type": "string", "minLength": 1 }
      },
      "additionalProperties": false
    },
    "entry": {
      "type": "object",
      "required": ["session_name", "seat_tag", "seat_tag_authority", "disposition", "reason", "panes", "lifecycle_state", "identity_assurance", "credential_state", "control_state"],
      "properties": {
        "session_name": { "type": "string", "minLength": 1 },
        "seat_tag": { "type": "string" },
        "seat_tag_authority": { "const": "OBSERVED_METADATA" },
        "disposition": { "enum": ["ADOPT", "CREATE_REQUIRED", "CONFLICT", "UNVERIFIABLE"] },
        "reason": { "type": "string", "minLength": 1 },
        "panes": { "type": "array", "items": { "$ref": "#/$defs/pane_reference" } },
        "lifecycle_state": { "const": "OBSERVED_UNMANAGED" },
        "identity_assurance": { "const": "TMUX_PANE_PID_AND_OS_START_SECONDS" },
        "credential_state": { "const": "UNKNOWN" },
        "control_state": { "const": "UNKNOWN" }
      },
      "additionalProperties": false
    }
  },
  "additionalProperties": false
}
```

### Source: `contracts/terminal_adoption_plan_v1.schema.json`

SHA-256: `82ff0eb03fbebb9519c5f194246f025f6b95a01cb0bccd77ad40d15aff8bcb50`. Full file, 62 original lines.

```text
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://zeroemployee.org/contracts/terminal_adoption_plan_v1.schema.json",
  "title": "TerminalAdoptionPlan",
  "type": "object",
  "required": ["schema", "plan_id", "observation_id", "source", "planned_at", "maximum_age_seconds", "expected_sessions", "process_disposition", "entries"],
  "properties": {
    "schema": { "const": "zeo.terminal-adoption-plan/v1" },
    "plan_id": { "type": "string", "pattern": "^adoptionplan_[0-9a-f]{64}$" },
    "observation_id": { "type": "string", "pattern": "^observation_[0-9a-f]{64}$" },
    "source": { "$ref": "#/$defs/server" },
    "planned_at": { "type": "string", "format": "date-time" },
    "maximum_age_seconds": { "type": "integer", "minimum": 1 },
    "expected_sessions": { "type": "array", "minItems": 1, "uniqueItems": true, "items": { "type": "string", "minLength": 1 } },
    "process_disposition": { "const": "PRESERVE" },
    "entries": { "type": "array", "minItems": 1, "items": { "$ref": "#/$defs/entry" } }
  },
  "$defs": {
    "server": {
      "type": "object",
      "required": ["socket", "pid", "server_started_at"],
      "properties": {
        "socket": { "type": "string", "pattern": "^/", "minLength": 2 },
        "pid": { "type": "integer", "minimum": 1 },
        "server_started_at": { "type": "string", "format": "date-time" }
      },
      "additionalProperties": false
    },
    "pane_reference": {
      "type": "object",
      "required": ["session_id", "window_id", "window_name", "pane_id", "pane_pid", "pane_created_at", "pane_tty"],
      "properties": {
        "session_id": { "type": "string", "pattern": "^\\$[0-9]+$" },
        "window_id": { "type": "string", "pattern": "^@[0-9]+$" },
        "window_name": { "type": "string" },
        "pane_id": { "type": "string", "pattern": "^%[0-9]+$" },
        "pane_pid": { "type": "integer", "minimum": 1 },
        "pane_created_at": { "type": "string", "format": "date-time" },
        "pane_tty": { "type": "string", "minLength": 1 }
      },
      "additionalProperties": false
    },
    "entry": {
      "type": "object",
      "required": ["session_name", "seat_tag", "seat_tag_authority", "disposition", "reason", "panes", "lifecycle_state", "identity_assurance", "credential_state", "control_state"],
      "properties": {
        "session_name": { "type": "string", "minLength": 1 },
        "seat_tag": { "type": "string" },
        "seat_tag_authority": { "const": "OBSERVED_METADATA" },
        "disposition": { "enum": ["ADOPT", "CREATE_REQUIRED", "CONFLICT", "UNVERIFIABLE"] },
        "reason": { "type": "string", "minLength": 1 },
        "panes": { "type": "array", "items": { "$ref": "#/$defs/pane_reference" } },
        "lifecycle_state": { "const": "OBSERVED_UNMANAGED" },
        "identity_assurance": { "const": "TMUX_PANE_PID_AND_START" },
        "credential_state": { "const": "UNKNOWN" },
        "control_state": { "const": "UNKNOWN" }
      },
      "additionalProperties": false
    }
  },
  "additionalProperties": false
}
```

### Source: `contracts/terminal_observation.schema.json`

SHA-256: `1f5612f8f709a7f5b8ba5bd5cf9e88ec74b5da1276b589a1d87568d8ce414a68`. Full file, 57 original lines.

```text
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://zeroemployee.org/contracts/terminal_observation.schema.json",
  "title": "TerminalObservation",
  "type": "object",
  "required": ["schema", "observation_id", "observing_runtime_release_sha", "observed_at", "source", "sessions", "panes"],
  "properties": {
    "schema": { "const": "zeo.terminal-observation/v2" },
    "observation_id": { "type": "string", "pattern": "^observation_[0-9a-f]{64}$" },
    "observing_runtime_release_sha": { "type": "string", "pattern": "^[0-9a-f]{40}$" },
    "observed_at": { "type": "string", "format": "date-time" },
    "source": { "$ref": "#/$defs/server" },
    "sessions": { "type": "array", "minItems": 1, "uniqueItems": true, "items": { "$ref": "#/$defs/session" } },
    "panes": { "type": "array", "minItems": 1, "uniqueItems": true, "items": { "$ref": "#/$defs/pane" } }
  },
  "$defs": {
    "server": {
      "type": "object",
      "required": ["socket", "pid", "server_started_at"],
      "properties": {
        "socket": { "type": "string", "pattern": "^/", "minLength": 2 },
        "pid": { "type": "integer", "minimum": 1 },
        "server_started_at": { "type": "string", "format": "date-time" }
      },
      "additionalProperties": false
    },
    "session": {
      "type": "object",
      "required": ["session_id", "session_name"],
      "properties": {
        "session_id": { "type": "string", "pattern": "^\\$[0-9]+$" },
        "session_name": { "type": "string", "minLength": 1 }
      },
      "additionalProperties": false
    },
    "pane": {
      "type": "object",
      "required": ["session_id", "session_name", "window_id", "window_name", "pane_id", "seat_tag", "dead", "pane_pid", "pane_process_started_at", "pane_tty", "current_command", "current_path"],
      "properties": {
        "session_id": { "type": "string", "pattern": "^\\$[0-9]+$" },
        "session_name": { "type": "string", "minLength": 1 },
        "window_id": { "type": "string", "pattern": "^@[0-9]+$" },
        "window_name": { "type": "string" },
        "pane_id": { "type": "string", "pattern": "^%[0-9]+$" },
        "seat_tag": { "type": "string" },
        "dead": { "type": "boolean" },
        "pane_pid": { "type": "integer", "minimum": 1 },
        "pane_process_started_at": { "type": "string", "format": "date-time" },
        "pane_tty": { "type": "string", "minLength": 1 },
        "current_command": { "type": "string", "minLength": 1 },
        "current_path": { "type": "string", "pattern": "^/", "minLength": 1 }
      },
      "additionalProperties": false
    }
  },
  "additionalProperties": false
}
```

### Source: `contracts/terminal_observation_v1.schema.json`

SHA-256: `374643f883c2b278f85bc39fa36e6ae429ec13d9bf2db10978d4459eeaa6180d`. Full file, 57 original lines.

```text
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://zeroemployee.org/contracts/terminal_observation_v1.schema.json",
  "title": "TerminalObservation",
  "type": "object",
  "required": ["schema", "observation_id", "observing_runtime_release_sha", "observed_at", "source", "sessions", "panes"],
  "properties": {
    "schema": { "const": "zeo.terminal-observation/v1" },
    "observation_id": { "type": "string", "pattern": "^observation_[0-9a-f]{64}$" },
    "observing_runtime_release_sha": { "type": "string", "pattern": "^[0-9a-f]{40}$" },
    "observed_at": { "type": "string", "format": "date-time" },
    "source": { "$ref": "#/$defs/server" },
    "sessions": { "type": "array", "minItems": 1, "uniqueItems": true, "items": { "$ref": "#/$defs/session" } },
    "panes": { "type": "array", "minItems": 1, "uniqueItems": true, "items": { "$ref": "#/$defs/pane" } }
  },
  "$defs": {
    "server": {
      "type": "object",
      "required": ["socket", "pid", "server_started_at"],
      "properties": {
        "socket": { "type": "string", "pattern": "^/", "minLength": 2 },
        "pid": { "type": "integer", "minimum": 1 },
        "server_started_at": { "type": "string", "format": "date-time" }
      },
      "additionalProperties": false
    },
    "session": {
      "type": "object",
      "required": ["session_id", "session_name"],
      "properties": {
        "session_id": { "type": "string", "pattern": "^\\$[0-9]+$" },
        "session_name": { "type": "string", "minLength": 1 }
      },
      "additionalProperties": false
    },
    "pane": {
      "type": "object",
      "required": ["session_id", "session_name", "window_id", "window_name", "pane_id", "seat_tag", "dead", "pane_pid", "pane_created_at", "pane_tty", "current_command", "current_path"],
      "properties": {
        "session_id": { "type": "string", "pattern": "^\\$[0-9]+$" },
        "session_name": { "type": "string", "minLength": 1 },
        "window_id": { "type": "string", "pattern": "^@[0-9]+$" },
        "window_name": { "type": "string" },
        "pane_id": { "type": "string", "pattern": "^%[0-9]+$" },
        "seat_tag": { "type": "string" },
        "dead": { "type": "boolean" },
        "pane_pid": { "type": "integer", "minimum": 1 },
        "pane_created_at": { "type": "string", "format": "date-time" },
        "pane_tty": { "type": "string", "minLength": 1 },
        "current_command": { "type": "string", "minLength": 1 },
        "current_path": { "type": "string", "pattern": "^/", "minLength": 1 }
      },
      "additionalProperties": false
    }
  },
  "additionalProperties": false
}
```

### Source: `docs/console-accepted-followups-20260907-v1.md`

SHA-256: `8f3168887512ac21d165f1f3bf73273920c0b08d5d6aeadbf14332b0c24c8615`. Full file, 31 original lines.

```text
# Follow-ups to the accepted console increment

Created: 2026-09-07. Status: FINDING. Continues console-review-corrections-20260907-v1.md.
Both external reviewers accepted the increment at 296e92a, while full SOW-01
restoration remains unaccepted. These follow-ups precede any real-seat push.

Pushes are limited to the assigned branch, its fully qualified branch name or HEAD.
The execution argument is normalized to refs/heads/assigned:refs/heads/assigned.
Other branches and tags refuse before credential checks or transport. Explicit
source/destination names prevent HEAD upstream settings and same-name tags from
changing the intended target. Fetch retains its separately validated read scope.

The activation child retries explicit non-consuming budget/local-query refusals
using the same delivered nonce, only while the recorded intent, child identity,
nonce hash, CHILD_STARTED state and expiry remain unchanged and live. It never
re-requests a challenge and never retries ambiguous transport/receipt failures,
identity drift or already consumed activation. Retry stops at the existing child
deadline. Coordinator local timeout classification occurs strictly before Redeem.
Persistent slowness can still exhaust the deadline: this does not implement safe
reservation release or full lost-receipt recovery, which remain open SOW-01 gates.

CaptureWorkspace now performs exactly two bracketed status walks, retaining dirty
and between-observation drift refusal. The canary measures VerifyLocal with 512
tracked fixture files, reporting measured duration and uncontrolled cache state;
this does not prove the fixed budget fits every production checkout. Each wrapper
regression is emitted by the probe and independently asserted before logging.
Kernel cwd ignores a same-inode symlink PWD supplied by a provider shell.

No real provider startup, authentication retry, hosted Git write or production
cutover is performed by these follow-ups. Tests use disposable local repositories
and isolated tmux probes; local bare-repository pushes do not claim hosted transport.
```

### Source: `docs/console-action-boundary-20260907.md`

SHA-256: `b79118f17bcbd5ebbd39066d649567b1479805bdb0143ea7ebbda0a4805ecbcd`. Full file, 38 original lines.

```text
# Console action identity — 2026-09-07

Status: IMPLEMENTATION UNDER TEST. Continues operator-console-launch-20260907.md;
full TMUX-ID-A restoration acceptance and legacy cutover remain open.

The runtime installs private per-console git and gh entry points before provider
exec. Each invocation requires an activated live provider ancestor, the recorded
spec/profile and the assigned checkout. Branch and filesystem identities remain
fixed while normal edits and commits may change HEAD and status. Spec v2 pins a
separate digest of repository and worktree remote configuration. Remote mutation
requires explicit replanning; automatic upstream configuration from a normal push
does not change that remote digest. Earlier v1 specs are refused, not upgraded by
inference. Existing providers are never stopped by a failed tool check.

Every invocation reconstructs its environment from the verified profile. Network
Git and gh operations refresh actual API and SSH account observations, then repeat
local checks before executing the pinned tool. HTTPS Git uses the explicitly
selected gh credential helper; a separate real transport test is still required.
The entry point rejects global Git -c/-C/config-env and alternate worktree selectors,
auth overrides, arbitrary aliases, different command-line remotes, force push,
branch/worktree mutation, hook bypass and author override. Fetch/push address the
pinned origin with explicit refs. Commit amend requires reset-author. Git signing
configuration has no approved profile contract yet and refuses when enabled; this
is not a claim of signed commits. Existing project hooks remain enabled.

This is a cooperative action boundary for ordinary tool calls, not a sandbox.
A same-UID process can invoke another executable by absolute path, rewrite its own
files or credentials, or alter shell configuration. The runtime does not claim
those paths are contained or that authenticated tools confer organizational
permission. Seat authority, repository permission and approval remain separate.
Private entry points preserve access to the installed toolchain for normal work;
pinning every development tool is outside this identity increment.

The live fixture now runs a compiled disposable console probe, checks actual Git
author identity and a commit through the entry point, and attempts a command-scope
identity override that must fail. It also checks that activation nonce and inherited
token variables did not reach the provider. Real coding-provider, GitHub transport,
launchd context and the full crash/cutover matrix remain separately required.
```

### Source: `docs/console-review-corrections-20260907-v1.md`

SHA-256: `ecfd4ac7972d55e1d182c29655f7540706b9a6f149fe616bb30e0d96e86e761c`. Full file, 80 original lines.

```text
# Console implementation review corrections

Created 2026-09-07. Status: FINDING. Continues the implementation described in
console-action-boundary-20260907.md and operator-console-launch-20260907.md.
This dated correction controls where those historical descriptions differ.
No full-restoration, managed admission or production-cutover acceptance is claimed.

## Command and workspace behavior

Generated Git and gh entry points now use exact per-command option grammars.
Unknown options and long-option abbreviations refuse. Option values are consumed
before parsing subsequent flags; a literal path after -- cannot satisfy a required
flag such as --reset-author. Git push requires explicit refs to origin and refuses
prune, tag bulk operations, deletion/force refspec syntax, configured remote push
refspecs and enabled mirror mode. Digest equality alone is not policy validation.
The supported subset is enumerated in action_arguments.go. Unsupported operations
fail explicitly; full Master merge/rebase and multiple assignments remain open.

The actual cwd must resolve to the assigned top-level, common Git directory and
registered Git directory. Ordinary subdirectories retain their path semantics.
Nested repositories and initialized submodules require separate assignments and
refuse here. A checked cwd descriptor is used for exec after revalidation.
Linked worktrees read worktree-local configuration only when worktreeConfig is
enabled. Two registrations on the same branch refuse.

gh is restricted to the enumerated read operations for issues, PRs and runs, plus
GET-only API reads for user or the assigned origin repository. Arbitrary methods,
GraphQL, input/fields/headers, repo overrides, URL item selectors, merge/cancel and
other mutation commands refuse. The execution environment pins GH_REPO to origin.
This does not create an authority grant. Ordinary Git commits/pushes remain within
the declared cooperative boundary, with existing repository hooks still trusted.

Configured filters, external diff/text conversion, editors/pagers, merge drivers
and remote program/proxy settings now refuse. This prevents those configured
programs from executing during the status audit or allowed command paths. Existing
hooks and hooksPath remain an explicit trusted-code boundary; this is not hostile
same-UID or hostile-repository containment. HTTPS transport and ambient netrc
behavior remain unverified; helper configuration is not transport evidence.

## Activation and process behavior

Launch retains its authentication proof in coordinator memory under the nonce
mutex. Activation checks the recorded runtime, exact kernel child, nonce hash,
expiry and fresh proof before local spec/workspace verification. It performs no
network verification. Restart cannot manufacture the missing proof or challenge.
Redeem still enforces proof validity atomically. The activation handler has an
8-second context budget and refuses before redemption if its remaining budget is
under one second. Request reading no longer consumes the server reply-write budget;
launch has a bounded 30-second handler and 40-second client deadline. Disk stalls,
client disappearance and crash-induced lost receipts remain recovery obligations.

The child checks the recorded runtime revision before challenge delivery. Tool
entry points also require the recorded clean build. A bounded re-observation handles
the tmux fork/exec interval only while the same child/server birth is unchanged.
The shared tmux server receives a minimal environment, not the first seat profile.
Provider status still requires a native executable image matching the pinned path;
script wrappers/interpreter launch parity is not implemented or claimed.

The earlier transition document is a design record: there is no separate durable
provider-start intent before exec, and exec replaces the process memory rather than
an explicit nonce-memory scrub. Repeated launch handling is in the coordinator;
fresh Intent values are not a stable public idempotency key.

## Evidence and remaining work

The canary requires an explicit expected runtime SHA and compares it with the
journal. It logs binary/tmux hashes, exact author/committer readback, optional
Principal-root preservation and wrapper regressions. Env values and argv elements
are hashed and compared with the actual nonce hash. The full Go gate disables test
caching. Fixture local authentication tests prove local verification does not
invoke GH or SSH, while socket tests discriminate non-child and invalid-nonce
refusal before spec loading. Live host tests remain opt-in and are not implied by CI.

Still open from review: explicit reservation release, the full external crash
matrix and fault injection beyond Redeem, native/script provider parity, actual
SSH/HTTPS repository transport and netrc precedence, trusted-hook policy, pinned
read-only inventory executable selection, file-protocol/submodule policy, and
remaining nondiscriminating/circular legacy tests. Darwin's executable-path string
is not an immutable image handle. These stay visible in SOW-01 acceptance; none
is silently treated as fixed by the present corrections.
```

### Source: `docs/operator-console-feasibility.md`

SHA-256: `ccfa58b05d66cf95d9acf1a12fd3f40ae3fcd6a8eb4a0f0ded7f38edd2fe8353`. Full file, 129 original lines.

````text
# Operator console feasibility — 2026-09-07

This is the read-only result of issue 614's bounded feasibility commission.
It is a native app connected to the real runtime and a precisely admitted tmux
pane. It is **not** an interactive console or a release for Rod's daily use.

## Run and inspect

On an Apple Silicon Mac with the repository's existing Go/Swift toolchains and
tmux available:

```sh
make verify-console
```

The first Swift dependency resolution requires network access. The checked-in
`app/ConsoleRenderer/Package.resolved` locks the graph; builds disable automatic
resolution. SwiftTerm is pinned to v1.20.0 commit
`5d14406844143538cd8f8851d2d8a67c1fe443e5`, MIT. The target has no runtime package
dependency; its upstream CLI dependency, Apple's swift-argument-parser, resolves
to 1.8.2 and is not linked into this renderer. The upstream build plugin generates
Git build metadata. The exact upstream license is copied into the app.

The gate creates only disposable synthetic tmux sessions on explicit private
sockets. It does not contact providers, read ambient terminal contents, restart
your installed runtime, or install the app. It produces:

- `app/build/ZEOOperator.app`, independently identified and signed for local use.
- `build/console-feasibility/native.png`, rendered from the native socket client.
- A stdout receipt for the complete client → runtime → tmux → renderer path.

The normal app build remains separate. Open the experimental app, then
**Operator → Open Consoles** (Command-Shift-K). Select a runtime folder that
contains `service/zeo.sock`. An empty runtime shows no panes. Admissions live
in that runtime's `console-view/`, not in app preferences; preferences contain
only the selected runtime folder.

Only an operator who already has the relevant data entitlement may admit a
known endpoint. First establish the pane's organization from independent
evidence; its title or working directory alone is insufficient. Then use the
built Go binary with `console-view admit`. It requires the exact runtime root,
absolute tmux executable and socket, pane ID, organization, project, seat label,
organization evidence reference, entitlement reference and RFC3339 expiry
within 24 hours. Run without arguments for the complete flag list. No global
pane inventory is exposed through this app/API. The CLI captures server and
pane-process kernel identities; it does not ask the operator to author them.

Admissions are immutable identities. Removing the exact admission JSON revokes
viewing at the next request; expiry does likewise. Re-admission gets a new ID.
An expired or corrupt catalog fails closed with an explicit diagnostic. No
view operation deletes an admission, tmux session, branch, worktree or actor.

## Contract and measured limits

`console.list` returns only configured admission metadata, with access explicitly
`READ_ONLY_SNAPSHOT`. `console.snapshot` takes one opaque admission ID and returns
the screen bytes, observed geometry and capture time. The runtime validates
admission expiry and kernel process births before capture, then repeats identity,
geometry and admission checks before returning bytes. A pane respawn under the
same pane ID refuses the old admission. Moving/renaming a pane does not grant a
successor process the old identity. This does not identify a coding agent that
restarts beneath a continuing shell; no seat authority is claimed.

Capture is `tmux -N -S <socket> capture-pane -p -e -N -t <pane>`. No terminal
client is attached and no server is auto-started. It preserves the source pane
geometry, external client's focus and the actor's lifetime. Screen capture is
bounded at 256 KiB, with two-second subprocess timeouts. A slow viewer has no
subscription backlog and cannot block a provider's output stream. Snapshots are
not atomic transcripts: the screen can evolve during observation. Geometry
changes refuse that sample. The UI stops on an unavailable endpoint and clears
its content; reconnect is explicit. Canceled requests cannot display the prior
seat under the new selection. Pause retains a dated display for selection while
continuing to check entitlement/identity; failure clears it.

The native renderer is SwiftTerm's AppKit TerminalView using the default CoreText
path. Optional Metal rendering is not enabled; the wrapper does not expose it.
SwiftPM's optional shader resource is packaged under Resources, but its generated
lookup is not a supported portable Metal setup. The signed v2 build supersedes
v1, which failed because it placed that bundle at the app root.

There is no local child process, terminal input delegate, OSC clipboard access,
URL opening or resizing of the source. Selection/copy is local UI behavior.
Snapshots do not provide lossless streaming, historical scrollback, provider
state, working/idle inference, attention notifications or effect attribution.
They must not be described as a full terminal. Native layout and readability
still require Rod's perceptual verdict.

## Threat boundary

The existing runtime Unix socket admits the same OS user. The native client also
checks the server's local UID. Admissions are private operator-controlled files;
all processes acting as that user are within this feasibility build's trust
domain. This is **not** protection against a compromised same-user process,
nor proof of human intent, authenticated organization membership or verified
credential custody. Evidence/entitlement strings are references supplied by the
already-entitled operator, not cryptographic proof. Deploying to a shared or
hostile local user account is not admitted by this feasibility result.

There is deliberately no write capability: input, resize, launch, stop and
lease methods refuse. Consequently there are no experimental writable leases,
queued input or input receipts to mistake for authorized effects. Existing actor
permissions are neither changed nor certified.

## Next-stage disposition

Native rendering plus pane-scoped observation is feasible. Writable daily use
is **not demonstrated** and is not enabled by this packet. This is the explicitly
allowed read-only outcome of the feasibility budget, not a finding that
interactive attachment is impossible.

The next bounded construction must establish:

1. An organization-admitted actor binding distinct from a pane label, including
   how an unmanaged inherited shell can qualify and how its changes invalidate it.
2. A streaming bootstrap preserving terminal state without a whole-session
   content subscription. tmux control mode's default stream covers every pane in
   the session; its `no-output` flag suppresses all of them. A per-pane output
   design must handle new siblings and replacement without disclosure.
3. A final-delivery fence serialized with binding invalidation and expiry,
   including queued paste and replacement. A preflight process check followed
   by an unrelated `send-keys` command does not establish this property.
4. Native caller admission that excludes background/model callers, explicit
   treatment of same-user automation, one writable app owner, and an honest
   external-client coexistence/resize policy.

Only after those mechanisms pass the controlled fixtures does an interactive
trial make sense. A working-day trial and permanent promotion are separate
evidence stages. No test here establishes Claude/Codex interaction, sleep
recovery, accepted business outcomes or 24/7 availability.
````

### Source: `docs/operator-console-launch-20260907.md`

SHA-256: `1825812a162edde4eb0c9c2eb68d32c1e77dfde1c7c851689e722590271d35bc`. Full file, 63 original lines.

```text
# Operator console launch — 2026-09-07

Status: IMPLEMENTATION UNDER TEST. This increments terminal restoration; it does
not close TMUX-ID-A SOW-01 or authorize legacy bridge retirement. It implements
the Operator's attach-first product direction without bypassing managed admission.
The full restoration acceptance remains outstanding until the host canary,
action-time Git controls and effective transport matrix have been evidenced.

An operator console provides a live terminal with a configured credential profile.
Its status always reports authority NONE. It creates no ActorEndpoint, binding,
incarnation, production admission or work acceptance record. The current Principal
and inherited tmux server are outside its launch targets. The initial console
launcher uses a dedicated runtime socket and only creates new sessions; collisions
or ambiguous creation never authorize respawn, send-keys, kill or worktree cleanup.

## State and challenge

INTENDED -> TARGET_RESERVED -> CHILD_STARTED -> ACTIVATED -> PROVIDER_STARTED.
The first two transitions are durable before tmux is invoked. Child binding comes
from tmux server/pane metadata and kernel process birth, executable, UID and parent.
The authenticated child obtains its random challenge exactly once via the runtime
Unix socket. Raw nonce bytes never enter tmux argv, pane_start_command, environment
or the journal. They exist transiently in coordinator/child memory and socket data.
A lost challenge reply or coordinator death before delivery prevents activation;
there is no reconstructed challenge or blind re-launch. Redemption is single-use
and atomic. The receipt binds profile, spec, runtime revision and process identity.
The child validates the receipt and final workspace identity, enters its directory
through a checked descriptor, and execs the provider without passing the nonce.

Activation is not proof that exec completed. Status observes the same process birth
with the pinned provider image before recording PROVIDER_STARTED, including after
a coordinator restart. This observation can occur after launch expiry: the earlier
activation had to be timely, and reconciliation cannot execute anything. Provider
absence or replacement is displayed separately. Credential evidence expires; a
running process never refreshes account evidence by itself. A reserved intent with
no conclusively recorded child remains unresolved and cannot automatically respawn.

## Interface

`zeo terminal prepare-console` requires explicit profile, workspace, branch,
provider, tmux, launch ID, session and new output path. It checks clean Git state,
registered worktree/common-directory filesystem identities and actual API/SSH
accounts before writing a private spec. Trailing arguments configure the provider.
`zeo terminal launch --runtime-root ROOT --spec FILE` requests the coordinator.
`zeo terminal console-status --runtime-root ROOT --id ID` reconciles and reports
process, credential and authority evidence separately. A repeated launch of the
same spec returns recorded status; a different spec for the ID is refused.

A closed client leaves tmux-backed execution running. A lost tmux server or machine
does not have that guarantee. Automatic replacement and bridge cutover are absent.

## Trust and remaining acceptance

Private host manifests reference existing provider-owned stores without copying
secrets into the organization corpus. API account and SSH greeting are verified;
HTTPS Git transport, repository permissions, push-time checks, signing and reviewer
independence require their own proof. Provider execution is not an OS sandbox.
Same-UID writers with access to these private resources remain in the host trust
boundary; path/hash checks do not make mutable files immutable against that actor.
An organizational authority boundary requires existing managed admission and stronger
credential custody, not a terminal receipt. No VERIFIED_ACTIVE authority label is
issued. Production bridge retirement and unattended actor restoration remain gated
by the full charter's separate parity and ownership-transfer proof.
```

### Source: `docs/seat-profile-verification.md`

SHA-256: `f6d69aea41537fd030a56ccea6e02b96e2aec7a3adb234c087ff3dfa6b7b1f2b`. Full file, 53 original lines.

```text
# Host credential profile verification

`zeo terminal profile-check --profile /canonical/private/profile.json` loads a
host-owned manifest and checks its pinned files, GitHub API numeric/login identity
and SSH greeting. Optional `--workspace /canonical/worktree --branch branch/name
--head <commit>` also verifies a clean checkout and Git author/committer identities.
This operation never launches a provider or grants organizational authority.

The manifest schema is `zeo.seat-profile/v1`. Its fields are `id`, `seat`,
`enabled`, `account`, `account_id`, `home`, `gh_directory`, `gh_files`, `gh`, `git`,
`ssh`, `ssh_key`, `known_hosts`, `ssh_remote_host`, `author_name`, `author_email`
and `maximum_age_seconds` (1–300). File references contain `path` and `sha256`.
`gh_files` pins both `hosts.yml` and `config.yml` in the provider-owned directory.
The host manifest includes private reference paths: keep it outside the corpus.
Do not paste it into an issue, prompt or receipt. Product constants contain no
operator account or private paths. A disabled profile fails before credentials
are used. No enabled Steward profile is provisioned by this feature.

Paths must be absolute, canonical and nonsymlinked through every ancestor.
Owners must be the current UID or root; group/other-writable ancestors are refused
except root-owned sticky temporary directories. The manifest, credential files
and provider directory additionally require private modes and the current UID.
Executables require execute bits and matching SHA-256 bytes. Homebrew installations
under a group-writable prefix therefore require a separately accepted installation
path; a matching executable digest alone does not waive the ancestor policy.
SSH key/known-host paths containing whitespace, expansion tokens or quoting syntax
are refused because OpenSSH interprets these paths after command argument parsing.

The fresh child environment omits ambient tokens, SSH-agent sockets, proxy values,
dynamic-loader controls, shell startup overrides and Git configuration variables.
It explicitly selects the provider-owned gh directory, fixed GitHub host, SSH key,
strict host-key checking and noninteractive behavior. System/global Git config is
excluded. Local and worktree configuration is inspected before status can invoke
fsmonitor; credential overrides, includes, URL rewrites, HTTP overrides and unsafe
remotes are refused. The checkout's expected branch and optional commit are checked.
No global account selection or repository configuration is modified.

Git's environment configuration still yields to explicit `git -c` arguments, and
an arbitrary program running as the same OS user can read that user's files. This
package is a launch/configuration verification boundary, not OS sandboxing or a
complete action authorization system. Wiring per-action enforcement, managed
admission, child activation, process fencing and revocation remains required before
the complete restoration charter can pass. Provider credentials stay in the existing
provider-owned store; verification does not establish Keychain custody.

The output contains only profile identity/digest, account identity, timestamps and
separate checks. API and SSH success leave HTTPS `UNVERIFIED`; Git identity checks
do not prove provider-side commit attribution or repository push permission. Every
receipt keeps authority `NONE`. Failed subprocess output is suppressed and a failed
authentication is not retried. Credential/configuration/executable drift fails closed.

Reference semantics: [Git configuration](https://git-scm.com/docs/git-config) and
[OpenSSH client configuration](https://man.openbsd.org/ssh_config).
```

### Source: `docs/terminal-activation-journal.md`

SHA-256: `63e7e2002360e121a6709a87a32e80c5f6ef8d1cb71cafb2ea69d5f13c7b4bd4`. Full file, 45 original lines.

```text
# Launcher activation journal

`internal/terminalactivation` owns an append-only local activation journal, separate
from lifecycle endpoints and organization bindings. Every record fixes authority
to `NONE`. It is not a provider startup or admission API on its own.

An intent reserves a target and workspace identity exclusively across store instances.
Its spec/profile digests and nonce hash are immutable. The raw nonce is returned to
the caller once and is never journaled. Each transition creates a new canonical file
linked to the previous record's SHA-256. A process-shared flock covers inspection and
append; single-use redemption and the resulting state are one record commit.

The journal directory must already exist, be canonical, private and owned by the
current user. Files are accessed through an open directory handle, with no-follow
reads and private-mode checks. A renamed/replaced root is refused. New records use
exclusive temporary files, file fsync, an exclusive hard link and directory fsync.
Existing event bytes are never replaced. Missing or altered chain records fail closed.

Transitions are INTENDED → TARGET_RESERVED → CHILD_STARTED → ACTIVATED →
PROVIDER_STARTED. The reservation must precede external creation. The exact
server/pane/child binding is recorded before redemption. Unresolved creation may
transition to RECOVERY_REQUIRED and cannot automatically return to a spawnable state.
STOPPED also does not release the reservation for reuse: explicit resource transfer
and release remains a separate operation.

Redemption requires the nonce, pinned profile digest, current controller-observed
target binding and a kernel-authenticated Unix-socket peer matching the recorded
child. Neither peer nor current binding is accepted from client JSON. Replay is
refused even by the same peer after a coordinator restart. If the acknowledgement
is lost after commit, that child must not interpret a refused retry as permission to
exec; the outcome must be reconciled.

`internal/processidentity` reads Darwin kernel process birth with microsecond
precision and boot-session UUID, or Linux start ticks with boot ID. It observes the
kernel executable path and UID and authenticates the Unix peer via LOCAL_PEERPID /
LOCAL_PEERCRED on Darwin or SO_PEERCRED on Linux. This is distinct from the
second-precision, non-authoritative ps evidence used for inherited terminal inventory.
Unsupported platforms fail closed. Darwin behavior has real process/socket tests;
Linux uses the same tests in Linux CI.

The API wiring must independently revalidate profile/workspace, current terminal
generation, kernel process identity and any required organizational binding before
redeeming. It must scrub the nonce before exec, establish provider startup separately
from activation, and use the existing admission/incarnation contracts for authority.
These requirements are not satisfied merely by importing this store.
```

### Source: `docs/terminal-adoption.md`

SHA-256: `5a045ca09d001c93ac204ddfc60d7885bc653c3be9eb6b0c170ccaa2c83e6c4c`. Full file, 90 original lines.

```text
# Provider-free terminal observation and adoption planning

`internal/terminal` is the read-only boundary for inventorying an inherited
tmux topology before the runtime has provider, credential, or lifecycle proof.
It deliberately does not import or write lifecycle or organization state.

The production inspector receives a runner and one canonical tmux socket. It
prefixes every invocation with `tmux -S <socket>`, derives the server PID and
server start time from that same server, and obtains its clean runtime release
SHA through `internal/buildidentity.ExecutableSource` (with a test-injectable
source). It never accepts a caller-asserted PID or arbitrary SHA as inspection
truth. Pure parsing and journal replay still accept and validate historical
identity fields; that syntax-validation path is not a live inspection.
The inspector invokes only read-only `display-message`, `list-sessions`, and
`list-panes` commands. The resulting
`zeo.terminal-observation/v2` record binds session, window, and pane identifiers
and the window name to the pane PID, OS process start time, terminal, current command,
and current working directory. tmux does not expose the `pane_created` format
assumed by the original v1 inspector. The v2 inspector obtains each pane process's
start time from the OS through `/bin/ps`, with a fixed UTC locale, and repeats both
the tmux snapshot and process observations to reject changes during collection.
The timestamp has second precision and is observation evidence, not an activation
or authority fence. The v1 schemas/fixtures remain archived; existing v1 records
are preserved and must be re-observed as v2 before current planning. No historical
timestamp is silently relabeled as OS evidence.

`zeo.terminal-adoption-plan/v2` compares a fresh observation with an expected
session and four-role topology. Every expected slot receives exactly one of:

- `ADOPT`: one live pane has observable PID and pane-start identity;
- `CREATE_REQUIRED`: a fresh observation has no pane for the expected slot;
- `CONFLICT`: duplicated, reused, extra, or unexpected identity was observed;
- `UNVERIFIABLE`: the observation is stale or the pane is dead/incomplete.

An observed `@zeo_seat` value is marked `OBSERVED_METADATA`; it is never a seat
binding. Every plan fixes the inherited process disposition to `PRESERVE` and
both credential and control knowledge to `UNKNOWN`.

Each expected session must contain its four tagged roles in exactly one shared
window named `team`. Repeating that window ID across the four panes is normal.
A fresh expected session with no panes, whether absent from the session list or
observed pane-less, produces four `CREATE_REQUIRED` entries; when the same
observation is stale those entries are `UNVERIFIABLE`.
A window ID crossing session identity is rejected by `Observation.Validate`, so
no observation or plan is produced. In an otherwise valid observation, multiple
`team` window IDs, an unexpected window name, or an untagged/extra pane is
retained and yields `CONFLICT`; empty metadata is never trimmed out of the
protocol.

The store writes canonical, content-addressed records only below
`<root>/terminal/observations` and `<root>/terminal/adoption-plans`. Identical
replay is idempotent, changed bytes cannot replace an identity, and a plan is
accepted only after its exact observation is already durable. Inspecting or
persisting these records cannot create an actor endpoint, endpoint-run claim,
binding, allocation, assignment, credential claim, or authority.

JSON Schema validates the structural wire format. Cross-record uniqueness,
cross-session window identity conflicts, pane/process alias refusal, canonical
ordering, filename/content ID equality, continuity, and current-state freshness
are semantic checks enforced by the Go validator and store.

The repository has no shared portable UID/owner validation contract for these
journals. This increment therefore enforces canonical nonsymlink paths and
private modes on newly created directories/files, but does not invent a
platform-specific owner rule. Establishing such a policy remains an explicit
store-hardening follow-on.

The Go CLI exposes `terminal inspect --socket <canonical absolute socket>`.
Add `--runtime-root <canonical absolute root>` to persist the observation.
`terminal plan --socket <socket> --runtime-root <root> --sessions <name,name>`
observes fresh state and persists its observation and plan before printing the
plan. `--max-age 30s` sets the whole-second observation freshness window.
`terminal status --socket <socket> --runtime-root <root> --plan <plan_id>`
validates a recorded plan against another live observation before printing it.
All operations require a clean executable build identity; use a built binary
from a clean commit. There is no implicit socket, inferred session list, or
coordinator registration. These commands never mutate tmux. Promotion into
managed lifecycle state remains a separate admission with its own provider,
credential, binding, and control evidence.

Continuity validation rejects both pane-ID reuse with a changed PID/start
identity and disappearance of any previously observed pane. Reading current
status requires a caller-supplied fresh observation and validation time, and
refuses server generation, runtime provenance, pane liveness, seat tag, TTY,
command, path, identity, or topology drift. Canonical session lists are also
continuity evidence: adding, removing, or remapping even a pane-less session
is refused. Historical plans cannot remain
`ADOPT` merely because their journal bytes are valid. This does not
change first-observation planning: a desired slot absent from a fresh initial
observation remains `CREATE_REQUIRED`.
```

### Source: `docs/terminal-pending-cancellation-20260907.md`

SHA-256: `4baee5f7a47c04d273fd8d9e28b7e2aa79a2dc974b8f488e15bc08d96a04205d`. Full file, 43 original lines.

````text
# Cancel an unactivated console launch

Created 2026-09-07. This operation recovers reservations from pending launches;
full provider retirement and restoration remain separate lifecycle operations.

```
zeo terminal cancel-pending --runtime-root /absolute/private/runtime --id launch-id
```

The authenticated runtime-owner API accepts only the recorded ID. It appends
CANCELLED under the same journal lock as activation redemption. Eligible states
are INTENDED, TARGET_RESERVED, CHILD_STARTED, or RECOVERY_REQUIRED with no prior
activation verification or provider evidence. Expiry does not prevent cancellation.
If activation won first, cancellation refuses. Activated, provider-started and
stopped histories retain their reservations. Generic Advance cannot bypass these
checks, and journal replay validates the same invariants.

A successful cancellation permanently revokes the old intent and nonce. Repeating
it returns the same receipt without appending another event. A new ID, immutable
specification and fresh nonce may reuse the target/workspace claim. Reusing the old
ID returns its cancelled state; it never restarts. Reusing the old nonce is refused.
The cancelled spec and journal remain on disk as evidence.

No process observation is interpreted as proof of death. Cancellation neither
signals nor deletes any process, pane, session, worktree or organizational binding.
It revokes pending launch permission; it does not prove physical target vacancy.
An old in-flight tmux creation can still finish, but the cancelled intent cannot
advance or redeem. If a target remains occupied, normal new-session refusal
preserves it. Use a fresh launch only after the target is actually available;
never respawn or kill a pane to make the cancellation receipt look successful.

A lost reply is reconciled by repeating cancel-pending or reading the journal.
Before durable linking, a write failure leaves the old reservation. After linking,
the complete cancellation is visible; replay accepts the event and old activation
remains refused. These are process-interruption tests, not a universal power-loss
or storage-hardware claim.

This retains the existing same-UID private-socket operator boundary and grants no
organizational/effect authority. It is not a per-seat authorization mechanism.
No production actor is terminated by this command. Older binaries do not recognize
CANCELLED and fail closed when reading such a journal; mixed-version execution or
rollback requires the existing controlled-cutover gate. Development and canaries
use isolated journals; no production journal is migrated here.
````

### Source: `docs/terminal-restoration-design-20260907.md`

SHA-256: `8fb4609583a42da2271cc817d9e43c487f4f7564ba9cfcb73e39d8262527151f`. Full file, 57 original lines.

```text
# Terminal restoration design — 2026-09-07

Status: ACTIVE. Operator authorization: implement, test, publish for external review,
and restore Master and Sparring. This is an implementation sequence within the full
TMUX seat identity charter, not a replacement for its acceptance criteria.

## Ground

Runtime main is 9d09f026c503bf4e2d1aeb7ab7c91ed65113d1a7. Its recovered
internal/terminal package observes an explicitly selected tmux server and persists
immutable plans but has no CLI. docs/terminal-adoption.md documents this limitation.
internal/lifecycle/controller.go RegisterEndpoint refuses unmanaged interactive
endpoints and verifies organization bindings for active managed endpoints.
The installed production daemon returned an empty endpoint list on 2026-09-07.
An empty endpoint list is not evidence of empty historical bindings or reservations.
The inherited Master and Sparring panes were idle shells; Principal is live and must
be preserved. Pane metadata supplies no account or organizational authority.

## Implementation sequence

1. Expose inspect, plan, and status using the existing terminal package. Require an
explicit canonical socket and store root. Obtain provenance from the executable.
Never register a lifecycle endpoint, mutate tmux, or upgrade UNKNOWN credentials.
2. Maintain host-configured credential profiles with explicit account, provider,
workspace and executable references. Construct a child environment from a bounded
allowlist. Validate ownership, modes, symlinks and executable digests. Verify GitHub
API, SSH, HTTPS and authorship separately; suppress secret-bearing error output.
3. Add durable launch intent, nonce-bound child activation and idempotent recovery.
Bind socket/server generation, pane/process identity, profile and workspace before
provider startup. Refuse occupied or changed targets. Preserve unknown resources.
Closing or disconnecting the terminal client must leave the actor running.
4. Integrate managed provider launch with existing admission, binding and incarnation
fences. A verified terminal activation is never an organizational admission. Preserve
current Principal until a separately evidenced checkpoint and cutover.
5. Run fault tests and a dedicated real tmux canary, then restore the intended seats.
Retire the local bridge only after parity and rollback evidence. External review and
GitHub branch protection remain real gates; implementation may continue during review.

## Review requests

- Is the separation between terminal evidence and managed actor authority preserved
at every operation? Can a tag, stale nonce, or restarted process bypass admission?
- Can interrupted provisioning duplicate a provider process or reclaim an unowned
pane? Does every mutation have prior durable intent and an unambiguous recovery state?
- Can inherited Git configuration, credential helpers, URL rewrites, executable or
filesystem drift change the effective account? Are each transport and authorship
checked independently without printing secrets?
- Are worktree and seat mappings explicit and recoverable, including occupied,
dirty, detached and moved worktrees? Are account observations kept separate from
repository permission and independent review evidence?

## Acceptance

The full original charter remains open until all automated gates, real canary,
transport/attribution receipts, controlled cutover and bridge rollback criteria pass.
No independent approval is inferred from the implementer reviewing their own code.
No test push uses a production repository; credentials remain in approved host stores.
```

### Source: `docs/terminal-restoration-transitions-20260907.md`

SHA-256: `ae9fc1b9c077ab2c95034236c3b80fa45cd150e591075a005dbfe186fb790bce`. Full file, 88 original lines.

```text
# Terminal restoration transitions — 2026-09-07

Status: ACTIVE design, not implemented restoration evidence. Supplements
terminal-restoration-design-20260907.md after the two design reviews in org issue
602, comments 5570911400 and 5570959714. Both reviews were relayed by the Operator;
neither claims to have inspected the implementation. Their approval is not an
exact-code review or a production admission receipt.

## Authority and trust

Pane tags are metadata. A private journal is not by itself authenticated child
identity: redemption requires a Unix-socket peer PID/UID and kernel process birth
identity matching the intended launcher, plus a single-use nonce consumed under
the coordinator fence. The nonce is scrubbed before exec. Provider startup must
not precede successful redemption. Organizational binding/incarnation admission
remains a separate operation in the existing lifecycle controller.

The old production endpoint list was empty, but bindings/reservations still require
reconciliation. No existing Principal pane, process, binding, worktree or credentials
may be replaced during the canary or Master/Sparring restoration work.

## Per-operation transitions

| Operation | Prerequisite and authority | Durable record before effect | External effect and completion evidence | Crash recovery |
| --- | --- | --- | --- | --- |
| Reserve target | Operator-commissioned launch; explicit repo/worktree/profile; no conflicting reservation | Unique target and workspace reservation under the runtime fence, with snapshot and spec digest | None; journal receipt is completion | Replay identical intent; refuse different intent for same reservation |
| Provision terminal | Current reservation and selected server generation; use a runtime-owned new target when existing-pane replacement cannot be atomic | TARGET_RESERVED with exact topology and owner token | Create selected target with inert launcher; authenticated child discovery supplies server/pane identity | Missing completion never means no child; discover authenticated redemption or remain RECOVERY_REQUIRED, with no blind respawn |
| Activate launcher | Peer UID/PID and kernel birth match expected launcher; profile/workspace/executable revalidated | Atomic single-use redemption bound to intent, server generation, pane, process birth, profile digest and workspace identity | Nonce removed; child receives activation acknowledgement | Replayed redemption cannot authorize another provider, including after restart |
| Start provider | Activated launcher and valid current admission requirements | Provider-start intent bound to that activation and existing provider allocation | Launcher exec preserves PID; provider protocol/session and observed executable establish successful start | Failure before exec is unresolved until process/protocol evidence establishes disposition; never infer startup from activation alone |
| Admit actor | Existing lifecycle reservation, binding, capsule, incarnation, external subject and allocation checks | Existing admission journal, not a terminal record | Existing admission applies and supplies its receipt | Existing lifecycle recovery rules; terminal record cannot bypass revocation |
| Retire bridge | Accepted parity/canary/cutover and no unresolved intents | Exclusive ownership transfer record; predecessor future-launch fence | Disable legacy launch path after verifying affected providers and Principal preservation | Restore only after successor launch ownership is fenced and running/unresolved work is reconciled |
| Roll back | Explicit ownership and exact live resources match recorded generation | Scoped rollback intent and fenced launch paths | Reverse only owned resources with verified completion | Ambiguity preserves resources and remains RECOVERY_REQUIRED; no global tmux kill or automatic worktree pruning |

An idle shell observation does not make replacing that shell atomic. The first
controlled launch should use newly created runtime-owned targets on a dedicated
socket, preserving inherited panes. Name collision never authorizes reclamation.
A future existing-pane cutover requires an independently evidenced stop/transfer.
Closing/detaching a client must preserve its server-backed processes. Losing the
tmux server or machine is a recovery event, not a promise that its processes survive.

## Workspace identity

Launch reservations bind canonical repository common directory, registered worktree
Git directory and filesystem identity, canonical checkout path, branch, HEAD and
porcelain-status digest. A pathname alone is insufficient. A replacement repository
at the same path must fail. Moves require explicit remapping from preserved Git
registration evidence; no automatic prune, reset, clean or branch switching.
Dirty or detached adoption requires an explicit recorded exception; launch defaults
refuse both. Another reservation or live use of the workspace prevents automatic
assignment to a different seat.

## Credentials and effective configuration

The current profile verifier retains the real HOME for provider-owned credential
and Keychain discovery. It drops inherited token, agent, tracing, proxy, shell and
Git configuration variables; fixes Git system/global config to /dev/null; checks
local/worktree config without includes; uses a pinned SSH key with IdentitiesOnly
and no SSH agent; and pins executable and store bytes. These are initial checks,
not yet a complete long-lived action boundary. Explicit git -c options, signing
configuration, transport overrides, provider discovery and push-time verification
must also be governed before full restoration acceptance.

API account, SSH account, HTTPS transport account, author/committer/signing,
repository permission, independent review and organizational authority are separate
columns. gh api user alone never proves the HTTPS Git transport used that identity.
A second account does not establish a separate reviewer: reviewer provenance must
be explicit. Diagnostics and durable receipts allowlist fields instead of persisting
raw subprocess output. Existing provider-owned plaintext storage is not described
as Keychain custody.

Filesystem checks bracket reads and pin content and identities, but checking a
path and later executing it is not atomic against a concurrent writer. Production
launch must either hold a proven immutable resolution or refuse where substitution
cannot be excluded. Same-user ambient processes are not made hostile-proof by a
private file or nonce alone. The launch design must establish its actual peer and
process fence before marking VERIFIED_ACTIVE.

## New live finding and validation

The recovered inspector used tmux pane_created, which tmux 3.7b returns empty.
The first actual CLI inspection refused before journaling. The repair uses OS
process-start observation, brackets metadata/process reads and emits v2 rather
than relabeling old evidence. Its ps timestamp is second precision and is unsuitable
as the sole activation fence above. The real canary runs on its own socket; it
must also cover daemon death at every transition, server replacement, process death,
nonce replay/wrong-peer attempts and Principal non-interference before restoration.
Executable provenance means clean Go VCS revision plus available/unmodified build
metadata. Credential executables additionally have pinned SHA-256 bytes.
```

### Source: `go.mod`

SHA-256: `8e492b97264d4c553dc8e95184bd0caf2c81d1bb90c70927389843202e08ff98`. Full file, 25 original lines.

```text
module github.com/zeroemployeeorg/zero-employee

go 1.27

toolchain go1.27.0

require (
	github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
	golang.org/x/sys v0.47.0
	modernc.org/sqlite v1.57.0
)

require (
	github.com/dustin/go-humanize v1.0.1 // indirect
	github.com/google/uuid v1.6.0 // indirect
	github.com/mattn/go-isatty v0.0.24 // indirect
	github.com/ncruces/go-strftime v1.0.0 // indirect
	github.com/pelletier/go-toml/v2 v2.2.3 // indirect
	github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec // indirect
	golang.org/x/text v0.14.0 // indirect
	gopkg.in/yaml.v3 v3.0.1 // indirect
	modernc.org/libc v1.74.4 // indirect
	modernc.org/mathutil v1.7.1 // indirect
	modernc.org/memory v1.11.0 // indirect
)
```

### Source: `go.sum`

SHA-256: `dc28342a2cc3799617c5ec722c6b083132225cafcca5c112bd0dc9db47f65ad9`. Full file, 61 original lines.

```text
github.com/dlclark/regexp2 v1.11.0 h1:G/nrcoOa7ZXlpoa/91N3X7mM3r8eIlMBBJZvsz/mxKI=
github.com/dlclark/regexp2 v1.11.0/go.mod h1:DHkYz0B9wPfa6wondMfaivmHpzrQ3v9q8cnmRbL6yW8=
github.com/dustin/go-humanize v1.0.1 h1:GzkhY7T5VNhEkwH0PVJgjz+fX1rhBrR7pRT3mDkpeCY=
github.com/dustin/go-humanize v1.0.1/go.mod h1:Mu1zIs6XwVuF/gI1OepvI0qD18qycQx+mFykh5fBlto=
github.com/google/pprof v0.0.0-20260802141513-ef3492d7dac3 h1:LMLX+LgTNWpfvCBdFebv6EsYotImrt/Ppc5cXIriCSo=
github.com/google/pprof v0.0.0-20260802141513-ef3492d7dac3/go.mod h1:jl5iWTm0/hd5PjEYEOuwAJ57L/CibdZfrqZ5XA5GrCk=
github.com/google/uuid v1.6.0 h1:NIvaJDMOsjHA8n1jAhLSgzrAzy1Hgr+hNrb57e+94F0=
github.com/google/uuid v1.6.0/go.mod h1:TIyPZe4MgqvfeYDBFedMoGGpEw/LqOeaOT+nhxU+yHo=
github.com/hashicorp/golang-lru/v2 v2.0.7 h1:a+bsQ5rvGLjzHuww6tVxozPZFVghXaHOwFs4luLUK2k=
github.com/hashicorp/golang-lru/v2 v2.0.7/go.mod h1:QeFd9opnmA6QUJc5vARoKUSoFhyfM2/ZepoAG6RGpeM=
github.com/mattn/go-isatty v0.0.24 h1:tGZZoVgT/KiqK1c8ocVLeDS8BSWMRd47J3Lbz7vsReI=
github.com/mattn/go-isatty v0.0.24/go.mod h1:nMCL3Zebbrt45jsMDgnfIwz6ydEQApk5oEI3HqDio6A=
github.com/ncruces/go-strftime v1.0.0 h1:HMFp8mLCTPp341M/ZnA4qaf7ZlsbTc+miZjCLOFAw7w=
github.com/ncruces/go-strftime v1.0.0/go.mod h1:Fwc5htZGVVkseilnfgOVb9mKy6w1naJmn9CehxcKcls=
github.com/pelletier/go-toml/v2 v2.2.3 h1:YmeHyLY8mFWbdkNWwpr+qIL2bEqT0o95WSdkNHvL12M=
github.com/pelletier/go-toml/v2 v2.2.3/go.mod h1:MfCQTFTvCcUyyvvwm1+G6H/jORL20Xlb6rzQu9GuUkc=
github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec h1:W09IVJc94icq4NjY3clb7Lk8O1qJ8BdBEF8z0ibU0rE=
github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec/go.mod h1:qqbHyh8v60DhA7CoWK5oRCqLrMHRGoxYCSS9EjAz6Eo=
github.com/santhosh-tekuri/jsonschema/v6 v6.0.3 h1:1EYB5IzjZawrrnELUi78f9fPu57HuXjmddZPjrls/28=
github.com/santhosh-tekuri/jsonschema/v6 v6.0.3/go.mod h1:JXeL+ps8p7/KNMjDQk3TCwPpBy0wYklyWTfbkIzdIFU=
golang.org/x/mod v0.37.0 h1:vF1DjpVEshcIqoEaauuHebaLk1O1forxjxBaVn884JQ=
golang.org/x/mod v0.37.0/go.mod h1:m8S8VeM9r4dzDwjrKO0a1sZP3YjeMamRRlD+fmR2Q/0=
golang.org/x/sync v0.21.0 h1:HLII4xRRTtCRkxYp4HNFF0Js/Og6q2i++KXbg0gHCwM=
golang.org/x/sync v0.21.0/go.mod h1:9xrNwdLfx4jkKbNva9FpL6vEN7evnE43NNNJQ2LF3+0=
golang.org/x/sys v0.47.0 h1:o7XGOvZQCADBQQ4Y7VNq2dRWQR7JmOUW8Kxx4ZsNgWs=
golang.org/x/sys v0.47.0/go.mod h1:4GL1E5IUh+htKOUEOaiffhrAeqysfVGipDYzABqnCmw=
golang.org/x/text v0.14.0 h1:ScX5w1eTa3QqT8oi6+ziP7dTV1S2+ALU0bI+0zXKWiQ=
golang.org/x/text v0.14.0/go.mod h1:18ZOQIKpY8NJVqYksKHtTdi31H5itFRjB5/qKTNYzSU=
golang.org/x/tools v0.47.0 h1:7Kn5x/d1svx/PzryTsqeoZN4TZwqeH5pGWjefhLi/1Q=
golang.org/x/tools v0.47.0/go.mod h1:dFHnyTvFWY212G+h7ZY4Vsp/K3U4/7W9TyVaAul8uCA=
gopkg.in/check.v1 v0.0.0-20161208181325-20d25e280405/go.mod h1:Co6ibVJAznAaIkqp8huTwlJQCZ016jof/cbN4VW5Yz0=
gopkg.in/yaml.v3 v3.0.1 h1:fxVm/GzAzEWqLHuvctI91KS9hhNmmWOoWu0XTYJS7CA=
gopkg.in/yaml.v3 v3.0.1/go.mod h1:K4uyk7z7BCEPqu6E+C64Yfv1cQ7kz7rIZviUmN+EgEM=
modernc.org/cc/v4 v4.29.1 h1:MKgdCV3WykTSPqpVrnxdEDS0HEd2FHpKZDzxzU5LyeI=
modernc.org/cc/v4 v4.29.1/go.mod h1:OnovgIhbbMXMu1aISnJ0wvVD1KnW+cAUJkIrAWh+kVI=
modernc.org/ccgo/v4 v4.34.6 h1:sBgfIwyN0TQ9C5hwIeuqyeAKyMWnbvj2fvpF4L11uzU=
modernc.org/ccgo/v4 v4.34.6/go.mod h1:SZ8YcN9NG7XVsQYdm6jYBvi8PQP1qi+kqB6OhjqI3Fk=
modernc.org/fileutil v1.4.0 h1:j6ZzNTftVS054gi281TyLjHPp6CPHr2KCxEXjEbD6SM=
modernc.org/fileutil v1.4.0/go.mod h1:EqdKFDxiByqxLk8ozOxObDSfcVOv/54xDs/DUHdvCUU=
modernc.org/gc/v2 v2.6.5 h1:nyqdV8q46KvTpZlsw66kWqwXRHdjIlJOhG6kxiV/9xI=
modernc.org/gc/v2 v2.6.5/go.mod h1:YgIahr1ypgfe7chRuJi2gD7DBQiKSLMPgBQe9oIiito=
modernc.org/gc/v3 v3.1.4 h1:2g65LGVSmFQrXeITAw97x7hCRvZFcyE1uDP+7Vng7JI=
modernc.org/gc/v3 v3.1.4/go.mod h1:HFK/6AGESC7Ex+EZJhJ2Gni6cTaYpSMmU/cT9RmlfYY=
modernc.org/goabi0 v0.2.0 h1:HvEowk7LxcPd0eq6mVOAEMai46V+i7Jrj13t4AzuNks=
modernc.org/goabi0 v0.2.0/go.mod h1:CEFRnnJhKvWT1c1JTI3Avm+tgOWbkOu5oPA8eH8LnMI=
modernc.org/libc v1.74.4 h1:fX1Omw4o2/1C2iRkkIsrQTasJQldLhRmuPreXLoWs9k=
modernc.org/libc v1.74.4/go.mod h1:eeQAS9W3sZeKYMFubydxJpII9ybHWshk+7or7bLG9co=
modernc.org/mathutil v1.7.1 h1:GCZVGXdaN8gTqB1Mf/usp1Y/hSqgI2vAGGP4jZMCxOU=
modernc.org/mathutil v1.7.1/go.mod h1:4p5IwJITfppl0G4sUEDtCr4DthTaT47/N3aT6MhfgJg=
modernc.org/memory v1.11.0 h1:o4QC8aMQzmcwCK3t3Ux/ZHmwFPzE6hf2Y5LbkRs+hbI=
modernc.org/memory v1.11.0/go.mod h1:/JP4VbVC+K5sU2wZi9bHoq2MAkCnrt2r98UGeSK7Mjw=
modernc.org/opt v0.2.0 h1:tGyef5ApycA7FSEOMraay9SaTk5zmbx7Tu+cJs4QKZg=
modernc.org/opt v0.2.0/go.mod h1:03fq9lsNfvkYSfxrfUhZCWPk1lm4cq4N+Bh//bEtgns=
modernc.org/sortutil v1.2.1 h1:+xyoGf15mM3NMlPDnFqrteY07klSFxLElE2PVuWIJ7w=
modernc.org/sortutil v1.2.1/go.mod h1:7ZI3a3REbai7gzCLcotuw9AC4VZVpYMjDzETGsSMqJE=
modernc.org/sqlite v1.57.0 h1:qNQP6xnx5M0ISNtlnxoOX0+cD5bJ0/gr9aMmndFczzg=
modernc.org/sqlite v1.57.0/go.mod h1:yCJ2cmAaIkHQ25oXWrF8H4O1lIfPYPR26yCEDj2P3pQ=
modernc.org/strutil v1.2.1 h1:UneZBkQA+DX2Rp35KcM69cSsNES9ly8mQWD71HKlOA0=
modernc.org/strutil v1.2.1/go.mod h1:EHkiggD70koQxjVdSBM3JKM7k6L0FbGE5eymy9i3B9A=
modernc.org/token v1.1.0 h1:Xl7Ap9dKaEs5kLoOQeQmPWevfnk/DM5qcLcYlA8ys6Y=
modernc.org/token v1.1.0/go.mod h1:UGzOrNV1mAFSEB63lOFHIpNRUVMvYTc6yu1SMY/XTDM=
```

### Source: `internal/buildidentity/buildidentity.go`

SHA-256: `06097da8819eee9511843edb0b0df99f1403131a3ac2a7e3c9f05de91b09509b`. Full file, 85 original lines.

```go
package buildidentity

import (
	"errors"
	"regexp"
	"runtime/debug"
)

var revisionPattern = regexp.MustCompile(`^[0-9a-f]{40}$`)

type Identity struct {
	Revision  string `json:"runtime_release_sha,omitempty"`
	Available bool   `json:"build_identity_available"`
	Modified  bool   `json:"build_identity_modified"`
}

func (i Identity) Validate() error {
	if !i.Available || i.Revision == "" {
		return errors.New("build_identity.unavailable")
	}
	if i.Modified {
		return errors.New("build_identity.dirty")
	}
	if err := ValidateRevision(i.Revision); err != nil {
		return errors.New("build_identity.revision_invalid")
	}
	return nil
}

func ValidateRevision(revision string) error {
	if !revisionPattern.MatchString(revision) {
		return errors.New("build_identity.revision_invalid")
	}
	return nil
}

type Source interface {
	Current() Identity
}

type SourceFunc func() Identity

func (f SourceFunc) Current() Identity {
	if f == nil {
		return Identity{}
	}
	return f()
}

type ExecutableSource struct {
	Read func() (*debug.BuildInfo, bool)
}

func (s ExecutableSource) Current() Identity {
	read := s.Read
	if read == nil {
		read = debug.ReadBuildInfo
	}
	info, ok := read()
	if !ok || info == nil {
		return Identity{}
	}
	var revision, modified string
	var revisionSeen, modifiedSeen bool
	for _, setting := range info.Settings {
		switch setting.Key {
		case "vcs.revision":
			if revisionSeen {
				return Identity{}
			}
			revisionSeen = true
			revision = setting.Value
		case "vcs.modified":
			if modifiedSeen {
				return Identity{}
			}
			modifiedSeen = true
			modified = setting.Value
		}
	}
	if revision == "" || (modified != "true" && modified != "false") {
		return Identity{Revision: revision}
	}
	return Identity{Revision: revision, Available: true, Modified: modified == "true"}
}
```

### Source: `internal/buildidentity/buildidentity_test.go`

SHA-256: `a54a422d4add820216360e3b2ba418a2262cad317306bbcc4dcd9afa02238a31`. Full file, 38 original lines.

```go
package buildidentity

import (
	"runtime/debug"
	"testing"
)

func TestExecutableSourceDerivesCleanVCSRevision(t *testing.T) {
	const revision = "1111111111111111111111111111111111111111"
	source := ExecutableSource{Read: func() (*debug.BuildInfo, bool) {
		return &debug.BuildInfo{Settings: []debug.BuildSetting{{Key: "vcs.revision", Value: revision}, {Key: "vcs.modified", Value: "false"}}}, true
	}}
	identity := source.Current()
	if err := identity.Validate(); err != nil || identity.Revision != revision {
		t.Fatalf("identity=%+v err=%v", identity, err)
	}
}

func TestExecutableSourceRefusesUnavailableDirtyAndMalformedProvenance(t *testing.T) {
	for _, test := range []struct {
		name     string
		settings []debug.BuildSetting
		ok       bool
	}{
		{"unavailable", nil, false},
		{"missing modified", []debug.BuildSetting{{Key: "vcs.revision", Value: "1111111111111111111111111111111111111111"}}, true},
		{"dirty", []debug.BuildSetting{{Key: "vcs.revision", Value: "1111111111111111111111111111111111111111"}, {Key: "vcs.modified", Value: "true"}}, true},
		{"malformed revision", []debug.BuildSetting{{Key: "vcs.revision", Value: "not-a-sha"}, {Key: "vcs.modified", Value: "false"}}, true},
		{"duplicate revision", []debug.BuildSetting{{Key: "vcs.revision", Value: "1111111111111111111111111111111111111111"}, {Key: "vcs.revision", Value: "2222222222222222222222222222222222222222"}, {Key: "vcs.modified", Value: "false"}}, true},
	} {
		t.Run(test.name, func(t *testing.T) {
			source := ExecutableSource{Read: func() (*debug.BuildInfo, bool) { return &debug.BuildInfo{Settings: test.settings}, test.ok }}
			if err := source.Current().Validate(); err == nil {
				t.Fatal("invalid provenance admitted")
			}
		})
	}
}
```

### Source: `internal/consoleview/view.go`

SHA-256: `4d422bf09651de6831465ea3a52443fd895e02f8919d5dbd03d00476fe330916`. Full file, 270 original lines.

```go
// Package consoleview exposes explicitly admitted, read-only tmux snapshots.
// It never launches actors, sends input, changes geometry, or attaches a tmux
// client. Admissions are local Operator configuration, not seat authority.
package consoleview

import (
	"bytes"
	"context"
	"crypto/rand"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
)

const MaxSnapshot = 256 << 10

var idPattern = regexp.MustCompile(`^view_[0-9a-f]{32}$`)
var panePattern = regexp.MustCompile(`^%[0-9]+$`)

type Admission struct {
	ID           string                   `json:"id"`
	Organization string                   `json:"organization"`
	Project      string                   `json:"project"`
	Seat         string                   `json:"seat"`
	Evidence     string                   `json:"evidence"`
	Entitlement  string                   `json:"entitlement"`
	Tmux         string                   `json:"tmux"`
	Socket       string                   `json:"socket"`
	Pane         string                   `json:"pane"`
	Server       processidentity.Identity `json:"server"`
	Process      processidentity.Identity `json:"process"`
	ExpiresAt    time.Time                `json:"expires_at"`
}

type Row struct {
	ID           string    `json:"id"`
	Organization string    `json:"organization"`
	Project      string    `json:"project"`
	Seat         string    `json:"seat"`
	ExpiresAt    time.Time `json:"expires_at"`
	Access       string    `json:"access"`
}

type Snapshot struct {
	ID         string    `json:"id"`
	ObservedAt time.Time `json:"observed_at"`
	Columns    int       `json:"columns"`
	Rows       int       `json:"rows"`
	CursorX    int       `json:"cursor_x"`
	CursorY    int       `json:"cursor_y"`
	Screen     []byte    `json:"screen"`
}

type Store struct{ Root string }

func (s Store) dir() string { return filepath.Join(s.Root, "console-view") }

func (a Admission) validate() error {
	if !idPattern.MatchString(a.ID) || !panePattern.MatchString(a.Pane) || !filepath.IsAbs(a.Socket) || !filepath.IsAbs(a.Tmux) || a.ExpiresAt.IsZero() || a.Server.PID < 1 || a.Process.PID < 1 {
		return errors.New("console.invalid_admission")
	}
	for _, value := range []string{a.Organization, a.Project, a.Seat, a.Evidence, a.Entitlement} {
		if strings.TrimSpace(value) == "" || len(value) > 1024 || strings.ContainsAny(value, "\x00\r\n") {
			return errors.New("console.invalid_admission")
		}
	}
	return nil
}

// Admit captures kernel process births before writing an immutable mapping.
// The caller must already have independently established data entitlement.
func (s Store) Admit(ctx context.Context, a Admission) (Admission, error) {
	if !filepath.IsAbs(s.Root) || !a.ExpiresAt.After(time.Now()) || a.ExpiresAt.After(time.Now().Add(24*time.Hour)) {
		return Admission{}, errors.New("console.invalid_expiry_or_root")
	}
	canonicalRoot, err := filepath.EvalSymlinks(s.Root)
	if err != nil || canonicalRoot != s.Root {
		return Admission{}, errors.New("console.canonical_existing_root_required")
	}
	key := make([]byte, 16)
	if _, err := rand.Read(key); err != nil {
		return Admission{}, err
	}
	a.ID = "view_" + hex.EncodeToString(key)
	if !filepath.IsAbs(a.Tmux) || !filepath.IsAbs(a.Socket) || !panePattern.MatchString(a.Pane) {
		return Admission{}, errors.New("console.invalid_target")
	}
	current, err := inspect(ctx, a)
	if err != nil {
		return Admission{}, err
	}
	a.Server, a.Process = current.server, current.process
	if err := a.validate(); err != nil {
		return Admission{}, err
	}
	if err := os.MkdirAll(s.dir(), 0o700); err != nil {
		return Admission{}, err
	}
	if err := privateDir(s.dir()); err != nil {
		return Admission{}, err
	}
	data, err := json.Marshal(a)
	if err != nil {
		return Admission{}, err
	}
	file, err := os.OpenFile(filepath.Join(s.dir(), a.ID+".json"), os.O_WRONLY|os.O_CREATE|os.O_EXCL, 0o600)
	if err != nil {
		return Admission{}, err
	}
	_, writeErr := file.Write(data)
	syncErr := file.Sync()
	closeErr := file.Close()
	return a, errors.Join(writeErr, syncErr, closeErr)
}

func privateDir(path string) error {
	info, err := os.Lstat(path)
	if err != nil || !info.IsDir() || info.Mode().Perm()&0o077 != 0 {
		return errors.New("console.unsafe_store")
	}
	return nil
}

func (s Store) Load(id string) (Admission, error) {
	if !idPattern.MatchString(id) {
		return Admission{}, errors.New("console.invalid_id")
	}
	if err := privateDir(s.dir()); err != nil {
		return Admission{}, err
	}
	data, err := seatprofile.ReadPrivateDocument(filepath.Join(s.dir(), id+".json"))
	if err != nil {
		return Admission{}, errors.New("console.admission_unavailable")
	}
	var a Admission
	d := json.NewDecoder(bytes.NewReader(data))
	d.DisallowUnknownFields()
	if d.Decode(&a) != nil || d.Decode(new(any)) != io.EOF || a.ID != id || a.validate() != nil {
		return Admission{}, errors.New("console.invalid_admission")
	}
	if !time.Now().Before(a.ExpiresAt) {
		return Admission{}, errors.New("console.admission_expired")
	}
	return a, nil
}

func (s Store) List() ([]Row, error) {
	rows := []Row{}
	entries, err := os.ReadDir(s.dir())
	if errors.Is(err, os.ErrNotExist) {
		return rows, nil
	}
	if err != nil || privateDir(s.dir()) != nil {
		return nil, errors.New("console.unsafe_store")
	}
	for _, entry := range entries {
		if !strings.HasSuffix(entry.Name(), ".json") {
			continue
		}
		a, err := s.Load(strings.TrimSuffix(entry.Name(), ".json"))
		if err != nil {
			return nil, err // A corrupt or expired admission is never silently omitted.
		}
		rows = append(rows, Row{a.ID, a.Organization, a.Project, a.Seat, a.ExpiresAt, "READ_ONLY_SNAPSHOT"})
	}
	sort.Slice(rows, func(i, j int) bool { return rows[i].ID < rows[j].ID })
	return rows, nil
}

type observation struct {
	server, process processidentity.Identity
	columns, rows   int
	x, y            int
}

func inspect(ctx context.Context, a Admission) (observation, error) {
	data, err := command(ctx, a, "display-message", "-p", "-t", a.Pane, "#{pid}|#{pane_id}|#{pane_pid}|#{pane_dead}|#{pane_width}|#{pane_height}|#{cursor_x}|#{cursor_y}")
	if err != nil {
		return observation{}, err
	}
	fields := strings.Split(strings.TrimSpace(string(data)), "|")
	if len(fields) != 8 || fields[1] != a.Pane || fields[3] != "0" {
		return observation{}, errors.New("console.pane_unavailable")
	}
	values := make([]int, 8)
	for _, i := range []int{0, 2, 4, 5, 6, 7} {
		values[i], err = strconv.Atoi(fields[i])
		if err != nil || values[i] < 0 {
			return observation{}, errors.New("console.geometry_invalid")
		}
	}
	if values[4] < 1 || values[5] < 1 || values[4] > 1000 || values[5] > 500 || values[6] >= values[4] || values[7] >= values[5] {
		return observation{}, errors.New("console.geometry_invalid")
	}
	server, err := processidentity.Observe(values[0])
	if err != nil {
		return observation{}, errors.New("console.server_unavailable")
	}
	process, err := processidentity.Observe(values[2])
	if err != nil || server.UID != uint32(os.Getuid()) || process.UID != server.UID {
		return observation{}, errors.New("console.process_unavailable")
	}
	return observation{server, process, values[4], values[5], values[6], values[7]}, nil
}

func (s Store) Capture(ctx context.Context, id string) (Snapshot, error) {
	a, err := s.Load(id)
	if err != nil {
		return Snapshot{}, err
	}
	before, err := inspect(ctx, a)
	if err != nil || before.server != a.Server || before.process != a.Process {
		return Snapshot{}, errors.New("console.endpoint_changed")
	}
	// Screen only: no global pane enumeration, no user buffer, and no control-mode
	// subscription to sibling panes. -e retains SGR, not arbitrary OSC content.
	data, err := command(ctx, a, "capture-pane", "-p", "-e", "-N", "-t", a.Pane)
	if err != nil {
		return Snapshot{}, err
	}
	after, err := inspect(ctx, a)
	if err != nil || after.server != a.Server || after.process != a.Process {
		return Snapshot{}, errors.New("console.endpoint_changed")
	}
	if after.columns != before.columns || after.rows != before.rows {
		return Snapshot{}, errors.New("console.geometry_changed")
	}
	// Revalidate withdrawal/expiry after subprocess work, before returning content.
	confirmed, err := s.Load(id)
	if err != nil || confirmed != a {
		return Snapshot{}, errors.New("console.admission_changed")
	}
	return Snapshot{id, time.Now().UTC(), after.columns, after.rows, after.x, after.y, data}, nil
}

type limitedBuffer struct{ bytes.Buffer }

func (b *limitedBuffer) Write(p []byte) (int, error) {
	if b.Len()+len(p) > MaxSnapshot {
		return 0, errors.New("console.output_limit")
	}
	return b.Buffer.Write(p)
}

func command(ctx context.Context, a Admission, args ...string) ([]byte, error) {
	ctx, cancel := context.WithTimeout(ctx, 2*time.Second)
	defer cancel()
	cmd := exec.CommandContext(ctx, a.Tmux, append([]string{"-N", "-S", a.Socket}, args...)...)
	cmd.Env = []string{"PATH=/usr/bin:/bin", "LC_ALL=C.UTF-8"}
	var output limitedBuffer
	cmd.Stdout = &output
	// Never reflect raw process errors or pane content through diagnostics.
	if err := cmd.Run(); err != nil {
		return nil, fmt.Errorf("console.capture_unavailable")
	}
	return output.Bytes(), nil
}
```

### Source: `internal/consoleview/view_test.go`

SHA-256: `1e827dce1c55075de7d5d44be06919bbe600c4ef7f9a1770a80aef6090c3cd29`. Full file, 136 original lines.

```go
package consoleview

import (
	"context"
	"encoding/json"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"
	"time"
)

func TestEmptyAndUnknownAreClosed(t *testing.T) {
	s := Store{Root: t.TempDir()}
	rows, err := s.List()
	if err != nil || rows == nil || len(rows) != 0 {
		t.Fatalf("empty roster: %v %v", rows, err)
	}
	for _, id := range []string{"", "../../secret", "view_00000000000000000000000000000000"} {
		if _, err := s.Capture(context.Background(), id); err == nil {
			t.Fatal("unmapped capture admitted")
		}
	}
	var output limitedBuffer
	if _, err := output.Write(make([]byte, MaxSnapshot+1)); err == nil || output.Len() != 0 {
		t.Fatal("unbounded output")
	}
}

func TestLivePaneSnapshots(t *testing.T) {
	if os.Getenv("ZEO_RUN_CONSOLE_VIEW_TEST") != "1" {
		t.Skip("isolated real tmux fixture requires ZEO_RUN_CONSOLE_VIEW_TEST=1")
	}
	tmux, err := exec.LookPath("tmux")
	if err != nil {
		t.Fatal(err)
	}
	short, err := os.MkdirTemp("/tmp", "zeo-view-")
	if err != nil {
		t.Fatal(err)
	}
	root, err := filepath.EvalSymlinks(short)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { os.RemoveAll(root) })
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	socket := filepath.Join(root, "fixture.sock")
	run := func(args ...string) string {
		t.Helper()
		data, err := exec.CommandContext(ctx, tmux, append([]string{"-S", socket, "-f", "/dev/null"}, args...)...).CombinedOutput()
		if err != nil {
			t.Fatalf("fixture tmux: %v %s", err, data)
		}
		return strings.TrimSpace(string(data))
	}
	// Only test-owned processes on a dedicated server. No provider invocation.
	pane := run("new-session", "-d", "-s", "fixture", "-x", "90", "-y", "30", "-P", "-F", "#{pane_id}", "/bin/sh", "-c", "printf '\033[32mADMITTED-CANARY λ\033[0m\\n'; exec /bin/sleep 120")
	server := run("display-message", "-p", "#{pid}:#{start_time}")
	t.Cleanup(func() {
		current, err := exec.Command(tmux, "-S", socket, "display-message", "-p", "#{pid}:#{start_time}").Output()
		if err == nil && strings.TrimSpace(string(current)) == server {
			_ = exec.Command(tmux, "-S", socket, "kill-server").Run()
		}
	})
	run("split-window", "-d", "-t", pane, "/bin/sh", "-c", "printf 'UNMAPPED-SECRET\\n'; exec /bin/sleep 120")
	time.Sleep(100 * time.Millisecond)
	s := Store{Root: root}
	a, err := s.Admit(ctx, Admission{Organization: "synthetic-org", Project: "synthetic-project", Seat: "fixture-seat", Evidence: "test-created pane", Entitlement: "test-owned data", Tmux: tmux, Socket: socket, Pane: pane, ExpiresAt: time.Now().UTC().Add(time.Hour)})
	if err != nil {
		t.Fatal(err)
	}
	rows, err := s.List()
	if err != nil || len(rows) != 1 {
		t.Fatalf("roster: %v %v", rows, err)
	}
	start := time.Now()
	for i := 0; i < 10; i++ {
		// A new Store models disconnect/reopen and runtime reconstruction: only
		// immutable admission survives. There is no attachment or write lease.
		snapshot, err := (Store{Root: root}).Capture(ctx, a.ID)
		if err != nil {
			t.Fatal(err)
		}
		if !strings.Contains(string(snapshot.Screen), "ADMITTED-CANARY") || strings.Contains(string(snapshot.Screen), "UNMAPPED-SECRET") {
			t.Fatal("pane scope violated")
		}
		if snapshot.Columns != 90 || snapshot.Rows < 1 || snapshot.ID != a.ID {
			t.Fatal("incorrect snapshot identity/geometry")
		}
	}
	t.Logf("10 fresh captures: %s; mean %s", time.Since(start), time.Since(start)/10)
	if clients := run("list-clients", "-F", "#{client_name}"); clients != "" {
		t.Fatal("snapshot created an attached client")
	}
	if err := processStillSame(a, ctx); err != nil {
		t.Fatal(err)
	}
	// Same pane ID, replacement process: old admission must not show successor.
	run("respawn-pane", "-k", "-t", pane, "/bin/sleep", "120")
	if _, err := s.Capture(ctx, a.ID); err == nil {
		t.Fatal("replacement inherited old view")
	}
	// Revocation and expiry stop content delivery without terminating actors.
	path := filepath.Join(s.dir(), a.ID+".json")
	a.ExpiresAt = time.Now().Add(-time.Second)
	data, _ := json.Marshal(a)
	if err := os.WriteFile(path, data, 0o600); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Load(a.ID); err == nil {
		t.Fatal("expired admission loaded")
	}
	if err := os.Remove(path); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Capture(ctx, a.ID); err == nil {
		t.Fatal("withdrawn admission captured")
	}
	if run("display-message", "-p", "-t", pane, "#{pane_dead}") != "0" {
		t.Fatal("view close stopped fixture")
	}
}

func processStillSame(a Admission, ctx context.Context) error {
	o, err := inspect(ctx, a)
	if err != nil {
		return err
	}
	if o.server != a.Server || o.process != a.Process {
		return os.ErrInvalid
	}
	return nil
}
```

### Source: `internal/domain/id.go`

SHA-256: `7e7baca2f4edf93f4dab69a6ef6b9a40faabf1df07523d65c2d1a278fc61225d`. Full file, 62 original lines.

```go
package domain

import (
	"crypto/rand"
	"encoding/hex"
	"fmt"
	"regexp"
	"strings"
)

var idPattern = regexp.MustCompile(`^[a-z][a-z0-9]*_[0-9a-z]{16,}$`)

const (
	OrganizationPrefix = "org"
	ExecutionPrefix    = "ex"
	ReceiptPrefix      = "rec"
	LeasePrefix        = "lease"
	TurnPrefix         = "turn"
	RuntimePrefix      = "rt"
)

// ReservedPrefixes is intentionally non-exhaustive. Later units introduce
// typed IDs together with the domain models that own them.
var ReservedPrefixes = []string{
	"out", "msn", "act", "inst", "seat", "cell", "prj", "role", "room",
	"cap", "commitment", "approval", "message", "artifact", "channel", "account",
}

type (
	OrganizationID string
	ExecutionID    string
	ReceiptID      string
	LeaseID        string
	TurnID         string
	RuntimeID      string
)

func ValidateID(value, prefix string) error {
	if !idPattern.MatchString(value) {
		return fmt.Errorf("invalid %s id %q", prefix, value)
	}
	if !strings.HasPrefix(value, prefix+"_") {
		return fmt.Errorf("id %q does not use %s_ prefix", value, prefix)
	}
	return nil
}

func NewID(prefix string) (string, error) {
	var raw [10]byte
	if _, err := rand.Read(raw[:]); err != nil {
		return "", fmt.Errorf("generate %s id: %w", prefix, err)
	}
	return prefix + "_" + hex.EncodeToString(raw[:]), nil
}

func MustNewID(prefix string) string {
	id, err := NewID(prefix)
	if err != nil {
		panic(err)
	}
	return id
}
```

### Source: `internal/processidentity/identity.go`

SHA-256: `5b952fb7cfb331855327102eba4082e54af3bcad2483d95d1ec1cc5a25cb810c`. Full file, 38 original lines.

```go
// Package processidentity obtains process birth and peer identity from the kernel.
// A process identity is an execution fence, not organizational authorization.
package processidentity

import (
	"errors"
	"net"
)

type Identity struct {
	PID        int    `json:"pid"`
	UID        uint32 `json:"uid"`
	ParentPID  int    `json:"parent_pid"`
	Birth      string `json:"birth"`
	Executable string `json:"executable"`
}

// Peer observes the kernel-authenticated connecting process, not a PID supplied
// in a request, then checks that the observed process has the socket's owner UID.
func Peer(conn *net.UnixConn) (Identity, error) {
	pid, uid, err := peerCredentials(conn)
	if err != nil {
		return Identity{}, errors.New("processidentity.peer_unavailable")
	}
	identity, err := Observe(pid)
	if err != nil || identity.UID != uid {
		return Identity{}, errors.New("processidentity.peer_changed")
	}
	return identity, nil
}

func Verify(expected Identity) error {
	current, err := Observe(expected.PID)
	if err != nil || current != expected {
		return errors.New("processidentity.incarnation_changed")
	}
	return nil
}
```

### Source: `internal/processidentity/identity_darwin.go`

SHA-256: `b89cbd4b78b1312ad5c9d60cc9e2e3b0f3815452b2ba1b5e64f7433e0d50c92a`. Full file, 75 original lines.

```go
//go:build darwin

package processidentity

import (
	"bytes"
	"errors"
	"fmt"
	"net"
	"path/filepath"
	"strings"

	"golang.org/x/sys/unix"
)

func Observe(pid int) (Identity, error) {
	if pid < 1 {
		return Identity{}, errors.New("processidentity.pid_invalid")
	}
	before, err := unix.SysctlKinfoProc("kern.proc.pid", pid)
	if err != nil || before.Proc.P_pid != int32(pid) || before.Proc.P_starttime.Sec <= 0 {
		return Identity{}, errors.New("processidentity.process_unavailable")
	}
	boot, err := unix.Sysctl("kern.bootsessionuuid")
	if err != nil || strings.TrimSpace(boot) == "" {
		return Identity{}, errors.New("processidentity.boot_unavailable")
	}
	// KERN_PROCARGS2 starts with argc, then the kernel executable path. Remaining
	// argv/environment bytes may contain secrets and are never exposed or logged.
	args, err := unix.SysctlRaw("kern.procargs2", pid)
	if err != nil || len(args) < 5 {
		return Identity{}, errors.New("processidentity.executable_unavailable")
	}
	end := bytes.IndexByte(args[4:], 0)
	if end <= 0 {
		return Identity{}, errors.New("processidentity.executable_unavailable")
	}
	path := string(args[4 : 4+end])
	if !filepath.IsAbs(path) {
		return Identity{}, errors.New("processidentity.executable_unavailable")
	}
	after, err := unix.SysctlKinfoProc("kern.proc.pid", pid)
	if err != nil || before.Proc.P_pid != after.Proc.P_pid || before.Proc.P_starttime != after.Proc.P_starttime || before.Eproc.Ucred.Uid != after.Eproc.Ucred.Uid || before.Eproc.Ppid != after.Eproc.Ppid {
		return Identity{}, errors.New("processidentity.process_changed")
	}
	return Identity{PID: pid, UID: before.Eproc.Ucred.Uid, ParentPID: int(before.Eproc.Ppid), Birth: fmt.Sprintf("darwin:%s:%d:%d", boot, before.Proc.P_starttime.Sec, before.Proc.P_starttime.Usec), Executable: path}, nil
}

func peerCredentials(conn *net.UnixConn) (int, uint32, error) {
	if conn == nil {
		return 0, 0, errors.New("processidentity.peer_unavailable")
	}
	raw, err := conn.SyscallConn()
	if err != nil {
		return 0, 0, err
	}
	var pid int
	var uid uint32
	var socketErr error
	err = raw.Control(func(fd uintptr) {
		pid, socketErr = unix.GetsockoptInt(int(fd), unix.SOL_LOCAL, unix.LOCAL_PEERPID)
		if socketErr != nil {
			return
		}
		var credential *unix.Xucred
		credential, socketErr = unix.GetsockoptXucred(int(fd), unix.SOL_LOCAL, unix.LOCAL_PEERCRED)
		if socketErr == nil {
			uid = credential.Uid
		}
	})
	if err != nil {
		return 0, 0, err
	}
	return pid, uid, socketErr
}
```

### Source: `internal/processidentity/identity_linux.go`

SHA-256: `a9a2cc944b7c871d0588e0d9930112f15cf0f1c4ceae3dd0e5fdd4a1e1cddefb`. Full file, 91 original lines.

```go
//go:build linux

package processidentity

import (
	"errors"
	"net"
	"os"
	"strconv"
	"strings"
	"syscall"

	"golang.org/x/sys/unix"
)

func Observe(pid int) (Identity, error) {
	if pid < 1 {
		return Identity{}, errors.New("processidentity.pid_invalid")
	}
	root := "/proc/" + strconv.Itoa(pid)
	read := func() (string, int, error) {
		data, err := os.ReadFile(root + "/stat")
		if err != nil {
			return "", 0, errors.New("processidentity.process_unavailable")
		}
		// comm is parenthesized and may itself contain spaces and parentheses.
		end := strings.LastIndexByte(string(data), ')')
		if end < 0 {
			return "", 0, errors.New("processidentity.stat_invalid")
		}
		fields := strings.Fields(string(data[end+1:]))
		if len(fields) < 20 {
			return "", 0, errors.New("processidentity.stat_invalid")
		}
		parent, err := strconv.Atoi(fields[1])
		if err != nil {
			return "", 0, errors.New("processidentity.stat_invalid")
		}
		if _, err := strconv.ParseUint(fields[19], 10, 64); err != nil {
			return "", 0, errors.New("processidentity.stat_invalid")
		}
		return fields[19], parent, nil
	}
	start, parent, err := read()
	if err != nil {
		return Identity{}, err
	}
	boot, err := os.ReadFile("/proc/sys/kernel/random/boot_id")
	if err != nil || strings.TrimSpace(string(boot)) == "" {
		return Identity{}, errors.New("processidentity.boot_unavailable")
	}
	info, err := os.Stat(root)
	if err != nil {
		return Identity{}, errors.New("processidentity.process_unavailable")
	}
	stat, ok := info.Sys().(*syscall.Stat_t)
	if !ok {
		return Identity{}, errors.New("processidentity.owner_unavailable")
	}
	path, err := os.Readlink(root + "/exe")
	if err != nil || strings.HasSuffix(path, " (deleted)") {
		return Identity{}, errors.New("processidentity.executable_unavailable")
	}
	confirmed, confirmedParent, err := read()
	if err != nil || start != confirmed || parent != confirmedParent {
		return Identity{}, errors.New("processidentity.process_changed")
	}
	return Identity{PID: pid, UID: stat.Uid, ParentPID: parent, Birth: "linux:" + strings.TrimSpace(string(boot)) + ":" + start, Executable: path}, nil
}

func peerCredentials(conn *net.UnixConn) (int, uint32, error) {
	if conn == nil {
		return 0, 0, errors.New("processidentity.peer_unavailable")
	}
	raw, err := conn.SyscallConn()
	if err != nil {
		return 0, 0, err
	}
	var credentials *unix.Ucred
	var socketErr error
	err = raw.Control(func(fd uintptr) {
		credentials, socketErr = unix.GetsockoptUcred(int(fd), unix.SOL_SOCKET, unix.SO_PEERCRED)
	})
	if err != nil {
		return 0, 0, err
	}
	if socketErr != nil {
		return 0, 0, socketErr
	}
	return int(credentials.Pid), credentials.Uid, nil
}
```

### Source: `internal/processidentity/identity_other.go`

SHA-256: `465e7b40154efa0bab64c3f2c88dccc6e9bb00be3e84a5592b5794619d4290b6`. Full file, 15 original lines.

```go
//go:build !darwin && !linux

package processidentity

import (
	"errors"
	"net"
)

func Observe(int) (Identity, error) {
	return Identity{}, errors.New("processidentity.platform_unsupported")
}
func peerCredentials(*net.UnixConn) (int, uint32, error) {
	return 0, 0, errors.New("processidentity.platform_unsupported")
}
```

### Source: `internal/processidentity/identity_test.go`

SHA-256: `f386b4a68c880f2a624925217e15c12ce3fabf537001db742126122cb27a1583`. Full file, 91 original lines.

```go
//go:build darwin || linux

package processidentity

import (
	"net"
	"os"
	"os/exec"
	"path/filepath"
	"testing"
	"time"
)

func TestKernelProcessIdentityAndBirthRefusal(t *testing.T) {
	identity, err := Observe(os.Getpid())
	if err != nil {
		t.Fatal(err)
	}
	if identity.PID != os.Getpid() || identity.UID != uint32(os.Getuid()) || identity.Birth == "" || !filepath.IsAbs(identity.Executable) || identity.ParentPID != os.Getppid() {
		t.Fatalf("incorrect kernel identity: %+v", identity)
	}
	if err := Verify(identity); err != nil {
		t.Fatal(err)
	}
	identity.Birth += "-different"
	if Verify(identity) == nil {
		t.Fatal("changed process birth accepted")
	}
	if _, err := Observe(-1); err == nil {
		t.Fatal("invalid pid accepted")
	}
}

func TestUnixPeerIdentityComesFromConnectingChild(t *testing.T) {
	root, err := os.MkdirTemp("/tmp", "zeo-peer-")
	if err != nil {
		t.Fatal(err)
	}
	defer os.RemoveAll(root)
	socket := filepath.Join(root, "peer.sock")
	listener, err := net.ListenUnix("unix", &net.UnixAddr{Name: socket, Net: "unix"})
	if err != nil {
		t.Fatal(err)
	}
	defer listener.Close()
	if err := listener.SetDeadline(time.Now().Add(10 * time.Second)); err != nil {
		t.Fatal(err)
	}
	child := exec.Command(os.Args[0], "-test.run=^TestProcessPeerChild$")
	child.Env = []string{"ZEO_TEST_PROCESS_PEER=" + socket}
	if err := child.Start(); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = child.Process.Kill() })
	conn, err := listener.AcceptUnix()
	if err != nil {
		t.Fatal(err)
	}
	identity, err := Peer(conn)
	if err != nil {
		conn.Close()
		t.Fatal(err)
	}
	if identity.PID != child.Process.Pid || identity.PID == os.Getpid() || identity.UID != uint32(os.Getuid()) || identity.ParentPID != os.Getpid() {
		conn.Close()
		t.Fatalf("peer was not connecting child: %+v", identity)
	}
	conn.Close()
	if err := child.Wait(); err != nil {
		t.Fatal(err)
	}
	if Verify(identity) == nil {
		t.Fatal("dead peer still verified")
	}
}

func TestProcessPeerChild(t *testing.T) {
	socket := os.Getenv("ZEO_TEST_PROCESS_PEER")
	if socket == "" {
		return
	}
	conn, err := net.DialUnix("unix", nil, &net.UnixAddr{Name: socket, Net: "unix"})
	if err != nil {
		t.Fatal(err)
	}
	defer conn.Close()
	if err := conn.SetReadDeadline(time.Now().Add(10 * time.Second)); err != nil {
		t.Fatal(err)
	}
	_, _ = conn.Read(make([]byte, 1))
}
```

### Source: `internal/seatprofile/action.go`

SHA-256: `c1cf18c815eeccfeaacb542cfaaacfcaa74d1780ff1d8f0ce84850f3645abee7`. Full file, 75 original lines.

```go
package seatprofile

import (
	"context"
	"errors"
	"strings"
)

// ValidateToolArguments limits the identity-preserving command surface. It is a
// cooperative tool boundary, not an OS sandbox or an effect authorization grant.
func ValidateToolArguments(tool string, args []string) error {
	refuse := errors.New("seatprofile.tool_arguments_refused")
	if len(args) == 0 || len(args) > 256 {
		return refuse
	}
	for _, arg := range args {
		if strings.ContainsAny(arg, "\x00\r\n") {
			return refuse
		}
	}
	if tool == "git" {
		return validateGitArguments(args)
	}
	if tool == "gh" {
		return validateGHArguments(args)
	}
	return refuse
}

// VerifyAction permits ordinary edits and commits while preserving the assigned
// branch and exact repository/worktree identities. It rebuilds the environment
// for every command and rechecks actual authentication for network operations.
func (l Loaded) VerifyAction(ctx context.Context, runner Runner, expected WorkspaceSnapshot, tool string, args []string) error {
	if err := ValidateToolArguments(tool, args); err != nil {
		return err
	}
	if tool == "git" && args[0] == "push" {
		if _, err := BoundPushArguments(expected.Branch, args); err != nil {
			return err
		}
	}
	if err := l.Profile.Validate(); err != nil {
		return err
	}
	current, err := l.Profile.CaptureWorkspace(ctx, runner, Workspace{Path: expected.Worktree.Path, Branch: expected.Branch}, false)
	if err != nil {
		return err
	}
	if current.Worktree != expected.Worktree || current.Repository != expected.Repository || current.Registration != expected.Registration || current.Branch != expected.Branch || current.RoutingDigest != expected.RoutingDigest {
		return errors.New("seatprofile.action_workspace_changed")
	}
	// Resolve the effective origin at the mutation boundary. The earlier local
	// config audit has already refused includes, rewrites and auth overrides.
	if tool == "gh" || tool == "git" && (args[0] == "push" || args[0] == "fetch") {
		query := []string{"remote", "get-url", "--all", "origin"}
		if args[0] == "push" {
			query = []string{"remote", "get-url", "--push", "--all", "origin"}
		}
		result := runner.Run(ctx, l.Profile.Git.Path, query, l.Profile.Environment(), expected.Worktree.Path)
		if result.Code != 0 {
			return errors.New("seatprofile.action_remote_unavailable")
		}
		urls := strings.Split(strings.TrimSuffix(string(result.Stdout), "\n"), "\n")
		if len(urls) != 1 || !l.Profile.allowedRemote(urls[0]) {
			return errors.New("seatprofile.action_remote_refused")
		}
		if tool == "gh" && args[0] == "api" && args[1] != "user" {
			parts := strings.Split(args[1], "/")
			if parts[1]+"/"+parts[2] != remoteRepository(urls[0]) {
				return errors.New("seatprofile.action_remote_refused")
			}
		}
	}
	return nil
}
```

### Source: `internal/seatprofile/action_arguments.go`

SHA-256: `edbef6ef5a4e6a9a0dce9c77188eb720203d1872c19a4c9f54d9507d1d49b533`. Full file, 202 original lines.

```go
package seatprofile

import (
	"errors"
	"regexp"
	"strings"
)

// Exact spellings only: Git accepts abbreviated long options, so unknown tokens
// must never reach its parser. Values are consumed before interpreting flags.
type argumentGrammar struct{ flags, values string }

func parseArguments(args []string, grammar argumentGrammar) ([]string, map[string]bool, error) {
	flags, values := map[string]bool{}, map[string]bool{}
	for _, key := range strings.Fields(grammar.flags) {
		flags[key] = true
	}
	for _, key := range strings.Fields(grammar.values) {
		values[key] = true
	}
	seen := map[string]bool{}
	var positional []string
	literal := false
	for i := 0; i < len(args); i++ {
		arg := args[i]
		if literal {
			positional = append(positional, arg)
			continue
		}
		if arg == "--" {
			literal = true
			continue
		}
		if !strings.HasPrefix(arg, "-") || arg == "-" {
			positional = append(positional, arg)
			continue
		}
		name, _, equal := strings.Cut(arg, "=")
		if flags[name] && !equal {
			seen[name] = true
			continue
		}
		if values[name] {
			seen[name] = true
			if !equal {
				i++
				if i == len(args) {
					return nil, nil, errors.New("seatprofile.tool_arguments_refused")
				}
			}
			continue
		}
		// Only a known one-letter value option may have an attached value. No clusters.
		if !strings.HasPrefix(arg, "--") && len(arg) > 2 && values[arg[:2]] {
			seen[arg[:2]] = true
			continue
		}
		return nil, nil, errors.New("seatprofile.tool_arguments_refused")
	}
	return positional, seen, nil
}

var gitGrammars = map[string]argumentGrammar{
	"status":       {flags: "--short -s --branch -b --porcelain --long -z --ignored", values: "--untracked-files --ignore-submodules"},
	"diff":         {flags: "--stat --numstat --shortstat --name-only --name-status --check --cached --staged --patch -p --raw --no-ext-diff --no-textconv --no-color --exit-code --quiet --binary", values: "--unified -U --diff-filter"},
	"show":         {flags: "--stat --name-only --name-status --patch -p --no-patch -s --no-ext-diff --no-textconv --no-color", values: "--format --pretty --unified -U"},
	"log":          {flags: "--oneline --graph --all --decorate --stat --name-only --name-status --patch -p --no-patch --no-ext-diff --no-textconv --no-color --reverse --first-parent", values: "--format --pretty --max-count -n --since --until --grep"},
	"rev-parse":    {flags: "--verify --short --show-toplevel --absolute-git-dir --git-common-dir --is-inside-work-tree --show-prefix --abbrev-ref --symbolic-full-name --quiet -q"},
	"ls-files":     {flags: "--stage -s --cached --modified --deleted --others --exclude-standard -z"},
	"ls-tree":      {flags: "-r -t -l -z --name-only --name-status --full-tree"},
	"cat-file":     {flags: "-p -t -s -e"},
	"check-ignore": {flags: "-v --verbose -n --non-matching -z"},
	"check-attr":   {flags: "--all -a --cached -z"},
	"for-each-ref": {values: "--format --sort --count"},
	"describe":     {flags: "--always --tags --all --long", values: "--match --exclude --abbrev"},
	"blame":        {flags: "--line-porcelain --porcelain --show-email -e -w", values: "-L"},
	"shortlog":     {flags: "-s -n -e --summary --numbered --email --all"},
	"add":          {flags: "--all -A --update -u --dry-run -n --verbose -v --intent-to-add -N --force -f"},
	"rm":           {flags: "--cached --dry-run -n --recursive -r --force -f --ignore-unmatch"},
	"mv":           {flags: "--dry-run -n --verbose -v --force -f -k"},
	"commit":       {flags: "--allow-empty --allow-empty-message --amend --reset-author --signoff -s --all -a --verbose -v --quiet -q --dry-run --no-edit", values: "--message -m --file -F"},
	"branch":       {flags: "--list --show-current -a --all"},
	"worktree":     {flags: "--porcelain -z --verbose -v"},
	"config":       {flags: "--get --get-all --get-regexp --list -l"},
	"var":          {},
	"fetch":        {flags: "--dry-run --prune --tags --no-tags"},
	"push":         {flags: "--set-upstream -u --dry-run --porcelain"},
}

var explicitRef = regexp.MustCompile(`^[A-Za-z0-9][A-Za-z0-9._/-]*$`)

func validateGitArguments(args []string) error {
	refuse := errors.New("seatprofile.tool_arguments_refused")
	grammar, ok := gitGrammars[args[0]]
	if !ok {
		return refuse
	}
	positional, seen, err := parseArguments(args[1:], grammar)
	if err != nil {
		return err
	}
	switch args[0] {
	case "commit":
		if seen["--amend"] && !seen["--reset-author"] {
			return refuse
		}
	case "branch":
		if len(positional) != 0 {
			return refuse
		}
	case "worktree":
		if len(positional) != 1 || positional[0] != "list" {
			return refuse
		}
	case "config":
		if len(seen) != 1 {
			return refuse
		}
		if seen["--list"] || seen["-l"] {
			if len(positional) != 0 {
				return refuse
			}
		} else if len(positional) != 1 {
			return refuse
		}
	case "var":
		if len(positional) != 1 || (positional[0] != "GIT_AUTHOR_IDENT" && positional[0] != "GIT_COMMITTER_IDENT") {
			return refuse
		}
	case "push", "fetch":
		if len(args) < 2 || args[1] != "origin" || len(positional) < 1 || positional[0] != "origin" {
			return refuse
		}
		if args[0] == "push" && len(positional) < 2 {
			return refuse
		}
		for _, ref := range positional[1:] {
			if !explicitRef.MatchString(ref) || strings.Contains(ref, "..") || strings.Contains(ref, "//") || strings.HasSuffix(ref, ".lock") {
				return refuse
			}
		}
	}
	return nil
}

var ghGrammars = map[string]argumentGrammar{
	"issue list": {values: "--state --label --assignee --author --search --limit --json --jq"},
	"issue view": {flags: "--comments", values: "--json --jq"},
	"pr list":    {values: "--state --base --head --label --author --assignee --search --limit --json --jq"},
	"pr view":    {flags: "--comments", values: "--json --jq"},
	"pr diff":    {flags: "--patch --name-only", values: "--color"},
	"pr checks":  {flags: "--required", values: "--json --jq"},
	"run list":   {flags: "--all", values: "--branch --commit --event --status --workflow --limit --json --jq"},
	"run view":   {flags: "--log --log-failed --exit-status", values: "--job --json --jq"},
}
var apiSegment = regexp.MustCompile(`^[A-Za-z0-9_.-]+$`)

func validateGHArguments(args []string) error {
	refuse := errors.New("seatprofile.tool_arguments_refused")
	if len(args) < 2 {
		return refuse
	}
	if args[0] == "api" {
		parts := strings.Split(args[1], "/")
		if args[1] != "user" && (len(parts) < 3 || parts[0] != "repos" || !safeRepositoryPath(parts[1]+"/"+parts[2])) {
			return refuse
		}
		for _, part := range parts {
			if !apiSegment.MatchString(part) || part == "." || part == ".." {
				return refuse
			}
		}
		positional, _, err := parseArguments(args[2:], argumentGrammar{flags: "--paginate --slurp --include --silent", values: "--jq"})
		if err != nil || len(positional) != 0 {
			return refuse
		}
		return nil
	}
	grammar, ok := ghGrammars[args[0]+" "+args[1]]
	if !ok {
		return refuse
	}
	positional, _, err := parseArguments(args[2:], grammar)
	if err != nil || len(positional) > 1 {
		return refuse
	}
	if args[1] == "list" && len(positional) != 0 {
		return refuse
	}
	// URLs and branch selectors can retarget commands. Only a numeric item id.
	for _, id := range positional {
		for _, char := range id {
			if char < '0' || char > '9' {
				return refuse
			}
		}
		if id == "" {
			return refuse
		}
	}
	return nil
}
```

### Source: `internal/seatprofile/action_test.go`

SHA-256: `2bce0949beededc2b343c0ae07820b6d579d9f6b27f039d77be6581a18530f49`. Full file, 101 original lines.

```go
package seatprofile

import (
	"context"
	"os"
	"path/filepath"
	"testing"
)

func TestActionArgumentsRefuseIdentityAndTransportEscapes(t *testing.T) {
	for _, args := range [][]string{
		{"-c", "credential.helper=foreign", "push", "origin"},
		{"-C", "/another/checkout", "status"},
		{"--config-env=user.name=FOREIGN", "status"},
		{"push", "https://github.com/owner/other"},
		{"push", "origin", "--receive-pack=foreign"},
		{"push", "origin", "--force"},
		{"push", "origin", ":main"},
		{"commit", "--author=Foreign"},
		{"commit", "-C", "foreign-commit"},
		{"commit", "-Cforeign-commit"},
		{"commit", "-cforeign-commit"},
		{"commit", "-aCforeign-commit"},
		{"commit", "--reuse-message=foreign-commit"},
		{"commit", "-Sforeign-key"},
		{"commit", "--amend"},
		{"commit", "--no-verify"},
		{"config", "--global", "user.name", "Foreign"},
		{"worktree", "add", "another"},
		{"branch", "-D", "other"},
		{"reset", "--hard"},
	} {
		if ValidateToolArguments("git", args) == nil {
			t.Errorf("accepted git escape %q", args)
		}
	}
	for _, args := range [][]string{{"auth", "token"}, {"api", "https://foreign.invalid"}, {"api", "user", "-HAuthorization: foreign"}, {"api", "user", "--hostname=foreign.invalid"}, {"pr", "checkout", "1"}} {
		if ValidateToolArguments("gh", args) == nil {
			t.Errorf("accepted gh escape %q", args)
		}
	}
	for _, args := range [][]string{{"status", "--short"}, {"push", "origin", "seat/test", "--set-upstream"}, {"fetch", "origin", "seat/test"}, {"commit", "-m", "Flat commit"}, {"var", "GIT_AUTHOR_IDENT"}, {"worktree", "list", "--porcelain"}} {
		if err := ValidateToolArguments("git", args); err != nil {
			t.Errorf("ordinary operation refused %q: %v", args, err)
		}
	}
}

func TestActionRechecksConfigBranchAndProfileAfterOrdinaryCommit(t *testing.T) {
	loaded, _ := fixture(t)
	p := loaded.Profile
	runner := ExecRunner{}
	ctx := context.Background()
	work := filepath.Join(p.Home, "work")
	if err := os.Mkdir(work, 0700); err != nil {
		t.Fatal(err)
	}
	git := func(args ...string) {
		t.Helper()
		if runner.Run(ctx, p.Git.Path, args, p.Environment(), work).Code != 0 {
			t.Fatalf("fixture git failed %q", args)
		}
	}
	git("init", "-b", "seat/test")
	git("commit", "--allow-empty", "-m", "Initial")
	git("remote", "add", "origin", "https://github.com/fixture/original.git")
	expected, err := p.CaptureWorkspace(ctx, runner, Workspace{Path: work, Branch: "seat/test"}, true)
	if err != nil {
		t.Fatal(err)
	}
	git("commit", "--allow-empty", "-m", "Ordinary work")
	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"status"}); err != nil {
		t.Fatal("normal commit broke assignment", err)
	}
	git("config", "core.sshCommand", "foreign")
	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"push", "origin", "seat/test"}); err == nil || err.Error() != "seatprofile.git_auth_override_refused" {
		t.Fatal("late authentication override accepted", err)
	}
	git("config", "--unset", "core.sshCommand")
	git("checkout", "-b", "seat/wrong")
	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"status"}); err == nil {
		t.Fatal("late branch switch accepted")
	}
	git("checkout", "seat/test")
	git("remote", "set-url", "origin", "https://github.com/fixture/changed.git")
	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"push", "origin", "seat/test"}); err == nil {
		t.Fatal("remote routing drift accepted")
	}
	git("remote", "remove", "origin")
	git("config", "commit.gpgSign", "true")
	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"commit", "-m", "Signed"}); err == nil {
		t.Fatal("unapproved signing policy accepted")
	}
	git("config", "--unset", "commit.gpgSign")
	if err := os.WriteFile(p.GHFiles[0].Path, []byte("changed store"), 0600); err != nil {
		t.Fatal(err)
	}
	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"status"}); err == nil {
		t.Fatal("late profile-store drift accepted")
	}
}
```

### Source: `internal/seatprofile/action_workspace.go`

SHA-256: `926c6d32b1f98ed7810cb2a174ad2bec818fc342b80524d8850330d5b12570e8`. Full file, 92 original lines.

```go
package seatprofile

import (
	"context"
	"errors"
	"net/url"
	"os"
	"path/filepath"
	"strings"
)

func (p Profile) gitConfigScopes(ctx context.Context, runner Runner, cwd string) ([]string, error) {
	r := runner.Run(ctx, p.Git.Path, []string{"config", "--local", "--no-includes", "--bool", "--get", "extensions.worktreeConfig"}, p.Environment(), cwd)
	if r.Code == 1 {
		return []string{"--local"}, nil
	}
	if r.Code != 0 {
		return nil, errors.New("seatprofile.workspace_query_failed")
	}
	switch strings.TrimSpace(string(r.Stdout)) {
	case "true":
		return []string{"--local", "--worktree"}, nil
	case "false":
		return []string{"--local"}, nil
	default:
		return nil, errors.New("seatprofile.workspace_query_failed")
	}
}

// Resolve Git from the actual caller directory, then pin that directory without
// changing relative path semantics. A nested repo/submodule is another assignment.
func (p Profile) OpenActionDirectory(ctx context.Context, runner Runner, expected WorkspaceSnapshot, cwd string) (*os.File, error) {
	refuse := errors.New("seatprofile.action_directory_unassigned")
	relative, err := filepath.Rel(expected.Worktree.Path, cwd)
	if err != nil || relative == ".." || strings.HasPrefix(relative, ".."+string(filepath.Separator)) {
		return nil, refuse
	}
	root, err := expected.OpenDirectory()
	if err != nil {
		return nil, err
	}
	root.Close()
	identity, err := directoryIdentity(cwd)
	if err != nil {
		return nil, err
	}
	for _, q := range []struct {
		arg  string
		want DirectoryIdentity
	}{
		{"--show-toplevel", expected.Worktree}, {"--git-common-dir", expected.Repository}, {"--absolute-git-dir", expected.Registration},
	} {
		result := runner.Run(ctx, p.Git.Path, []string{"rev-parse", q.arg}, p.Environment(), cwd)
		if result.Code != 0 {
			return nil, refuse
		}
		path := strings.TrimSuffix(string(result.Stdout), "\n")
		if !filepath.IsAbs(path) {
			path = filepath.Join(cwd, path)
		}
		got, err := directoryIdentity(path)
		if err != nil || got != q.want {
			return nil, refuse
		}
	}
	// OpenDirectory also verifies the expected repository and registration identities.
	view := expected
	view.Worktree = identity
	return view.OpenDirectory()
}

func remoteRepository(remote string) string {
	if strings.HasPrefix(remote, "git@") {
		_, remote, _ = strings.Cut(remote, ":")
	} else {
		u, err := url.Parse(remote)
		if err != nil {
			return ""
		}
		remote = strings.TrimPrefix(u.Path, "/")
	}
	return strings.TrimSuffix(remote, ".git")
}

func (p Profile) ActionRepository(ctx context.Context, runner Runner, cwd string) (string, error) {
	r := runner.Run(ctx, p.Git.Path, []string{"remote", "get-url", "--all", "origin"}, p.Environment(), cwd)
	remote := strings.TrimSuffix(string(r.Stdout), "\n")
	if r.Code != 0 || !p.allowedRemote(remote) {
		return "", errors.New("seatprofile.action_remote_refused")
	}
	return remoteRepository(remote), nil
}
```

### Source: `internal/seatprofile/fetch_arguments.go`

SHA-256: `ba6e630479da5058339e15a319aa26b3ed9dd34f46bc476eb819b0d82a70553e`. Full file, 15 original lines.

```go
package seatprofile

import "errors"

// BoundFetchArguments keeps even Git's default on-demand fetch recursion from
// contacting a submodule remote that was not covered by the origin audit.
func BoundFetchArguments(args []string) ([]string, error) {
	if err := ValidateToolArguments("git", args); err != nil {
		return nil, err
	}
	if args[0] != "fetch" {
		return nil, errors.New("seatprofile.tool_arguments_refused")
	}
	return append([]string{"fetch", "--no-recurse-submodules"}, args[1:]...), nil
}
```

### Source: `internal/seatprofile/profile.go`

SHA-256: `1aa0160cbde4083951717597cbe7a1d2bcd5f87da4a2354d4542d572d6b39b51`. Full file, 387 original lines.

```go
// Package seatprofile verifies host-owned credential references and constructs
// process-local Git identity. Authentication evidence grants no actor authority.
package seatprofile

import (
	"bytes"
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"syscall"
	"time"
)

const Schema = "zeo.seat-profile/v1"

// ValidatePrivateDirectory is shared by host activation stores. It never creates
// or chmods an existing directory to make a failed ownership check pass.
func ValidatePrivateDirectory(path string) error {
	return validatePath(path, true, true, false)
}

var digestPattern = regexp.MustCompile(`^[0-9a-f]{64}$`)
var namePattern = regexp.MustCompile(`^[a-zA-Z0-9][a-zA-Z0-9_-]{0,63}$`)

// FileReference contains host-local paths only. Never serialize a Profile into
// corpus documents, prompts, verification receipts or diagnostic errors.
type FileReference struct {
	Path   string `json:"path"`
	SHA256 string `json:"sha256"`
}

type Profile struct {
	Schema        string          `json:"schema"`
	ID            string          `json:"id"`
	Seat          string          `json:"seat"`
	Enabled       bool            `json:"enabled"`
	Account       string          `json:"account"`
	AccountID     int64           `json:"account_id"`
	Home          string          `json:"home"`
	GHDirectory   string          `json:"gh_directory"`
	GHFiles       []FileReference `json:"gh_files"`
	GH            FileReference   `json:"gh"`
	Git           FileReference   `json:"git"`
	SSH           FileReference   `json:"ssh"`
	SSHKey        FileReference   `json:"ssh_key"`
	KnownHosts    FileReference   `json:"known_hosts"`
	SSHRemoteHost string          `json:"ssh_remote_host"`
	AuthorName    string          `json:"author_name"`
	AuthorEmail   string          `json:"author_email"`
	MaximumAge    int64           `json:"maximum_age_seconds"`
}

type Loaded struct {
	Profile Profile
	Digest  string
}

// Load returns only bounded error codes, never paths, file contents or subprocess
// output. Digests pin executable and provider-owned configuration bytes at use.
func Load(path string) (Loaded, error) {
	data, err := privateRead(path, true, false)
	if err != nil {
		return Loaded{}, errors.New("seatprofile.manifest_unsafe")
	}
	var p Profile
	decoder := json.NewDecoder(bytes.NewReader(data))
	decoder.DisallowUnknownFields()
	if err := decoder.Decode(&p); err != nil {
		return Loaded{}, errors.New("seatprofile.manifest_invalid")
	}
	if err := decoder.Decode(new(any)); err != io.EOF {
		return Loaded{}, errors.New("seatprofile.manifest_invalid")
	}
	if err := p.Validate(); err != nil {
		return Loaded{}, err
	}
	return Loaded{Profile: p, Digest: digest(data)}, nil
}

func (p Profile) Validate() error {
	if p.Schema != Schema || !namePattern.MatchString(p.ID) || !namePattern.MatchString(p.Seat) {
		return errors.New("seatprofile.identity_invalid")
	}
	if !p.Enabled {
		return errors.New("seatprofile.disabled")
	}
	if !namePattern.MatchString(p.Account) || p.AccountID < 1 || p.MaximumAge < 1 || p.MaximumAge > 300 || !singleLine(p.AuthorName) || !singleLine(p.AuthorEmail) || !strings.Contains(p.AuthorEmail, "@") || !namePattern.MatchString(p.SSHRemoteHost) {
		return errors.New("seatprofile.policy_invalid")
	}
	// The canonical GitHub hostname contains dots; SSHRemoteHost is an optional
	// host alias used in existing Git remotes, not a network destination.
	if err := validatePath(p.Home, true, false, false); err != nil {
		return errors.New("seatprofile.home_unsafe")
	}
	if err := validatePath(p.GHDirectory, true, true, false); err != nil {
		return errors.New("seatprofile.provider_store_unsafe")
	}
	if len(p.GHFiles) != 2 {
		return errors.New("seatprofile.provider_store_unpinned")
	}
	wanted := map[string]bool{"hosts.yml": true, "config.yml": true}
	for _, ref := range p.GHFiles {
		if filepath.Dir(ref.Path) != p.GHDirectory || !wanted[filepath.Base(ref.Path)] {
			return errors.New("seatprofile.provider_store_unpinned")
		}
		delete(wanted, filepath.Base(ref.Path))
		if err := checkReference(ref, true, false); err != nil {
			return errors.New("seatprofile.provider_store_changed")
		}
	}
	for _, ref := range []FileReference{p.GH, p.Git, p.SSH} {
		if err := checkReference(ref, false, true); err != nil {
			return errors.New("seatprofile.executable_changed")
		}
	}
	if err := checkReference(p.SSHKey, true, false); err != nil {
		return errors.New("seatprofile.ssh_key_changed")
	}
	if err := checkReference(p.KnownHosts, false, false); err != nil {
		return errors.New("seatprofile.known_hosts_changed")
	}
	for _, path := range []string{p.SSHKey.Path, p.KnownHosts.Path} {
		// OpenSSH expands tokens and parses option values after argv handling.
		// Refuse paths whose interpretation could differ from the pinned file.
		if strings.ContainsAny(path, "%$\"'\\ \t\r\n") {
			return errors.New("seatprofile.ssh_path_syntax_unsupported")
		}
	}
	return nil
}

func (p Profile) Environment() []string {
	// Deliberately do not copy os.Environ: tokens, askpass, SSH agents, dynamic
	// loaders, shell startup files and GIT_CONFIG_* cannot cross this boundary.
	values := map[string]string{
		"HOME": p.Home, "PATH": "/usr/bin:/bin", "LANG": "en_US.UTF-8",
		"GH_CONFIG_DIR": p.GHDirectory, "GH_HOST": "github.com", "GH_PROMPT_DISABLED": "1",
		"GIT_CONFIG_NOSYSTEM": "1", "GIT_CONFIG_SYSTEM": "/dev/null", "GIT_CONFIG_GLOBAL": "/dev/null",
		"GIT_TERMINAL_PROMPT": "0", "GIT_SSH_VARIANT": "ssh", "GIT_ALLOW_PROTOCOL": "file:https:ssh",
		"GIT_AUTHOR_NAME": p.AuthorName, "GIT_COMMITTER_NAME": p.AuthorName,
		"GIT_AUTHOR_EMAIL": p.AuthorEmail, "GIT_COMMITTER_EMAIL": p.AuthorEmail,
	}
	values["GIT_SSH_COMMAND"] = shellJoin(append([]string{p.SSH.Path}, p.sshOptions()...))
	pairs := [][2]string{
		{"user.name", p.AuthorName}, {"user.email", p.AuthorEmail},
		{"credential.helper", ""}, {"credential.https://github.com.helper", "!" + shellJoin([]string{p.GH.Path, "auth", "git-credential"})},
		{"credential.interactive", "false"}, {"http.extraHeader", ""},
		{"http.followRedirects", "false"}, {"http.sslVerify", "true"},
		{"core.fsmonitor", "false"},
	}
	values["GIT_CONFIG_COUNT"] = strconv.Itoa(len(pairs))
	for n, pair := range pairs {
		values["GIT_CONFIG_KEY_"+strconv.Itoa(n)] = pair[0]
		values["GIT_CONFIG_VALUE_"+strconv.Itoa(n)] = pair[1]
	}
	keys := make([]string, 0, len(values))
	for key := range values {
		keys = append(keys, key)
	}
	sort.Strings(keys)
	env := make([]string, 0, len(keys))
	for _, key := range keys {
		env = append(env, key+"="+values[key])
	}
	return env
}

func (p Profile) sshOptions() []string {
	return []string{"-F", "/dev/null", "-i", p.SSHKey.Path,
		"-o", "HostName=github.com", "-o", "User=git", "-o", "IdentitiesOnly=yes",
		"-o", "IdentityAgent=none", "-o", "BatchMode=yes", "-o", "ConnectTimeout=10",
		"-o", "IgnoreUnknown=UseKeychain", "-o", "UseKeychain=yes",
		"-o", "StrictHostKeyChecking=yes", "-o", "UserKnownHostsFile=" + p.KnownHosts.Path,
		"-o", "GlobalKnownHostsFile=/dev/null"}
}

type Result struct {
	Stdout []byte
	Stderr []byte
	Code   int
}

type Runner interface {
	Run(context.Context, string, []string, []string, string) Result
}

type ExecRunner struct{}

func (ExecRunner) Run(ctx context.Context, path string, args, env []string, cwd string) Result {
	command := exec.CommandContext(ctx, path, args...)
	command.Env, command.Dir = env, cwd
	var stdout, stderr bytes.Buffer
	command.Stdout, command.Stderr = &stdout, &stderr
	err := command.Run()
	code := 0
	if err != nil {
		code = -1
		var exit *exec.ExitError
		if errors.As(err, &exit) {
			code = exit.ExitCode()
		}
	}
	return Result{Stdout: stdout.Bytes(), Stderr: stderr.Bytes(), Code: code}
}

type Verification struct {
	Schema        string    `json:"schema"`
	ProfileID     string    `json:"profile_id"`
	ProfileDigest string    `json:"profile_digest"`
	Seat          string    `json:"seat"`
	Account       string    `json:"account"`
	AccountID     int64     `json:"account_id"`
	ObservedAt    time.Time `json:"observed_at"`
	ExpiresAt     time.Time `json:"expires_at"`
	API           string    `json:"api"`
	SSH           string    `json:"ssh"`
	HTTPS         string    `json:"https"`
	Authorship    string    `json:"authorship"`
	Authority     string    `json:"authority"`
}

func (l Loaded) Verify(ctx context.Context, runner Runner, now time.Time) (Verification, error) {
	p := l.Profile
	if err := p.Validate(); err != nil {
		return Verification{}, err
	}
	if runner == nil || now.IsZero() || !digestPattern.MatchString(l.Digest) {
		return Verification{}, errors.New("seatprofile.verifier_invalid")
	}
	env := p.Environment()
	api := runner.Run(ctx, p.GH.Path, []string{"api", "--hostname", "github.com", "user"}, env, p.Home)
	if api.Code != 0 {
		return Verification{}, errors.New("seatprofile.api_unavailable")
	}
	var user struct {
		Login string `json:"login"`
		ID    int64  `json:"id"`
	}
	if json.Unmarshal(api.Stdout, &user) != nil || user.Login != p.Account || user.ID != p.AccountID {
		return Verification{}, errors.New("seatprofile.api_identity_mismatch")
	}
	ssh := runner.Run(ctx, p.SSH.Path, append(p.sshOptions(), "-T", "git@github.com"), env, p.Home)
	greeting := string(ssh.Stdout) + string(ssh.Stderr)
	if ssh.Code != 1 || !strings.Contains(greeting, "Hi "+p.Account+"! You've successfully authenticated, but GitHub does not provide shell access.") {
		return Verification{}, errors.New("seatprofile.ssh_identity_unverified")
	}
	// Detect configuration/executable changes during the observations too.
	if err := p.Validate(); err != nil {
		return Verification{}, err
	}
	return Verification{
		Schema: "zeo.seat-profile-verification/v1", ProfileID: p.ID, ProfileDigest: l.Digest,
		Seat: p.Seat, Account: user.Login, AccountID: user.ID, ObservedAt: now.UTC(),
		ExpiresAt: now.UTC().Add(time.Duration(p.MaximumAge) * time.Second),
		API:       "AUTHENTICATED", SSH: "AUTHENTICATED", HTTPS: "UNVERIFIED",
		Authorship: "CONFIGURED_UNVERIFIED", Authority: "NONE",
	}, nil
}

func checkReference(ref FileReference, private, executable bool) error {
	if !digestPattern.MatchString(ref.SHA256) {
		return errors.New("seatprofile.digest_invalid")
	}
	if err := validatePath(ref.Path, false, private, executable); err != nil {
		return errors.New("seatprofile.reference_unsafe")
	}
	before, err := os.Lstat(ref.Path)
	if err != nil {
		return errors.New("seatprofile.reference_unavailable")
	}
	file, err := os.Open(ref.Path)
	if err != nil {
		return errors.New("seatprofile.reference_unavailable")
	}
	defer file.Close()
	opened, err := file.Stat()
	if err != nil || !os.SameFile(before, opened) {
		return errors.New("seatprofile.reference_changed")
	}
	hasher := sha256.New()
	n, err := io.Copy(hasher, io.LimitReader(file, 1024*1024*1024+1))
	if err != nil || n > 1024*1024*1024 || hex.EncodeToString(hasher.Sum(nil)) != ref.SHA256 {
		return errors.New("seatprofile.reference_changed")
	}
	after, err := os.Lstat(ref.Path)
	if err != nil || !os.SameFile(before, after) || before.Size() != after.Size() || !before.ModTime().Equal(after.ModTime()) || before.Mode() != after.Mode() {
		return errors.New("seatprofile.reference_changed")
	}
	return nil
}

func ValidateExecutable(ref FileReference) error { return checkReference(ref, false, true) }

// ReadPrivateDocument is for host manifests only. Callers must decode a bounded,
// strict schema and must never log these bytes or a decoder's raw error context.
func ReadPrivateDocument(path string) ([]byte, error) {
	data, err := privateRead(path, true, false)
	if err != nil || len(data) > 1024*1024 {
		return nil, errors.New("seatprofile.document_unavailable")
	}
	return data, nil
}

func privateRead(path string, private, executable bool) ([]byte, error) {
	if err := validatePath(path, false, private, executable); err != nil {
		return nil, err
	}
	before, err := os.Lstat(path)
	if err != nil {
		return nil, errors.New("seatprofile.file_unavailable")
	}
	file, err := os.Open(path)
	if err != nil {
		return nil, errors.New("seatprofile.file_unavailable")
	}
	defer file.Close()
	opened, err := file.Stat()
	if err != nil || !os.SameFile(before, opened) {
		return nil, errors.New("seatprofile.file_changed")
	}
	data, err := io.ReadAll(io.LimitReader(file, 256*1024*1024+1))
	if err != nil || len(data) > 256*1024*1024 {
		return nil, errors.New("seatprofile.file_read_failed")
	}
	after, err := os.Lstat(path)
	if err != nil || !os.SameFile(before, after) || before.Size() != after.Size() || !before.ModTime().Equal(after.ModTime()) {
		return nil, errors.New("seatprofile.file_changed")
	}
	return data, nil
}

func validatePath(path string, directory, private, executable bool) error {
	if !filepath.IsAbs(path) || filepath.Clean(path) != path {
		return errors.New("seatprofile.path_invalid")
	}
	for current := path; ; current = filepath.Dir(current) {
		info, err := os.Lstat(current)
		if err != nil || info.Mode()&os.ModeSymlink != 0 {
			return errors.New("seatprofile.path_unsafe")
		}
		stat, ok := info.Sys().(*syscall.Stat_t)
		if !ok || (stat.Uid != 0 && int(stat.Uid) != os.Getuid()) {
			return errors.New("seatprofile.owner_unsafe")
		}
		if info.Mode().Perm()&0o022 != 0 && !(info.IsDir() && info.Mode()&os.ModeSticky != 0 && stat.Uid == 0) {
			return errors.New("seatprofile.permissions_unsafe")
		}
		if current == path {
			if info.IsDir() != directory || (!directory && !info.Mode().IsRegular()) || (private && (int(stat.Uid) != os.Getuid() || info.Mode().Perm()&0o077 != 0)) || (executable && info.Mode().Perm()&0o111 == 0) {
				return errors.New("seatprofile.file_type_or_mode_unsafe")
			}
		} else if !info.IsDir() {
			return errors.New("seatprofile.ancestor_invalid")
		}
		if current == filepath.Dir(current) {
			break
		}
	}
	return nil
}

func singleLine(value string) bool {
	return value != "" && strings.TrimSpace(value) == value && !strings.ContainsFunc(value, func(r rune) bool { return r < 32 || r == 127 })
}

func digest(data []byte) string {
	value := sha256.Sum256(data)
	return hex.EncodeToString(value[:])
}

func shellJoin(args []string) string {
	quoted := make([]string, len(args))
	for n, arg := range args {
		quoted[n] = "'" + strings.ReplaceAll(arg, "'", "'\\''") + "'"
	}
	return strings.Join(quoted, " ")
}
```

### Source: `internal/seatprofile/profile_test.go`

SHA-256: `4a0cc31c3545f011bd9a9dbcc55370e6acf7491862684f3ba6b87d144c55bd4f`. Full file, 233 original lines.

```go
package seatprofile

import (
	"context"
	"encoding/json"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"
	"time"
)

func fixture(t *testing.T) (Loaded, string) {
	t.Helper()
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	if err := os.Chmod(root, 0o700); err != nil {
		t.Fatal(err)
	}
	file := func(name, body string, mode os.FileMode) FileReference {
		path := filepath.Join(root, name)
		if err := os.WriteFile(path, []byte(body), mode); err != nil {
			t.Fatal(err)
		}
		if err := os.Chmod(path, mode); err != nil {
			t.Fatal(err)
		}
		return FileReference{Path: path, SHA256: digest([]byte(body))}
	}
	git, err := exec.LookPath("git")
	if err != nil {
		t.Fatal(err)
	}
	// Prefer the system installation: a package-manager prefix may deliberately
	// have group-writable ancestors and is correctly refused by production policy.
	if _, err := os.Stat("/usr/bin/git"); err == nil {
		git = "/usr/bin/git"
	}
	git, err = filepath.EvalSymlinks(git)
	if err != nil {
		t.Fatal(err)
	}
	gitBytes, err := os.ReadFile(git)
	if err != nil {
		t.Fatal(err)
	}
	p := Profile{
		Schema: Schema, ID: "review-profile", Seat: "review", Enabled: true,
		Account: "expected-account", AccountID: 42, Home: root, GHDirectory: root,
		GHFiles: []FileReference{file("hosts.yml", "fixture-provider-store", 0o600), file("config.yml", "fixture-provider-config", 0o600)},
		GH:      file("gh", "#!/bin/sh\nexit 0\n", 0o700), SSH: file("ssh", "#!/bin/sh\nexit 0\n", 0o700),
		Git: FileReference{Path: git, SHA256: digest(gitBytes)}, SSHKey: file("key", "fixture-key-reference", 0o600),
		KnownHosts: file("known_hosts", "fixture-known-host", 0o600), SSHRemoteHost: "github-review",
		AuthorName: "Expected Author", AuthorEmail: "42+expected-account@users.noreply.github.com", MaximumAge: 30,
	}
	data, err := json.Marshal(p)
	if err != nil {
		t.Fatal(err)
	}
	manifest := file("profile.json", string(data), 0o600)
	loaded, err := Load(manifest.Path)
	if err != nil {
		t.Fatal(err)
	}
	return loaded, manifest.Path
}

func TestEnvironmentDropsInheritedIdentityAndShellControls(t *testing.T) {
	l, _ := fixture(t)
	for _, key := range []string{"GH_TOKEN", "GITHUB_TOKEN", "SSH_AUTH_SOCK", "GIT_CONFIG_PARAMETERS", "GIT_CONFIG_COUNT", "GIT_ASKPASS", "SSH_ASKPASS", "BASH_ENV", "ZDOTDIR", "DYLD_INSERT_LIBRARIES", "HTTPS_PROXY"} {
		t.Setenv(key, "foreign-secret")
	}
	env := strings.Join(l.Profile.Environment(), "\n")
	if strings.Contains(env, "foreign-secret") {
		t.Fatal("ambient identity leaked")
	}
	for _, pair := range []string{"GH_PROMPT_DISABLED=1", "GIT_CONFIG_GLOBAL=/dev/null", "GIT_AUTHOR_NAME=Expected Author", "GIT_COMMITTER_EMAIL=42+expected-account@users.noreply.github.com", "IdentityAgent=none"} {
		if !strings.Contains(env, pair) {
			t.Fatalf("missing explicit policy: %s", pair)
		}
	}
}

type verifyRunner struct {
	login string
	id    int
	code  int
	calls int
}

func (r *verifyRunner) Run(_ context.Context, _ string, args, env []string, _ string) Result {
	r.calls++
	if strings.Contains(strings.Join(env, "\n"), "foreign-secret") {
		panic("ambient secret reached child")
	}
	if args[0] == "api" {
		data, _ := json.Marshal(map[string]any{"login": r.login, "id": r.id})
		return Result{Stdout: data, Stderr: []byte("foreign-secret"), Code: r.code}
	}
	return Result{Stderr: []byte("Hi expected-account! You've successfully authenticated, but GitHub does not provide shell access.\n"), Code: 1}
}

func TestVerificationDoesNotOverclaimTransportsOrAuthority(t *testing.T) {
	l, _ := fixture(t)
	now := time.Now().UTC()
	r := &verifyRunner{login: "expected-account", id: 42}
	v, err := l.Verify(context.Background(), r, now)
	if err != nil {
		t.Fatal(err)
	}
	if r.calls != 2 || v.API != "AUTHENTICATED" || v.SSH != "AUTHENTICATED" || v.HTTPS != "UNVERIFIED" || v.Authorship != "CONFIGURED_UNVERIFIED" || v.Authority != "NONE" || !v.ExpiresAt.Equal(now.Add(30*time.Second)) {
		t.Fatalf("incorrect evidence: %+v", v)
	}
	data, _ := json.Marshal(v)
	if strings.Contains(string(data), l.Profile.Home) || strings.Contains(string(data), "foreign-secret") {
		t.Fatal("private reference or secret in receipt")
	}
}

func TestFailedAuthenticationDoesNotRetryOrExposeOutput(t *testing.T) {
	for _, r := range []*verifyRunner{{login: "other-account", id: 42}, {login: "expected-account", id: 43}, {code: 1}} {
		l, _ := fixture(t)
		_, err := l.Verify(context.Background(), r, time.Now().UTC())
		if err == nil || strings.Contains(err.Error(), "foreign-secret") || r.calls != 1 {
			t.Fatalf("failure was retried or leaked: %v calls=%d", err, r.calls)
		}
	}
}

func TestProfileDriftAndUnsafeFilesystemRefuse(t *testing.T) {
	for _, test := range []string{"disabled", "manifest-mode", "provider-mode", "provider-content", "executable-content", "symlink", "ancestor-mode"} {
		t.Run(test, func(t *testing.T) {
			l, path := fixture(t)
			switch test {
			case "disabled":
				l.Profile.Enabled = false
				if err := l.Profile.Validate(); err == nil {
					t.Fatal("disabled profile admitted")
				}
				return
			case "manifest-mode":
				if err := os.Chmod(path, 0o644); err != nil {
					t.Fatal(err)
				}
			case "provider-mode":
				if err := os.Chmod(l.Profile.GHFiles[0].Path, 0o644); err != nil {
					t.Fatal(err)
				}
			case "provider-content":
				if err := os.WriteFile(l.Profile.GHFiles[0].Path, []byte("changed"), 0o600); err != nil {
					t.Fatal(err)
				}
			case "executable-content":
				if err := os.WriteFile(l.Profile.GH.Path, []byte("changed"), 0o700); err != nil {
					t.Fatal(err)
				}
			case "symlink":
				link := filepath.Join(l.Profile.Home, "linked-profile.json")
				if err := os.Symlink(path, link); err != nil {
					t.Fatal(err)
				}
				path = link
			case "ancestor-mode":
				if err := os.Chmod(l.Profile.Home, 0o777); err != nil {
					t.Fatal(err)
				}
			}
			if _, err := Load(path); err == nil {
				t.Fatal("unsafe or changed profile admitted")
			}
		})
	}
}

func TestWorkspaceVerifiesRealGitAndRejectsOverrides(t *testing.T) {
	l, _ := fixture(t)
	root := filepath.Join(l.Profile.Home, "worktree")
	if err := os.Mkdir(root, 0o700); err != nil {
		t.Fatal(err)
	}
	runner := ExecRunner{}
	git := func(args ...string) {
		t.Helper()
		if result := runner.Run(context.Background(), l.Profile.Git.Path, args, l.Profile.Environment(), root); result.Code != 0 {
			t.Fatalf("fixture git failed: %v", args)
		}
	}
	git("init", "-b", "principal/review")
	git("commit", "--allow-empty", "-m", "Initial fixture")
	git("remote", "add", "origin", "https://github.com/example/review.git")
	w := Workspace{Path: root, Branch: "principal/review"}
	if err := l.Profile.VerifyWorkspace(context.Background(), runner, w, true); err != nil {
		t.Fatal(err)
	}
	git("config", "url.https://github.com/.insteadOf", "https://elsewhere/")
	if err := l.Profile.VerifyWorkspace(context.Background(), runner, w, true); err == nil || err.Error() != "seatprofile.git_auth_override_refused" {
		t.Fatalf("rewrite not refused: %v", err)
	}
	git("config", "--unset", "url.https://github.com/.insteadOf")
	w.Branch = "principal/other"
	if err := l.Profile.VerifyWorkspace(context.Background(), runner, w, true); err == nil {
		t.Fatal("wrong branch accepted")
	}
	w.Branch = "principal/review"
	if err := os.WriteFile(filepath.Join(root, "unsaved"), []byte("work"), 0o600); err != nil {
		t.Fatal(err)
	}
	if err := l.Profile.VerifyWorkspace(context.Background(), runner, w, true); err == nil {
		t.Fatal("dirty launch accepted")
	}
}

func TestRemoteAndConfigurationRefusals(t *testing.T) {
	p := Profile{SSHRemoteHost: "github-review"}
	for _, value := range []string{"https://github.com/example/repo.git", "git@github-review:example/repo.git", "ssh://git@github.com/example/repo"} {
		if !p.allowedRemote(value) {
			t.Fatalf("valid remote refused: %s", value)
		}
	}
	for _, value := range []string{"https://token@github.com/example/repo", "https://github.com/../repo", "https://github.com/example/repo?token=secret", "https://github.com/example/%72epo", "https://evil.example/example/repo", "ext::run", "file:///tmp/repo", "git@evil.example:example/repo", "ssh://git:password@github.com/example/repo"} {
		if p.allowedRemote(value) {
			t.Fatalf("unsafe remote admitted: %s", value)
		}
	}
	for _, key := range []string{"include.path", "includeIf.gitdir:/work.path", "http.https://github.com/.extraheader", "credential.helper", "core.askpass", "core.sshcommand", "protocol.ext.allow"} {
		if p.validateGitConfig(key+"\nforeign-secret\x00") == nil {
			t.Fatalf("unsafe config admitted: %s", key)
		}
	}
}
```

### Source: `internal/seatprofile/push_assignment.go`

SHA-256: `b5f1883f259fbb8315462b6d1fd47067b55b86e98493b0f2d91b836f7061f610`. Full file, 39 original lines.

```go
package seatprofile

import "errors"

// BoundPushArguments names both ends explicitly. Even HEAD or a branch name
// shared with a tag must not inherit Git's destination/ref disambiguation policy.
func BoundPushArguments(branch string, args []string) ([]string, error) {
	if err := ValidateToolArguments("git", args); err != nil {
		return nil, err
	}
	refuse := errors.New("seatprofile.push_branch_unassigned")
	if args[0] != "push" || branch == "" || branch == "main" || branch == "master" {
		return nil, refuse
	}
	if ValidateToolArguments("git", []string{"push", "origin", branch}) != nil {
		return nil, refuse
	}
	positional, flags, err := parseArguments(args[1:], gitGrammars["push"])
	if err != nil {
		return nil, err
	}
	for _, ref := range positional[1:] {
		if ref != branch && ref != "HEAD" && ref != "refs/heads/"+branch {
			return nil, refuse
		}
	}
	// An explicit refspec does not disable push.followTags from Git config.
	result := []string{"push", "--no-follow-tags", "--no-recurse-submodules", "origin"}
	if flags["--set-upstream"] || flags["-u"] {
		result = append(result, "--set-upstream")
	}
	for _, flag := range []string{"--dry-run", "--porcelain"} {
		if flags[flag] {
			result = append(result, flag)
		}
	}
	full := "refs/heads/" + branch
	return append(result, full+":"+full), nil
}
```

### Source: `internal/seatprofile/push_assignment_test.go`

SHA-256: `10e3e864230a8a9112e38ae7a07d4bf4756717287f004406a748ddec281c803e`. Full file, 109 original lines.

```go
package seatprofile

import (
	"context"
	"os"
	"path/filepath"
	"reflect"
	"strings"
	"testing"
)

func TestPushBindsSourceAndDestinationToAssignment(t *testing.T) {
	for _, ref := range []string{"main", "master", "v9", "seat/other", "refs/tags/seat/test"} {
		if _, err := BoundPushArguments("seat/test", []string{"push", "origin", ref}); err == nil {
			t.Fatalf("unassigned ref accepted: %s", ref)
		}
	}
	for _, ref := range []string{"seat/test", "HEAD", "refs/heads/seat/test"} {
		got, err := BoundPushArguments("seat/test", []string{"push", "origin", "--", ref})
		want := []string{"push", "--no-follow-tags", "--no-recurse-submodules", "origin", "refs/heads/seat/test:refs/heads/seat/test"}
		if err != nil || !reflect.DeepEqual(got, want) {
			t.Fatalf("unsafe normalization: %v %v", got, err)
		}
	}
	l, _ := fixture(t)
	p := l.Profile
	ctx := context.Background()
	r := ExecRunner{}
	work := filepath.Join(p.Home, "work")
	bare := filepath.Join(p.Home, "remote")
	os.Mkdir(work, 0700)
	git := func(dir string, args ...string) string {
		t.Helper()
		x := r.Run(ctx, p.Git.Path, args, p.Environment(), dir)
		if x.Code != 0 {
			t.Fatalf("fixture git %q failed: %s", args, x.Stderr)
		}
		return strings.TrimSpace(string(x.Stdout))
	}
	git(work, "init", "-b", "main")
	git(work, "commit", "--allow-empty", "-m", "Main fixture")
	git(work, "init", "--bare", bare)
	git(work, "remote", "add", "origin", bare)
	git(work, "push", "origin", "main")
	mainBefore := git(bare, "rev-parse", "refs/heads/main")
	git(work, "checkout", "-b", "seat/test")
	git(work, "commit", "--allow-empty", "-m", "Seat fixture")
	git(work, "tag", "seat/test")
	git(work, "tag", "-a", "v9", "-m", "Reachable annotated tag")
	git(work, "config", "push.followTags", "true")
	git(work, "config", "branch.seat/test.remote", "origin")
	git(work, "config", "branch.seat/test.merge", "refs/heads/main")
	args, err := BoundPushArguments("seat/test", []string{"push", "origin", "HEAD"})
	if err != nil {
		t.Fatal(err)
	}
	git(work, args...)
	if git(bare, "rev-parse", "refs/heads/main") != mainBefore {
		t.Fatal("HEAD push changed upstream main")
	}
	if git(bare, "rev-parse", "refs/heads/seat/test") != git(work, "rev-parse", "HEAD") {
		t.Fatal("assigned branch was not pushed")
	}
	if x := r.Run(ctx, p.Git.Path, []string{"show-ref", "--verify", "refs/tags/seat/test"}, p.Environment(), bare); x.Code == 0 {
		t.Fatal("ambiguous same-name tag was pushed")
	}
	if got := git(bare, "for-each-ref", "--format=%(refname)"); got != "refs/heads/main\nrefs/heads/seat/test" {
		t.Fatalf("push changed refs outside assignment: %s", got)
	}
	// VerifyAction itself must reject before any profile/Git/transport observation.
	if err := (Loaded{}).VerifyAction(ctx, nil, WorkspaceSnapshot{Branch: "seat/test"}, "git", []string{"push", "origin", "main"}); err == nil || err.Error() != "seatprofile.push_branch_unassigned" {
		t.Fatalf("action boundary did not refuse first: %v", err)
	}
}

type countingStatusRunner struct {
	Runner
	statuses int
}

func (r *countingStatusRunner) Run(ctx context.Context, path string, args, env []string, dir string) Result {
	if args[0] == "status" {
		r.statuses++
	}
	return r.Runner.Run(ctx, path, args, env, dir)
}
func TestCaptureUsesTwoStatusWalksAndStillRefusesDirty(t *testing.T) {
	l, _ := fixture(t)
	p := l.Profile
	ctx := context.Background()
	r := &countingStatusRunner{Runner: ExecRunner{}}
	work := filepath.Join(p.Home, "work")
	os.Mkdir(work, 0700)
	for _, args := range [][]string{{"init", "-b", "seat/test"}, {"commit", "--allow-empty", "-m", "Fixture"}} {
		if x := r.Run(ctx, p.Git.Path, args, p.Environment(), work); x.Code != 0 {
			t.Fatal("fixture failed")
		}
	}
	if _, err := p.CaptureWorkspace(ctx, r, Workspace{Path: work, Branch: "seat/test"}, true); err != nil {
		t.Fatal(err)
	}
	if r.statuses != 2 {
		t.Fatalf("expected bracketed pair, got %d", r.statuses)
	}
	os.WriteFile(filepath.Join(work, "dirty"), []byte("pending work"), 0600)
	if _, err := p.CaptureWorkspace(ctx, r, Workspace{Path: work, Branch: "seat/test"}, true); err == nil {
		t.Fatal("dirty capture accepted")
	}
}
```

### Source: `internal/seatprofile/review_regression_test.go`

SHA-256: `f882e745692f821274fdcdd94220142759a1c0fd1a1887241206b2ccfd258101`. Full file, 125 original lines.

```go
package seatprofile

import (
	"context"
	"os"
	"path/filepath"
	"testing"
)

func TestReviewExactArgumentGrammar(t *testing.T) {
	for _, args := range [][]string{
		{"commit", "--auth=Foreign"}, {"commit", "--no-veri"}, {"commit", "--reu=HEAD"}, {"commit", "--reuse-m=HEAD"}, {"commit", "--amen", "-m", "Replacement"}, {"commit", "--gpg=key"},
		{"commit", "-m", "--reset-author", "--amend"}, {"commit", "-m", "x", "--amend", "--", "--reset-author"},
		{"diff", "--outp=result"}, {"log", "--ext"}, {"show", "--textc"},
		{"push", "origin"}, {"push", "origin", "--prune", "--tags"}, {"push", "origin", "--prune", "seat/test"}, {"push", "origin", "+seat/test"}, {"push", "origin", ":main"},
	} {
		if ValidateToolArguments("git", args) == nil {
			t.Errorf("git escape accepted %q", args)
		}
	}
	for _, args := range [][]string{
		{"api", "-X", "PUT", "repos/o/r/pulls/1/merge"}, {"api", "repos/o/r/pulls/1/merge", "-X", "PUT"},
		{"api", "user/keys", "-f", "key=x"}, {"api", "graphql", "-f", "query=mutation{}"},
		{"pr", "merge", "1"}, {"run", "cancel", "1"}, {"pr", "view", "1", "-Rother/repo"}, {"pr", "view", "https://github.com/other/repo/pull/1"},
		{"api", "repos/o/r/../../user/keys"}, {"api", "repos/o/r", "--method=DELETE"}, {"api", "repos/o/r", "--input", "body"},
	} {
		if ValidateToolArguments("gh", args) == nil {
			t.Errorf("gh escape accepted %q", args)
		}
	}
	for _, args := range [][]string{{"commit", "-m", "--amend"}, {"commit", "--amend", "--reset-author", "-m", "x"}, {"commit", "--", "--author=file"}, {"log", "-1"}} {
		// -1 is deliberately not in the bounded grammar; use -n 1.
		if len(args) == 2 && args[1] == "-1" {
			continue
		}
		if err := ValidateToolArguments("git", args); err != nil {
			t.Errorf("valid git refused %q: %v", args, err)
		}
	}
	for _, args := range [][]string{{"api", "user"}, {"api", "repos/o/r/pulls", "--paginate"}, {"pr", "view", "1", "--json", "title"}, {"issue", "list"}, {"run", "view", "42", "--log"}} {
		if err := ValidateToolArguments("gh", args); err != nil {
			t.Errorf("valid gh refused %q: %v", args, err)
		}
	}
}

func TestReviewWorkspaceConfigurationsBeforeCapture(t *testing.T) {
	for _, config := range [][2]string{{"remote.origin.push", "+refs/heads/seat/test:refs/heads/main"}, {"remote.origin.push", ":refs/heads/main"}, {"remote.origin.mirror", "true"}, {"filter.evil.clean", "touch should-not-run"}} {
		t.Run(config[0]+config[1], func(t *testing.T) {
			l, _ := fixture(t)
			p := l.Profile
			ctx := context.Background()
			r := ExecRunner{}
			work := filepath.Join(p.Home, "work")
			if err := os.Mkdir(work, 0700); err != nil {
				t.Fatal(err)
			}
			for _, args := range [][]string{{"init", "-b", "seat/test"}, {"commit", "--allow-empty", "-m", "Fixture"}, {"remote", "add", "origin", "https://github.com/fixture/repo.git"}, {"config", config[0], config[1]}} {
				if result := r.Run(ctx, p.Git.Path, args, p.Environment(), work); result.Code != 0 {
					t.Fatalf("fixture failed %q", args)
				}
			}
			if _, err := p.CaptureWorkspace(ctx, r, Workspace{Path: work, Branch: "seat/test"}, true); err == nil {
				t.Fatal("unsafe preexisting configuration captured")
			}
		})
	}
}

func TestReviewLinkedWorktreesAndActualDirectory(t *testing.T) {
	l, _ := fixture(t)
	p := l.Profile
	ctx := context.Background()
	r := ExecRunner{}
	main := filepath.Join(p.Home, "main")
	if err := os.Mkdir(main, 0700); err != nil {
		t.Fatal(err)
	}
	git := func(dir string, args ...string) {
		t.Helper()
		if x := r.Run(ctx, p.Git.Path, args, p.Environment(), dir); x.Code != 0 {
			t.Fatalf("git %q: %s", args, x.Stderr)
		}
	}
	git(main, "init", "-b", "seat/main")
	git(main, "commit", "--allow-empty", "-m", "Fixture")
	work := filepath.Join(p.Home, "linked")
	git(main, "worktree", "add", "-b", "seat/test", work)
	for _, enabled := range []bool{false, true} {
		if enabled {
			git(main, "config", "extensions.worktreeConfig", "true")
			git(work, "config", "--worktree", "user.name", "ignored local author")
		}
		snapshot, err := p.CaptureWorkspace(ctx, r, Workspace{Path: work, Branch: "seat/test"}, true)
		if err != nil {
			t.Fatal(err)
		}
		sub := filepath.Join(work, "ordinary")
		if err := os.MkdirAll(sub, 0700); err != nil {
			t.Fatal(err)
		}
		fd, err := p.OpenActionDirectory(ctx, r, snapshot, sub)
		if err != nil {
			t.Fatal("ordinary subdirectory refused", err)
		}
		fd.Close()
		nested := filepath.Join(work, "nested")
		if err := os.MkdirAll(nested, 0700); err != nil {
			t.Fatal(err)
		}
		git(nested, "init", "-b", "seat/test")
		if fd, err := p.OpenActionDirectory(ctx, r, snapshot, nested); err == nil {
			fd.Close()
			t.Fatal("nested repository accepted")
		}
		if err := os.RemoveAll(nested); err != nil {
			t.Fatal(err)
		}
	}
	duplicate := filepath.Join(p.Home, "duplicate")
	git(main, "worktree", "add", "-f", duplicate, "seat/test")
	if _, err := p.CaptureWorkspace(ctx, r, Workspace{Path: work, Branch: "seat/test"}, true); err == nil || err.Error() != "seatprofile.workspace_branch_shared" {
		t.Fatalf("shared branch accepted: %v", err)
	}
}
```

### Source: `internal/seatprofile/submodule_operations_test.go`

SHA-256: `dbf46f566d42bf96239291e0f4c505c063ca6a1fc14d1cf69220fdfcc36287af`. Full file, 136 original lines.

```go
package seatprofile

import (
	"context"
	"path/filepath"
	"strings"
	"testing"
)

type submoduleFixture struct {
	t                             *testing.T
	profile                       Profile
	root, work, remote, subremote string
}

func (f submoduleFixture) run(dir string, args ...string) Result {
	return (ExecRunner{}).Run(context.Background(), f.profile.Git.Path, args, f.profile.Environment(), dir)
}
func (f submoduleFixture) git(dir string, args ...string) string {
	f.t.Helper()
	result := f.run(dir, args...)
	if result.Code != 0 {
		f.t.Fatalf("fixture git %q: %s", args, result.Stderr)
	}
	return strings.TrimSpace(string(result.Stdout))
}
func newSubmoduleFixture(t *testing.T) submoduleFixture {
	t.Helper()
	loaded, _ := fixture(t)
	f := submoduleFixture{t: t, profile: loaded.Profile, root: loaded.Profile.Home}
	f.work = filepath.Join(f.root, "super")
	f.remote = filepath.Join(f.root, "super-remote")
	f.subremote = filepath.Join(f.root, "sub-remote")
	seed := filepath.Join(f.root, "seed")
	f.git(f.root, "init", "--bare", f.subremote)
	f.git(f.root, "init", "-b", "seat/test", seed)
	f.git(seed, "commit", "--allow-empty", "-m", "Submodule initial")
	f.git(seed, "remote", "add", "origin", f.subremote)
	f.git(seed, "push", "origin", "refs/heads/seat/test:refs/heads/seat/test")
	f.git(f.subremote, "symbolic-ref", "HEAD", "refs/heads/seat/test")
	f.git(f.root, "init", "-b", "seat/test", f.work)
	f.git(f.work, "-c", "protocol.file.allow=always", "submodule", "add", f.subremote, "mod")
	f.git(f.work, "commit", "-am", "Superproject initial")
	f.git(f.root, "init", "--bare", f.remote)
	f.git(f.remote, "symbolic-ref", "HEAD", "refs/heads/seat/test")
	f.git(f.work, "remote", "add", "origin", f.remote)
	f.git(f.work, "push", "--no-recurse-submodules", "origin", "refs/heads/seat/test:refs/heads/seat/test")
	return f
}
func (f submoduleFixture) advance() string {
	mod := filepath.Join(f.work, "mod")
	f.git(mod, "commit", "--allow-empty", "-m", "Submodule unpublished change")
	f.git(f.work, "add", "mod")
	f.git(f.work, "commit", "-m", "Advance submodule pointer")
	return f.git(mod, "rev-parse", "HEAD")
}
func TestAssignedPushDoesNotRecurseIntoSubmoduleRemote(t *testing.T) {
	for _, key := range []string{"push.recurseSubmodules", "submodule.recurse"} {
		t.Run(key, func(t *testing.T) {
			f := newSubmoduleFixture(t)
			before := f.git(f.subremote, "for-each-ref", "--format=%(refname) %(objectname)")
			f.advance()
			value := "true"
			if key == "push.recurseSubmodules" {
				value = "on-demand"
			}
			f.git(f.work, "config", key, value)
			args, err := BoundPushArguments("seat/test", []string{"push", "origin", "seat/test"})
			if err != nil {
				t.Fatal(err)
			}
			f.git(f.work, args...)
			if after := f.git(f.subremote, "for-each-ref", "--format=%(refname) %(objectname)"); after != before {
				t.Fatal("assigned push mutated unaudited submodule remote")
			}
			if f.git(f.remote, "rev-parse", "refs/heads/seat/test") != f.git(f.work, "rev-parse", "HEAD") {
				t.Fatal("assigned branch not pushed")
			}
		})
	}
}
func TestFetchDoesNotContactSubmoduleRemote(t *testing.T) {
	for _, key := range []string{"default", "fetch.recurseSubmodules", "submodule.recurse"} {
		t.Run(key, func(t *testing.T) {
			f := newSubmoduleFixture(t)
			consumer := filepath.Join(f.root, "consumer")
			f.git(f.root, "-c", "protocol.file.allow=always", "clone", "--recurse-submodules", f.remote, consumer)
			child := filepath.Join(consumer, "mod")
			if key != "default" {
				f.git(consumer, "config", key, "true")
			}
			next := f.advance()
			f.git(filepath.Join(f.work, "mod"), "push", "origin", "refs/heads/seat/test:refs/heads/seat/test")
			f.git(f.work, "push", "--no-recurse-submodules", "origin", "refs/heads/seat/test:refs/heads/seat/test")
			if f.run(child, "cat-file", "-e", next).Code == 0 {
				t.Fatal("fixture already has unpublished object")
			}
			args, err := BoundFetchArguments([]string{"fetch", "origin", "seat/test"})
			if err != nil {
				t.Fatal(err)
			}
			result := f.run(consumer, args...)
			if result.Code != 0 {
				t.Fatalf("fetch failed: %s", result.Stderr)
			}
			if strings.Contains(string(result.Stderr), "Fetching submodule") || f.run(child, "cat-file", "-e", next).Code == 0 {
				t.Fatal("fetch contacted unaudited submodule remote")
			}
			if f.git(consumer, "rev-parse", "FETCH_HEAD") != f.git(f.work, "rev-parse", "HEAD") {
				t.Fatal("superproject was not fetched")
			}
			// Positive control proves that the same fixture actually permits recursion.
			f.git(consumer, "fetch", "--recurse-submodules=yes", "origin", "seat/test")
			if f.run(child, "cat-file", "-e", next).Code != 0 {
				t.Fatal("positive control did not fetch submodule object")
			}
		})
	}
}

func TestCallerCannotEnableNetworkRecursion(t *testing.T) {
	for _, verb := range []string{"push", "fetch"} {
		for _, flag := range []string{"--recurse-submodules", "--recurse-submodules=yes", "--recurse-submodules=on-demand"} {
			args := []string{verb, "origin", flag, "seat/test"}
			var err error
			if verb == "push" {
				_, err = BoundPushArguments("seat/test", args)
			} else {
				_, err = BoundFetchArguments(args)
			}
			if err == nil {
				t.Fatalf("caller enabled recursion: %v", args)
			}
		}
	}
}
```

### Source: `internal/seatprofile/workspace.go`

SHA-256: `fcff89a0bf412b4992250ef42e60b29ae880b2dd6547276bcb0b373f0b68df89`. Full file, 162 original lines.

```go
package seatprofile

import (
	"context"
	"errors"
	"net/url"
	"path/filepath"
	"regexp"
	"strings"
)

var repositoryPath = regexp.MustCompile(`^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$`)

type Workspace struct {
	Path   string `json:"path"`
	Branch string `json:"branch"`
	Head   string `json:"head,omitempty"`
}

// VerifyWorkspace checks the actual checkout and local/worktree Git configuration
// with the same environment used by the child. An optional Head pins launch to a
// reviewed revision; later explicit actions may omit Head but still bind Branch.
func (p Profile) VerifyWorkspace(ctx context.Context, runner Runner, workspace Workspace, clean bool) error {
	if runner == nil || workspace.Branch == "" || workspace.Branch == "main" || workspace.Branch == "master" || !singleLine(workspace.Branch) {
		return errors.New("seatprofile.workspace_branch_invalid")
	}
	if err := validatePath(workspace.Path, true, false, false); err != nil {
		return errors.New("seatprofile.workspace_unsafe")
	}
	git := func(args ...string) (string, error) {
		result := runner.Run(ctx, p.Git.Path, args, p.Environment(), workspace.Path)
		if result.Code != 0 {
			return "", errors.New("seatprofile.workspace_query_failed")
		}
		return string(result.Stdout), nil
	}
	// Audit before status: a local fsmonitor command could otherwise execute
	// while merely checking whether the checkout is clean.
	scopes, err := p.gitConfigScopes(ctx, runner, workspace.Path)
	if err != nil {
		return err
	}
	for _, scope := range scopes {
		config, err := git("config", scope, "--no-includes", "--null", "--list")
		if err != nil {
			return err
		}
		if err := p.validateGitConfig(config); err != nil {
			return err
		}
	}
	top, err := git("rev-parse", "--show-toplevel")
	if err != nil || strings.TrimSuffix(top, "\n") != workspace.Path {
		return errors.New("seatprofile.workspace_root_mismatch")
	}
	branch, err := git("symbolic-ref", "--quiet", "--short", "HEAD")
	if err != nil || strings.TrimSuffix(branch, "\n") != workspace.Branch {
		return errors.New("seatprofile.workspace_branch_mismatch")
	}
	registrations, err := git("worktree", "list", "--porcelain", "-z")
	if err != nil {
		return err
	}
	matches := 0
	for _, registration := range strings.Split(registrations, "\x00\x00") {
		fields := strings.Split(registration, "\x00")
		for _, field := range fields {
			if field == "branch refs/heads/"+workspace.Branch && fields[0] != "worktree "+workspace.Path {
				return errors.New("seatprofile.workspace_branch_shared")
			}
		}
		if len(fields) > 0 && fields[0] == "worktree "+workspace.Path {
			registeredBranch := ""
			for _, field := range fields {
				if strings.HasPrefix(field, "branch ") {
					registeredBranch = strings.TrimPrefix(field, "branch ")
				}
			}
			if registeredBranch != "refs/heads/"+workspace.Branch {
				return errors.New("seatprofile.workspace_registration_mismatch")
			}
			matches++
		}
	}
	if matches != 1 {
		return errors.New("seatprofile.workspace_registration_mismatch")
	}
	if workspace.Head != "" {
		head, err := git("rev-parse", "--verify", "HEAD")
		if err != nil || strings.TrimSuffix(head, "\n") != workspace.Head {
			return errors.New("seatprofile.workspace_head_mismatch")
		}
	}
	if clean {
		status, err := git("status", "--porcelain", "--untracked-files=all")
		if err != nil || status != "" {
			return errors.New("seatprofile.workspace_dirty")
		}
	}
	for _, kind := range []string{"GIT_AUTHOR_IDENT", "GIT_COMMITTER_IDENT"} {
		ident, err := git("var", kind)
		if err != nil || !strings.HasPrefix(ident, p.AuthorName+" <"+p.AuthorEmail+"> ") {
			return errors.New("seatprofile.authorship_mismatch")
		}
	}
	return nil
}

func (p Profile) validateGitConfig(config string) error {
	for _, record := range strings.Split(config, "\x00") {
		if record == "" {
			continue
		}
		key, value, _ := strings.Cut(record, "\n")
		key = strings.ToLower(key)
		// Includes and authentication-affecting local values are refused, even if
		// command-scope settings would currently mask them. No value enters errors.
		if strings.HasPrefix(key, "include.") || strings.HasPrefix(key, "includeif.") || strings.HasPrefix(key, "url.") || strings.HasPrefix(key, "credential.") || strings.HasPrefix(key, "http.") || strings.HasPrefix(key, "https.") || strings.HasPrefix(key, "protocol.") || key == "core.sshcommand" || key == "core.gitproxy" || key == "core.askpass" || key == "core.fsmonitor" {
			return errors.New("seatprofile.git_auth_override_refused")
		}
		if strings.HasPrefix(key, "remote.") && (strings.HasSuffix(key, ".push") || strings.HasSuffix(key, ".mirror") && value != "false" || strings.HasSuffix(key, ".proxy") || strings.HasSuffix(key, ".receivepack") || strings.HasSuffix(key, ".uploadpack")) {
			return errors.New("seatprofile.git_push_configuration_refused")
		}
		if strings.HasPrefix(key, "filter.") || key == "diff.external" || strings.HasPrefix(key, "diff.") && (strings.HasSuffix(key, ".command") || strings.HasSuffix(key, ".textconv")) || key == "core.editor" || key == "core.pager" || strings.HasPrefix(key, "pager.") || strings.HasPrefix(key, "merge.") && strings.HasSuffix(key, ".driver") {
			return errors.New("seatprofile.git_program_configuration_refused")
		}
		if strings.HasPrefix(key, "gpg.") || key == "commit.gpgsign" && value != "false" || key == "tag.gpgsign" && value != "false" || strings.HasPrefix(key, "user.signingkey") {
			return errors.New("seatprofile.signing_policy_unsupported")
		}
		if strings.HasPrefix(key, "remote.") && (strings.HasSuffix(key, ".url") || strings.HasSuffix(key, ".pushurl")) && !p.allowedRemote(value) {
			return errors.New("seatprofile.git_remote_refused")
		}
	}
	return nil
}

func (p Profile) allowedRemote(value string) bool {
	if !singleLine(value) {
		return false
	}
	for _, host := range []string{"github.com", p.SSHRemoteHost} {
		prefix := "git@" + host + ":"
		if strings.HasPrefix(value, prefix) {
			return safeRepositoryPath(strings.TrimPrefix(value, prefix))
		}
	}
	u, err := url.Parse(value)
	if err != nil || u.RawQuery != "" || u.Fragment != "" || u.RawPath != "" || u.Opaque != "" {
		return false
	}
	if u.Scheme == "https" {
		return u.Host == "github.com" && u.User == nil && safeRepositoryPath(strings.TrimPrefix(u.Path, "/"))
	}
	if u.Scheme == "ssh" {
		return (u.Host == "github.com" || u.Host == p.SSHRemoteHost) && u.User != nil && u.User.String() == "git" && safeRepositoryPath(strings.TrimPrefix(u.Path, "/"))
	}
	return false
}

func safeRepositoryPath(path string) bool {
	return repositoryPath.MatchString(path) && filepath.Clean(path) == path && !strings.HasPrefix(path, "../") && !strings.HasSuffix(path, "/..") && !strings.HasPrefix(path, "./") && !strings.HasSuffix(path, "/.")
}
```

### Source: `internal/seatprofile/workspace_identity.go`

SHA-256: `68e0f82bcf026b8737862387ef15ae54349d804df3b6b6e06b66908badfeece0`. Full file, 172 original lines.

```go
package seatprofile

import (
	"context"
	"encoding/json"
	"errors"
	"os"
	"path/filepath"
	"sort"
	"strings"
	"syscall"
)

type DirectoryIdentity struct {
	Path   string `json:"path"`
	Device uint64 `json:"device"`
	Inode  uint64 `json:"inode"`
}

type WorkspaceSnapshot struct {
	Worktree      DirectoryIdentity `json:"worktree"`
	Repository    DirectoryIdentity `json:"repository"`
	Registration  DirectoryIdentity `json:"registration"`
	Branch        string            `json:"branch"`
	Head          string            `json:"head"`
	StatusDigest  string            `json:"status_digest"`
	RoutingDigest string            `json:"routing_digest"`
}

func (w WorkspaceSnapshot) Digest() string {
	data, _ := json.Marshal(w)
	return digest(data)
}

func (w WorkspaceSnapshot) ReservationKey() string {
	// Worktree directory identity survives a path rename, but a new repository
	// copied into the old path has a different filesystem identity.
	identity := struct {
		Device uint64
		Inode  uint64
	}{w.Worktree.Device, w.Worktree.Inode}
	data, _ := json.Marshal(identity)
	return digest(data)
}

func (p Profile) CaptureWorkspace(ctx context.Context, runner Runner, workspace Workspace, clean bool) (WorkspaceSnapshot, error) {
	// The bracketed reads below enforce cleanliness; do not perform a third
	// full-tree status walk in the structural/configuration preflight.
	if err := p.VerifyWorkspace(ctx, runner, workspace, false); err != nil {
		return WorkspaceSnapshot{}, err
	}
	read := func() (WorkspaceSnapshot, error) {
		query := func(args ...string) (string, error) {
			r := runner.Run(ctx, p.Git.Path, args, p.Environment(), workspace.Path)
			if r.Code != 0 {
				return "", errors.New("seatprofile.workspace_query_failed")
			}
			return strings.TrimSuffix(string(r.Stdout), "\n"), nil
		}
		work, err := directoryIdentity(workspace.Path)
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		common, err := query("rev-parse", "--git-common-dir")
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		if !filepath.IsAbs(common) {
			common = filepath.Join(workspace.Path, common)
		}
		repo, err := directoryIdentity(common)
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		gitdir, err := query("rev-parse", "--absolute-git-dir")
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		registration, err := directoryIdentity(gitdir)
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		branch, err := query("symbolic-ref", "--quiet", "--short", "HEAD")
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		head, err := query("rev-parse", "--verify", "HEAD")
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		status, err := query("status", "--porcelain", "--untracked-files=all")
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		if branch != workspace.Branch || (workspace.Head != "" && head != workspace.Head) || (clean && status != "") {
			return WorkspaceSnapshot{}, errors.New("seatprofile.workspace_changed")
		}
		routes := []string{}
		scopes, err := p.gitConfigScopes(ctx, runner, workspace.Path)
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		for _, scope := range scopes {
			config, err := query("config", scope, "--no-includes", "--null", "--list")
			if err != nil {
				return WorkspaceSnapshot{}, err
			}
			if err := p.validateGitConfig(config); err != nil {
				return WorkspaceSnapshot{}, err
			}
			for _, record := range strings.Split(config, "\x00") {
				key, _, _ := strings.Cut(record, "\n")
				key = strings.ToLower(key)
				if strings.HasPrefix(key, "remote.") {
					routes = append(routes, scope+"\x00"+record)
				}
			}
		}
		sort.Strings(routes)
		return WorkspaceSnapshot{Worktree: work, Repository: repo, Registration: registration, Branch: branch, Head: head, StatusDigest: digest([]byte(status)), RoutingDigest: digest([]byte(strings.Join(routes, "\x00")))}, nil
	}
	before, err := read()
	if err != nil {
		return WorkspaceSnapshot{}, err
	}
	after, err := read()
	if err != nil || before != after {
		return WorkspaceSnapshot{}, errors.New("seatprofile.workspace_changed_during_observation")
	}
	return after, nil
}

func directoryIdentity(path string) (DirectoryIdentity, error) {
	if err := validatePath(path, true, false, false); err != nil {
		return DirectoryIdentity{}, errors.New("seatprofile.workspace_identity_unsafe")
	}
	info, err := os.Stat(path)
	if err != nil {
		return DirectoryIdentity{}, errors.New("seatprofile.workspace_identity_unavailable")
	}
	stat, ok := info.Sys().(*syscall.Stat_t)
	if !ok {
		return DirectoryIdentity{}, errors.New("seatprofile.workspace_identity_unavailable")
	}
	return DirectoryIdentity{Path: path, Device: uint64(stat.Dev), Inode: uint64(stat.Ino)}, nil
}

// OpenDirectory pins the final cwd to a checked descriptor. It does not turn
// same-UID writers into an OS security boundary or lock repository contents.
func (w WorkspaceSnapshot) OpenDirectory() (*os.File, error) {
	for _, expected := range []DirectoryIdentity{w.Worktree, w.Repository, w.Registration} {
		current, err := directoryIdentity(expected.Path)
		if err != nil || current != expected {
			return nil, errors.New("seatprofile.workspace_identity_changed")
		}
	}
	file, err := os.Open(w.Worktree.Path)
	if err != nil {
		return nil, errors.New("seatprofile.workspace_identity_unavailable")
	}
	info, err := file.Stat()
	if err != nil {
		file.Close()
		return nil, errors.New("seatprofile.workspace_identity_unavailable")
	}
	stat, ok := info.Sys().(*syscall.Stat_t)
	if !ok || !info.IsDir() || uint64(stat.Dev) != w.Worktree.Device || uint64(stat.Ino) != w.Worktree.Inode {
		file.Close()
		return nil, errors.New("seatprofile.workspace_identity_changed")
	}
	return file, nil
}
```

### Source: `internal/seatprofile/workspace_identity_test.go`

SHA-256: `e513c4cb223ab7592ef250e5d439bdf5abfd8bb7b584f3b247a6297c523f98bf`. Full file, 56 original lines.

```go
package seatprofile

import (
	"context"
	"os"
	"path/filepath"
	"testing"
)

func TestWorkspaceSnapshotRejectsSamePathReplacementIdentity(t *testing.T) {
	l, _ := fixture(t)
	p := l.Profile
	runner := ExecRunner{}
	ctx := context.Background()
	root := filepath.Join(p.Home, "checkout")
	if err := os.Mkdir(root, 0o700); err != nil {
		t.Fatal(err)
	}
	git := func(cwd string, args ...string) {
		t.Helper()
		if r := runner.Run(ctx, p.Git.Path, args, p.Environment(), cwd); r.Code != 0 {
			t.Fatalf("git fixture failed: %v", args)
		}
	}
	git(root, "init", "-b", "principal/test")
	git(root, "commit", "--allow-empty", "-m", "Initial snapshot")
	w := Workspace{Path: root, Branch: "principal/test"}
	before, err := p.CaptureWorkspace(ctx, runner, w, true)
	if err != nil {
		t.Fatal(err)
	}
	again, err := p.CaptureWorkspace(ctx, runner, w, true)
	if err != nil || before != again {
		t.Fatal("stable snapshot changed", err)
	}
	moved := filepath.Join(p.Home, "moved")
	if err := os.Rename(root, moved); err != nil {
		t.Fatal(err)
	}
	git(p.Home, "clone", moved, root)
	git(root, "remote", "remove", "origin")
	after, err := p.CaptureWorkspace(ctx, runner, w, true)
	if err != nil {
		t.Fatal(err)
	}
	if before.Head != after.Head || before.Branch != after.Branch || before.StatusDigest != after.StatusDigest {
		t.Fatal("fixture did not preserve branch/head/status")
	}
	if file, err := before.OpenDirectory(); err == nil {
		file.Close()
		t.Fatal("replaced directory opened by stale snapshot")
	}
	if before.Digest() == after.Digest() || before.ReservationKey() == after.ReservationKey() {
		t.Fatal("replacement checkout inherited original identity")
	}
}
```

### Source: `internal/service/activation_review_test.go`

SHA-256: `27c2b595fa1acccd6832b727d95ecaf5077c6a7237c75d55dd5ddf83c8630b01`. Full file, 91 original lines.

```go
package service

import (
	"context"
	"encoding/json"
	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"
)

func TestActivationRejectsSocketNonChildAndWrongNonceBeforeSpecOrNetwork(t *testing.T) {
	shortRoot, err := os.MkdirTemp("/tmp", "zeo-activation-review-")
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { os.RemoveAll(shortRoot) })
	root, err := filepath.EvalSymlinks(shortRoot)
	if err != nil {
		t.Fatal(err)
	}
	os.Chmod(root, 0700)
	dir := filepath.Join(root, "terminal-activation")
	os.Mkdir(dir, 0700)
	store, err := terminalactivation.NewStore(dir)
	if err != nil {
		t.Fatal(err)
	}
	defer store.Close()
	parent, err := processidentity.Observe(os.Getppid())
	if err != nil {
		t.Fatal(err)
	}
	nonce, hash, err := terminalactivation.Nonce()
	if err != nil {
		t.Fatal(err)
	}
	now := time.Now().UTC()
	sha := strings.Repeat("c", 40)
	intent := terminalactivation.Intent{ID: "activation-review", Target: "fixture:target", WorkspaceIdentity: "fixture-workspace", SpecDigest: strings.Repeat("a", 64), ProfileDigest: strings.Repeat("b", 64), RuntimeReleaseSHA: sha, NonceHash: hash, ExpiresAt: now.Add(time.Minute)}
	if _, err := store.Begin(intent, now); err != nil {
		t.Fatal(err)
	}
	if _, err := store.Advance(intent.ID, terminalactivation.Intended, terminalactivation.Reserved, terminalactivation.Binding{}, now); err != nil {
		t.Fatal(err)
	}
	// Recorded child is another real live kernel process. A socket request from
	// this test must not inherit the caller-supplied binding or reach spec loading.
	child := parent
	server := parent
	server.PID = parent.ParentPID
	child.ParentPID = server.PID
	if _, err := store.Advance(intent.ID, terminalactivation.Reserved, terminalactivation.ChildStarted, terminalactivation.Binding{Server: server, Child: child, PaneID: "%0"}, now); err != nil {
		t.Fatal(err)
	}
	c := &Coordinator{RuntimeRoot: root, BuildIdentitySource: buildidentity.SourceFunc(func() buildidentity.Identity { return buildidentity.Identity{Revision: sha, Available: true} })}
	api := NewAPIServer(root, c.handle)
	if err := api.Listen(); err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithCancel(context.Background())
	done := make(chan error, 1)
	go func() { done <- api.Serve(ctx) }()
	defer func() { cancel(); api.Close(); <-done }()
	params, _ := json.Marshal(TerminalRequest{ID: intent.ID, Nonce: nonce})
	response, err := Call(ctx, api.SocketPath(), RequestEnvelope{APIVersion: APIVersion, Method: "terminal.activate", Params: params})
	if err != nil || response.Error == nil || response.Error.Code != "terminal.activation_peer_or_nonce_refused" {
		t.Fatalf("non-child socket request: %+v %v", response, err)
	}
	// Wrong nonce from the exact bound live child must also refuse before the
	// deliberately absent spec. A no-check mutation would return spec_changed.
	if _, err := c.activateConsole(ctx, store, TerminalRequest{ID: intent.ID, Nonce: "wrong"}, child); err == nil || err.Error() != "terminal.activation_peer_or_nonce_refused" {
		t.Fatalf("nonce was not checked first: %v", err)
	}
	if _, err := c.activateConsole(ctx, store, TerminalRequest{ID: intent.ID, Nonce: nonce}, child); err == nil || err.Error() != "terminal.launch_proof_unavailable" {
		t.Fatalf("restart without proof not refused: %v", err)
	}
	c.terminalProofs = map[string]seatprofile.Verification{intent.ID: {ProfileDigest: intent.ProfileDigest, ExpiresAt: now.Add(-time.Second)}}
	if _, err := c.activateConsole(ctx, store, TerminalRequest{ID: intent.ID, Nonce: nonce}, child); err == nil || err.Error() != "terminal.launch_proof_unavailable" {
		t.Fatalf("expired proof not refused: %v", err)
	}
	state, err := store.Status(intent.ID)
	if err != nil || state.State != terminalactivation.ChildStarted {
		t.Fatal("refused request consumed activation")
	}
}
```

### Source: `internal/service/api.go`

SHA-256: `28711b142b574702b358718d3cc2f4edc9eedbb4fd76d0bef3512a5ee32ba769`. Full file, 228 original lines.

```go
package service

import (
	"context"
	"encoding/binary"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net"
	"os"
	"path/filepath"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
)

const (
	APIVersion   = 1
	MaxFrameSize = 1 << 20
)

type RequestEnvelope struct {
	APIVersion int             `json:"api_version"`
	RequestID  string          `json:"request_id"`
	Method     string          `json:"method"`
	Params     json.RawMessage `json:"params,omitempty"`
}

type ErrorEnvelope struct {
	Code    string `json:"code"`
	Message string `json:"message"`
}

type ResponseEnvelope struct {
	APIVersion int            `json:"api_version"`
	RequestID  string         `json:"request_id"`
	Result     any            `json:"result,omitempty"`
	Error      *ErrorEnvelope `json:"error,omitempty"`
}

type Handler func(context.Context, RequestEnvelope) ResponseEnvelope

type APIServer struct {
	socketPath string
	handler    Handler
	listener   *net.UnixListener
}

func NewAPIServer(runtimeRoot string, handler Handler) *APIServer {
	return &APIServer{socketPath: filepath.Join(runtimeRoot, "service", "zeo.sock"), handler: handler}
}

func (s *APIServer) SocketPath() string { return s.socketPath }

func (s *APIServer) Listen() error {
	if err := os.MkdirAll(filepath.Dir(s.socketPath), 0o700); err != nil {
		return err
	}
	if err := os.Chmod(filepath.Dir(s.socketPath), 0o700); err != nil {
		return err
	}
	// The coordinator fence must already be held, so an existing socket is a
	// stale crash artifact and can be removed safely.
	if err := os.Remove(s.socketPath); err != nil && !errors.Is(err, os.ErrNotExist) {
		return err
	}
	address := &net.UnixAddr{Name: s.socketPath, Net: "unix"}
	listener, err := net.ListenUnix("unix", address)
	if err != nil {
		return err
	}
	if err := os.Chmod(s.socketPath, 0o600); err != nil {
		listener.Close()
		return err
	}
	s.listener = listener
	return nil
}

func (s *APIServer) Serve(ctx context.Context) error {
	if s.listener == nil {
		return errors.New("API server is not listening")
	}
	go func() {
		<-ctx.Done()
		s.listener.Close()
	}()
	for {
		conn, err := s.listener.AcceptUnix()
		if err != nil {
			if ctx.Err() != nil || errors.Is(err, net.ErrClosed) {
				return nil
			}
			return err
		}
		go s.serveConn(ctx, conn)
	}
}

func (s *APIServer) Close() error {
	if s.listener == nil {
		return nil
	}
	err := s.listener.Close()
	_ = os.Remove(s.socketPath)
	return err
}

func (s *APIServer) serveConn(ctx context.Context, conn *net.UnixConn) {
	defer conn.Close()
	if err := verifyPeerOwner(conn); err != nil {
		return
	}
	_ = conn.SetDeadline(time.Now().Add(10 * time.Second))
	payload, err := readFrame(conn)
	if err != nil {
		_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, Error: &ErrorEnvelope{Code: "invalid_frame", Message: err.Error()}}))
		return
	}
	var request RequestEnvelope
	if err := json.Unmarshal(payload, &request); err != nil {
		_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, Error: &ErrorEnvelope{Code: "invalid_json", Message: err.Error()}}))
		return
	}
	if request.APIVersion != APIVersion {
		_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, RequestID: request.RequestID, Error: &ErrorEnvelope{Code: "unsupported_version", Message: "unsupported api_version"}}))
		return
	}
	if strings.HasPrefix(request.Method, "terminal.") {
		peer, err := processidentity.Peer(conn)
		if err != nil {
			_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, RequestID: request.RequestID, Error: &ErrorEnvelope{Code: "terminal.peer_unavailable", Message: "kernel peer identity unavailable"}}))
			return
		}
		ctx = context.WithValue(ctx, terminalPeerKey{}, peer)
	}
	if strings.HasPrefix(request.Method, "terminal.") {
		budget := 30 * time.Second
		if request.Method == "terminal.activate" {
			budget = TerminalActivationHandlerBudget
		}
		var cancel context.CancelFunc
		ctx, cancel = context.WithTimeout(ctx, budget)
		defer cancel()
	}
	response := s.handler(ctx, request)
	// Request-read time and handler work must not consume the reply write budget.
	_ = conn.SetWriteDeadline(time.Now().Add(10 * time.Second))
	response.APIVersion = APIVersion
	response.RequestID = request.RequestID
	_ = writeFrame(conn, mustJSON(response))
}

func Call(ctx context.Context, socketPath string, request RequestEnvelope) (ResponseEnvelope, error) {
	dialer := net.Dialer{Timeout: 2 * time.Second}
	if request.Method == "terminal.activate" {
		dialer.Timeout = TerminalActivationDialBudget
	}
	raw, err := dialer.DialContext(ctx, "unix", socketPath)
	if err != nil {
		return ResponseEnvelope{}, err
	}
	defer raw.Close()
	conn := raw.(*net.UnixConn)
	if request.Method == "terminal.activate" || request.Method == "terminal.challenge" {
		server, err := processidentity.Peer(conn)
		executable, exeErr := os.Executable()
		if err != nil || exeErr != nil || server.UID != uint32(os.Getuid()) || server.Executable != executable {
			return ResponseEnvelope{}, errors.New("terminal.coordinator_identity_mismatch")
		}
	}
	budget := 10 * time.Second
	if request.Method == "terminal.activate" {
		budget = TerminalActivationCallBudget
	}
	if request.Method == "terminal.launch" {
		budget = 40 * time.Second
	}
	deadline := time.Now().Add(budget)
	if parent, ok := ctx.Deadline(); ok && parent.Before(deadline) {
		deadline = parent
	}
	_ = conn.SetDeadline(deadline)
	if err := writeFrame(conn, mustJSON(request)); err != nil {
		return ResponseEnvelope{}, err
	}
	payload, err := readFrame(conn)
	if err != nil {
		return ResponseEnvelope{}, err
	}
	var response ResponseEnvelope
	err = json.Unmarshal(payload, &response)
	return response, err
}

func readFrame(reader io.Reader) ([]byte, error) {
	var length uint32
	if err := binary.Read(reader, binary.BigEndian, &length); err != nil {
		return nil, err
	}
	if length == 0 || length > MaxFrameSize {
		return nil, fmt.Errorf("frame size %d outside 1..%d", length, MaxFrameSize)
	}
	payload := make([]byte, length)
	_, err := io.ReadFull(reader, payload)
	return payload, err
}

func writeFrame(writer io.Writer, payload []byte) error {
	if len(payload) == 0 || len(payload) > MaxFrameSize {
		return fmt.Errorf("frame size %d outside 1..%d", len(payload), MaxFrameSize)
	}
	if err := binary.Write(writer, binary.BigEndian, uint32(len(payload))); err != nil {
		return err
	}
	_, err := writer.Write(payload)
	return err
}

func mustJSON(value any) []byte {
	data, err := json.Marshal(value)
	if err != nil {
		panic(err)
	}
	return data
}
```

### Source: `internal/service/console_view.go`

SHA-256: `f1fc4ce738b5d14344ce26332a745c4e2bcceb7dd19b0d5bacb50e5df2331ee7`. Full file, 35 original lines.

```go
package service

import (
	"context"
	"github.com/zeroemployeeorg/zero-employee/internal/consoleview"
)

func (c *Coordinator) handleConsoleView(ctx context.Context, request RequestEnvelope) ResponseEnvelope {
	var params struct {
		ID string `json:"id"`
	}
	if err := strictTerminalRequest(request.Params, &params); err != nil {
		return responseError("console.invalid_request", err)
	}
	s := consoleview.Store{Root: c.RuntimeRoot}
	switch request.Method {
	case "console.list":
		if params.ID != "" {
			return ResponseEnvelope{Error: &ErrorEnvelope{Code: "console.invalid_request", Message: "An ID is not accepted for list."}}
		}
		rows, err := s.List()
		if err != nil {
			return responseError("console.unavailable", err)
		}
		return ResponseEnvelope{Result: rows}
	case "console.snapshot":
		snapshot, err := s.Capture(ctx, params.ID)
		if err != nil {
			return responseError("console.unavailable", err)
		}
		return ResponseEnvelope{Result: snapshot}
	default:
		return ResponseEnvelope{Error: &ErrorEnvelope{Code: "console.read_only", Message: "Only admitted read-only snapshots are available."}}
	}
}
```

### Source: `internal/service/console_view_test.go`

SHA-256: `a1bc2b068d70a7120ca4ca54eff885654a1901b15d43b8ebbcb7bf1f9d3d657c`. Full file, 54 original lines.

```go
package service

import (
	"context"
	"encoding/json"
	"os"
	"testing"
	"time"
)

func TestConsoleSocketHasNoWriteCapability(t *testing.T) {
	root, err := os.MkdirTemp("/tmp", "zeo-console-api-")
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = os.RemoveAll(root) })
	c := &Coordinator{RuntimeRoot: root}
	s := NewAPIServer(root, c.handle)
	if err := s.Listen(); err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithCancel(context.Background())
	done := make(chan error, 1)
	go func() { done <- s.Serve(ctx) }()
	t.Cleanup(func() { cancel(); s.Close(); <-done })
	call := func(method, params string) ResponseEnvelope {
		t.Helper()
		bounded, stop := context.WithTimeout(ctx, time.Second)
		defer stop()
		r, err := Call(bounded, s.SocketPath(), RequestEnvelope{APIVersion: 1, RequestID: "test", Method: method, Params: json.RawMessage(params)})
		if err != nil {
			t.Fatal(err)
		}
		return r
	}
	r := call("console.list", "{}")
	if r.Error != nil {
		t.Fatal(r.Error)
	}
	data, _ := json.Marshal(r.Result)
	if string(data) != "[]" {
		t.Fatalf("empty roster must be real empty array: %s", data)
	}
	for _, method := range []string{"console.input", "console.resize", "console.launch", "console.lease", "console.stop"} {
		if r := call(method, "{}"); r.Error == nil || r.Error.Code != "console.read_only" {
			t.Fatalf("effect route admitted: %s %+v", method, r)
		}
	}
	for _, params := range []string{`{"id":"../../secret"}`, `{"id":"view_00000000000000000000000000000000"}`, `{"command":"echo bad"}`} {
		if r := call("console.snapshot", params); r.Error == nil {
			t.Fatal("invalid snapshot admitted")
		}
	}
}
```

### Source: `internal/service/coordinator.go`

SHA-256: `162d6faf2d4608ed00abb1774023b35d77ec1e7142937ee0f10f7cd2e448b617`. Full file, 1382 original lines.

```go
package service

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"log/slog"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/autonomy"
	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/capabilities"
	"github.com/zeroemployeeorg/zero-employee/internal/contextledger"
	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
	"github.com/zeroemployeeorg/zero-employee/internal/meetings"
	"github.com/zeroemployeeorg/zero-employee/internal/memory"
	"github.com/zeroemployeeorg/zero-employee/internal/providers"
	"github.com/zeroemployeeorg/zero-employee/internal/providers/fake"
	"github.com/zeroemployeeorg/zero-employee/internal/reconcile"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/store"
)

type Coordinator struct {
	RuntimeRoot            string
	Debug                  bool
	Executable             string
	Logger                 *slog.Logger
	RuntimeFactory         func(fake.Mode) providers.IntelligenceRuntime
	LifecycleTick          time.Duration
	ClaudePermissionMode   string
	BuildIdentitySource    buildidentity.Source
	DocumentChangeProvider delivery.DocumentChangeProvider

	store                   *store.Store
	fence                   *Fence
	api                     *APIServer
	lifecycle               *lifecycle.Controller
	rotation                *lifecycle.RotationController
	supervision             *lifecycle.Supervisor
	autonomy                *autonomy.Engine
	autonomyQueue           *reconcile.Queue
	capabilities            *capabilities.Store
	contexts                *contextledger.Store
	memories                *memory.Store
	meetings                *meetings.Store
	claude                  *lifecycle.ClaudeDriver
	codex                   *lifecycle.CodexDriver
	controllerInstanceID    string
	projectionMu            sync.Mutex
	allocationMu            sync.Mutex
	admissionMu             sync.Mutex
	terminalNonceMu         sync.Mutex
	terminalNonces          map[string]string
	terminalProofs          map[string]seatprofile.Verification
	endpointStarter         func(context.Context, lifecycle.ActorEndpoint) error
	afterAdmissionStep      func(string) error
	beforeAdmissionTerminal func(string) error
	afterCodexAllocate      func(lifecycle.CodexAllocationIntent) error
	afterReservationCommit  func()
}

func (c *Coordinator) Run(ctx context.Context) error {
	if c.Logger == nil {
		c.Logger = slog.New(slog.NewJSONHandler(os.Stderr, nil))
	}
	if c.Executable == "" {
		executable, err := os.Executable()
		if err != nil {
			return err
		}
		c.Executable = executable
	}
	if c.RuntimeFactory == nil {
		c.RuntimeFactory = func(mode fake.Mode) providers.IntelligenceRuntime {
			runtime := fake.New(mode)
			runtime.Events = []providers.Event{{Kind: "fake.started", Payload: json.RawMessage(`{"source":"fake"}`)}}
			return runtime
		}
	}
	recordStore, err := store.New(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.store = recordStore
	fence, err := AcquireFence(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.fence = fence
	c.controllerInstanceID = fence.IncarnationID()
	defer fence.Close()
	lifecycleStore, err := lifecycle.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.claude = lifecycle.NewClaudeDriver("claude")
	c.claude.PermissionMode = c.ClaudePermissionMode
	c.codex = lifecycle.NewCodexDriver("codex")
	c.lifecycle = &lifecycle.Controller{Store: lifecycleStore, Drivers: map[lifecycle.Provider]lifecycle.Driver{lifecycle.ProviderClaude: c.claude, lifecycle.ProviderCodex: c.codex}, Bindings: lifecycle.OrganizationBindingVerifier{}, Handovers: lifecycle.GitHandoverVerifier{}, ControllerInstanceID: c.controllerInstanceID}
	c.rotation = &lifecycle.RotationController{Store: lifecycleStore, Control: c.lifecycle, Provisioner: c, Cutover: lifecycle.OrganizationCutover{}, Stopper: c}
	c.supervision = &lifecycle.Supervisor{Store: lifecycleStore, Control: c.lifecycle, Rotation: c.rotation}
	autonomyStore, err := autonomy.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.capabilities = capabilities.NewStore(c.RuntimeRoot)
	c.meetings, err = meetings.NewStore(c.RuntimeRoot, c.capabilities)
	if err != nil {
		return err
	}
	c.contexts, err = contextledger.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.memories, err = memory.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.autonomy = &autonomy.Engine{Store: autonomyStore, Observers: map[string]autonomy.Observer{}, Dispatcher: autonomyDispatcher{lifecycle: c.lifecycle, capabilities: c.capabilities}, Now: func() time.Time { return time.Now().UTC() }}
	c.autonomyQueue, err = reconcile.New(4, time.Second, time.Minute, func(ctx context.Context, key string) error { return c.autonomy.Reconcile(ctx, key) })
	if err != nil {
		return err
	}
	defer c.autonomyQueue.Close()
	if err := c.restoreLifecycleEndpoints(ctx); err != nil {
		return err
	}
	if c.LifecycleTick <= 0 {
		c.LifecycleTick = time.Second
	}
	if err := c.store.CleanupReservations(); err != nil {
		return err
	}
	if err := c.Recover(); err != nil {
		return err
	}
	c.api = NewAPIServer(c.RuntimeRoot, c.handle)
	if err := c.api.Listen(); err != nil {
		return err
	}
	defer c.api.Close()
	defer func() { c.claude.CloseAll(); c.codex.CloseAll(); c.releaseOwnedEndpointRuns() }()
	go c.runLifecycleSupervisor(ctx)
	c.Logger.Info("coordinator ready", "socket", c.api.SocketPath())
	return c.api.Serve(ctx)
}

func (c *Coordinator) Recover() error {
	ids, err := c.store.ExecutionIDs()
	if err != nil {
		return err
	}
	processes := ProcessManager{Executable: c.Executable, Store: c.store}
	for _, id := range ids {
		quarantined, err := c.store.Quarantined(id)
		if err != nil {
			return fmt.Errorf("inspect quarantine for %s: %w", id, err)
		}
		if quarantined {
			continue
		}
		_, requestBytes, err := c.store.LoadRequest(id)
		if err != nil {
			if quarantineErr := c.store.Quarantine(id, "immutable request is corrupt", "request.json"); quarantineErr != nil {
				return errors.Join(fmt.Errorf("load request %s: %w", id, err), fmt.Errorf("quarantine request %s: %w", id, quarantineErr))
			}
			continue
		}
		receiptPath := filepath.Join(c.store.ExecutionDir(id), "receipt.json")
		if _, err := os.Stat(receiptPath); err == nil {
			if _, err := c.store.LoadAndValidateReceipt(id, requestBytes); err != nil {
				if quarantineErr := c.store.Quarantine(id, "existing receipt conflicts with immutable execution", "request.json", "receipt.json"); quarantineErr != nil {
					return errors.Join(fmt.Errorf("validate receipt %s: %w", id, err), fmt.Errorf("quarantine receipt %s: %w", id, quarantineErr))
				}
			}
			// A valid receipt is immutable terminal truth.
			continue
		} else if !errors.Is(err, os.ErrNotExist) {
			return fmt.Errorf("stat receipt for %s: %w", id, err)
		}
		state, err := c.store.CurrentState(id)
		if err != nil {
			if quarantineErr := c.store.Quarantine(id, "state event journal is corrupt", "request.json"); quarantineErr != nil {
				return errors.Join(fmt.Errorf("load events %s: %w", id, err), fmt.Errorf("quarantine events %s: %w", id, quarantineErr))
			}
			continue
		}
		if state == domain.StateQuarantined {
			if quarantineErr := c.store.Quarantine(id, "quarantined journal state was missing its reason record", "request.json"); quarantineErr != nil {
				return fmt.Errorf("restore quarantine reason for %s: %w", id, quarantineErr)
			}
			continue
		}
		if state.Terminal() {
			if quarantineErr := c.store.Quarantine(id, "terminal execution is missing its immutable receipt", "request.json"); quarantineErr != nil {
				return fmt.Errorf("quarantine receiptless terminal execution %s: %w", id, quarantineErr)
			}
			continue
		}
		processIdentity, processErr := c.store.LoadProcess(id)
		reason := "nonterminal execution cannot be resumed by Unit 1"
		if processErr == nil {
			owned, err := processes.ExactOwner(processIdentity)
			if err != nil {
				return err
			}
			if owned {
				if err := processes.TerminateOwned(processIdentity); err != nil {
					return err
				}
				reason += "; provably owned child terminated"
			} else {
				reason += "; child ownership unprovable and process was not signaled"
			}
		} else if !errors.Is(processErr, os.ErrNotExist) {
			if quarantineErr := c.store.Quarantine(id, "persisted process identity is corrupt", "request.json", "process.json"); quarantineErr != nil {
				return errors.Join(fmt.Errorf("load process identity %s: %w", id, processErr), fmt.Errorf("quarantine process identity %s: %w", id, quarantineErr))
			}
			continue
		}
		if err := c.store.Quarantine(id, reason, "request.json", "process.json"); err != nil {
			return err
		}
		if err := c.store.ReplaceState(id, domain.StateQuarantined); err != nil {
			return fmt.Errorf("project quarantined state for %s: %w", id, err)
		}
	}
	_, err = c.repairIndex()
	return err
}

func (c *Coordinator) handle(ctx context.Context, request RequestEnvelope) ResponseEnvelope {
	if strings.HasPrefix(request.Method, "console.") {
		return c.handleConsoleView(ctx, request)
	}
	if strings.HasPrefix(request.Method, "terminal.") {
		return c.handleTerminal(ctx, request)
	}
	switch request.Method {
	case "status":
		identity := c.servingBuildIdentity()
		return ResponseEnvelope{Result: map[string]any{"ready": true, "debug": c.Debug, "runtime_release_sha": identity.Revision, "build_identity_available": identity.Available, "build_identity_modified": identity.Modified}}
	case "repair.index":
		rows, err := c.repairIndex()
		if err != nil {
			return responseError("repair_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"executions": len(rows)}}
	case "lifecycle.endpoint.register":
		var endpoint lifecycle.ActorEndpoint
		if err := json.Unmarshal(request.Params, &endpoint); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.admitAndStartLifecycleEndpoint(ctx, endpoint); err != nil {
			return responseError("endpoint_launch_failed", err)
		}
		return ResponseEnvelope{Result: endpoint}
	case "lifecycle.admission.reserve":
		request, err := lifecycle.DecodeProductionReservationRequest(bytes.NewReader(request.Params))
		if err != nil {
			return responseError("invalid_params", err)
		}
		if request.RuntimeRoot != c.RuntimeRoot {
			return responseError("production_reservation_failed", errors.New("lifecycle.production_reservation_runtime_root_mismatch"))
		}
		receipt, err := c.lifecycle.Store.ReserveProductionAdmission(request, c.servingBuildIdentity())
		if err != nil {
			return responseError("production_reservation_failed", err)
		}
		if c.afterReservationCommit != nil {
			c.afterReservationCommit()
		}
		return ResponseEnvelope{Result: receipt}
	case "lifecycle.codex.allocate":
		intent, err := lifecycle.DecodeCodexAllocationIntent(request.Params)
		if err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.allocateCodexSession(ctx, intent)
		if err != nil {
			return responseError("codex_allocation_failed", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.admission.apply":
		plan, err := lifecycle.DecodeProductionAdmissionPlan(bytes.NewReader(request.Params))
		if err != nil {
			return responseError("invalid_params", err)
		}
		endpoints, err := c.applyProductionAdmission(ctx, plan)
		if err != nil {
			return responseError("production_admission_failed", err)
		}
		return ResponseEnvelope{Result: endpoints}
	case "lifecycle.endpoint.list":
		endpoints, err := c.lifecycle.Store.Endpoints()
		if err != nil {
			return responseError("endpoint_list_failed", err)
		}
		return ResponseEnvelope{Result: endpoints}
	case "lifecycle.roster":
		roster, err := c.lifecycle.Roster()
		if err != nil {
			return responseError("roster_failed", err)
		}
		return ResponseEnvelope{Result: roster}
	case "lifecycle.context.observe":
		var params struct {
			EndpointID string `json:"endpoint_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		observation, err := c.lifecycle.ObserveContext(ctx, params.EndpointID)
		if err != nil {
			return responseError("context_observation_failed", err)
		}
		return ResponseEnvelope{Result: observation}
	case "lifecycle.control.issue":
		var params struct {
			EndpointID   string                `json:"endpoint_id"`
			Kind         lifecycle.CommandKind `json:"kind"`
			AuthorityRef string                `json:"authority_ref"`
			Instruction  string                `json:"instruction"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		endpoint, err := c.lifecycle.Store.Endpoint(params.EndpointID)
		if err != nil {
			return responseError("endpoint_not_found", err)
		}
		command := lifecycle.NewCommand(endpoint, params.Kind, params.AuthorityRef, params.Instruction, time.Now().UTC())
		status, err := c.lifecycle.Issue(command)
		if err != nil {
			return responseError("control_refused", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.control.status":
		var params struct {
			CommandID string `json:"command_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.lifecycle.Status(params.CommandID)
		if err != nil {
			return responseError("control_not_found", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.control.list":
		statuses, err := c.lifecycle.List()
		if err != nil {
			return responseError("lifecycle_list_failed", err)
		}
		return ResponseEnvelope{Result: statuses}
	case "lifecycle.rotation.create":
		var plan lifecycle.RotationPlan
		if err := json.Unmarshal(request.Params, &plan); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.rotation.Create(plan)
		if err != nil {
			return responseError("rotation_refused", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.rotation.status":
		var params struct {
			RotationID string `json:"rotation_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.rotation.Status(params.RotationID)
		if err != nil {
			return responseError("rotation_not_found", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.rotation.list":
		statuses, err := c.rotation.List()
		if err != nil {
			return responseError("rotation_list_failed", err)
		}
		return ResponseEnvelope{Result: statuses}
	case "lifecycle.supervision.create":
		var policy lifecycle.SupervisionPolicy
		if err := json.Unmarshal(request.Params, &policy); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.supervision.Create(policy)
		if err != nil {
			return responseError("supervision_refused", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.supervision.status":
		var params struct {
			PolicyID string `json:"policy_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.supervision.Status(params.PolicyID)
		if err != nil {
			return responseError("supervision_not_found", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.supervision.list":
		statuses, err := c.supervision.List()
		if err != nil {
			return responseError("supervision_list_failed", err)
		}
		return ResponseEnvelope{Result: statuses}
	case "autonomy.loop.create":
		var loop autonomy.OutcomeLoop
		if err := json.Unmarshal(request.Params, &loop); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.autonomy.Store.PutLoop(loop); err != nil {
			return responseError("autonomy_loop_refused", err)
		}
		return ResponseEnvelope{Result: loop}
	case "autonomy.loop.list":
		loops, err := c.autonomy.Store.Loops()
		if err != nil {
			return responseError("autonomy_list_failed", err)
		}
		return ResponseEnvelope{Result: loops}
	case "autonomy.loop.status":
		var params struct {
			LoopID string `json:"loop_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		loop, err := c.autonomy.Store.Loop(params.LoopID)
		if err != nil {
			return responseError("autonomy_loop_not_found", err)
		}
		occurrences, err := c.autonomy.Store.Occurrences(params.LoopID)
		if err != nil {
			return responseError("autonomy_status_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"loop": loop, "occurrences": occurrences}}
	case "autonomy.tick":
		if err := c.autonomy.Tick(ctx); err != nil {
			return responseError("autonomy_tick_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"reconciled": true}}
	case "autonomy.attention.list":
		items, err := c.autonomy.Store.Attention()
		if err != nil {
			return responseError("attention_list_failed", err)
		}
		return ResponseEnvelope{Result: items}
	case "capability.lease.create":
		var lease capabilities.Lease
		if err := json.Unmarshal(request.Params, &lease); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.capabilities.Put(lease); err != nil {
			return responseError("capability_lease_refused", err)
		}
		return ResponseEnvelope{Result: lease}
	case "capability.lease.revoke":
		var params struct {
			LeaseID string `json:"lease_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.capabilities.Revoke(params.LeaseID); err != nil {
			return responseError("capability_revoke_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"revoked": true}}
	case "meeting.artifact.admit":
		var params meetings.AdmitTranscriptRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		artifact, err := c.meetings.AdmitTranscript(params)
		if err != nil {
			return responseError("meeting_artifact_refused", err)
		}
		return ResponseEnvelope{Result: artifact}
	case "meeting.snapshot":
		var params meetings.SnapshotRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		snapshot, err := c.meetings.Snapshot(params)
		if err != nil {
			return responseError("meeting_snapshot_failed", err)
		}
		return ResponseEnvelope{Result: snapshot}
	case "meeting.interpretation.admit":
		var params meetings.MeetingInterpretation
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		interpretation, err := c.meetings.AdmitInterpretation(params)
		if err != nil {
			return responseError("meeting_interpretation_refused", err)
		}
		return ResponseEnvelope{Result: interpretation}
	case "meeting.action.decide":
		var params meetings.DecideActionRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		decision, err := c.meetings.Decide(params)
		if err != nil {
			return responseError("meeting_action_decision_refused", err)
		}
		return ResponseEnvelope{Result: decision}
	case "meeting.capability.authorize":
		var params meetings.InvocationAuthorization
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		authorization, err := c.meetings.AuthorizeInvocation(params)
		if err != nil {
			return responseError("meeting_capability_refused", err)
		}
		return ResponseEnvelope{Result: authorization}
	case "meeting.capability.receipt.admit":
		var params meetings.InvocationReceipt
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.meetings.RecordInvocationReceipt(params); err != nil {
			return responseError("meeting_capability_receipt_refused", err)
		}
		return ResponseEnvelope{Result: params}
	case "meeting.capability.reconcile":
		var params meetings.InvocationReconciliation
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.meetings.ReconcileInvocation(params); err != nil {
			return responseError("meeting_capability_reconciliation_refused", err)
		}
		return ResponseEnvelope{Result: params}
	case "meeting.action.release":
		var params meetings.ReleaseActionRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		packet, receipt, err := c.meetings.ReleaseAction(params)
		if err != nil {
			return responseError("meeting_action_release_refused", err)
		}
		return ResponseEnvelope{Result: map[string]any{"packet": packet, "receipt": receipt}}
	case "meeting.document-change.propose":
		var params meetings.ProposeDocumentChangeRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		proposal, err := c.meetings.ProposeDocumentChange(params)
		if err != nil {
			return responseError("meeting_document_change_refused", err)
		}
		return ResponseEnvelope{Result: proposal}
	case "meeting.document-change.get":
		var params meetings.GetDocumentChangeRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		material, err := c.meetings.GetDocumentChange(params)
		if err != nil {
			return responseError("meeting_document_change_not_available", err)
		}
		return ResponseEnvelope{Result: material}
	case "meeting.document-change.authorize":
		var params meetings.ReviewDocumentChangeRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		result, err := c.meetings.AuthorizeDocumentChangeReview(params)
		if err != nil {
			return responseError("meeting_document_change_authorization_refused", err)
		}
		return ResponseEnvelope{Result: result}
	case "meeting.document-change.submit":
		var params delivery.DocumentChangeRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.submitDocumentChange(ctx, params)
		if err != nil {
			return responseError("meeting_document_change_submission_failed", err)
		}
		return ResponseEnvelope{Result: status}
	case "knowledge.source.append":
		var source contextledger.SourceMessage
		if err := json.Unmarshal(request.Params, &source); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.contexts.AddSource(source); err != nil {
			return responseError("context_source_refused", err)
		}
		return ResponseEnvelope{Result: source}
	case "knowledge.summary.admit":
		var summary contextledger.Summary
		if err := json.Unmarshal(request.Params, &summary); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.contexts.AdmitSummary(summary); err != nil {
			return responseError("context_summary_refused", err)
		}
		return ResponseEnvelope{Result: summary}
	case "knowledge.context.manifest":
		var params struct {
			OrganizationID string `json:"organization_id"`
			ProjectID      string `json:"project_id"`
			SessionID      string `json:"session_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		manifest, err := c.contexts.Manifest(params.OrganizationID, params.ProjectID, params.SessionID)
		if err != nil {
			return responseError("context_manifest_failed", err)
		}
		return ResponseEnvelope{Result: manifest}
	case "knowledge.memory.put":
		var item memory.Item
		if err := json.Unmarshal(request.Params, &item); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.memories.Put(item); err != nil {
			return responseError("memory_put_refused", err)
		}
		return ResponseEnvelope{Result: item}
	case "knowledge.memory.search":
		var params struct {
			OrganizationID string `json:"organization_id"`
			ProjectID      string `json:"project_id"`
			AccessScope    string `json:"access_scope"`
			Query          string `json:"query"`
			Limit          int    `json:"limit"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		items, err := c.memories.Items(params.OrganizationID, params.ProjectID, params.AccessScope)
		if err != nil {
			return responseError("memory_load_failed", err)
		}
		index := memory.Index{Items: items}
		result, err := index.Search(ctx, params.OrganizationID, params.ProjectID, params.AccessScope, params.Query, params.Limit)
		if err != nil {
			return responseError("memory_search_failed", err)
		}
		return ResponseEnvelope{Result: result}
	case "debug.seed":
		if !c.Debug {
			return responseError("debug_disabled", errors.New("coordinator was not started with --debug"))
		}
		var params struct {
			State      domain.ExecutionState `json:"state"`
			SpawnChild bool                  `json:"spawn_child"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		id, err := c.seed(params.State, params.SpawnChild)
		if err != nil {
			return responseError("seed_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"execution_id": id}}
	case "debug.execute":
		if !c.Debug {
			return responseError("debug_disabled", errors.New("coordinator was not started with --debug"))
		}
		var params struct {
			Mode fake.Mode `json:"mode"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		id, err := c.execute(ctx, params.Mode)
		if err != nil {
			return responseError("execute_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"execution_id": id}}
	default:
		return responseError("method_not_found", fmt.Errorf("unknown method %q", request.Method))
	}
}

func (c *Coordinator) servingBuildIdentity() buildidentity.Identity {
	source := c.BuildIdentitySource
	if source == nil {
		source = buildidentity.ExecutableSource{}
	}
	return source.Current()
}

func (c *Coordinator) startLifecycleEndpoint(ctx context.Context, endpoint lifecycle.ActorEndpoint) error {
	run, err := c.lifecycle.Store.ClaimEndpointRun(endpoint, c.controllerInstanceID)
	if err != nil {
		return err
	}
	endpoint.ControllerInstanceID = run.ControllerInstanceID
	endpoint.ProcessIncarnation = run.ProcessIncarnation
	var startErr error
	if c.endpointStarter != nil {
		startErr = c.endpointStarter(ctx, endpoint)
	} else {
		switch endpoint.Provider {
		case lifecycle.ProviderClaude:
			startErr = c.claude.Start(ctx, endpoint)
		case lifecycle.ProviderCodex:
			startErr = c.codex.Start(ctx, endpoint)
		default:
			startErr = errors.New("lifecycle provider unsupported")
		}
	}
	if startErr != nil {
		_ = c.lifecycle.Store.ReleaseEndpointRun(endpoint.EndpointID, run.ControllerInstanceID, run.ProcessIncarnation)
	}
	return startErr
}

func (c *Coordinator) applyProductionAdmission(ctx context.Context, plan lifecycle.ProductionAdmissionPlan) ([]lifecycle.ActorEndpoint, error) {
	c.admissionMu.Lock()
	defer c.admissionMu.Unlock()
	if c.lifecycle == nil || c.lifecycle.Store == nil || c.lifecycle.Bindings == nil {
		return nil, errors.New("lifecycle.production_admission_unavailable")
	}
	serving := c.servingBuildIdentity()
	if err := serving.Validate(); err != nil {
		return nil, fmt.Errorf("lifecycle.production_admission_serving_build_invalid: %w", err)
	}
	if plan.RuntimeReleaseSHA != serving.Revision {
		return nil, errors.New("lifecycle.production_admission_runtime_release_mismatch")
	}
	if plan.RuntimeRoot != c.RuntimeRoot {
		return nil, errors.New("lifecycle.production_admission_runtime_root_mismatch")
	}
	if plan.ClaudePermissionMode != c.ClaudePermissionMode {
		return nil, errors.New("lifecycle.production_admission_claude_permission_mismatch")
	}
	if err := plan.VerifyReservation(); err != nil {
		return nil, err
	}
	if err := plan.VerifyCodexAllocation(); err != nil {
		return nil, err
	}
	endpoints, err := plan.ActorEndpoints(time.Now().UTC())
	if err != nil {
		return nil, err
	}
	recorded, err := c.lifecycle.Store.ProductionAdmissionRecorded(plan)
	if err != nil {
		return nil, err
	}
	storedEndpoints, err := c.lifecycle.Store.Endpoints()
	if err != nil {
		return nil, err
	}
	for _, expected := range endpoints {
		if err := c.lifecycle.Bindings.VerifyBinding(expected); err != nil {
			return nil, err
		}
		for _, stored := range storedEndpoints {
			if stored.OrganizationID == expected.OrganizationID && stored.ProjectID == expected.ProjectID && stored.Seat == expected.Seat && stored.State == lifecycle.EndpointActive && stored.EndpointID != expected.EndpointID {
				return nil, errors.New("lifecycle.production_admission_active_endpoint_conflict")
			}
			if stored.EndpointID != expected.EndpointID {
				continue
			}
			if !recorded {
				return nil, errors.New("lifecycle.production_admission_preexisting_endpoint")
			}
			if !sameProductionEndpointIdentity(stored, expected) {
				return nil, lifecycle.ErrIdentityConflict
			}
			if run, runErr := c.lifecycle.Store.LatestEndpointRun(expected.EndpointID); runErr == nil && (run.EndpointID != expected.EndpointID || run.ControllerID != expected.ControllerID || run.ProviderSessionID != expected.ProviderSessionID) {
				return nil, errors.New("lifecycle.production_admission_run_identity_mismatch")
			}
		}
	}
	if err := c.lifecycle.Store.RecordProductionAdmission(plan); err != nil {
		return nil, err
	}
	if err := c.lifecycle.Store.AppendProductionAdmissionEvent(lifecycle.ProductionAdmissionEvent{SchemaVersion: lifecycle.SchemaVersion, AdmissionID: plan.AdmissionID, State: lifecycle.ProductionAdmissionIntentRecorded, OccurredAt: time.Now().UTC()}); err != nil {
		return nil, err
	}
	result := make([]lifecycle.ActorEndpoint, 0, len(endpoints))
	for _, expected := range endpoints {
		stored, storedErr := c.lifecycle.Store.Endpoint(expected.EndpointID)
		if errors.Is(storedErr, os.ErrNotExist) {
			if err := c.admitAndStartProductionLifecycleEndpoint(ctx, expected); err != nil {
				return nil, err
			}
			if err := c.lifecycle.Store.AppendProductionAdmissionEvent(productionAdmissionStartedEvent(plan.AdmissionID, expected)); err != nil {
				return nil, err
			}
			if c.afterAdmissionStep != nil {
				if err := c.afterAdmissionStep(expected.Seat); err != nil {
					return nil, err
				}
			}
			result = append(result, expected)
			continue
		}
		if storedErr != nil {
			return nil, storedErr
		}
		if run, runErr := c.lifecycle.Store.LatestEndpointRun(stored.EndpointID); runErr == nil && run.State == lifecycle.EndpointRunClaimed && run.ControllerInstanceID == c.controllerInstanceID && run.ControllerID == stored.ControllerID && run.ProviderSessionID == stored.ProviderSessionID {
			if err := c.lifecycle.Store.AppendProductionAdmissionEvent(productionAdmissionStartedEvent(plan.AdmissionID, stored)); err != nil {
				return nil, err
			}
			result = append(result, stored)
			continue
		}
		if stored.State != lifecycle.EndpointActive && stored.State != lifecycle.EndpointDisconnected && stored.State != lifecycle.EndpointProvisional {
			return nil, errors.New("lifecycle.production_admission_endpoint_not_restartable")
		}
		if err := c.startLifecycleEndpoint(ctx, stored); err != nil {
			return nil, err
		}
		if err := c.lifecycle.Store.AppendProductionAdmissionEvent(productionAdmissionStartedEvent(plan.AdmissionID, stored)); err != nil {
			return nil, err
		}
		if c.afterAdmissionStep != nil {
			if err := c.afterAdmissionStep(stored.Seat); err != nil {
				return nil, err
			}
		}
		result = append(result, stored)
	}
	for i := range result {
		from := result[i].State
		if from == lifecycle.EndpointProvisional || from == lifecycle.EndpointDisconnected {
			if err := c.lifecycle.Store.TransitionEndpoint(result[i].EndpointID, from, lifecycle.EndpointActive, "reviewed production triad fully started"); err != nil {
				return nil, err
			}
			result[i].State = lifecycle.EndpointActive
		}
	}
	if c.beforeAdmissionTerminal != nil {
		if err := c.beforeAdmissionTerminal(plan.AdmissionID); err != nil {
			return nil, err
		}
	}
	if err := c.lifecycle.Store.AppendProductionAdmissionEvent(lifecycle.ProductionAdmissionEvent{SchemaVersion: lifecycle.SchemaVersion, AdmissionID: plan.AdmissionID, State: lifecycle.ProductionAdmissionTriadActivated, OccurredAt: time.Now().UTC()}); err != nil {
		return nil, err
	}
	return result, nil
}

func productionAdmissionStartedEvent(admissionID string, endpoint lifecycle.ActorEndpoint) lifecycle.ProductionAdmissionEvent {
	return lifecycle.ProductionAdmissionEvent{SchemaVersion: lifecycle.SchemaVersion, AdmissionID: admissionID, State: lifecycle.ProductionAdmissionProviderStarted, Seat: endpoint.Seat, BindingID: endpoint.BindingID, EndpointID: endpoint.EndpointID, ControllerID: endpoint.ControllerID, ProviderSessionID: endpoint.ProviderSessionID, OccurredAt: time.Now().UTC()}
}

func sameProductionEndpointIdentity(stored, expected lifecycle.ActorEndpoint) bool {
	return stored.SchemaVersion == expected.SchemaVersion && stored.AdmissionID == expected.AdmissionID && stored.EndpointID == expected.EndpointID && stored.OrganizationID == expected.OrganizationID && stored.ProjectID == expected.ProjectID && stored.Seat == expected.Seat && stored.BindingID == expected.BindingID && stored.LeaseEpoch == expected.LeaseEpoch && stored.RuntimeID == expected.RuntimeID && stored.BindingRoot == expected.BindingRoot && strings.Join(stored.DeclaredSeats, ",") == strings.Join(expected.DeclaredSeats, ",") && stored.CapsuleID == expected.CapsuleID && stored.CapsuleRef == expected.CapsuleRef && stored.CapsuleSHA256 == expected.CapsuleSHA256 && stored.ExternalSubjectID == expected.ExternalSubjectID && stored.ExternalSubject == expected.ExternalSubject && stored.Provider == expected.Provider && stored.ProviderSessionID == expected.ProviderSessionID && stored.Mode == expected.Mode && stored.ControllerID == expected.ControllerID && stored.Generation == expected.Generation && stored.Worktree == expected.Worktree && stored.Agent == expected.Agent && stored.Capabilities == expected.Capabilities
}

func (c *Coordinator) allocateCodexSession(ctx context.Context, intent lifecycle.CodexAllocationIntent) (lifecycle.CodexAllocationStatus, error) {
	c.allocationMu.Lock()
	defer c.allocationMu.Unlock()
	if c.lifecycle == nil || c.lifecycle.Store == nil || c.codex == nil {
		return lifecycle.CodexAllocationStatus{}, errors.New("lifecycle.codex_allocator_unavailable")
	}
	status, err := c.lifecycle.Store.CodexAllocationStatus(intent.AllocationID)
	if err == nil {
		if status.Intent != intent {
			return status, lifecycle.ErrIdentityConflict
		}
		if status.Terminal == nil {
			if holdErr := c.lifecycle.Store.HoldCodexAllocation(intent.AllocationID, "prior thread/start outcome is unresolved; blind retry refused", time.Now().UTC()); holdErr != nil {
				return status, holdErr
			}
			return c.lifecycle.Store.CodexAllocationStatus(intent.AllocationID)
		}
		return status, nil
	}
	if !errors.Is(err, os.ErrNotExist) {
		return lifecycle.CodexAllocationStatus{}, err
	}
	if _, err := c.lifecycle.Store.BeginCodexAllocation(intent); err != nil {
		return lifecycle.CodexAllocationStatus{}, err
	}
	providerSessionID, allocationErr := c.codex.Allocate(ctx, intent)
	if allocationErr != nil {
		reason := "provider refused fresh Codex thread allocation before a session id was observed"
		terminal := c.lifecycle.Store.RefuseCodexAllocation
		if lifecycle.IsCodexAllocationAmbiguous(allocationErr) {
			reason = "thread/start outcome is uncertain; blind retry refused and no binding or endpoint may be recorded"
			terminal = c.lifecycle.Store.HoldCodexAllocation
		}
		if err := terminal(intent.AllocationID, reason, time.Now().UTC()); err != nil {
			return lifecycle.CodexAllocationStatus{}, errors.Join(allocationErr, err)
		}
		return c.lifecycle.Store.CodexAllocationStatus(intent.AllocationID)
	}
	if c.afterCodexAllocate != nil {
		if err := c.afterCodexAllocate(intent); err != nil {
			return lifecycle.CodexAllocationStatus{}, err
		}
	}
	if err := c.lifecycle.Store.CompleteCodexAllocation(intent.AllocationID, providerSessionID, time.Now().UTC()); err != nil {
		return lifecycle.CodexAllocationStatus{}, err
	}
	return c.lifecycle.Store.CodexAllocationStatus(intent.AllocationID)
}

func (c *Coordinator) closeLifecycleEndpoint(endpoint lifecycle.ActorEndpoint) error {
	run, runErr := c.lifecycle.Store.LatestEndpointRun(endpoint.EndpointID)
	if runErr == nil {
		endpoint.ControllerInstanceID = run.ControllerInstanceID
		endpoint.ProcessIncarnation = run.ProcessIncarnation
	}
	var err error
	switch endpoint.Provider {
	case lifecycle.ProviderClaude:
		err = c.claude.Close(endpoint.EndpointID)
	case lifecycle.ProviderCodex:
		err = c.codex.Close(endpoint.EndpointID)
	}
	if err != nil {
		return err
	}
	if runErr == nil && run.State == lifecycle.EndpointRunClaimed && run.ControllerInstanceID == c.controllerInstanceID {
		return c.lifecycle.Store.ReleaseEndpointRun(endpoint.EndpointID, run.ControllerInstanceID, run.ProcessIncarnation)
	}
	return nil
}

func (c *Coordinator) Provision(ctx context.Context, endpoint lifecycle.ActorEndpoint) error {
	if endpoint.State != lifecycle.EndpointProvisional {
		return errors.New("lifecycle successor must be provisional")
	}
	return c.admitAndStartLifecycleEndpoint(ctx, endpoint)
}

func (c *Coordinator) Stop(_ context.Context, endpoint lifecycle.ActorEndpoint) error {
	return c.closeLifecycleEndpoint(endpoint)
}

func (c *Coordinator) admitAndStartLifecycleEndpoint(ctx context.Context, endpoint lifecycle.ActorEndpoint) error {
	return c.admitAndStartLifecycleEndpointWithRegistration(ctx, endpoint, false)
}

func (c *Coordinator) admitAndStartProductionLifecycleEndpoint(ctx context.Context, endpoint lifecycle.ActorEndpoint) error {
	return c.admitAndStartLifecycleEndpointWithRegistration(ctx, endpoint, true)
}

func (c *Coordinator) admitAndStartLifecycleEndpointWithRegistration(ctx context.Context, endpoint lifecycle.ActorEndpoint, production bool) error {
	prior, priorErr := c.lifecycle.Store.Endpoint(endpoint.EndpointID)
	var registerErr error
	if production {
		registerErr = c.lifecycle.RegisterProductionEndpoint(endpoint)
	} else {
		registerErr = c.lifecycle.RegisterEndpoint(endpoint)
	}
	if registerErr != nil {
		return registerErr
	}
	if err := c.startLifecycleEndpoint(ctx, endpoint); err != nil {
		if endpoint.State == lifecycle.EndpointActive {
			_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointActive, lifecycle.EndpointDisconnected, "managed provider failed to start")
		} else {
			_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointProvisional, lifecycle.EndpointRetired, "provisional provider failed to start")
		}
		return err
	}
	if priorErr == nil && prior.State == lifecycle.EndpointDisconnected {
		if err := c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointDisconnected, lifecycle.EndpointActive, "managed provider reconnected"); err != nil {
			_ = c.closeLifecycleEndpoint(endpoint)
			return err
		}
	}
	return nil
}

func (c *Coordinator) restoreLifecycleEndpoints(ctx context.Context) error {
	endpoints, err := c.lifecycle.Store.Endpoints()
	if err != nil {
		return err
	}
	for _, endpoint := range endpoints {
		if (endpoint.State != lifecycle.EndpointActive && endpoint.State != lifecycle.EndpointProvisional) || endpoint.OwnershipExpiresAt.Before(time.Now().UTC()) {
			continue
		}
		if required, requirementErr := c.lifecycle.Store.ProductionAdmissionRequired(endpoint); requirementErr != nil {
			return requirementErr
		} else if required {
			if err := c.lifecycle.Store.VerifyProductionEndpointAdmission(endpoint, true); err != nil {
				if c.Logger != nil {
					c.Logger.Error("production admission endpoint restore refused", "endpoint_id", endpoint.EndpointID, "error", err)
				}
				continue
			}
		}
		if endpoint.State == lifecycle.EndpointActive {
			if err := c.lifecycle.Bindings.VerifyBinding(endpoint); err != nil {
				c.Logger.Error("lifecycle endpoint binding restore refused", "endpoint_id", endpoint.EndpointID, "error", err)
				_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointActive, lifecycle.EndpointDisconnected, "binding verification failed before provider restore")
				continue
			}
		}
		switch endpoint.Provider {
		case lifecycle.ProviderClaude:
			hasConversation, evidenceErr := c.lifecycleEndpointHasInjection(endpoint.EndpointID)
			if evidenceErr != nil {
				return evidenceErr
			}
			var restoreErr error
			if hasConversation {
				restoreErr = c.claude.Restore(ctx, endpoint)
			} else {
				// Claude does not persist a --session-id until the first turn.
				// Starting a zero-injection endpoint is safe; attempting --resume
				// would create a decorative process that fails on first control.
				restoreErr = c.claude.Start(ctx, endpoint)
			}
			if restoreErr != nil {
				c.Logger.Error("restore Claude lifecycle endpoint failed", "endpoint_id", endpoint.EndpointID, "error", restoreErr)
				if endpoint.State == lifecycle.EndpointActive {
					_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointActive, lifecycle.EndpointDisconnected, "provider restore failed")
				} else {
					_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointProvisional, lifecycle.EndpointRetired, "provisional provider restore failed")
				}
				continue
			}
		case lifecycle.ProviderCodex:
			if err := c.codex.Start(ctx, endpoint); err != nil {
				c.Logger.Error("restore Codex lifecycle endpoint failed", "endpoint_id", endpoint.EndpointID, "error", err)
				if endpoint.State == lifecycle.EndpointActive {
					_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointActive, lifecycle.EndpointDisconnected, "provider restore failed")
				} else {
					_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointProvisional, lifecycle.EndpointRetired, "provisional provider restore failed")
				}
				continue
			}
		}
	}
	return nil
}

func (c *Coordinator) lifecycleEndpointHasInjection(endpointID string) (bool, error) {
	commands, err := c.lifecycle.List()
	if err != nil {
		return false, err
	}
	for _, command := range commands {
		if command.Command.EndpointID == endpointID && len(command.Injections) > 0 {
			return true, nil
		}
	}
	return false, nil
}

func (c *Coordinator) runLifecycleSupervisor(ctx context.Context) {
	ticker := time.NewTicker(c.LifecycleTick)
	defer ticker.Stop()
	for {
		select {
		case <-ctx.Done():
			return
		case <-ticker.C:
			if err := c.renewOwnedLifecycleEndpoints(time.Now().UTC()); err != nil && c.Logger != nil {
				c.Logger.Error("endpoint ownership renewal failed", "error", err)
			}
			if err := c.lifecycle.Tick(ctx); err != nil && c.Logger != nil {
				c.Logger.Error("lifecycle reconciliation failed", "error", err)
			}
			if err := c.rotation.Tick(ctx); err != nil && c.Logger != nil {
				c.Logger.Error("rotation reconciliation failed", "error", err)
			}
			if err := c.supervision.Tick(ctx); err != nil && c.Logger != nil {
				c.Logger.Error("standing supervision reconciliation failed", "error", err)
			}
			loops, loopErr := c.autonomy.Store.Loops()
			if loopErr != nil && c.Logger != nil {
				c.Logger.Error("outcome-loop census failed", "error", loopErr)
			}
			for _, loop := range loops {
				if loop.Enabled {
					_ = c.autonomyQueue.Add(loop.LoopID)
				}
			}
			c.reconcileOutcomeReceipts()
		}
	}
}

func (c *Coordinator) renewOwnedLifecycleEndpoints(now time.Time) error {
	endpoints, err := c.lifecycle.Store.Endpoints()
	if err != nil {
		return err
	}
	var failures []error
	for _, endpoint := range endpoints {
		if endpoint.State != lifecycle.EndpointActive || endpoint.OwnershipExpiresAt.Sub(now) > lifecycle.EndpointRenewalLeadTime {
			continue
		}
		request := lifecycle.EndpointOwnershipRenewalRequest{SchemaVersion: lifecycle.SchemaVersion, RenewalID: domain.MustNewID("renewal"), EndpointID: endpoint.EndpointID, ControllerID: endpoint.ControllerID, BindingID: endpoint.BindingID, LeaseEpoch: endpoint.LeaseEpoch, Generation: endpoint.Generation, TTLSeconds: int64(lifecycle.DefaultEndpointOwnershipTTL / time.Second), RequestedAt: now}
		if _, err := c.lifecycle.RenewEndpointOwnership(request); err != nil {
			failures = append(failures, fmt.Errorf("%s: %w", endpoint.EndpointID, err))
		}
	}
	return errors.Join(failures...)
}

type autonomyDispatcher struct {
	lifecycle    *lifecycle.Controller
	capabilities *capabilities.Store
}

func (d autonomyDispatcher) Dispatch(_ context.Context, loop autonomy.OutcomeLoop, occurrence autonomy.Occurrence) (string, error) {
	if !loop.Isolation.ReadyAt(time.Now().UTC()) {
		return "", errors.New("autonomy.isolation_not_enforced")
	}
	if err := d.capabilities.Authorize(loop.CapabilityLeaseID, loop.OrganizationID, loop.ProjectID, loop.LoopID, loop.RequiredOperation, loop.RequiredResource); err != nil {
		return "", err
	}
	endpoint, err := d.lifecycle.Store.Endpoint(loop.ExecutorEndpointID)
	if err != nil {
		return "", err
	}
	command := lifecycle.NewCommand(endpoint, lifecycle.CommandOutcomeOccurrence, loop.AuthorityRef, loop.Instruction+"\nOccurrence: "+occurrence.OccurrenceID+"\nIdempotency key: "+occurrence.IdempotencyKey, time.Now().UTC())
	command.CausationRef = occurrence.OccurrenceID
	status, err := d.lifecycle.Issue(command)
	if err != nil {
		return "", err
	}
	return status.Command.CommandID, nil
}

func (c *Coordinator) reconcileOutcomeReceipts() {
	loops, err := c.autonomy.Store.Loops()
	if err != nil {
		return
	}
	for _, loop := range loops {
		occurrences, _ := c.autonomy.Store.Occurrences(loop.LoopID)
		for _, occurrence := range occurrences {
			if occurrence.State != autonomy.OccurrenceDispatched || occurrence.CommandID == "" {
				continue
			}
			status, err := c.lifecycle.Status(occurrence.CommandID)
			if err != nil {
				continue
			}
			if status.State == lifecycle.StateCompleted {
				_ = c.autonomy.Complete(occurrence.OccurrenceID, true, "binding-fenced receipt admitted")
			}
			if status.State == lifecycle.StateHeld || status.State == lifecycle.StateRefused || status.State == lifecycle.StateExpired {
				_ = c.autonomy.Complete(occurrence.OccurrenceID, false, string(status.State))
			}
		}
	}
}

func (c *Coordinator) releaseOwnedEndpointRuns() {
	endpoints, err := c.lifecycle.Store.Endpoints()
	if err != nil {
		return
	}
	for _, endpoint := range endpoints {
		run, err := c.lifecycle.Store.LatestEndpointRun(endpoint.EndpointID)
		if err == nil && run.State == lifecycle.EndpointRunClaimed && run.ControllerInstanceID == c.controllerInstanceID {
			_ = c.lifecycle.Store.ReleaseEndpointRun(endpoint.EndpointID, run.ControllerInstanceID, run.ProcessIncarnation)
		}
	}
}

func responseError(code string, err error) ResponseEnvelope {
	return ResponseEnvelope{Error: &ErrorEnvelope{Code: code, Message: err.Error()}}
}

func (c *Coordinator) seed(target domain.ExecutionState, spawn bool) (domain.ExecutionID, error) {
	executionID := domain.ExecutionID(domain.MustNewID(domain.ExecutionPrefix))
	request := domain.ExecutionRequest{
		SchemaVersion:  1,
		ExecutionID:    executionID,
		OrganizationID: domain.OrganizationID(domain.MustNewID(domain.OrganizationPrefix)),
		TurnID:         domain.TurnID(domain.MustNewID(domain.TurnPrefix)),
		CreatedAt:      time.Now().UTC(),
		Debug:          true,
	}
	if _, err := c.store.CreateRequest(request); err != nil {
		return "", err
	}
	path, err := statePath(target)
	if err != nil {
		return "", err
	}
	var previous domain.ExecutionState
	for _, next := range path {
		if previous != "" {
			if err := domain.ValidateTransition(previous, next); err != nil {
				return "", err
			}
		}
		if err := c.store.AppendEvent(domain.ExecutionEvent{SchemaVersion: 1, ExecutionID: executionID, From: previous, To: next, Reason: "debug fault-injection seed"}); err != nil {
			return "", err
		}
		previous = next
	}
	if err := c.store.ReplaceState(executionID, target); err != nil {
		return "", err
	}
	if spawn {
		if target != domain.StateRunning {
			return "", errors.New("synthetic child may only be spawned for RUNNING")
		}
		manager := ProcessManager{Executable: c.Executable, Store: c.store}
		if _, err := manager.StartSynthetic(executionID); err != nil {
			return "", err
		}
	}
	_, err = c.repairIndex()
	return executionID, err
}

func (c *Coordinator) execute(ctx context.Context, mode fake.Mode) (domain.ExecutionID, error) {
	switch mode {
	case fake.Complete, fake.Fail, fake.Block:
	default:
		return "", fmt.Errorf("unsupported fake runtime mode %q", mode)
	}
	executionID := domain.ExecutionID(domain.MustNewID(domain.ExecutionPrefix))
	payload, _ := json.Marshal(map[string]any{"runtime": "fake", "mode": mode})
	request := domain.ExecutionRequest{
		SchemaVersion:  1,
		ExecutionID:    executionID,
		OrganizationID: domain.OrganizationID(domain.MustNewID(domain.OrganizationPrefix)),
		TurnID:         domain.TurnID(domain.MustNewID(domain.TurnPrefix)),
		CreatedAt:      time.Now().UTC(),
		Debug:          true,
		Payload:        payload,
	}
	requestBytes, err := c.store.CreateRequest(request)
	if err != nil {
		return "", err
	}
	if err := c.appendTransition(executionID, "", domain.StateQueued, "debug execution created"); err != nil {
		return "", err
	}
	if err := c.appendTransition(executionID, domain.StateQueued, domain.StateAdmitted, "debug execution admitted"); err != nil {
		return "", err
	}
	if err := c.appendTransition(executionID, domain.StateAdmitted, domain.StatePreparing, "fake runtime preparing"); err != nil {
		return "", err
	}
	runtime := c.RuntimeFactory(mode)
	if _, err := runtime.Probe(ctx); err != nil {
		if finishErr := c.finishExecution(executionID, requestBytes, domain.StatePreparing, domain.StateFailed, "runtime probe failed: "+err.Error()); finishErr != nil {
			return "", errors.Join(err, finishErr)
		}
		return executionID, nil
	}
	handle, err := runtime.Start(ctx, providers.TurnRequest{
		ExecutionID: executionID,
		TurnID:      request.TurnID,
		Input:       payload,
	}, func(event providers.Event) error {
		data, err := json.Marshal(event)
		if err != nil {
			return err
		}
		return c.store.AppendRuntimeEvent(executionID, data)
	})
	if err != nil {
		if finishErr := c.finishExecution(executionID, requestBytes, domain.StatePreparing, domain.StateFailed, "runtime start failed: "+err.Error()); finishErr != nil {
			return "", errors.Join(err, finishErr)
		}
		return executionID, nil
	}
	if err := c.appendTransition(executionID, domain.StatePreparing, domain.StateRunning, "fake runtime started"); err != nil {
		return "", err
	}
	go func() {
		result, waitErr := runtime.Wait(ctx, handle)
		if ctx.Err() != nil {
			return
		}
		if waitErr != nil {
			if err := c.finishExecution(executionID, requestBytes, domain.StateRunning, domain.StateFailed, "runtime failed: "+waitErr.Error()); err != nil {
				c.Logger.Error("finish failed debug execution", "execution_id", executionID, "error", err)
			}
			return
		}
		if !result.Completed {
			if err := c.finishExecution(executionID, requestBytes, domain.StateRunning, domain.StateFailed, "runtime ended without completion"); err != nil {
				c.Logger.Error("finish incomplete debug execution", "execution_id", executionID, "error", err)
			}
			return
		}
		if err := c.appendTransition(executionID, domain.StateRunning, domain.StateVerifying, "fake result entered verification"); err != nil {
			c.Logger.Error("verify debug execution", "execution_id", executionID, "error", err)
			return
		}
		if err := c.finishExecution(executionID, requestBytes, domain.StateVerifying, domain.StateSucceeded, "fake runtime completed"); err != nil {
			c.Logger.Error("finish completed debug execution", "execution_id", executionID, "error", err)
		}
	}()
	return executionID, nil
}

func (c *Coordinator) appendTransition(id domain.ExecutionID, from, to domain.ExecutionState, reason string) error {
	if err := c.store.AppendEvent(domain.ExecutionEvent{
		SchemaVersion: 1,
		ExecutionID:   id,
		From:          from,
		To:            to,
		Reason:        reason,
	}); err != nil {
		return err
	}
	return c.store.ReplaceState(id, to)
}

func (c *Coordinator) finishExecution(
	id domain.ExecutionID,
	requestBytes []byte,
	from domain.ExecutionState,
	to domain.ExecutionState,
	reason string,
) error {
	c.projectionMu.Lock()
	defer c.projectionMu.Unlock()
	if err := c.appendTransition(id, from, to, reason); err != nil {
		return err
	}
	receipt := domain.ExecutionReceipt{
		SchemaVersion: 1,
		ReceiptID:     domain.ReceiptID(domain.MustNewID(domain.ReceiptPrefix)),
		ExecutionID:   id,
		RequestDigest: domain.Digest(requestBytes),
		State:         to,
		CompletedAt:   time.Now().UTC(),
		Reason:        reason,
	}
	if _, err := c.store.CreateReceipt(receipt, requestBytes); err != nil {
		return err
	}
	_, err := c.store.RepairIndex()
	return err
}

func (c *Coordinator) repairIndex() ([]store.IndexRow, error) {
	c.projectionMu.Lock()
	defer c.projectionMu.Unlock()
	return c.store.RepairIndex()
}

func statePath(target domain.ExecutionState) ([]domain.ExecutionState, error) {
	base := []domain.ExecutionState{domain.StateQueued}
	switch target {
	case domain.StateQueued:
		return base, nil
	case domain.StateAdmitted:
		return append(base, domain.StateAdmitted), nil
	case domain.StatePreparing:
		return append(base, domain.StateAdmitted, domain.StatePreparing), nil
	case domain.StateRunning:
		return append(base, domain.StateAdmitted, domain.StatePreparing, domain.StateRunning), nil
	case domain.StateWaitingApproval:
		return append(base, domain.StateAdmitted, domain.StatePreparing, domain.StateRunning, domain.StateWaitingApproval), nil
	case domain.StateVerifying:
		return append(base, domain.StateAdmitted, domain.StatePreparing, domain.StateRunning, domain.StateVerifying), nil
	case domain.StateCancelling:
		return append(base, domain.StateAdmitted, domain.StatePreparing, domain.StateRunning, domain.StateCancelling), nil
	default:
		return nil, fmt.Errorf("debug seed does not support state %s", target)
	}
}
```

### Source: `internal/service/fence.go`

SHA-256: `12cd2530b5cc4216cf22a63aad479e17568fed17dc08db9089516cf6059c7837`. Full file, 89 original lines.

```go
package service

import (
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"time"

	"golang.org/x/sys/unix"

	"github.com/zeroemployeeorg/zero-employee/internal/domain"
)

var ErrCoordinatorOwned = errors.New("runtime root already has a coordinator owner")

type Fence struct {
	file    *os.File
	path    string
	leaseID domain.LeaseID
}

type leaseRecord struct {
	SchemaVersion int            `json:"schema_version"`
	LeaseID       domain.LeaseID `json:"lease_id"`
	PID           int            `json:"pid"`
	AcquiredAt    time.Time      `json:"acquired_at"`
}

func AcquireFence(runtimeRoot string) (*Fence, error) {
	dir := filepath.Join(runtimeRoot, "service")
	if err := os.MkdirAll(dir, 0o700); err != nil {
		return nil, err
	}
	path := filepath.Join(dir, "coordinator.lock")
	file, err := os.OpenFile(path, os.O_CREATE|os.O_RDWR, 0o600)
	if err != nil {
		return nil, err
	}
	if err := unix.Flock(int(file.Fd()), unix.LOCK_EX|unix.LOCK_NB); err != nil {
		file.Close()
		if errors.Is(err, unix.EWOULDBLOCK) {
			return nil, ErrCoordinatorOwned
		}
		return nil, err
	}
	record := leaseRecord{
		SchemaVersion: 1,
		LeaseID:       domain.LeaseID(domain.MustNewID(domain.LeasePrefix)),
		PID:           os.Getpid(),
		AcquiredAt:    time.Now().UTC(),
	}
	data, _ := json.MarshalIndent(record, "", "  ")
	if err := file.Truncate(0); err != nil {
		file.Close()
		return nil, err
	}
	if _, err := file.Seek(0, 0); err != nil {
		file.Close()
		return nil, err
	}
	if _, err := file.Write(append(data, '\n')); err != nil {
		file.Close()
		return nil, err
	}
	if err := file.Sync(); err != nil {
		file.Close()
		return nil, fmt.Errorf("sync coordinator lease: %w", err)
	}
	return &Fence{file: file, path: path, leaseID: record.LeaseID}, nil
}

func (f *Fence) IncarnationID() string {
	if f == nil {
		return ""
	}
	return string(f.leaseID)
}

func (f *Fence) Close() error {
	if f == nil || f.file == nil {
		return nil
	}
	if err := unix.Flock(int(f.file.Fd()), unix.LOCK_UN); err != nil {
		return err
	}
	return f.file.Close()
}
```

### Source: `internal/service/peer_darwin.go`

SHA-256: `f678a403e69826f6951451a0a97f9c4a55eec7c7d9912a016736b1dc64c33cde`. Full file, 32 original lines.

```go
//go:build darwin

package service

import (
	"fmt"
	"net"
	"os"

	"golang.org/x/sys/unix"
)

func verifyPeerOwner(conn *net.UnixConn) error {
	raw, err := conn.SyscallConn()
	if err != nil {
		return err
	}
	var credential *unix.Xucred
	var socketErr error
	if err := raw.Control(func(fd uintptr) {
		credential, socketErr = unix.GetsockoptXucred(int(fd), unix.SOL_LOCAL, unix.LOCAL_PEERCRED)
	}); err != nil {
		return err
	}
	if socketErr != nil {
		return socketErr
	}
	if credential.Uid != uint32(os.Geteuid()) {
		return fmt.Errorf("peer uid %d does not match coordinator uid", credential.Uid)
	}
	return nil
}
```

### Source: `internal/service/peer_linux.go`

SHA-256: `24798ead67ff0693ead0838bb9be94e59205e5210cff5fac5b275dab15a6a618`. Full file, 32 original lines.

```go
//go:build linux

package service

import (
	"fmt"
	"net"
	"os"

	"golang.org/x/sys/unix"
)

func verifyPeerOwner(conn *net.UnixConn) error {
	raw, err := conn.SyscallConn()
	if err != nil {
		return err
	}
	var credential *unix.Ucred
	var socketErr error
	if err := raw.Control(func(fd uintptr) {
		credential, socketErr = unix.GetsockoptUcred(int(fd), unix.SOL_SOCKET, unix.SO_PEERCRED)
	}); err != nil {
		return err
	}
	if socketErr != nil {
		return socketErr
	}
	if credential.Uid != uint32(os.Geteuid()) {
		return fmt.Errorf("peer uid %d does not match coordinator uid", credential.Uid)
	}
	return nil
}
```

### Source: `internal/service/peer_other.go`

SHA-256: `2d0955f45e2777ee67b2441f60fce56a42c538553b264baabd416d0c94f74ded`. Full file, 9 original lines.

```go
//go:build !darwin && !linux

package service

import "net"

func verifyPeerOwner(*net.UnixConn) error {
	return nil
}
```

### Source: `internal/service/recovery_test.go`

SHA-256: `f88b862e78d1fe521d17275fcfcfc38a089e0c38643aaa033bc582906f8a4c6b`. Full file, 650 original lines.

```go
package service

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"log/slog"
	"os"
	"os/exec"
	"path/filepath"
	"runtime"
	"strings"
	"sync"
	"syscall"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/providers"
	"github.com/zeroemployeeorg/zero-employee/internal/providers/fake"
	"github.com/zeroemployeeorg/zero-employee/internal/store"
)

var (
	buildOnce sync.Once
	zeoBinary string
	buildErr  error
)

type gatedRuntime struct {
	gate <-chan struct{}
}

func (r gatedRuntime) Probe(context.Context) (providers.Capabilities, error) {
	return providers.Capabilities{Runtime: "gated-fake", RuntimeVersion: "1", Streaming: true}, nil
}

func (r gatedRuntime) Start(_ context.Context, request providers.TurnRequest, emit providers.EventSink) (providers.TurnHandle, error) {
	if err := emit(providers.Event{Kind: "gated.started"}); err != nil {
		return providers.TurnHandle{}, err
	}
	return providers.TurnHandle{
		RuntimeID: domain.RuntimeID(domain.MustNewID(domain.RuntimePrefix)),
		TurnID:    request.TurnID,
	}, nil
}

func (r gatedRuntime) Resume(context.Context, providers.ResumeRequest, providers.EventSink) (providers.TurnHandle, error) {
	return providers.TurnHandle{}, errors.New("resume unsupported")
}

func (r gatedRuntime) Cancel(context.Context, providers.TurnHandle) error { return nil }

func (r gatedRuntime) Wait(ctx context.Context, _ providers.TurnHandle) (providers.TurnResult, error) {
	select {
	case <-r.gate:
		return providers.TurnResult{Completed: true}, nil
	case <-ctx.Done():
		return providers.TurnResult{}, ctx.Err()
	}
}

func testBinary(t *testing.T) string {
	t.Helper()
	if configured := os.Getenv("ZEO_TEST_BINARY"); configured != "" {
		return configured
	}
	buildOnce.Do(func() {
		dir, err := os.MkdirTemp("", "zeo-unit1-binary-*")
		if err != nil {
			buildErr = err
			return
		}
		zeoBinary = filepath.Join(dir, "zeo")
		command := exec.Command("go", "build", "-o", zeoBinary, "../../cmd/zeo")
		command.Env = os.Environ()
		output, err := command.CombinedOutput()
		if err != nil {
			buildErr = errors.New(string(output))
		}
	})
	if buildErr != nil {
		t.Fatal(buildErr)
	}
	return zeoBinary
}

func shortTempDir(t *testing.T) string {
	t.Helper()
	dir, err := os.MkdirTemp("/tmp", "zeo-u1-*")
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = os.RemoveAll(dir) })
	return dir
}

func startCoordinator(t *testing.T, binary, root string) *exec.Cmd {
	t.Helper()
	command := exec.Command(binary, "daemon", "run", "--runtime-root", root, "--debug")
	logFile, err := os.OpenFile(filepath.Join(root, "coordinator-test.log"), os.O_CREATE|os.O_APPEND|os.O_WRONLY, 0o600)
	if err != nil {
		t.Fatal(err)
	}
	command.Stdout = logFile
	command.Stderr = logFile
	if err := command.Start(); err != nil {
		logFile.Close()
		t.Fatal(err)
	}
	t.Cleanup(func() { logFile.Close() })
	waitReady(t, root)
	return command
}

func waitReady(t *testing.T, root string) {
	t.Helper()
	socket := filepath.Join(root, "service", "zeo.sock")
	deadline := time.Now().Add(5 * time.Second)
	for time.Now().Before(deadline) {
		response, err := Call(context.Background(), socket, RequestEnvelope{APIVersion: APIVersion, RequestID: "test_status", Method: "status"})
		if err == nil && response.Error == nil {
			return
		}
		time.Sleep(20 * time.Millisecond)
	}
	logData, _ := os.ReadFile(filepath.Join(root, "coordinator-test.log"))
	t.Fatalf("coordinator did not become ready at %s; log=%s", socket, logData)
}

func seed(t *testing.T, root string, state domain.ExecutionState, spawn bool) domain.ExecutionID {
	t.Helper()
	params, _ := json.Marshal(map[string]any{
		"state":       state,
		"spawn_child": spawn,
		"seed_secret": "ZEO_TEST_SECRET_NEVER_PERSIST",
	})
	response, err := Call(context.Background(), filepath.Join(root, "service", "zeo.sock"), RequestEnvelope{
		APIVersion: APIVersion,
		RequestID:  "test_seed",
		Method:     "debug.seed",
		Params:     params,
	})
	if err != nil {
		t.Fatal(err)
	}
	if response.Error != nil {
		t.Fatalf("seed failed: %+v", response.Error)
	}
	data, _ := json.Marshal(response.Result)
	var result struct {
		ExecutionID domain.ExecutionID `json:"execution_id"`
	}
	if err := json.Unmarshal(data, &result); err != nil {
		t.Fatal(err)
	}
	return result.ExecutionID
}

func executeDebug(t *testing.T, root, mode string) domain.ExecutionID {
	t.Helper()
	params, _ := json.Marshal(map[string]any{"mode": mode})
	response, err := Call(context.Background(), filepath.Join(root, "service", "zeo.sock"), RequestEnvelope{
		APIVersion: APIVersion,
		RequestID:  "test_execute",
		Method:     "debug.execute",
		Params:     params,
	})
	if err != nil {
		t.Fatal(err)
	}
	if response.Error != nil {
		t.Fatalf("execute failed: %+v", response.Error)
	}
	data, _ := json.Marshal(response.Result)
	var result struct {
		ExecutionID domain.ExecutionID `json:"execution_id"`
	}
	if err := json.Unmarshal(data, &result); err != nil {
		t.Fatal(err)
	}
	return result.ExecutionID
}

func stopProcess(t *testing.T, command *exec.Cmd, signal os.Signal) {
	t.Helper()
	if err := command.Process.Signal(signal); err != nil && !errors.Is(err, os.ErrProcessDone) {
		t.Fatal(err)
	}
	if err := command.Wait(); err != nil {
		var exit *exec.ExitError
		if !errors.As(err, &exit) {
			t.Fatal(err)
		}
	}
}

func TestCrashRecoveryMatrix(t *testing.T) {
	if runtime.GOOS == "windows" {
		t.Skip("Unix process and socket gate")
	}
	binary := testBinary(t)
	states := []domain.ExecutionState{
		domain.StateQueued,
		domain.StateAdmitted,
		domain.StatePreparing,
		domain.StateRunning,
		domain.StateWaitingApproval,
		domain.StateVerifying,
		domain.StateCancelling,
	}
	for _, state := range states {
		t.Run(string(state), func(t *testing.T) {
			root := shortTempDir(t)
			first := startCoordinator(t, binary, root)
			id := seed(t, root, state, state == domain.StateRunning)
			recordStore, err := store.New(root)
			if err != nil {
				t.Fatal(err)
			}
			var process domain.ProcessIdentity
			if state == domain.StateRunning {
				process, err = recordStore.LoadProcess(id)
				if err != nil {
					t.Fatal(err)
				}
			}
			stopProcess(t, first, syscall.SIGKILL)

			second := startCoordinator(t, binary, root)
			got, err := recordStore.CurrentState(id)
			if err != nil {
				t.Fatal(err)
			}
			if got != domain.StateQuarantined {
				t.Fatalf("recovered state=%s, want QUARANTINED", got)
			}
			eventsBefore, err := recordStore.Events(id)
			if err != nil {
				t.Fatal(err)
			}
			if state == domain.StateRunning {
				owned, err := (ProcessManager{Executable: binary, Store: recordStore}).ExactOwner(process)
				if err != nil {
					t.Fatal(err)
				}
				if owned {
					t.Fatalf("provably owned synthetic child %d leaked", process.PID)
				}
			}
			stopProcess(t, second, syscall.SIGTERM)

			third := startCoordinator(t, binary, root)
			stopProcess(t, third, syscall.SIGTERM)
			eventsAfter, err := recordStore.Events(id)
			if err != nil {
				t.Fatal(err)
			}
			if len(eventsAfter) != len(eventsBefore) {
				t.Fatalf("repeated recovery dispatched or mutated terminal execution: %d -> %d events", len(eventsBefore), len(eventsAfter))
			}
			reasons, err := filepath.Glob(filepath.Join(root, "quarantine", string(id), "*", "reason.json"))
			if err != nil {
				t.Fatal(err)
			}
			if len(reasons) != 1 {
				t.Fatalf("repeated recovery created %d quarantine records, want exactly one", len(reasons))
			}
			assertNoSecret(t, root, "ZEO_TEST_SECRET_NEVER_PERSIST")
		})
	}
}

func TestRecoveryPreservesValidReceiptBytes(t *testing.T) {
	binary := testBinary(t)
	root := shortTempDir(t)
	recordStore, err := store.New(root)
	if err != nil {
		t.Fatal(err)
	}
	request := domain.ExecutionRequest{
		SchemaVersion:  1,
		ExecutionID:    domain.ExecutionID(domain.MustNewID(domain.ExecutionPrefix)),
		OrganizationID: domain.OrganizationID(domain.MustNewID(domain.OrganizationPrefix)),
		TurnID:         domain.TurnID(domain.MustNewID(domain.TurnPrefix)),
		CreatedAt:      time.Now().UTC(),
		Debug:          true,
	}
	requestBytes, err := recordStore.CreateRequest(request)
	if err != nil {
		t.Fatal(err)
	}
	states := []domain.ExecutionState{
		domain.StateQueued,
		domain.StateAdmitted,
		domain.StatePreparing,
		domain.StateRunning,
		domain.StateVerifying,
		domain.StateSucceeded,
	}
	var previous domain.ExecutionState
	for _, state := range states {
		if err := recordStore.AppendEvent(domain.ExecutionEvent{
			SchemaVersion: 1,
			ExecutionID:   request.ExecutionID,
			From:          previous,
			To:            state,
		}); err != nil {
			t.Fatal(err)
		}
		previous = state
	}
	receipt := domain.ExecutionReceipt{
		SchemaVersion: 1,
		ReceiptID:     domain.ReceiptID(domain.MustNewID(domain.ReceiptPrefix)),
		ExecutionID:   request.ExecutionID,
		RequestDigest: domain.Digest(requestBytes),
		State:         domain.StateSucceeded,
		CompletedAt:   time.Now().UTC(),
	}
	if _, err := recordStore.CreateReceipt(receipt, requestBytes); err != nil {
		t.Fatal(err)
	}
	path := filepath.Join(recordStore.ExecutionDir(request.ExecutionID), "receipt.json")
	before, _ := os.ReadFile(path)
	for range 2 {
		process := startCoordinator(t, binary, root)
		stopProcess(t, process, syscall.SIGTERM)
	}
	after, _ := os.ReadFile(path)
	if !bytes.Equal(before, after) {
		t.Fatal("recovery overwrote immutable valid receipt")
	}
}

func TestRecoveryQuarantinesReceiptThatContradictsJournal(t *testing.T) {
	binary := testBinary(t)
	root := shortTempDir(t)
	recordStore, err := store.New(root)
	if err != nil {
		t.Fatal(err)
	}
	request := domain.ExecutionRequest{
		SchemaVersion:  1,
		ExecutionID:    domain.ExecutionID(domain.MustNewID(domain.ExecutionPrefix)),
		OrganizationID: domain.OrganizationID(domain.MustNewID(domain.OrganizationPrefix)),
		TurnID:         domain.TurnID(domain.MustNewID(domain.TurnPrefix)),
		CreatedAt:      time.Now().UTC(),
		Debug:          true,
	}
	requestBytes, err := recordStore.CreateRequest(request)
	if err != nil {
		t.Fatal(err)
	}
	if err := recordStore.AppendEvent(domain.ExecutionEvent{
		SchemaVersion: 1,
		ExecutionID:   request.ExecutionID,
		To:            domain.StateQueued,
	}); err != nil {
		t.Fatal(err)
	}
	contradictory := domain.ExecutionReceipt{
		SchemaVersion: 1,
		ReceiptID:     domain.ReceiptID(domain.MustNewID(domain.ReceiptPrefix)),
		ExecutionID:   request.ExecutionID,
		RequestDigest: domain.Digest(requestBytes),
		State:         domain.StateSucceeded,
		CompletedAt:   time.Now().UTC(),
	}
	data, err := json.MarshalIndent(contradictory, "", "  ")
	if err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(recordStore.ExecutionDir(request.ExecutionID), "receipt.json"), append(data, '\n'), 0o600); err != nil {
		t.Fatal(err)
	}
	process := startCoordinator(t, binary, root)
	stopProcess(t, process, syscall.SIGTERM)
	if state, err := recordStore.CurrentState(request.ExecutionID); err != nil || state != domain.StateQuarantined {
		t.Fatalf("state=%s err=%v, want QUARANTINED", state, err)
	}
	rows, err := recordStore.RepairIndex()
	if err != nil {
		t.Fatal(err)
	}
	if len(rows) != 1 || rows[0].State != domain.StateQuarantined {
		t.Fatalf("contradictory receipt escaped into index: %+v", rows)
	}
}

func TestDebugExecuteRunsFakeRuntimeToTerminalReceipt(t *testing.T) {
	binary := testBinary(t)
	for _, test := range []struct {
		mode string
		want domain.ExecutionState
	}{
		{mode: "complete", want: domain.StateSucceeded},
		{mode: "fail", want: domain.StateFailed},
	} {
		t.Run(test.mode, func(t *testing.T) {
			root := shortTempDir(t)
			first := startCoordinator(t, binary, root)
			id := executeDebug(t, root, test.mode)
			recordStore, err := store.New(root)
			if err != nil {
				t.Fatal(err)
			}
			var receipt domain.ExecutionReceipt
			var requestBytes []byte
			deadline := time.Now().Add(5 * time.Second)
			for time.Now().Before(deadline) {
				_, requestBytes, err = recordStore.LoadRequest(id)
				if err == nil {
					receipt, err = recordStore.LoadAndValidateReceipt(id, requestBytes)
				}
				if err == nil {
					break
				}
				time.Sleep(20 * time.Millisecond)
			}
			if err != nil {
				t.Fatalf("terminal receipt did not appear: %v", err)
			}
			if receipt.State != test.want {
				t.Fatalf("receipt state=%s, want %s", receipt.State, test.want)
			}
			runtimeEvents, err := recordStore.RuntimeEvents(id)
			if err != nil || len(runtimeEvents) != 1 {
				t.Fatalf("runtime events=%d err=%v, want one emitted event", len(runtimeEvents), err)
			}
			receiptPath := filepath.Join(recordStore.ExecutionDir(id), "receipt.json")
			before, err := os.ReadFile(receiptPath)
			if err != nil {
				t.Fatal(err)
			}
			stopProcess(t, first, syscall.SIGKILL)
			second := startCoordinator(t, binary, root)
			stopProcess(t, second, syscall.SIGTERM)
			after, err := os.ReadFile(receiptPath)
			if err != nil {
				t.Fatal(err)
			}
			if !bytes.Equal(before, after) {
				t.Fatal("terminal fake-runtime receipt changed during recovery")
			}
		})
	}
}

func TestDebugExecuteBlockQuarantinesAfterCrash(t *testing.T) {
	binary := testBinary(t)
	root := shortTempDir(t)
	first := startCoordinator(t, binary, root)
	id := executeDebug(t, root, "block")
	recordStore, err := store.New(root)
	if err != nil {
		t.Fatal(err)
	}
	if state, err := recordStore.CurrentState(id); err != nil || state != domain.StateRunning {
		t.Fatalf("state=%s err=%v, want RUNNING", state, err)
	}
	stopProcess(t, first, syscall.SIGKILL)
	second := startCoordinator(t, binary, root)
	defer stopProcess(t, second, syscall.SIGTERM)
	if state, err := recordStore.CurrentState(id); err != nil || state != domain.StateQuarantined {
		t.Fatalf("state=%s err=%v, want QUARANTINED", state, err)
	}
}

func TestConcurrentExecutionCompletionAndIndexRepair(t *testing.T) {
	root := shortTempDir(t)
	recordStore, err := store.New(root)
	if err != nil {
		t.Fatal(err)
	}
	gate := make(chan struct{})
	coordinator := &Coordinator{
		store:  recordStore,
		Logger: slog.New(slog.NewJSONHandler(io.Discard, nil)),
		RuntimeFactory: func(fake.Mode) providers.IntelligenceRuntime {
			return gatedRuntime{gate: gate}
		},
	}
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	const executionCount = 20
	ids := make([]domain.ExecutionID, 0, executionCount)
	for range executionCount {
		id, err := coordinator.execute(ctx, fake.Complete)
		if err != nil {
			t.Fatal(err)
		}
		ids = append(ids, id)
	}

	var wait sync.WaitGroup
	errorsSeen := make(chan error, executionCount)
	for index := range executionCount {
		wait.Add(1)
		go func(index int) {
			defer wait.Done()
			response := coordinator.handle(ctx, RequestEnvelope{
				APIVersion: APIVersion,
				RequestID:  fmt.Sprintf("repair_%d", index),
				Method:     "repair.index",
			})
			if response.Error != nil {
				errorsSeen <- errors.New(response.Error.Message)
			}
		}(index)
	}
	close(gate)
	wait.Wait()
	close(errorsSeen)
	for err := range errorsSeen {
		t.Errorf("concurrent repair failed: %v", err)
	}

	deadline := time.Now().Add(5 * time.Second)
	for _, id := range ids {
		for {
			_, requestBytes, requestErr := recordStore.LoadRequest(id)
			if requestErr == nil {
				_, requestErr = recordStore.LoadAndValidateReceipt(id, requestBytes)
			}
			if requestErr == nil {
				break
			}
			if time.Now().After(deadline) {
				t.Fatalf("execution %s did not finish: %v", id, requestErr)
			}
			time.Sleep(10 * time.Millisecond)
		}
	}
	rows, err := coordinator.repairIndex()
	if err != nil {
		t.Fatal(err)
	}
	if len(rows) != executionCount {
		t.Fatalf("index rows=%d, want %d", len(rows), executionCount)
	}
}

func TestRecoveryNeverKillsUnprovableProcessByPID(t *testing.T) {
	binary := testBinary(t)
	root := shortTempDir(t)
	first := startCoordinator(t, binary, root)
	id := seed(t, root, domain.StateRunning, false)
	recordStore, err := store.New(root)
	if err != nil {
		t.Fatal(err)
	}
	unrelated := exec.Command("/bin/sleep", "30")
	if err := unrelated.Start(); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() {
		_ = unrelated.Process.Kill()
		_, _ = unrelated.Process.Wait()
	})
	identityFile := filepath.Join(recordStore.ExecutionDir(id), "unprovable-identity.json")
	if err := os.WriteFile(identityFile, []byte(`{"token":"different","pid":1}`), 0o600); err != nil {
		t.Fatal(err)
	}
	if err := recordStore.WriteProcess(domain.ProcessIdentity{
		SchemaVersion: 1,
		ExecutionID:   id,
		Token:         "token_0123456789abcdef",
		PID:           unrelated.Process.Pid,
		StartedAt:     time.Now().UTC(),
		Executable:    "/bin/sleep",
		IdentityFile:  identityFile,
	}); err != nil {
		t.Fatal(err)
	}
	stopProcess(t, first, syscall.SIGKILL)
	second := startCoordinator(t, binary, root)
	defer stopProcess(t, second, syscall.SIGTERM)
	if err := unrelated.Process.Signal(syscall.Signal(0)); err != nil {
		t.Fatalf("unprovable process was signaled by PID alone: %v", err)
	}
	state, err := recordStore.CurrentState(id)
	if err != nil || state != domain.StateQuarantined {
		t.Fatalf("state=%s err=%v, want QUARANTINED", state, err)
	}
	matches, err := filepath.Glob(filepath.Join(root, "quarantine", string(id), "*", "reason.json"))
	if err != nil || len(matches) != 1 {
		t.Fatalf("quarantine reason matches=%v err=%v", matches, err)
	}
	reason, err := os.ReadFile(matches[0])
	if err != nil {
		t.Fatal(err)
	}
	if !bytes.Contains(reason, []byte("ownership unprovable")) {
		t.Fatalf("unprovable ownership was not reported: %s", reason)
	}
}

func TestRecoveryPropagatesQuarantineFailure(t *testing.T) {
	root := shortTempDir(t)
	recordStore, err := store.New(root)
	if err != nil {
		t.Fatal(err)
	}
	request := domain.ExecutionRequest{
		SchemaVersion:  1,
		ExecutionID:    domain.ExecutionID(domain.MustNewID(domain.ExecutionPrefix)),
		OrganizationID: domain.OrganizationID(domain.MustNewID(domain.OrganizationPrefix)),
		TurnID:         domain.TurnID(domain.MustNewID(domain.TurnPrefix)),
		CreatedAt:      time.Now().UTC(),
		Debug:          true,
	}
	if _, err := recordStore.CreateRequest(request); err != nil {
		t.Fatal(err)
	}
	requestPath := filepath.Join(recordStore.ExecutionDir(request.ExecutionID), "request.json")
	if err := os.WriteFile(requestPath, []byte("{corrupt"), 0o600); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(root, "quarantine"), []byte("blocks directory creation"), 0o600); err != nil {
		t.Fatal(err)
	}
	coordinator := &Coordinator{store: recordStore, Executable: testBinary(t)}
	if err := coordinator.Recover(); err == nil || !strings.Contains(err.Error(), "inspect quarantine") {
		t.Fatalf("quarantine failure was discarded: %v", err)
	}
}

func assertNoSecret(t *testing.T, root, secret string) {
	t.Helper()
	err := filepath.WalkDir(root, func(path string, entry os.DirEntry, err error) error {
		if err != nil || entry.IsDir() || strings.HasSuffix(path, "index.db") || strings.HasSuffix(path, "index.db-wal") {
			return err
		}
		data, readErr := os.ReadFile(path)
		if readErr != nil {
			return readErr
		}
		if bytes.Contains(data, []byte(secret)) {
			t.Errorf("seeded secret leaked to %s", path)
		}
		return nil
	})
	if err != nil {
		t.Fatal(err)
	}
}
```

### Source: `internal/service/terminal.go`

SHA-256: `fdfa278305b2cd25abe691ee98e8615a1295f787b9d10257577d1761e49fe941`. Full file, 392 original lines.

```go
package service

import (
	"context"
	"crypto/sha256"
	"crypto/subtle"
	"encoding/hex"
	"encoding/json"
	"errors"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"strconv"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
)

type terminalPeerKey struct{}

type TerminalRequest struct {
	SpecFile string `json:"spec_file,omitempty"`
	ID       string `json:"id,omitempty"`
	Nonce    string `json:"nonce,omitempty"`
}

type TerminalStatus struct {
	ID         string                   `json:"id"`
	State      terminalactivation.State `json:"state"`
	Process    string                   `json:"process"`
	Credential string                   `json:"credential"`
	Authority  string                   `json:"authority"`
	Socket     string                   `json:"socket"`
	Session    string                   `json:"session"`
}

func (c *Coordinator) handleTerminal(ctx context.Context, request RequestEnvelope) ResponseEnvelope {
	refuse := func(code string) ResponseEnvelope {
		return ResponseEnvelope{Error: &ErrorEnvelope{Code: code, Message: code}}
	}
	if _, ok := ctx.Value(terminalPeerKey{}).(processidentity.Identity); !ok {
		return refuse("terminal.authenticated_peer_required")
	}
	var params TerminalRequest
	if err := strictTerminalRequest(request.Params, &params); err != nil {
		return refuse("terminal.request_invalid")
	}
	root := filepath.Join(c.RuntimeRoot, "terminal-activation")
	if err := os.Mkdir(root, 0o700); err != nil && !errors.Is(err, os.ErrExist) {
		return refuse("terminal.store_unavailable")
	}
	store, err := terminalactivation.NewStore(root)
	if err != nil {
		return refuse("terminal.store_unsafe")
	}
	defer store.Close()
	var result any
	switch request.Method {
	case "terminal.launch":
		if params.SpecFile == "" || params.ID != "" || params.Nonce != "" {
			return refuse("terminal.request_invalid")
		}
		result, err = c.launchConsole(ctx, store, params.SpecFile)
	case "terminal.challenge":
		if params.ID == "" || params.Nonce != "" || params.SpecFile != "" {
			return refuse("terminal.request_invalid")
		}
		result, err = c.consoleChallenge(store, params.ID, ctx.Value(terminalPeerKey{}).(processidentity.Identity))
	case "terminal.activate":
		if params.ID == "" || params.Nonce == "" || params.SpecFile != "" {
			return refuse("terminal.request_invalid")
		}
		result, err = c.activateConsole(ctx, store, params, ctx.Value(terminalPeerKey{}).(processidentity.Identity))
	case "terminal.cancel-pending":
		if params.ID == "" || params.Nonce != "" || params.SpecFile != "" {
			return refuse("terminal.request_invalid")
		}
		result, err = store.CancelPending(params.ID, time.Now().UTC())
		if err == nil {
			c.terminalNonceMu.Lock()
			delete(c.terminalNonces, params.ID)
			delete(c.terminalProofs, params.ID)
			c.terminalNonceMu.Unlock()
		}
	case "terminal.status":
		if params.ID == "" || params.Nonce != "" || params.SpecFile != "" {
			return refuse("terminal.request_invalid")
		}
		result, err = c.consoleStatus(ctx, store, params.ID)
	default:
		return refuse("terminal.method_unknown")
	}
	if err != nil {
		// Terminal functions return fixed diagnostic codes. Never forward raw
		// provider, filesystem, decoder or subprocess errors onto this socket.
		code := err.Error()
		if !strings.HasPrefix(code, "terminal.") && !strings.HasPrefix(code, "activation.") && !strings.HasPrefix(code, "seatprofile.") {
			code = "terminal.operation_failed"
		}
		return refuse(code)
	}
	return ResponseEnvelope{Result: result}
}

func strictTerminalRequest(data []byte, target any) error {
	decoder := json.NewDecoder(strings.NewReader(string(data)))
	decoder.DisallowUnknownFields()
	if err := decoder.Decode(target); err != nil {
		return err
	}
	if decoder.Decode(new(any)) != io.EOF {
		return errors.New("terminal.request_invalid")
	}
	return nil
}

func (c *Coordinator) launchConsole(ctx context.Context, store *terminalactivation.Store, path string) (TerminalStatus, error) {
	if err := c.servingBuildIdentity().Validate(); err != nil {
		return TerminalStatus{}, errors.New("terminal.clean_build_required")
	}
	spec, specDigest, err := terminalactivation.LoadSpec(path)
	if err != nil {
		return TerminalStatus{}, err
	}
	if existing, err := store.Status(spec.ID); err == nil {
		if existing.Intent.SpecDigest != specDigest {
			return TerminalStatus{}, errors.New("terminal.spec_conflict")
		}
		return c.consoleStatus(ctx, store, spec.ID)
	} else if err.Error() != "activation.intent_missing" {
		return TerminalStatus{}, err
	}
	profile, proof, err := spec.Verify(ctx)
	if err != nil {
		return TerminalStatus{}, err
	}
	data, err := seatprofile.ReadPrivateDocument(path)
	if err != nil {
		return TerminalStatus{}, err
	}
	dataDigest := sha256.Sum256(data)
	if hex.EncodeToString(dataDigest[:]) != specDigest {
		return TerminalStatus{}, errors.New("terminal.spec_changed")
	}
	// Re-load identity after the verification interval before preserving bytes.
	confirmed, confirmedDigest, err := terminalactivation.LoadSpec(path)
	if err != nil || confirmedDigest != specDigest || confirmed.ID != spec.ID {
		return TerminalStatus{}, errors.New("terminal.spec_changed")
	}
	if err := store.PutSpec(spec.ID, data); err != nil {
		return TerminalStatus{}, err
	}
	socket := filepath.Join(c.RuntimeRoot, "terminal.sock")
	if len(socket) > 100 {
		return TerminalStatus{}, errors.New("terminal.socket_path_too_long")
	}
	nonce, nonceHash, err := terminalactivation.Nonce()
	if err != nil {
		return TerminalStatus{}, err
	}
	now := time.Now().UTC()
	intent := terminalactivation.Intent{ID: spec.ID, Target: socket + ":" + spec.Session, WorkspaceIdentity: spec.Workspace.ReservationKey(), SpecDigest: specDigest, ProfileDigest: spec.ProfileDigest, RuntimeReleaseSHA: c.servingBuildIdentity().Revision, NonceHash: nonceHash, ExpiresAt: now.Add(2 * time.Minute)}
	if _, err := store.Begin(intent, now); err != nil {
		return TerminalStatus{}, err
	}
	if _, err := store.Advance(spec.ID, terminalactivation.Intended, terminalactivation.Reserved, terminalactivation.Binding{}, time.Now().UTC()); err != nil {
		return TerminalStatus{}, err
	}
	// New-session refuses an occupied name. All terminal commands use this
	// explicit dedicated socket and never respawn, send input to or kill a pane.
	args := []string{"-S", socket, "-f", "/dev/null", "new-session", "-d", "-s", spec.Session, "-n", "team", "-c", spec.Workspace.Worktree.Path, "-P", "-F", "#{pane_id}", c.Executable, "terminal", "child", "--runtime-root", c.RuntimeRoot, "--id", spec.ID}
	current, workspaceErr := profile.Profile.CaptureWorkspace(ctx, seatprofile.ExecRunner{}, seatprofile.Workspace{Path: spec.Workspace.Worktree.Path, Branch: spec.Workspace.Branch, Head: spec.Workspace.Head}, true)
	if workspaceErr != nil || current != spec.Workspace || profile.Profile.Validate() != nil || seatprofile.ValidateExecutable(spec.Tmux) != nil {
		_, _ = store.Advance(spec.ID, terminalactivation.Reserved, terminalactivation.RecoveryRequired, terminalactivation.Binding{}, time.Now().UTC())
		return TerminalStatus{}, errors.New("terminal.precreation_drift")
	}
	command := exec.CommandContext(ctx, spec.Tmux.Path, args...)
	command.Env = []string{"PATH=/usr/bin:/bin", "LC_ALL=C"}
	output, err := command.Output()
	if err != nil {
		_, _ = store.Advance(spec.ID, terminalactivation.Reserved, terminalactivation.RecoveryRequired, terminalactivation.Binding{}, time.Now().UTC())
		return TerminalStatus{}, errors.New("terminal.creation_unresolved")
	}
	pane := strings.TrimSpace(string(output))
	binding, err := consoleBinding(ctx, spec, socket, pane)
	// tmux may report the pane after fork but before exec. Re-observe only that
	// same child/server birth for a bounded interval; replacement never qualifies.
	initial := binding
	deadline := time.Now().Add(time.Second)
	for err == nil && binding.Child.Executable == spec.Tmux.Path && time.Now().Before(deadline) {
		select {
		case <-ctx.Done():
			return TerminalStatus{}, errors.New("terminal.creation_unresolved")
		case <-time.After(10 * time.Millisecond):
		}
		binding, err = consoleBinding(ctx, spec, socket, pane)
		previous := initial.Child
		previous.Executable = binding.Child.Executable
		if err == nil && (binding.Server != initial.Server || binding.Child != previous) {
			err = errors.New("terminal.child_changed")
		}
	}
	if err != nil || binding.Child.Executable != c.Executable {
		_, _ = store.Advance(spec.ID, terminalactivation.Reserved, terminalactivation.RecoveryRequired, terminalactivation.Binding{}, time.Now().UTC())
		return TerminalStatus{}, errors.New("terminal.child_identity_unresolved")
	}
	c.terminalNonceMu.Lock()
	if c.terminalNonces == nil {
		c.terminalNonces = make(map[string]string)
	}
	if c.terminalProofs == nil {
		c.terminalProofs = make(map[string]seatprofile.Verification)
	}
	c.terminalProofs[spec.ID] = proof
	c.terminalNonces[spec.ID] = nonce
	c.terminalNonceMu.Unlock()
	if _, err := store.Advance(spec.ID, terminalactivation.Reserved, terminalactivation.ChildStarted, binding, time.Now().UTC()); err != nil {
		c.terminalNonceMu.Lock()
		delete(c.terminalNonces, spec.ID)
		delete(c.terminalProofs, spec.ID)
		c.terminalNonceMu.Unlock()
		return TerminalStatus{}, err
	}
	return c.consoleStatus(ctx, store, spec.ID)
}

// The nonce never enters tmux argv, pane_start_command, environment or disk.
// Delivery is single-use to the already bound kernel peer. Lost acknowledgement
// or coordinator death loses the challenge and holds this intent for recovery.
func (c *Coordinator) consoleChallenge(store *terminalactivation.Store, id string, peer processidentity.Identity) (map[string]string, error) {
	state, err := store.Status(id)
	if err != nil {
		return nil, err
	}
	if state.State == terminalactivation.Reserved {
		return nil, errors.New("terminal.child_not_recorded")
	}
	if state.State != terminalactivation.ChildStarted || state.Binding.Child != peer || processidentity.Verify(peer) != nil || !state.Intent.ExpiresAt.After(time.Now().UTC()) {
		return nil, errors.New("terminal.challenge_refused")
	}
	c.terminalNonceMu.Lock()
	defer c.terminalNonceMu.Unlock()
	nonce, ok := c.terminalNonces[id]
	if !ok {
		return nil, errors.New("terminal.challenge_unavailable")
	}
	delete(c.terminalNonces, id)
	return map[string]string{"nonce": nonce}, nil
}

func (c *Coordinator) activateConsole(ctx context.Context, store *terminalactivation.Store, request TerminalRequest, peer processidentity.Identity) (terminalactivation.Event, error) {
	state, err := store.Status(request.ID)
	if err != nil {
		return terminalactivation.Event{}, err
	}
	if state.State == terminalactivation.Reserved {
		return terminalactivation.Event{}, errors.New("terminal.child_not_recorded")
	}
	if state.State != terminalactivation.ChildStarted {
		return terminalactivation.Event{}, errors.New("terminal.activation_replay_refused")
	}
	if c.servingBuildIdentity().Validate() != nil || state.Intent.RuntimeReleaseSHA != c.servingBuildIdentity().Revision {
		return terminalactivation.Event{}, errors.New("terminal.activation_runtime_changed")
	}
	nonceDigest := sha256.Sum256([]byte(request.Nonce))
	if peer != state.Binding.Child || processidentity.Verify(peer) != nil || subtle.ConstantTimeCompare([]byte(hex.EncodeToString(nonceDigest[:])), []byte(state.Intent.NonceHash)) != 1 || !state.Intent.ExpiresAt.After(time.Now().UTC()) {
		return terminalactivation.Event{}, errors.New("terminal.activation_peer_or_nonce_refused")
	}
	c.terminalNonceMu.Lock()
	proof, ok := c.terminalProofs[request.ID]
	c.terminalNonceMu.Unlock()
	if !ok || proof.ProfileDigest != state.Intent.ProfileDigest || !proof.ExpiresAt.After(time.Now().UTC()) {
		return terminalactivation.Event{}, errors.New("terminal.launch_proof_unavailable")
	}
	// No remote calls in the single-use step. Recheck pinned local bytes and the
	// workspace, then use only this coordinator's still-fresh launch observation.
	spec, digest, err := terminalactivation.LoadSpec(filepath.Join(c.RuntimeRoot, "terminal-activation", request.ID+".spec"))
	if err != nil || digest != state.Intent.SpecDigest {
		return terminalactivation.Event{}, errors.New("terminal.spec_changed")
	}
	_, err = spec.VerifyLocal(ctx)
	if err != nil {
		// These explicit codes are emitted only before Redeem. A client holding
		// the same challenge may retry while its exact journal binding is intact.
		if ctx.Err() != nil {
			return terminalactivation.Event{}, errors.New("terminal.activation_budget_exhausted")
		}
		if err.Error() == "seatprofile.workspace_query_failed" {
			return terminalactivation.Event{}, errors.New("terminal.activation_verification_retryable")
		}
		return terminalactivation.Event{}, err
	}
	if ctx.Err() != nil {
		return terminalactivation.Event{}, errors.New("terminal.activation_budget_exhausted")
	}
	live, err := consoleBinding(ctx, spec, filepath.Join(c.RuntimeRoot, "terminal.sock"), state.Binding.PaneID)
	if err != nil || processidentity.Verify(peer) != nil {
		if ctx.Err() != nil {
			return terminalactivation.Event{}, errors.New("terminal.activation_budget_exhausted")
		}
		return terminalactivation.Event{}, errors.New("terminal.child_changed")
	}
	if ctx.Err() != nil {
		return terminalactivation.Event{}, errors.New("terminal.activation_budget_exhausted")
	}
	if deadline, ok := ctx.Deadline(); ok && time.Until(deadline) < time.Second {
		return terminalactivation.Event{}, errors.New("terminal.activation_budget_exhausted")
	}
	event, err := store.Redeem(request.ID, request.Nonce, spec.ProfileDigest, peer, live, time.Now().UTC(), proof)
	if err == nil {
		c.terminalNonceMu.Lock()
		delete(c.terminalProofs, request.ID)
		c.terminalNonceMu.Unlock()
	}
	return event, err
}

func (c *Coordinator) consoleStatus(ctx context.Context, store *terminalactivation.Store, id string) (TerminalStatus, error) {
	event, err := store.Status(id)
	if err != nil {
		return TerminalStatus{}, err
	}
	spec, digest, err := terminalactivation.LoadSpec(filepath.Join(c.RuntimeRoot, "terminal-activation", id+".spec"))
	if err != nil || digest != event.Intent.SpecDigest {
		return TerminalStatus{}, errors.New("terminal.spec_changed")
	}
	// Reconcile only an already activated process; never launch while reading status.
	if event.State == terminalactivation.Activated {
		live, observeErr := consoleBinding(ctx, spec, filepath.Join(c.RuntimeRoot, "terminal.sock"), event.Binding.PaneID)
		expected := event.Binding.Child
		expected.Executable = spec.Provider.Path
		if observeErr == nil && live.Server == event.Binding.Server && live.Child == expected && seatprofile.ValidateExecutable(spec.Provider) == nil {
			event, err = store.RecordProvider(id, spec.Provider.Path, live.Child, time.Now().UTC())
			if err != nil {
				return TerminalStatus{}, err
			}
		}
	}
	status := TerminalStatus{ID: id, State: event.State, Process: "UNVERIFIED", Credential: "STALE", Authority: "NONE", Socket: filepath.Join(c.RuntimeRoot, "terminal.sock"), Session: spec.Session}
	if event.State == terminalactivation.Cancelled {
		status.Process = "NOT_ACTIVATED"
		status.Credential = "NOT_ACTIVATED"
	}
	if event.Verification.ExpiresAt.After(time.Now().UTC()) {
		profile, err := seatprofile.Load(spec.ProfileFile)
		if err == nil && profile.Digest == event.Intent.ProfileDigest {
			status.Credential = "LAUNCH_VERIFIED"
		} else {
			status.Credential = "PROFILE_CHANGED"
		}
	}
	if event.State == terminalactivation.ProviderStarted {
		live, err := consoleBinding(ctx, spec, status.Socket, event.Binding.PaneID)
		if err == nil && live.Server == event.Binding.Server && live.Child == event.Provider && live.PaneID == event.Binding.PaneID {
			status.Process = "VERIFIED_RUNNING"
		} else {
			status.Process = "UNAVAILABLE_OR_REPLACED"
		}
	}
	return status, nil
}

func consoleBinding(ctx context.Context, spec terminalactivation.ConsoleSpec, socket, pane string) (terminalactivation.Binding, error) {
	if seatprofile.ValidateExecutable(spec.Tmux) != nil {
		return terminalactivation.Binding{}, errors.New("terminal.tmux_executable_changed")
	}
	command := exec.CommandContext(ctx, spec.Tmux.Path, "-S", socket, "display-message", "-p", "-t", pane, "#{pid}|#{pane_id}|#{pane_pid}|#{session_name}")
	command.Env = []string{"PATH=/usr/bin:/bin", "LC_ALL=C"}
	data, err := command.Output()
	if err != nil {
		return terminalactivation.Binding{}, errors.New("terminal.pane_unavailable")
	}
	fields := strings.Split(strings.TrimSpace(string(data)), "|")
	if len(fields) != 4 || fields[1] != pane || fields[3] != spec.Session {
		return terminalactivation.Binding{}, errors.New("terminal.pane_changed")
	}
	serverPID, e1 := strconv.Atoi(fields[0])
	childPID, e2 := strconv.Atoi(fields[2])
	if e1 != nil || e2 != nil {
		return terminalactivation.Binding{}, errors.New("terminal.pane_identity_invalid")
	}
	server, e1 := processidentity.Observe(serverPID)
	child, e2 := processidentity.Observe(childPID)
	if e1 != nil || e2 != nil || server.Executable != spec.Tmux.Path || child.ParentPID != server.PID {
		return terminalactivation.Binding{}, errors.New("terminal.pane_process_unverified")
	}
	return terminalactivation.Binding{Server: server, PaneID: pane, Child: child}, nil
}
```

### Source: `internal/service/terminal_budget.go`

SHA-256: `01c050ccb05c18e1b66f82b14ec78ed4516128f71d5f3a1ddeea552570f82604`. Full file, 14 original lines.

```go
package service

import "time"

// Activation callers reserve a full dial plus request window before issuing an
// attempt. The call window includes two seconds beyond the handler budget for
// redemption and reply. These existing timeouts are shared to prevent drift.
// This is a deadline preflight, not a guarantee against crashes or lost replies.
const (
	TerminalActivationHandlerBudget = 8 * time.Second
	TerminalActivationCallBudget    = TerminalActivationHandlerBudget + 2*time.Second
	TerminalActivationDialBudget    = 2 * time.Second
	TerminalActivationAttemptBudget = TerminalActivationDialBudget + TerminalActivationCallBudget
)
```

### Source: `internal/service/terminal_cancel_test.go`

SHA-256: `ddd3a16ccc2742a7aa8dbef1a700c3b5d5ba672b4fc16541c25ea1687548b2d5`. Full file, 97 original lines.

```go
package service

import (
	"context"
	"encoding/json"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
)

func TestCancelPendingOverAuthenticatedSocket(t *testing.T) {
	root, err := os.MkdirTemp("/tmp", "zeo-cancel-")
	if err != nil {
		t.Fatal(err)
	}
	defer os.RemoveAll(root)
	root, err = filepath.EvalSymlinks(root)
	if err != nil {
		t.Fatal(err)
	}
	if err := os.Chmod(root, 0700); err != nil {
		t.Fatal(err)
	}
	path := filepath.Join(root, "terminal-activation")
	if err := os.Mkdir(path, 0700); err != nil {
		t.Fatal(err)
	}
	store, err := terminalactivation.NewStore(path)
	if err != nil {
		t.Fatal(err)
	}
	defer store.Close()
	nonce, hash, err := terminalactivation.Nonce()
	if err != nil {
		t.Fatal(err)
	}
	now := time.Now().UTC()
	intent := terminalactivation.Intent{ID: "pending", Target: "fixture-target", WorkspaceIdentity: "fixture-workspace", SpecDigest: strings.Repeat("a", 64), ProfileDigest: strings.Repeat("b", 64), RuntimeReleaseSHA: strings.Repeat("c", 40), NonceHash: hash, ExpiresAt: now.Add(time.Minute)}
	if _, err := store.Begin(intent, now); err != nil {
		t.Fatal(err)
	}
	peer, err := processidentity.Observe(os.Getpid())
	if err != nil {
		t.Fatal(err)
	}
	c := &Coordinator{RuntimeRoot: root, terminalNonces: map[string]string{intent.ID: nonce}, terminalProofs: map[string]seatprofile.Verification{intent.ID: {ProfileDigest: intent.ProfileDigest}}}
	payload, _ := json.Marshal(TerminalRequest{ID: intent.ID})
	request := RequestEnvelope{APIVersion: APIVersion, Method: "terminal.cancel-pending", Params: payload}
	if response := c.handleTerminal(context.Background(), request); response.Error == nil || response.Error.Code != "terminal.authenticated_peer_required" {
		t.Fatal("missing peer accepted")
	}
	bad := request
	bad.Params = []byte(`{"id":"pending","nonce":"unexpected"}`)
	if response := c.handleTerminal(context.WithValue(context.Background(), terminalPeerKey{}, peer), bad); response.Error == nil {
		t.Fatal("unexpected cancellation parameters accepted")
	}
	api := NewAPIServer(root, c.handle)
	if err := api.Listen(); err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithCancel(context.Background())
	done := make(chan error, 1)
	go func() { done <- api.Serve(ctx) }()
	defer func() { cancel(); api.Close(); <-done }()
	for n := 0; n < 2; n++ {
		response, err := Call(ctx, api.SocketPath(), request)
		if err != nil || response.Error != nil {
			t.Fatalf("cancel socket: %v %+v", err, response.Error)
		}
		data, _ := json.Marshal(response.Result)
		var event terminalactivation.Event
		if json.Unmarshal(data, &event) != nil || event.State != terminalactivation.Cancelled || event.Authority != "NONE" || event.Sequence != 1 {
			t.Fatal("wrong cancellation receipt")
		}
	}
	c.terminalNonceMu.Lock()
	retained := len(c.terminalNonces) != 0 || len(c.terminalProofs) != 0
	c.terminalNonceMu.Unlock()
	if retained {
		t.Fatal("pending secret/proof cache retained")
	}
	if processidentity.Verify(peer) != nil {
		t.Fatal("cancellation changed caller process")
	}
	next := intent
	next.ID = "fresh"
	_, next.NonceHash, _ = terminalactivation.Nonce()
	if _, err := store.Begin(next, now.Add(time.Second)); err != nil {
		t.Fatal("API cancellation did not free pending reservation")
	}
}
```

### Source: `internal/service/terminal_live_test.go`

SHA-256: `037cde4cef9a67f1231fa80de65884ae9dc1e7b22d36b6efb760b1ef5da7bfa3`. Full file, 440 original lines.

```go
package service

import (
	"bufio"
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"syscall"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
)

// Requires an explicitly selected clean runtime binary, pinned private tmux and
// an operator-provided profile. Only the generated root/socket/repository are
// mutated; the probe is an interactive process, never a coding agent.
func TestLiveConsoleLaunchAndCoordinatorCrash(t *testing.T) {
	if os.Getenv("ZEO_RUN_CONSOLE_TEST") != "1" {
		t.Skip("explicit host profile and isolated tmux opt-in required")
	}
	binary, tmux, profilePath := os.Getenv("ZEO_TEST_BINARY"), os.Getenv("ZEO_TEST_TMUX"), os.Getenv("ZEO_TEST_PROFILE")
	if !filepath.IsAbs(binary) || !filepath.IsAbs(tmux) || !filepath.IsAbs(profilePath) {
		t.Fatal("explicit absolute canary inputs required")
	}
	expectedSHA := os.Getenv("ZEO_TEST_EXPECTED_SHA")
	if buildidentity.ValidateRevision(expectedSHA) != nil {
		t.Fatal("explicit expected runtime revision required")
	}
	t.Logf("CANARY_EXPECTED_RUNTIME_SHA=%s", expectedSHA)
	preservedSocket, preservedPane := os.Getenv("ZEO_TEST_PRESERVE_SOCKET"), os.Getenv("ZEO_TEST_PRESERVE_PANE")
	if preservedSocket != "" || preservedPane != "" {
		if !filepath.IsAbs(preservedSocket) || !strings.HasPrefix(preservedPane, "%") {
			t.Fatal("explicit preservation pair required")
		}
		observe := func() processidentity.Identity {
			t.Helper()
			output, err := exec.Command(tmux, "-S", preservedSocket, "display-message", "-p", "-t", preservedPane, "#{pane_pid}").Output()
			if err != nil {
				t.Fatal("preserved pane unavailable")
			}
			var pid int
			if _, err := fmt.Sscan(string(output), &pid); err != nil {
				t.Fatal("preserved pane PID invalid")
			}
			identity, err := processidentity.Observe(pid)
			if err != nil {
				t.Fatal("preserved pane identity unavailable")
			}
			return identity
		}
		original := observe()
		t.Log("CANARY_PRINCIPAL_PRESERVATION enabled=true")
		defer func() {
			if observe() != original {
				t.Error("protected existing pane changed during canary")
			} else {
				t.Log("CANARY_PRINCIPAL_PRESERVATION unchanged=true")
			}
		}()
	}
	if preservedSocket == "" {
		t.Log("CANARY_PRINCIPAL_PRESERVATION enabled=false")
	}
	root, err := os.MkdirTemp("/tmp", "zeo-console-")
	if err != nil {
		t.Fatal(err)
	}
	root, err = filepath.EvalSymlinks(root)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { os.RemoveAll(root) })
	profile, err := seatprofile.Load(profilePath)
	if err != nil {
		t.Fatal(err)
	}
	work := filepath.Join(root, "work")
	if err := os.Mkdir(work, 0700); err != nil {
		t.Fatal(err)
	}
	// A bounded nonempty fixture gives the timing line an explicit input size.
	for n := 0; n < 512; n++ {
		name := filepath.Join(work, fmt.Sprintf("tracked-%04d.txt", n))
		if err := os.WriteFile(name, []byte("tracked console fixture\n"), 0600); err != nil {
			t.Fatal(err)
		}
	}
	ctx := context.Background()
	runner := seatprofile.ExecRunner{}
	for _, args := range [][]string{{"init", "-b", "canary/console"}, {"add", "--all"}, {"commit", "--allow-empty", "-m", "Console canary"}} {
		if result := runner.Run(ctx, profile.Profile.Git.Path, args, profile.Profile.Environment(), work); result.Code != 0 {
			t.Fatal("canary repository preparation failed")
		}
	}
	snapshot, err := profile.Profile.CaptureWorkspace(ctx, runner, seatprofile.Workspace{Path: work, Branch: "canary/console"}, true)
	if err != nil {
		t.Fatal(err)
	}
	reference := func(path string) seatprofile.FileReference {
		t.Helper()
		data, err := os.ReadFile(path)
		if err != nil {
			t.Fatal(err)
		}
		hash := sha256.Sum256(data)
		return seatprofile.FileReference{Path: path, SHA256: hex.EncodeToString(hash[:])}
	}
	t.Logf("CANARY_BINARY_SHA256=%s TMUX_SHA256=%s", reference(binary).SHA256, reference(tmux).SHA256)
	provider := filepath.Join(root, "consoleprobe")
	build := exec.Command("go", "build", "-o", provider, "./testdata/consoleprobe")
	if output, err := build.CombinedOutput(); err != nil {
		t.Fatalf("canary probe build failed: %s %v", output, err)
	}
	spec := terminalactivation.ConsoleSpec{Schema: "zeo.operator-console-spec/v2", ID: "console-canary", Mode: "OPERATOR_CONSOLE", Session: "console-canary", ProfileFile: profilePath, ProfileDigest: profile.Digest, Workspace: snapshot, Tmux: reference(tmux), Provider: reference(provider), Arguments: []string{profile.Profile.Git.Path}}
	specFile := filepath.Join(root, "console.json")
	data, _ := json.Marshal(spec)
	if err := os.WriteFile(specFile, data, 0600); err != nil {
		t.Fatal(err)
	}
	started := time.Now()
	if _, err := spec.VerifyLocal(ctx); err != nil {
		t.Fatal(err)
	}
	t.Logf("CANARY_VERIFY_LOCAL duration_ms=%.3f tracked_files=512 cache=coldness_not_controlled", float64(time.Since(started).Microseconds())/1000)
	coordinator := startCoordinator(t, binary, root)
	defer func() {
		if coordinator != nil {
			stopProcess(t, coordinator, syscall.SIGTERM)
		}
	}()
	call := func(method string, params TerminalRequest) ResponseEnvelope {
		t.Helper()
		data, _ := json.Marshal(params)
		response, err := Call(ctx, filepath.Join(root, "service", "zeo.sock"), RequestEnvelope{APIVersion: APIVersion, Method: method, Params: data})
		if err != nil {
			t.Fatal("canary RPC transport failed", err)
		}
		if response.Error != nil {
			t.Fatalf("canary %s refused: %s", method, response.Error.Code)
		}
		return response
	}
	// Seed an unactivated predecessor on the same exact target/workspace. The
	// real CLI must cancel it before a fresh launch can acquire that reservation.
	activationDir := filepath.Join(root, "terminal-activation")
	if err := os.Mkdir(activationDir, 0700); err != nil && !errors.Is(err, os.ErrExist) {
		t.Fatal(err)
	}
	pending, err := terminalactivation.NewStore(activationDir)
	if err != nil {
		t.Fatal(err)
	}
	_, nonceHash, err := terminalactivation.Nonce()
	if err != nil {
		pending.Close()
		t.Fatal(err)
	}
	digest := sha256.Sum256(data)
	prior := terminalactivation.Intent{ID: "cancelled-predecessor", Target: filepath.Join(root, "terminal.sock") + ":" + spec.Session, WorkspaceIdentity: spec.Workspace.ReservationKey(), SpecDigest: hex.EncodeToString(digest[:]), ProfileDigest: spec.ProfileDigest, RuntimeReleaseSHA: expectedSHA, NonceHash: nonceHash, ExpiresAt: time.Now().UTC().Add(time.Minute)}
	if _, err := pending.Begin(prior, time.Now().UTC()); err != nil {
		pending.Close()
		t.Fatal(err)
	}
	for n := 0; n < 2; n++ {
		command := exec.Command(binary, "terminal", "cancel-pending", "--runtime-root", root, "--id", prior.ID)
		if _, err := command.Output(); err != nil {
			pending.Close()
			t.Fatal("real pending cancellation failed")
		}
	}
	cancelled, cancelErr := pending.Status(prior.ID)
	pending.Close()
	if cancelErr != nil || cancelled.State != terminalactivation.Cancelled || cancelled.Sequence != 1 {
		t.Fatal("pending cancellation was not durable and idempotent")
	}
	call("terminal.launch", TerminalRequest{SpecFile: specFile})
	t.Log("CANARY_PENDING_CANCELLATION fresh_launch_reused_reservation=true")
	// Every destructive cleanup below is confined to this recorded canary server.
	journal, err := terminalactivation.NewStore(filepath.Join(root, "terminal-activation"))
	if err != nil {
		t.Fatal(err)
	}
	defer journal.Close()
	recorded, err := journal.Status(spec.ID)
	if err != nil {
		t.Fatal(err)
	}
	if recorded.State != terminalactivation.ChildStarted && recorded.State != terminalactivation.Activated && recorded.State != terminalactivation.ProviderStarted {
		t.Fatalf("unexpected launch state %s", recorded.State)
	}
	if recorded.Intent.RuntimeReleaseSHA != expectedSHA {
		t.Fatalf("runtime revision mismatch: got %s want %s", recorded.Intent.RuntimeReleaseSHA, expectedSHA)
	}
	t.Logf("CANARY_RECORDED_RUNTIME_SHA=%s", recorded.Intent.RuntimeReleaseSHA)
	server := recorded.Binding.Server
	defer func() {
		if processidentity.Verify(server) == nil {
			command := exec.Command(tmux, "-S", filepath.Join(root, "terminal.sock"), "kill-server")
			if err := command.Run(); err != nil {
				t.Error("owned canary cleanup failed")
			}
		}
	}()
	status := func() TerminalStatus {
		t.Helper()
		response := call("terminal.status", TerminalRequest{ID: spec.ID})
		data, _ := json.Marshal(response.Result)
		var result TerminalStatus
		if err := json.Unmarshal(data, &result); err != nil {
			t.Fatal(err)
		}
		return result
	}
	deadline := time.Now().Add(40 * time.Second)
	var current TerminalStatus
	for time.Now().Before(deadline) {
		current = status()
		if current.Process == "VERIFIED_RUNNING" {
			break
		}
		time.Sleep(100 * time.Millisecond)
	}
	if current.Process != "VERIFIED_RUNNING" || current.Authority != "NONE" {
		t.Fatalf("provider never verified: %+v", current)
	}
	// Kernel exec is not application readiness. Wait for the fixture's own
	// acknowledgement before exercising attachment and terminal input.
	deadline = time.Now().Add(5 * time.Second)
	ready := false
	for time.Now().Before(deadline) {
		output, err := exec.Command(tmux, "-S", current.Socket, "capture-pane", "-p", "-J", "-S", "-100", "-t", spec.Session).Output()
		if err != nil {
			t.Fatal("probe startup capture unavailable")
		}
		if strings.Contains(string(output), "nonce_and_ambient_tokens_absent=false") {
			t.Fatal("provider inherited unsafe activation environment")
		}
		if strings.Contains(string(output), "nonce_and_ambient_tokens_absent=true") {
			ready = true
			break
		}
		time.Sleep(50 * time.Millisecond)
	}
	if !ready {
		t.Fatal("probe did not produce its startup acknowledgement")
	}
	// A real control-mode client attaches, then exits on EOF without owning the
	// server-backed process lifetime. Only this disposable client is closed.
	client := exec.Command(tmux, "-S", current.Socket, "-C", "attach-session", "-t", current.Session)
	stdin, err := client.StdinPipe()
	if err != nil {
		t.Fatal(err)
	}
	stdout, err := client.StdoutPipe()
	if err != nil {
		t.Fatal(err)
	}
	if err := client.Start(); err != nil {
		t.Fatal("canary client attach failed")
	}
	attached := make(chan struct{}, 1)
	drained := make(chan struct{})
	go func() {
		defer close(drained)
		scanner := bufio.NewScanner(stdout)
		for scanner.Scan() {
			if strings.HasPrefix(scanner.Text(), "%session-changed ") && strings.HasSuffix(scanner.Text(), " "+current.Session) {
				select {
				case attached <- struct{}{}:
				default:
				}
			}
		}
	}()
	select {
	case <-attached:
	case <-time.After(5 * time.Second):
		client.Process.Kill()
		client.Wait()
		t.Fatal("client did not confirm attachment")
	}
	stdin.Close()
	if err := client.Wait(); err != nil {
		t.Fatal("canary client detach failed")
	}
	<-drained
	if got := status(); got.Process != "VERIFIED_RUNNING" {
		t.Fatal("closing client lost provider")
	}
	before, err := journal.Status(spec.ID)
	if err != nil {
		t.Fatal(err)
	}
	if before.Provider.PID != before.Binding.Child.PID || before.Provider.Birth != before.Binding.Child.Birth {
		t.Fatal("exec lost process identity")
	}
	command := exec.Command(tmux, "-S", current.Socket, "display-message", "-p", "-t", before.Binding.PaneID, "#{pane_start_command}")
	metadata, err := command.Output()
	if err != nil {
		t.Fatal("tmux metadata read failed")
	}
	for _, element := range strings.Fields(string(metadata)) {
		h := sha256.Sum256([]byte(strings.Trim(element, "\"'")))
		if hex.EncodeToString(h[:]) == before.Intent.NonceHash {
			t.Fatal("nonce appears in retained tmux command")
		}
	}
	if strings.Contains(string(metadata), "--nonce") {
		t.Fatal("challenge exposed through retained tmux command")
	}
	// Send only to this newly recorded canary, then inspect the actual terminal.
	command = exec.Command(tmux, "-S", current.Socket, "send-keys", "-t", before.Binding.PaneID, "zeo-console-canary-marker", "Enter")
	if err := command.Run(); err != nil {
		t.Fatal("canary terminal input failed")
	}
	time.Sleep(100 * time.Millisecond)
	command = exec.Command(tmux, "-S", current.Socket, "capture-pane", "-p", "-J", "-S", "-100", "-t", before.Binding.PaneID)
	screen, err := command.Output()
	if err != nil || !strings.Contains(string(screen), "zeo-console-canary-marker") {
		t.Fatal("interactive canary did not display input")
	}

	command = exec.Command(tmux, "-S", current.Socket, "send-keys", "-t", before.Binding.PaneID, "git-check", "Enter")
	if err := command.Run(); err != nil {
		t.Fatal("canary git trigger failed")
	}
	deadline = time.Now().Add(15 * time.Second)
	for time.Now().Before(deadline) {
		command = exec.Command(tmux, "-S", current.Socket, "capture-pane", "-p", "-J", "-S", "-100", "-t", before.Binding.PaneID)
		screen, err = command.Output()
		if err != nil {
			t.Fatal("canary git output unavailable")
		}
		if strings.Contains(string(screen), "CANARY_ACTION_REGRESSIONS=") {
			break
		}
		time.Sleep(100 * time.Millisecond)
	}
	expectedIdentity := profile.Profile.AuthorName + " <" + profile.Profile.AuthorEmail + ">"
	for _, marker := range []string{"CANARY_GIT_COMMIT ok=true", "CANARY_GIT_AUTHOR ok=true identity=" + expectedIdentity + " ", "CANARY_COMMIT_IDENTITY ok=true identity=" + expectedIdentity + "|" + expectedIdentity, "CANARY_OVERRIDE_REFUSED=true", "CANARY_ACTION_REGRESSIONS=true"} {
		if !strings.Contains(string(screen), marker) {
			t.Fatalf("guarded Git canary missing %s; output: %s", marker, screen)
		}
	}
	t.Logf("CANARY_COMMIT_READBACK=%s|%s", expectedIdentity, expectedIdentity)
	var observed map[string]bool
	for _, line := range strings.Split(string(screen), "\n") {
		if strings.HasPrefix(line, "CANARY_REGRESSION_RESULTS=") {
			if json.Unmarshal([]byte(strings.TrimPrefix(line, "CANARY_REGRESSION_RESULTS=")), &observed) != nil {
				t.Fatal("invalid regression results")
			}
		}
	}
	for _, key := range []string{"abbreviated_options", "hook_enforced", "unchanged_head", "gh_mutations_refused", "implicit_push_refused", "unassigned_push_refused", "kernel_cwd", "ordinary_subdirectory", "nested_repository_refused", "submodule_gitfile_refused"} {
		value, present := observed[key]
		if !present || !value {
			t.Fatalf("missing or failed individual regression: %s", key)
		}
		t.Logf("CANARY_WRAPPER_REGRESSION %s=%t", key, value)
	}
	// Compare hashes of every inherited env value and argv element to the actual
	// journal nonce hash, rather than searching for a flag this design never emits.
	startup, err := exec.Command(tmux, "-S", current.Socket, "capture-pane", "-p", "-J", "-S", "-10000", "-t", before.Binding.PaneID).Output()
	if err != nil {
		t.Fatal("startup hash evidence unavailable")
	}
	foundHashes := false
	for _, line := range strings.Split(string(startup), "\n") {
		if strings.HasPrefix(line, "CANARY_INPUT_HASHES=") {
			var hashes []string
			if json.Unmarshal([]byte(strings.TrimPrefix(line, "CANARY_INPUT_HASHES=")), &hashes) != nil || len(hashes) == 0 {
				t.Fatal("invalid input hashes")
			}
			for _, hash := range hashes {
				if hash == before.Intent.NonceHash {
					t.Fatal("provider inherited nonce")
				}
			}
			foundHashes = true
		}
	}
	if !foundHashes {
		t.Fatal("missing provider input hash evidence")
	}
	refusedCancel := exec.Command(binary, "terminal", "cancel-pending", "--runtime-root", root, "--id", spec.ID)
	if err := refusedCancel.Run(); err == nil {
		t.Fatal("cancellation accepted an active provider")
	}
	unchanged, cancelErr := journal.Status(spec.ID)
	if cancelErr != nil || unchanged != before || processidentity.Verify(before.Provider) != nil {
		t.Fatal("refused cancellation changed live provider")
	}
	t.Log("CANARY_ACTIVE_CANCELLATION refused_and_provider_preserved=true")
	t.Log("CANARY_NONCE_INPUT_HASH_COMPARISON absent=true")
	stopProcess(t, coordinator, syscall.SIGKILL)
	coordinator = nil
	if processidentity.Verify(before.Provider) != nil {
		t.Fatal("provider died with coordinator")
	}
	coordinator = startCoordinator(t, binary, root)
	if got := status(); got.Process != "VERIFIED_RUNNING" {
		t.Fatalf("restart lost exact provider: %+v", got)
	}
	call("terminal.launch", TerminalRequest{SpecFile: specFile})
	after, err := journal.Status(spec.ID)
	if err != nil || after.Provider != before.Provider {
		t.Fatal("retry replaced provider", err)
	}
	// A lost owned tmux server is unavailable, never silently re-created.
	if processidentity.Verify(server) != nil {
		t.Fatal("canary server replaced before loss test")
	}
	command = exec.Command(tmux, "-S", current.Socket, "kill-server")
	if err := command.Run(); err != nil {
		t.Fatal("owned canary server loss failed")
	}
	if got := status(); got.Process != "UNAVAILABLE_OR_REPLACED" {
		t.Fatalf("server loss mislabeled: %+v", got)
	}
	call("terminal.launch", TerminalRequest{SpecFile: specFile})
	if processidentity.Verify(server) == nil {
		t.Fatal("server unexpectedly alive")
	}
	after, err = journal.Status(spec.ID)
	if err != nil || after.Provider != before.Provider {
		t.Fatal("server loss retry changed binding")
	}
	t.Log("real console input, single birth across exec and coordinator SIGKILL, repeat launch, and server-loss no-respawn passed")
}
```

### Source: `internal/service/terminal_test.go`

SHA-256: `074fafbf92db0b44297ad453143aff228695fec8de088a1de9b015f51a11eeef`. Full file, 130 original lines.

```go
package service

import (
	"context"
	"encoding/json"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
)

func TestTerminalAPIAuthenticatesKernelPeerAndRejectsClaimedIdentity(t *testing.T) {
	root, err := os.MkdirTemp("/tmp", "zeo-console-api-")
	if err != nil {
		t.Fatal(err)
	}
	root, err = filepath.EvalSymlinks(root)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = os.RemoveAll(root) })
	coordinator := &Coordinator{RuntimeRoot: root}
	if err := strictTerminalRequest([]byte(`{"id":"unknown"} {}`), new(TerminalRequest)); err == nil {
		t.Fatal("trailing JSON accepted")
	}
	direct := coordinator.handle(context.Background(), RequestEnvelope{Method: "terminal.status", Params: json.RawMessage(`{"id":"unknown"}`)})
	if direct.Error == nil || direct.Error.Code != "terminal.authenticated_peer_required" {
		t.Fatalf("unauthenticated direct handler accepted: %+v", direct)
	}
	server := NewAPIServer(root, coordinator.handle)
	if err := server.Listen(); err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithCancel(context.Background())
	done := make(chan error, 1)
	go func() { done <- server.Serve(ctx) }()
	defer func() { cancel(); server.Close(); <-done }()
	for _, test := range []struct{ params, code string }{
		{`{"id":"unknown","peer":{"pid":1}}`, "terminal.request_invalid"},
		{`{"id":"../escape"}`, "activation.id_invalid"},
		{`{"id":"unknown"}`, "activation.intent_missing"},
	} {
		response, err := Call(ctx, server.SocketPath(), RequestEnvelope{APIVersion: APIVersion, Method: "terminal.status", Params: json.RawMessage(test.params)})
		if err != nil || response.Error == nil || response.Error.Code != test.code {
			t.Fatalf("expected %s, got %+v %v", test.code, response, err)
		}
	}
	entries, err := os.ReadDir(root)
	if err != nil {
		t.Fatal(err)
	}
	for _, entry := range entries {
		if entry.Name() != "terminal-activation" && entry.Name() != "service" {
			t.Fatalf("terminal request wrote nonterminal state: %s", entry.Name())
		}
	}
}

func TestChallengeRequiresExactLiveChildAndCannotReplayOrSurviveCoordinatorLoss(t *testing.T) {
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	if err := os.Chmod(root, 0700); err != nil {
		t.Fatal(err)
	}
	store, err := terminalactivation.NewStore(root)
	if err != nil {
		t.Fatal(err)
	}
	defer store.Close()
	child, err := processidentity.Observe(os.Getpid())
	if err != nil {
		t.Fatal(err)
	}
	parent, err := processidentity.Observe(os.Getppid())
	if err != nil {
		t.Fatal(err)
	}
	nonce, nonceHash, err := terminalactivation.Nonce()
	if err != nil {
		t.Fatal(err)
	}
	now := time.Now().UTC()
	intent := terminalactivation.Intent{ID: "challenge-test", Target: "isolated:target", WorkspaceIdentity: "private-workspace", SpecDigest: strings.Repeat("a", 64), ProfileDigest: strings.Repeat("b", 64), RuntimeReleaseSHA: strings.Repeat("c", 40), NonceHash: nonceHash, ExpiresAt: now.Add(time.Minute)}
	if _, err := store.Begin(intent, now); err != nil {
		t.Fatal(err)
	}
	if _, err := store.Advance(intent.ID, terminalactivation.Intended, terminalactivation.Reserved, terminalactivation.Binding{}, now); err != nil {
		t.Fatal(err)
	}
	binding := terminalactivation.Binding{Server: parent, Child: child, PaneID: "%0"}
	if _, err := store.Advance(intent.ID, terminalactivation.Reserved, terminalactivation.ChildStarted, binding, now); err != nil {
		t.Fatal(err)
	}
	coordinator := &Coordinator{terminalNonces: map[string]string{intent.ID: nonce}}
	wrong := child
	wrong.Birth += "-reused"
	if _, err := coordinator.consoleChallenge(store, intent.ID, wrong); err == nil {
		t.Fatal("wrong process obtained challenge")
	}
	reply, err := coordinator.consoleChallenge(store, intent.ID, child)
	if err != nil || reply["nonce"] != nonce {
		t.Fatal("bound child could not obtain challenge", err)
	}
	if _, err := coordinator.consoleChallenge(store, intent.ID, child); err == nil {
		t.Fatal("challenge replay accepted")
	}
	restarted := &Coordinator{}
	if _, err := restarted.consoleChallenge(store, intent.ID, child); err == nil {
		t.Fatal("coordinator restart minted replacement challenge")
	}
	files, err := os.ReadDir(root)
	if err != nil {
		t.Fatal(err)
	}
	for _, file := range files {
		data, err := os.ReadFile(filepath.Join(root, file.Name()))
		if err != nil {
			t.Fatal(err)
		}
		if strings.Contains(string(data), nonce) {
			t.Fatal("raw nonce reached disk")
		}
	}
}
```

### Source: `internal/service/testdata/consoleprobe/main.go`

SHA-256: `b937f40990cef92576e13f0b0a7e69eb9b4e502984be3a6811cad8a61e6a4e61`. Full file, 138 original lines.

```go
// Console canary fixture. It performs only named tests in its disposable checkout.
package main

import (
	"bufio"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
)

func main() {
	clean := true
	var hashes []string
	for _, value := range append(os.Environ(), os.Args...) {
		if strings.HasPrefix(value, "GH_TOKEN=") || strings.HasPrefix(value, "GITHUB_TOKEN=") {
			clean = false
		}
		h := sha256.Sum256([]byte(value))
		hashes = append(hashes, hex.EncodeToString(h[:]))
		if _, v, ok := strings.Cut(value, "="); ok {
			h = sha256.Sum256([]byte(v))
			hashes = append(hashes, hex.EncodeToString(h[:]))
		}
	}
	encoded, _ := json.Marshal(hashes)
	fmt.Printf("CANARY_INPUT_HASHES=%s\n", encoded)
	fmt.Printf("CANARY_READY nonce_and_ambient_tokens_absent=%t\n", clean)
	input := bufio.NewScanner(os.Stdin)
	for input.Scan() {
		if input.Text() != "git-check" {
			fmt.Println("CANARY_ECHO", input.Text())
			continue
		}
		output, err := exec.Command("git", "var", "GIT_AUTHOR_IDENT").Output()
		fmt.Printf("CANARY_GIT_AUTHOR ok=%t identity=%s", err == nil, output)
		err = exec.Command("git", "commit", "--allow-empty", "-m", "Canary guarded commit").Run()
		fmt.Printf("CANARY_GIT_COMMIT ok=%t\n", err == nil)
		output, err = exec.Command("git", "log", "-n", "1", "--format=%an <%ae>|%cn <%ce>").Output()
		fmt.Printf("CANARY_COMMIT_IDENTITY ok=%t identity=%s", err == nil, output)
		err = exec.Command("git", "-c", "user.name=Foreign", "status").Run()
		fmt.Printf("CANARY_OVERRIDE_REFUSED=%t\n", err != nil)
		cwd, _ := os.Getwd()
		before, _ := exec.Command("git", "rev-parse", "HEAD").Output()
		// A rejecting hook must remain effective; abbreviations must not bypass it.
		hook := filepath.Join(cwd, ".git", "hooks", "pre-commit")
		if os.WriteFile(hook, []byte("#!/bin/sh\nexit 1\n"), 0700) != nil {
			fmt.Println("CANARY_ACTION_REGRESSIONS=false")
			continue
		}
		results := map[string]bool{}
		refused := true
		for _, arg := range []string{"--auth=Foreign <foreign@example.invalid>", "--no-veri", "--reuse-m=HEAD", "--reu=HEAD", "--amen", "--gpg=key"} {
			out, err := exec.Command("git", "commit", "--allow-empty", arg, "-m", "Must refuse").CombinedOutput()
			refused = refused && err != nil && strings.Contains(string(out), "seatprofile.tool_arguments_refused")
		}
		results["abbreviated_options"] = refused
		hookErr := exec.Command("git", "commit", "--allow-empty", "-m", "Hook must refuse").Run()
		after, _ := exec.Command("git", "rev-parse", "HEAD").Output()
		results["hook_enforced"] = hookErr != nil
		results["unchanged_head"] = string(before) == string(after)
		refused = true
		os.Remove(hook)
		for _, args := range [][]string{{"push", "origin"}, {"push", "origin", "--prune", "--tags"}} {
			out, err := exec.Command("git", args...).CombinedOutput()
			refused = refused && err != nil && strings.Contains(string(out), "seatprofile.tool_arguments_refused")
		}
		results["implicit_push_refused"] = refused
		refused = true
		for _, args := range [][]string{{"api", "repos/o/r/pulls/1/merge", "-X", "PUT"}, {"pr", "merge", "1"}, {"run", "cancel", "1"}, {"api", "graphql", "-f", "query=mutation{}"}} {
			out, err := exec.Command("gh", args...).CombinedOutput()
			refused = refused && err != nil && strings.Contains(string(out), "seatprofile.tool_arguments_refused")
		}
		results["gh_mutations_refused"] = refused
		refused = true
		for _, ref := range []string{"main", "v9", "canary/other"} {
			out, err := exec.Command("git", "push", "origin", ref).CombinedOutput()
			refused = refused && err != nil && strings.Contains(string(out), "seatprofile.push_branch_unassigned")
		}
		results["unassigned_push_refused"] = refused
		// Getwd must ignore a same-inode symlink PWD supplied by a provider shell.
		alias := filepath.Join(filepath.Dir(cwd), "pwd-alias")
		aliasErr := os.Symlink(cwd, alias)
		pwdCheck := exec.Command("git", "status", "--short")
		pwdCheck.Env = append(os.Environ(), "PWD="+alias)
		results["kernel_cwd"] = aliasErr == nil && pwdCheck.Run() == nil
		ordinary := filepath.Join(cwd, "ordinary")
		os.Mkdir(ordinary, 0700)
		command := exec.Command("git", "commit", "--allow-empty", "-m", "Ordinary subdirectory")
		command.Dir = ordinary
		ordinaryOK := command.Run() == nil
		fmt.Printf("CANARY_ORDINARY_SUBDIRECTORY=%t\n", ordinaryOK)
		// Trusted fixture setup uses the explicit real Git binary; commands being
		// tested still enter through the generated wrapper and live provider ancestry.
		nested := filepath.Join(cwd, "nested")
		os.Mkdir(nested, 0700)
		realGit := os.Args[1]
		command = exec.Command(realGit, "init", "-b", "canary/nested")
		command.Dir = nested
		nestedOK := command.Run() == nil
		command = exec.Command("git", "commit", "--allow-empty", "-m", "Must not reach nested repository")
		command.Dir = nested
		out, e := command.CombinedOutput()
		nestedOK = nestedOK && e != nil && strings.Contains(string(out), "seatprofile.action_directory_unassigned")
		// Initialize a real local submodule using the trusted setup binary.
		moduleSource := filepath.Join(filepath.Dir(cwd), "module-source")
		os.Mkdir(moduleSource, 0700)
		command = exec.Command(realGit, "init", "-b", "canary/submodule")
		command.Dir = moduleSource
		submoduleOK := command.Run() == nil
		command = exec.Command(realGit, "commit", "--allow-empty", "-m", "Submodule fixture")
		command.Dir = moduleSource
		submoduleOK = command.Run() == nil && submoduleOK
		submodule := filepath.Join(cwd, "submodule")
		command = exec.Command(realGit, "submodule", "add", moduleSource, submodule)
		submoduleOK = command.Run() == nil && submoduleOK
		command = exec.Command("git", "commit", "--allow-empty", "-m", "Must not reach submodule")
		command.Dir = submodule
		out, e = command.CombinedOutput()
		submoduleOK = submoduleOK && e != nil && strings.Contains(string(out), "seatprofile.action_directory_unassigned")
		fmt.Printf("CANARY_NESTED_REPOSITORY_REFUSED=%t\n", nestedOK)
		fmt.Printf("CANARY_SUBMODULE_GITFILE_REFUSED=%t\n", submoduleOK)
		results["ordinary_subdirectory"] = ordinaryOK
		results["nested_repository_refused"] = nestedOK
		results["submodule_gitfile_refused"] = submoduleOK
		encoded, _ := json.Marshal(results)
		fmt.Printf("CANARY_REGRESSION_RESULTS=%s\n", encoded)
		all := true
		for _, value := range results {
			all = all && value
		}
		fmt.Printf("CANARY_ACTION_REGRESSIONS=%t\n", all)
	}
}
```

### Source: `internal/terminal/inventory.go`

SHA-256: `9bd1ea106995d0a01d1d09372a08845d27a770490c6dda3eaee2e0cbc52cf421`. Full file, 256 original lines.

```go
package terminal

import (
	"bytes"
	"context"
	"errors"
	"fmt"
	"os/exec"
	"sort"
	"strconv"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
)

const separator = "\x1f"

const (
	serverFormat  = "#{pid}" + separator + "#{start_time}"
	sessionFormat = "#{session_id}" + separator + "#{session_name}"
	paneFormat    = "#{session_id}" + separator + "#{session_name}" + separator + "#{window_id}" + separator + "#{pane_id}" + separator + "#{@zeo_seat}" + separator + "#{pane_dead}" + separator + "#{pane_pid}" + separator + separator + "#{pane_tty}" + separator + "#{pane_current_command}" + separator + "#{pane_current_path}" + separator + "#{window_name}"
)

type Runner interface {
	Run(context.Context, string, ...string) ([]byte, error)
}

type ExecRunner struct{}

func (ExecRunner) Run(ctx context.Context, name string, args ...string) ([]byte, error) {
	return exec.CommandContext(ctx, name, args...).Output()
}

type ProcessStartSource interface {
	ProcessStartedAt(context.Context, int) (time.Time, error)
}

func (ExecRunner) ProcessStartedAt(ctx context.Context, pid int) (time.Time, error) {
	if pid < 1 {
		return time.Time{}, errors.New("terminal.process_pid_invalid")
	}
	command := exec.CommandContext(ctx, "/bin/ps", "-p", strconv.Itoa(pid), "-o", "lstart=")
	command.Env = []string{"PATH=/usr/bin:/bin", "LC_ALL=C", "TZ=UTC"}
	data, err := command.Output()
	if err != nil {
		return time.Time{}, errors.New("terminal.process_start_unavailable")
	}
	started, err := time.Parse(time.ANSIC, strings.Join(strings.Fields(string(data)), " "))
	if err != nil {
		return time.Time{}, errors.New("terminal.process_start_invalid")
	}
	return started.UTC(), nil
}

type Inspector struct {
	Runner              Runner
	Socket              string
	BuildIdentitySource buildidentity.Source
	Now                 func() time.Time
}

func (i Inspector) Inspect(ctx context.Context) (Observation, error) {
	if i.Runner == nil || i.Now == nil {
		return Observation{}, errors.New("terminal.inspector_unavailable")
	}
	if err := validateSocket(i.Socket); err != nil {
		return Observation{}, err
	}
	identitySource := i.BuildIdentitySource
	if identitySource == nil {
		identitySource = buildidentity.ExecutableSource{}
	}
	identity := identitySource.Current()
	if err := identity.Validate(); err != nil {
		return Observation{}, fmt.Errorf("terminal.observing_build_identity_invalid: %w", err)
	}
	serverBytes, err := i.Runner.Run(ctx, "tmux", "-S", i.Socket, "display-message", "-p", serverFormat)
	if err != nil {
		return Observation{}, fmt.Errorf("terminal.tmux_server_identity_failed: %w", err)
	}
	source, err := parseServerIdentity(i.Socket, serverBytes)
	if err != nil {
		return Observation{}, err
	}
	sessions, err := i.Runner.Run(ctx, "tmux", "-S", i.Socket, "list-sessions", "-F", sessionFormat)
	if err != nil {
		return Observation{}, fmt.Errorf("terminal.tmux_list_sessions_failed: %w", err)
	}
	panes, err := i.Runner.Run(ctx, "tmux", "-S", i.Socket, "list-panes", "-a", "-F", paneFormat)
	if err != nil {
		return Observation{}, fmt.Errorf("terminal.tmux_list_panes_failed: %w", err)
	}
	processes, ok := i.Runner.(ProcessStartSource)
	if !ok {
		return Observation{}, errors.New("terminal.process_start_source_unavailable")
	}
	enriched, err := enrichProcessStarts(ctx, processes, panes, i.Now().UTC())
	if err != nil {
		return Observation{}, err
	}
	// Bracket the OS queries with the same selected-server snapshot. Metadata
	// changes during collection invalidate the observation, never get blended.
	for _, query := range []struct {
		args   []string
		before []byte
	}{
		{[]string{"display-message", "-p", serverFormat}, serverBytes},
		{[]string{"list-sessions", "-F", sessionFormat}, sessions},
		{[]string{"list-panes", "-a", "-F", paneFormat}, panes},
	} {
		after, err := i.Runner.Run(ctx, "tmux", append([]string{"-S", i.Socket}, query.args...)...)
		if err != nil || !bytes.Equal(query.before, after) {
			return Observation{}, errors.New("terminal.snapshot_changed_during_inspection")
		}
	}
	confirmed, err := enrichProcessStarts(ctx, processes, panes, i.Now().UTC())
	if err != nil || !bytes.Equal(enriched, confirmed) {
		return Observation{}, errors.New("terminal.process_changed_during_inspection")
	}
	return ParseObservation(source, identity.Revision, i.Now().UTC(), sessions, enriched)
}

func enrichProcessStarts(ctx context.Context, source ProcessStartSource, panes []byte, now time.Time) ([]byte, error) {
	lines, err := records(panes)
	if err != nil {
		return nil, err
	}
	for index, line := range lines {
		fields := strings.Split(line, separator)
		if len(fields) != 12 || fields[7] != "" {
			return nil, errors.New("terminal.raw_pane_fields_invalid")
		}
		pid, err := strconv.Atoi(fields[6])
		if err != nil || pid < 1 {
			return nil, errors.New("terminal.process_pid_invalid")
		}
		started, err := source.ProcessStartedAt(ctx, pid)
		if err != nil || started.IsZero() || started.After(now) {
			return nil, errors.New("terminal.process_start_unavailable")
		}
		fields[7] = strconv.FormatInt(started.Unix(), 10)
		lines[index] = strings.Join(fields, separator)
	}
	return []byte(strings.Join(lines, "\n") + "\n"), nil
}

func parseServerIdentity(socket string, data []byte) (ServerIdentity, error) {
	lines, err := records(data)
	if err != nil || len(lines) != 1 {
		return ServerIdentity{}, errors.New("terminal.tmux_server_identity_invalid")
	}
	fields := strings.Split(lines[0], separator)
	if len(fields) != 2 {
		return ServerIdentity{}, errors.New("terminal.tmux_server_identity_invalid")
	}
	pid, err := strconv.Atoi(fields[0])
	if err != nil || pid < 1 {
		return ServerIdentity{}, errors.New("terminal.tmux_server_identity_invalid")
	}
	started, err := strconv.ParseInt(fields[1], 10, 64)
	if err != nil || started < 1 {
		return ServerIdentity{}, errors.New("terminal.tmux_server_identity_invalid")
	}
	source := ServerIdentity{Socket: socket, PID: pid, ServerStartedAt: time.Unix(started, 0).UTC()}
	if err := source.validate(); err != nil {
		return ServerIdentity{}, err
	}
	return source, nil
}

func ParseObservation(source ServerIdentity, observingRuntimeReleaseSHA string, observedAt time.Time, sessionBytes, paneBytes []byte) (Observation, error) {
	if err := source.validate(); err != nil {
		return Observation{}, err
	}
	sessionLines, err := records(sessionBytes)
	if err != nil {
		return Observation{}, err
	}
	paneLines, err := records(paneBytes)
	if err != nil {
		return Observation{}, err
	}
	observation := Observation{Schema: ObservationSchema, ObservingRuntimeReleaseSHA: observingRuntimeReleaseSHA, ObservedAt: observedAt.UTC(), Source: source}
	for _, line := range sessionLines {
		fields := strings.Split(line, separator)
		if len(fields) != 2 {
			return Observation{}, errors.New("terminal.tmux_session_field_count_invalid")
		}
		observation.Sessions = append(observation.Sessions, SessionObservation{SessionID: fields[0], SessionName: fields[1]})
	}
	for _, line := range paneLines {
		fields := strings.Split(line, separator)
		if len(fields) != 12 {
			return Observation{}, errors.New("terminal.tmux_pane_field_count_invalid")
		}
		dead, err := parseBool(fields[5])
		if err != nil {
			return Observation{}, err
		}
		pid, err := strconv.Atoi(fields[6])
		if err != nil {
			return Observation{}, errors.New("terminal.tmux_pane_pid_invalid")
		}
		created, err := strconv.ParseInt(fields[7], 10, 64)
		if err != nil || created < 1 {
			return Observation{}, errors.New("terminal.pane_process_start_invalid")
		}
		observation.Panes = append(observation.Panes, PaneObservation{
			SessionID: fields[0], SessionName: fields[1], WindowID: fields[2], PaneID: fields[3], SeatTag: fields[4], Dead: dead,
			PanePID: pid, PaneProcessStartedAt: time.Unix(created, 0).UTC(), PaneTTY: fields[8], CurrentCommand: fields[9], CurrentPath: fields[10], WindowName: fields[11],
		})
	}
	sort.Slice(observation.Sessions, func(a, b int) bool { return sessionKey(observation.Sessions[a]) < sessionKey(observation.Sessions[b]) })
	sort.Slice(observation.Panes, func(a, b int) bool { return paneKey(observation.Panes[a]) < paneKey(observation.Panes[b]) })
	identity, err := observationIdentityBytes(observation)
	if err != nil {
		return Observation{}, err
	}
	observation.ObservationID, err = derivedID("observation", identity)
	if err != nil {
		return Observation{}, err
	}
	if err := observation.Validate(); err != nil {
		return Observation{}, err
	}
	return observation, nil
}

func records(data []byte) ([]string, error) {
	value := string(data)
	if strings.HasSuffix(value, "\n") {
		value = strings.TrimSuffix(value, "\n")
	}
	if value == "" {
		return nil, errors.New("terminal.tmux_inventory_empty")
	}
	lines := strings.Split(value, "\n")
	for _, line := range lines {
		if line == "" || strings.HasSuffix(line, "\r") {
			return nil, errors.New("terminal.tmux_inventory_record_invalid")
		}
	}
	return lines, nil
}

func parseBool(value string) (bool, error) {
	switch value {
	case "0":
		return false, nil
	case "1":
		return true, nil
	default:
		return false, errors.New("terminal.tmux_pane_dead_invalid")
	}
}
```

### Source: `internal/terminal/live_tmux_test.go`

SHA-256: `9fb10edb7dce7e9a6e613d2ead46e267e1b39e6cb9055949e5ec87679f381853`. Full file, 94 original lines.

```go
package terminal

import (
	"context"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"
	"time"
)

// Opt-in because this creates and destroys a dedicated tmux server. It never
// uses the ambient socket, user tmux configuration, or existing sessions.
func TestLiveTmuxInventoryAndReplacementRefusal(t *testing.T) {
	if os.Getenv("ZEO_RUN_TMUX_TEST") != "1" {
		t.Skip("set ZEO_RUN_TMUX_TEST=1 for the isolated real tmux canary")
	}
	if _, err := exec.LookPath("tmux"); err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	shortRoot, err := os.MkdirTemp("/tmp", "zeo-tmux-")
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = os.RemoveAll(shortRoot) })
	root, err := filepath.EvalSymlinks(shortRoot)
	if err != nil {
		t.Fatal(err)
	}
	socket := filepath.Join(root, "canary.sock")
	run := func(args ...string) []byte {
		t.Helper()
		command := exec.CommandContext(ctx, "tmux", append([]string{"-S", socket, "-f", "/dev/null"}, args...)...)
		data, err := command.CombinedOutput()
		if err != nil {
			t.Fatalf("isolated tmux operation failed: %v %s", err, data)
		}
		return data
	}
	run("new-session", "-d", "-s", "canary", "-n", "team", "-c", root, "/bin/sleep", "120")
	server := string(run("display-message", "-p", serverFormat))
	t.Cleanup(func() {
		// Cleanup requires the exact server generation this test started.
		command := exec.Command("tmux", "-S", socket, "display-message", "-p", serverFormat)
		current, err := command.Output()
		if err == nil && string(current) == server {
			_ = exec.Command("tmux", "-S", socket, "kill-server").Run()
		}
	})
	for n, seat := range []string{"master", "principal", "sparring", "steward"} {
		pane := "%0"
		if n > 0 {
			pane = strings.TrimSpace(string(run("split-window", "-d", "-t", "canary:team", "-c", root, "-P", "-F", "#{pane_id}", "/bin/sleep", "120")))
		}
		run("set-option", "-p", "-t", pane, "@zeo_seat", seat)
		run("select-layout", "-t", "canary:team", "tiled")
	}
	inspector := Inspector{Runner: ExecRunner{}, Socket: socket, BuildIdentitySource: cleanBuildIdentitySource(), Now: time.Now}
	observation, err := inspector.Inspect(ctx)
	if err != nil {
		t.Fatal(err)
	}
	plan, err := BuildAdoptionPlan(observation, []string{"canary"}, time.Now().UTC(), 30*time.Second)
	if err != nil {
		t.Fatal(err)
	}
	if len(plan.Entries) != 4 {
		t.Fatalf("unexpected entries: %d", len(plan.Entries))
	}
	for _, entry := range plan.Entries {
		if entry.Disposition != DispositionAdopt || entry.CredentialState != CredentialUnknown || entry.ControlState != ControlUnknown {
			t.Fatalf("incorrect real pane evidence: %+v", entry)
		}
	}
	current, err := inspector.Inspect(ctx)
	if err != nil {
		t.Fatal(err)
	}
	if err := plan.ValidateCurrent(observation, current, time.Now().UTC()); err != nil {
		t.Fatal(err)
	}
	// Restart one test-owned process in the same pane; historical ADOPT must fail.
	run("respawn-pane", "-k", "-t", "%0", "/bin/sleep", "120")
	current, err = inspector.Inspect(ctx)
	if err != nil {
		t.Fatal(err)
	}
	if err := plan.ValidateCurrent(observation, current, time.Now().UTC()); err == nil {
		t.Fatal("restarted process inherited old observation")
	}
}
```

### Source: `internal/terminal/plan.go`

SHA-256: `13dd0b7fcf51b0cb9cd1067b1f99b41c571f0cfe4327d885563984f17d377262`. Full file, 232 original lines.

```go
package terminal

import (
	"errors"
	"fmt"
	"reflect"
	"sort"
	"time"
)

var ErrPaneIdentityChanged = errors.New("terminal.pane_identity_changed")
var ErrPaneMissing = errors.New("terminal.previously_observed_pane_missing")

func BuildAdoptionPlan(observation Observation, expectedSessions []string, plannedAt time.Time, maximumAge time.Duration) (AdoptionPlan, error) {
	if err := observation.Validate(); err != nil {
		return AdoptionPlan{}, err
	}
	expected := append([]string(nil), expectedSessions...)
	sort.Strings(expected)
	if len(expected) == 0 || hasDuplicateStrings(expected) || maximumAge < time.Second || maximumAge%time.Second != 0 {
		return AdoptionPlan{}, errors.New("terminal.expected_topology_invalid")
	}
	for _, session := range expected {
		if !safeName(session) {
			return AdoptionPlan{}, errors.New("terminal.expected_topology_invalid")
		}
	}
	plan := AdoptionPlan{
		Schema: AdoptionPlanSchema, ObservationID: observation.ObservationID, Source: observation.Source, PlannedAt: plannedAt.UTC(),
		MaximumAgeSeconds: int64(maximumAge / time.Second), ExpectedSessions: expected, ProcessDisposition: ProcessPreserve,
	}
	stale := plan.MaximumAgeSeconds < 1 || plan.PlannedAt.Before(observation.ObservedAt) || plan.PlannedAt.Sub(observation.ObservedAt) > maximumAge
	paneIDCount := map[string]int{}
	for _, pane := range observation.Panes {
		paneIDCount[pane.PaneID]++
	}
	expectedSet := map[string]bool{}
	for _, session := range expected {
		expectedSet[session] = true
		topologyConflict := sessionWindowConflict(observation.Panes, session)
		for _, seat := range expectedSeatTags {
			matches := matchingPanes(observation.Panes, session, seat)
			entry := newEntry(session, seat, matches)
			switch {
			case stale:
				entry.Disposition, entry.Reason = DispositionUnverifiable, "observation is outside its freshness window"
			case topologyConflict:
				entry.Disposition, entry.Reason = DispositionConflict, "expected roles are not contained in exactly one window named team"
			case len(matches) == 0:
				entry.Disposition, entry.Reason = DispositionCreateNeeded, "expected tagged pane is absent"
			case len(matches) > 1:
				entry.Disposition, entry.Reason = DispositionConflict, "multiple panes claim the same session and seat tag"
			case paneIDCount[matches[0].PaneID] > 1:
				entry.Disposition, entry.Reason = DispositionConflict, "pane id is reused within the observation"
			case !paneVerifiable(matches[0]):
				entry.Disposition, entry.Reason = DispositionUnverifiable, "pane is dead or lacks process/start evidence"
			default:
				entry.Disposition, entry.Reason = DispositionAdopt, "live inherited pane identity is observable; preserve without control"
			}
			plan.Entries = append(plan.Entries, entry)
		}
	}
	extra := map[string][]PaneObservation{}
	for _, pane := range observation.Panes {
		if !expectedSet[pane.SessionName] || !isExpectedSeat(pane.SeatTag) {
			extra[pane.SessionName+"\x00"+pane.SeatTag] = append(extra[pane.SessionName+"\x00"+pane.SeatTag], pane)
		}
	}
	for _, panes := range extra {
		entry := newEntry(panes[0].SessionName, panes[0].SeatTag, panes)
		entry.Disposition, entry.Reason = DispositionConflict, "pane is outside the expected session and role topology"
		plan.Entries = append(plan.Entries, entry)
	}
	sort.Slice(plan.Entries, func(i, j int) bool { return planEntryKey(plan.Entries[i]) < planEntryKey(plan.Entries[j]) })
	var err error
	identity, err := adoptionPlanIdentityBytes(plan)
	if err != nil {
		return AdoptionPlan{}, err
	}
	plan.PlanID, err = derivedID("adoptionplan", identity)
	if err != nil {
		return AdoptionPlan{}, err
	}
	if err := plan.Validate(); err != nil {
		return AdoptionPlan{}, err
	}
	return plan, nil
}

func ValidateContinuity(previous, current Observation) error {
	if err := previous.Validate(); err != nil {
		return err
	}
	if err := current.Validate(); err != nil {
		return err
	}
	if previous.Source != current.Source {
		return errors.New("terminal.tmux_server_identity_changed")
	}
	if previous.ObservingRuntimeReleaseSHA != current.ObservingRuntimeReleaseSHA {
		return errors.New("terminal.observing_runtime_release_changed")
	}
	if current.ObservedAt.Before(previous.ObservedAt) {
		return errors.New("terminal.observation_time_regressed")
	}
	if !reflect.DeepEqual(previous.Sessions, current.Sessions) {
		return errors.New("terminal.session_topology_changed")
	}
	prior := map[string]PaneObservation{}
	for _, pane := range previous.Panes {
		prior[pane.PaneID] = pane
	}
	seen := map[string]bool{}
	for _, pane := range current.Panes {
		if before, ok := prior[pane.PaneID]; ok {
			seen[pane.PaneID] = true
			if before.PanePID != pane.PanePID || !before.PaneProcessStartedAt.Equal(pane.PaneProcessStartedAt) || before.SessionID != pane.SessionID || before.SessionName != pane.SessionName || before.WindowID != pane.WindowID || before.WindowName != pane.WindowName || before.SeatTag != pane.SeatTag || before.PaneTTY != pane.PaneTTY || before.CurrentCommand != pane.CurrentCommand || before.CurrentPath != pane.CurrentPath || pane.Dead {
				return fmt.Errorf("%w: %s", ErrPaneIdentityChanged, pane.PaneID)
			}
		}
	}
	for _, pane := range previous.Panes {
		if !seen[pane.PaneID] {
			return fmt.Errorf("%w: %s", ErrPaneMissing, pane.PaneID)
		}
	}
	return nil
}

func (p AdoptionPlan) ValidateCurrent(planned, current Observation, now time.Time) error {
	if err := p.ValidateAgainst(planned); err != nil {
		return err
	}
	if err := ValidateContinuity(planned, current); err != nil {
		return err
	}
	maximumAge := time.Duration(p.MaximumAgeSeconds) * time.Second
	if now.IsZero() || current.ObservedAt.After(now) || now.Sub(current.ObservedAt) > maximumAge {
		return errors.New("terminal.current_observation_stale")
	}
	currentPlan, err := BuildAdoptionPlan(current, p.ExpectedSessions, now.UTC(), maximumAge)
	if err != nil {
		return err
	}
	if !equalPlanEntries(p.Entries, currentPlan.Entries) {
		return errors.New("terminal.current_topology_changed")
	}
	return nil
}

func equalPlanEntries(a, b []AdoptionPlanEntry) bool {
	if len(a) != len(b) {
		return false
	}
	for index := range a {
		if !reflect.DeepEqual(a[index], b[index]) {
			return false
		}
	}
	return true
}

func (p AdoptionPlan) ValidateAgainst(observation Observation) error {
	if err := p.Validate(); err != nil {
		return err
	}
	if err := observation.Validate(); err != nil {
		return err
	}
	if p.ObservationID != observation.ObservationID || p.Source != observation.Source {
		return errors.New("terminal.adoption_plan_observation_mismatch")
	}
	rebuilt, err := BuildAdoptionPlan(observation, p.ExpectedSessions, p.PlannedAt, time.Duration(p.MaximumAgeSeconds)*time.Second)
	if err != nil {
		return err
	}
	if rebuilt.PlanID != p.PlanID {
		return errors.New("terminal.adoption_plan_replay_mismatch")
	}
	return nil
}

func matchingPanes(panes []PaneObservation, session, seat string) []PaneObservation {
	var matches []PaneObservation
	for _, pane := range panes {
		if pane.SessionName == session && pane.SeatTag == seat {
			matches = append(matches, pane)
		}
	}
	return matches
}

func newEntry(session, seat string, panes []PaneObservation) AdoptionPlanEntry {
	entry := AdoptionPlanEntry{
		SessionName: session, SeatTag: seat, SeatTagAuthority: SeatTagMetadata, Panes: []PaneReference{}, LifecycleState: ObservedUnmanaged,
		IdentityAssurance: TmuxReferenceOnly, CredentialState: CredentialUnknown, ControlState: ControlUnknown,
	}
	for _, pane := range panes {
		entry.Panes = append(entry.Panes, PaneReference{SessionID: pane.SessionID, WindowID: pane.WindowID, WindowName: pane.WindowName, PaneID: pane.PaneID, PanePID: pane.PanePID, PaneProcessStartedAt: pane.PaneProcessStartedAt, PaneTTY: pane.PaneTTY})
	}
	sort.Slice(entry.Panes, func(i, j int) bool { return entry.Panes[i].PaneID < entry.Panes[j].PaneID })
	return entry
}

func paneVerifiable(pane PaneObservation) bool {
	return !pane.Dead && pane.PanePID > 0 && !pane.PaneProcessStartedAt.IsZero() && pane.PaneTTY != "" && pane.CurrentCommand != "" && pane.CurrentPath != ""
}

func isExpectedSeat(seat string) bool {
	for _, expected := range expectedSeatTags {
		if seat == expected {
			return true
		}
	}
	return false
}

func sessionWindowConflict(panes []PaneObservation, session string) bool {
	teamWindows := map[string]bool{}
	hasPanes := false
	for _, pane := range panes {
		if pane.SessionName != session {
			continue
		}
		hasPanes = true
		if pane.WindowName != "team" {
			return true
		}
		teamWindows[pane.WindowID] = true
	}
	return hasPanes && len(teamWindows) != 1
}
```

### Source: `internal/terminal/process_start_test.go`

SHA-256: `deaa668f3bdb6afd57f8f1bce5c35b0ae8a52721ce2386d4df9f04e7db8c9c6c`. Full file, 64 original lines.

```go
package terminal

import (
	"context"
	"errors"
	"os"
	"testing"
	"time"
)

func TestRealProcessStartIsStableAndNotObservationTime(t *testing.T) {
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
	defer cancel()
	runner := ExecRunner{}
	before := time.Now().UTC()
	first, err := runner.ProcessStartedAt(ctx, os.Getpid())
	if err != nil {
		t.Fatal(err)
	}
	second, err := runner.ProcessStartedAt(ctx, os.Getpid())
	if err != nil || !first.Equal(second) || first.After(before) || first.IsZero() {
		t.Fatalf("unstable OS process identity: %v %v %v", first, second, err)
	}
}

type driftingInventory struct {
	*fakeRunner
	processCalls int
	mode         string
}

func (r *driftingInventory) ProcessStartedAt(_ context.Context, _ int) (time.Time, error) {
	r.processCalls++
	if r.mode == "missing" {
		return time.Time{}, errors.New("process disappeared")
	}
	if r.mode == "future" {
		return testNow.Add(time.Hour), nil
	}
	if r.mode == "reused" && r.processCalls > 4 {
		return testNow.Add(-time.Minute), nil
	}
	return testNow.Add(-time.Hour), nil
}

func (r *driftingInventory) Run(ctx context.Context, name string, args ...string) ([]byte, error) {
	if r.mode == "server" && len(r.calls) == 3 {
		r.server = []byte("999\x1f1780000000\n")
	}
	return r.fakeRunner.Run(ctx, name, args...)
}

func TestInspectionRefusesProcessAndServerChangesDuringCollection(t *testing.T) {
	for _, mode := range []string{"missing", "future", "reused", "server"} {
		t.Run(mode, func(t *testing.T) {
			sessions, panes, _ := inventoryFixture(1, nil)
			runner := &driftingInventory{fakeRunner: &fakeRunner{server: serverFixture(), sessions: sessions, panes: panes}, mode: mode}
			_, err := (Inspector{Runner: runner, Socket: testServer().Socket, BuildIdentitySource: cleanBuildIdentitySource(), Now: func() time.Time { return testNow }}).Inspect(context.Background())
			if err == nil {
				t.Fatal("ambiguous process or server admitted")
			}
		})
	}
}
```

### Source: `internal/terminal/store.go`

SHA-256: `5f2e549bfcaa686afaf969c943d9df0b18fe5e500d85b855cbb392c0a89b98d7`. Full file, 270 original lines.

```go
package terminal

import (
	"bytes"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"syscall"
	"time"
)

var ErrIdentityConflict = errors.New("terminal.identity_conflict")

type Store struct {
	Root string
}

func (s Store) PersistObservation(observation Observation) (PersistResult, error) {
	if err := observation.Validate(); err != nil {
		return PersistResult{}, err
	}
	data, err := canonicalJSON(observation)
	if err != nil {
		return PersistResult{}, err
	}
	return s.persist("observations", observation.ObservationID, data)
}

func (s Store) PersistPlan(plan AdoptionPlan) (PersistResult, error) {
	if err := plan.Validate(); err != nil {
		return PersistResult{}, err
	}
	observation, err := s.Observation(plan.ObservationID)
	if err != nil {
		return PersistResult{}, fmt.Errorf("terminal.adoption_plan_observation_unavailable: %w", err)
	}
	if err := plan.ValidateAgainst(observation); err != nil {
		return PersistResult{}, err
	}
	data, err := canonicalJSON(plan)
	if err != nil {
		return PersistResult{}, err
	}
	return s.persist("adoption-plans", plan.PlanID, data)
}

func (s Store) Observation(id string) (Observation, error) {
	var observation Observation
	if !recordID.MatchString(id) {
		return observation, errors.New("terminal.observation_id_invalid")
	}
	data, err := s.read("observations", id)
	if err != nil {
		return observation, err
	}
	if err := decodeCanonical(data, &observation); err != nil {
		return observation, err
	}
	if observation.ObservationID != id {
		return observation, errors.New("terminal.observation_filename_identity_mismatch")
	}
	if err := observation.Validate(); err != nil {
		return observation, err
	}
	return observation, nil
}

func (s Store) Plan(id string) (AdoptionPlan, error) {
	var plan AdoptionPlan
	if !recordID.MatchString(id) {
		return plan, errors.New("terminal.adoption_plan_id_invalid")
	}
	data, err := s.read("adoption-plans", id)
	if err != nil {
		return plan, err
	}
	if err := decodeCanonical(data, &plan); err != nil {
		return plan, err
	}
	if plan.PlanID != id {
		return plan, errors.New("terminal.adoption_plan_filename_identity_mismatch")
	}
	if err := plan.Validate(); err != nil {
		return plan, err
	}
	return plan, nil
}

func (s Store) Status(id string, current Observation, now time.Time) (Status, error) {
	plan, err := s.Plan(id)
	if err != nil {
		return Status{}, err
	}
	observation, err := s.Observation(plan.ObservationID)
	if err != nil {
		return Status{}, err
	}
	if err := plan.ValidateCurrent(observation, current, now); err != nil {
		return Status{}, err
	}
	return Status{Plan: plan, PlannedObservation: observation, CurrentObservation: current, ValidatedAt: now.UTC()}, nil
}

func (s Store) persist(kind, id string, data []byte) (PersistResult, error) {
	root, err := s.canonicalRoot()
	if err != nil {
		return PersistResult{}, err
	}
	dir, err := ensureDirectoryChain(root, "terminal", kind)
	if err != nil {
		return PersistResult{}, err
	}
	path := filepath.Join(dir, id+".json")
	if _, statErr := os.Lstat(path); statErr == nil {
		equal, err := existingRecordEquals(path, data)
		if err != nil {
			return PersistResult{}, err
		}
		if equal {
			return PersistResult{ID: id, Idempotent: true}, nil
		}
		return PersistResult{}, ErrIdentityConflict
	} else if !errors.Is(statErr, os.ErrNotExist) {
		return PersistResult{}, statErr
	}
	file, err := os.CreateTemp(dir, ".terminal-*")
	if err != nil {
		return PersistResult{}, err
	}
	tempPath := file.Name()
	defer os.Remove(tempPath)
	if err := file.Chmod(0o600); err != nil {
		file.Close()
		return PersistResult{}, err
	}
	if _, err := file.Write(data); err != nil {
		file.Close()
		return PersistResult{}, err
	}
	if err := file.Sync(); err != nil {
		file.Close()
		return PersistResult{}, err
	}
	if err := file.Close(); err != nil {
		return PersistResult{}, err
	}
	if err := os.Link(tempPath, path); err != nil {
		if errors.Is(err, os.ErrExist) {
			equal, compareErr := existingRecordEquals(path, data)
			if compareErr != nil {
				return PersistResult{}, compareErr
			}
			if equal {
				return PersistResult{ID: id, Idempotent: true}, nil
			}
			return PersistResult{}, ErrIdentityConflict
		}
		return PersistResult{}, err
	}
	if err := syncDirectory(dir); err != nil {
		return PersistResult{}, err
	}
	return PersistResult{ID: id}, nil
}

func existingRecordEquals(path string, data []byte) (bool, error) {
	info, err := os.Lstat(path)
	if err != nil {
		return false, err
	}
	if !info.Mode().IsRegular() || info.Mode()&os.ModeSymlink != 0 {
		return false, errors.New("terminal.record_path_unsafe")
	}
	existing, err := os.ReadFile(path)
	if err != nil {
		return false, err
	}
	return bytes.Equal(existing, data), nil
}

func (s Store) read(kind, id string) ([]byte, error) {
	root, err := s.canonicalRoot()
	if err != nil {
		return nil, err
	}
	path := filepath.Join(root, "terminal", kind, id+".json")
	info, err := os.Lstat(path)
	if err != nil || !info.Mode().IsRegular() || info.Mode()&os.ModeSymlink != 0 {
		return nil, errors.Join(errors.New("terminal.record_unavailable"), err)
	}
	return os.ReadFile(path)
}

func (s Store) canonicalRoot() (string, error) {
	if !filepath.IsAbs(s.Root) || filepath.Clean(s.Root) != s.Root {
		return "", errors.New("terminal.store_root_invalid")
	}
	resolved, err := filepath.EvalSymlinks(s.Root)
	if err != nil || resolved != s.Root {
		return "", errors.New("terminal.store_root_invalid")
	}
	info, err := os.Stat(resolved)
	if err != nil || !info.IsDir() {
		return "", errors.New("terminal.store_root_invalid")
	}
	return resolved, nil
}

func ensureDirectoryChain(root string, components ...string) (string, error) {
	current := root
	for _, component := range components {
		current = filepath.Join(current, component)
		info, err := os.Lstat(current)
		if errors.Is(err, os.ErrNotExist) {
			if err := os.Mkdir(current, 0o700); err != nil {
				return "", err
			}
			info, err = os.Lstat(current)
		}
		if err != nil || !info.IsDir() || info.Mode()&os.ModeSymlink != 0 {
			return "", errors.New("terminal.store_path_unsafe")
		}
	}
	return current, nil
}

func canonicalJSON(value any) ([]byte, error) {
	data, err := json.MarshalIndent(value, "", "  ")
	if err != nil {
		return nil, err
	}
	return append(data, '\n'), nil
}

func decodeCanonical(data []byte, target any) error {
	decoder := json.NewDecoder(bytes.NewReader(data))
	decoder.DisallowUnknownFields()
	if err := decoder.Decode(target); err != nil {
		return err
	}
	var trailing any
	if err := decoder.Decode(&trailing); err == nil {
		return errors.New("terminal.record_trailing_data")
	} else if !errors.Is(err, io.EOF) {
		return err
	}
	want, err := canonicalJSON(target)
	if err != nil {
		return err
	}
	if !bytes.Equal(data, want) {
		return errors.New("terminal.record_noncanonical_json")
	}
	return nil
}

func syncDirectory(path string) error {
	dir, err := os.Open(path)
	if err != nil {
		return err
	}
	defer dir.Close()
	if err := dir.Sync(); err != nil && !errors.Is(err, syscall.EINVAL) && !errors.Is(err, syscall.ENOTSUP) {
		return err
	}
	return nil
}
```

### Source: `internal/terminal/terminal_test.go`

SHA-256: `952605077bb22134d33b1e7e0507392a893677839f3888fdc58d1a88ad189231`. Full file, 745 original lines.

```go
package terminal

import (
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"reflect"
	"sort"
	"strings"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
)

var testNow = time.Date(2026, 9, 7, 10, 0, 0, 0, time.UTC)

const testReleaseSHA = "8fb65ba8b7750fe7b1114e7cdbc3ffdcce2f95ef"

type fakeRunner struct {
	server   []byte
	sessions []byte
	panes    []byte
	calls    [][]string
}

func (r *fakeRunner) Run(_ context.Context, name string, args ...string) ([]byte, error) {
	r.calls = append(r.calls, append([]string{name}, args...))
	if name != "tmux" {
		return nil, errors.New("unexpected executable")
	}
	if reflect.DeepEqual(args, []string{"-S", testServer().Socket, "display-message", "-p", serverFormat}) {
		return r.server, nil
	}
	if reflect.DeepEqual(args, []string{"-S", testServer().Socket, "list-sessions", "-F", sessionFormat}) {
		return r.sessions, nil
	}
	if reflect.DeepEqual(args, []string{"-S", testServer().Socket, "list-panes", "-a", "-F", paneFormat}) {
		lines := strings.Split(strings.TrimSuffix(string(r.panes), "\n"), "\n")
		for n, line := range lines {
			fields := strings.Split(line, separator)
			if len(fields) == 12 {
				fields[7] = ""
				lines[n] = strings.Join(fields, separator)
			}
		}
		return []byte(strings.Join(lines, "\n") + "\n"), nil
	}
	return nil, fmt.Errorf("unexpected arguments: %v", args)
}

func (r *fakeRunner) ProcessStartedAt(_ context.Context, _ int) (time.Time, error) {
	return testNow.Add(-time.Hour), nil
}

func TestInspectorBuildsSixteenByFourProviderFreeInventory(t *testing.T) {
	sessions, panes, names := inventoryFixture(16, nil)
	runner := &fakeRunner{server: serverFixture(), sessions: sessions, panes: panes}
	observation, err := (Inspector{Runner: runner, Socket: testServer().Socket, BuildIdentitySource: cleanBuildIdentitySource(), Now: func() time.Time { return testNow }}).Inspect(context.Background())
	if err != nil {
		t.Fatal(err)
	}
	if len(runner.calls) != 6 {
		t.Fatalf("unexpected runner calls: %v", runner.calls)
	}
	for _, call := range runner.calls {
		if len(call) < 4 || call[0] != "tmux" || call[1] != "-S" || call[2] != testServer().Socket {
			t.Fatalf("ambient tmux command admitted: %v", call)
		}
	}
	if observation.Source != testServer() {
		t.Fatalf("server identity was not derived from selected server: %+v", observation.Source)
	}
	if len(observation.Sessions) != 16 || len(observation.Panes) != 64 {
		t.Fatalf("sessions=%d panes=%d", len(observation.Sessions), len(observation.Panes))
	}
	windowsBySession := map[string]map[string]bool{}
	for _, pane := range observation.Panes {
		if windowsBySession[pane.SessionID] == nil {
			windowsBySession[pane.SessionID] = map[string]bool{}
		}
		windowsBySession[pane.SessionID][pane.WindowID] = true
	}
	for sessionID, windows := range windowsBySession {
		if len(windows) != 1 {
			t.Fatalf("session %s has %d windows, want one shared team window", sessionID, len(windows))
		}
	}
	plan, err := BuildAdoptionPlan(observation, names, testNow.Add(time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	if len(plan.Entries) != 64 {
		t.Fatalf("entries=%d, want 64", len(plan.Entries))
	}
	for _, entry := range plan.Entries {
		if entry.Disposition != DispositionAdopt || entry.SeatTagAuthority != SeatTagMetadata || entry.CredentialState != CredentialUnknown || entry.ControlState != ControlUnknown || entry.LifecycleState != ObservedUnmanaged || len(entry.Panes) != 1 {
			t.Fatalf("authority leaked into entry: %+v", entry)
		}
	}
}

func TestInspectorRefusesUntrustedBuildIdentityBeforeTmux(t *testing.T) {
	for _, identity := range []buildidentity.Identity{{}, {Revision: testReleaseSHA, Available: true, Modified: true}, {Revision: "arbitrary", Available: true}} {
		runner := &fakeRunner{}
		_, err := (Inspector{Runner: runner, Socket: testServer().Socket, BuildIdentitySource: buildidentity.SourceFunc(func() buildidentity.Identity { return identity }), Now: func() time.Time { return testNow }}).Inspect(context.Background())
		if err == nil || len(runner.calls) != 0 {
			t.Fatalf("identity=%+v err=%v calls=%v", identity, err, runner.calls)
		}
	}
}

func TestInspectorRefusesNoncanonicalSocketBeforeTmux(t *testing.T) {
	for _, socket := range []string{"", "relative.sock", "/private/tmp/../tmp/tmux.sock"} {
		runner := &fakeRunner{}
		_, err := (Inspector{Runner: runner, Socket: socket, BuildIdentitySource: cleanBuildIdentitySource(), Now: func() time.Time { return testNow }}).Inspect(context.Background())
		if err == nil || len(runner.calls) != 0 {
			t.Fatalf("socket=%q err=%v calls=%v", socket, err, runner.calls)
		}
	}
}

func TestInspectorRefusesMislabeledServerIdentity(t *testing.T) {
	sessions, panes, _ := inventoryFixture(1, nil)
	for _, server := range [][]byte{[]byte("37351\n"), []byte("37351" + separator + "0\n"), []byte("not-a-pid" + separator + "1780000000\n"), []byte("37351" + separator + "1780000000\nother\n")} {
		runner := &fakeRunner{server: server, sessions: sessions, panes: panes}
		_, err := (Inspector{Runner: runner, Socket: testServer().Socket, BuildIdentitySource: cleanBuildIdentitySource(), Now: func() time.Time { return testNow }}).Inspect(context.Background())
		if err == nil || len(runner.calls) != 1 {
			t.Fatalf("server=%q err=%v calls=%v", server, err, runner.calls)
		}
	}
}

func TestParserPreservesTrailingEmptyFields(t *testing.T) {
	sessions, panes, _ := inventoryFixture(1, func(_ int, _ string, fields []string) []string {
		fields[10] = ""
		return fields
	})
	lines, err := records(panes)
	if err != nil {
		t.Fatal(err)
	}
	fields := strings.Split(lines[0], separator)
	if len(fields) != 12 || fields[10] != "" {
		t.Fatalf("trailing field was lost: %#v", fields)
	}
	if _, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes); err == nil || !strings.Contains(err.Error(), "pane_invalid") {
		t.Fatalf("expected semantic empty-path refusal after field preservation, got %v", err)
	}
}

func TestAdoptionPlanDispositions(t *testing.T) {
	tests := []struct {
		name       string
		edit       func(int, string, []string) []string
		appendPane []string
		seat       string
		want       Disposition
	}{
		{name: "missing role", edit: func(_ int, seat string, fields []string) []string {
			if seat == "steward" {
				return nil
			}
			return fields
		}, seat: "steward", want: DispositionCreateNeeded},
		{name: "dead pane", edit: func(_ int, seat string, fields []string) []string {
			if seat == "master" {
				fields[5] = "1"
			}
			return fields
		}, seat: "master", want: DispositionUnverifiable},
		{name: "duplicate role", appendPane: paneFields(0, "master", 999), seat: "master", want: DispositionConflict},
		{name: "extra role", appendPane: paneFields(0, "operator", 999), seat: "operator", want: DispositionConflict},
		{name: "untagged extra pane", appendPane: paneFields(0, "", 999), seat: "", want: DispositionConflict},
		{name: "unexpected window name", edit: editSeat("master", 11, "ops"), seat: "master", want: DispositionConflict},
		{name: "multiple team windows", edit: editSeat("principal", 2, "@99"), seat: "principal", want: DispositionConflict},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			sessions, panes, names := inventoryFixture(1, tc.edit)
			if tc.appendPane != nil {
				panes = append(panes, []byte(strings.Join(tc.appendPane, separator)+"\n")...)
			}
			observation, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
			if err != nil {
				t.Fatal(err)
			}
			plan, err := BuildAdoptionPlan(observation, names, testNow.Add(time.Minute), 5*time.Minute)
			if err != nil {
				t.Fatal(err)
			}
			entry := findEntry(t, plan, "team-00", tc.seat)
			if entry.Disposition != tc.want {
				t.Fatalf("disposition=%s, want %s: %+v", entry.Disposition, tc.want, entry)
			}
		})
	}
}

func TestStaleObservationIsUnverifiableNotCreateRequired(t *testing.T) {
	sessions, panes, names := inventoryFixture(1, func(_ int, seat string, fields []string) []string {
		if seat == "sparring" {
			return nil
		}
		return fields
	})
	observation, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	plan, err := BuildAdoptionPlan(observation, names, testNow.Add(10*time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	for _, entry := range plan.Entries {
		if entry.Disposition != DispositionUnverifiable {
			t.Fatalf("stale absence inferred as %s: %+v", entry.Disposition, entry)
		}
	}
}

func TestExpectedSessionAbsencePreservesFreshStaleDistinction(t *testing.T) {
	baseSessions, panes, _ := inventoryFixture(1, nil)
	paneLessSessions := append(append([]byte(nil), baseSessions...), []byte("$99"+separator+"team-99\n")...)
	tests := []struct {
		name      string
		sessions  []byte
		plannedAt time.Time
		want      Disposition
	}{
		{name: "fresh completely absent expected session", sessions: baseSessions, plannedAt: testNow.Add(time.Minute), want: DispositionCreateNeeded},
		{name: "stale completely absent expected session", sessions: baseSessions, plannedAt: testNow.Add(10 * time.Minute), want: DispositionUnverifiable},
		{name: "fresh pane-less expected session", sessions: paneLessSessions, plannedAt: testNow.Add(time.Minute), want: DispositionCreateNeeded},
		{name: "stale pane-less expected session", sessions: paneLessSessions, plannedAt: testNow.Add(10 * time.Minute), want: DispositionUnverifiable},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			observation, err := ParseObservation(testServer(), testReleaseSHA, testNow, tc.sessions, panes)
			if err != nil {
				t.Fatal(err)
			}
			plan, err := BuildAdoptionPlan(observation, []string{"team-00", "team-99"}, tc.plannedAt, 5*time.Minute)
			if err != nil {
				t.Fatal(err)
			}
			for _, seat := range expectedSeatTags {
				if got := findEntry(t, plan, "team-99", seat).Disposition; got != tc.want {
					t.Fatalf("seat %s disposition=%s, want %s", seat, got, tc.want)
				}
			}
		})
	}
}

func TestPaneReuseRefusesContinuity(t *testing.T) {
	sessions, panes, _ := inventoryFixture(1, nil)
	previous, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	_, reusedPanes, _ := inventoryFixture(1, func(_ int, seat string, fields []string) []string {
		if seat == "principal" {
			fields[6] = "424242"
			fields[7] = "1800000000"
		}
		return fields
	})
	current, err := ParseObservation(testServer(), testReleaseSHA, testNow.Add(time.Minute), sessions, reusedPanes)
	if err != nil {
		t.Fatal(err)
	}
	if err := ValidateContinuity(previous, current); !errors.Is(err, ErrPaneIdentityChanged) {
		t.Fatalf("pane reuse not refused: %v", err)
	}
}

func TestMissingPreviouslyObservedPaneRefusesContinuity(t *testing.T) {
	sessions, panes, _ := inventoryFixture(1, nil)
	previous, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	_, missingPanes, _ := inventoryFixture(1, func(_ int, seat string, fields []string) []string {
		if seat == "steward" {
			return nil
		}
		return fields
	})
	current, err := ParseObservation(testServer(), testReleaseSHA, testNow.Add(time.Minute), sessions, missingPanes)
	if err != nil {
		t.Fatal(err)
	}
	if err := ValidateContinuity(previous, current); !errors.Is(err, ErrPaneMissing) {
		t.Fatalf("missing prior pane not refused: %v", err)
	}
	plan, err := BuildAdoptionPlan(current, []string{"team-00"}, testNow.Add(2*time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	if got := findEntry(t, plan, "team-00", "steward").Disposition; got != DispositionCreateNeeded {
		t.Fatalf("initial plan missing slot=%s, want CREATE_REQUIRED", got)
	}
}

func TestContinuityRefusesPaneLessSessionTopologyDrift(t *testing.T) {
	baseSessions, panes, _ := inventoryFixture(1, nil)
	extraSession := []byte("$99" + separator + "empty-session\n")
	remappedSession := []byte("$99" + separator + "renamed-session\n")
	tests := []struct {
		name             string
		previousSessions []byte
		currentSessions  []byte
	}{
		{name: "addition", previousSessions: baseSessions, currentSessions: append(append([]byte(nil), baseSessions...), extraSession...)},
		{name: "removal", previousSessions: append(append([]byte(nil), baseSessions...), extraSession...), currentSessions: baseSessions},
		{name: "remap", previousSessions: append(append([]byte(nil), baseSessions...), extraSession...), currentSessions: append(append([]byte(nil), baseSessions...), remappedSession...)},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			previous, err := ParseObservation(testServer(), testReleaseSHA, testNow, tc.previousSessions, panes)
			if err != nil {
				t.Fatal(err)
			}
			current, err := ParseObservation(testServer(), testReleaseSHA, testNow.Add(time.Minute), tc.currentSessions, panes)
			if err != nil {
				t.Fatal(err)
			}
			if err := ValidateContinuity(previous, current); err == nil || !strings.Contains(err.Error(), "session_topology_changed") {
				t.Fatalf("pane-less session %s admitted: %v", tc.name, err)
			}
		})
	}
}

func TestObservationRequiresCallerSuppliedCanonicalRuntimeRelease(t *testing.T) {
	sessions, panes, _ := inventoryFixture(1, nil)
	for _, release := range []string{"", "8FB65BA8B7750FE7B1114E7CDBC3FFDCCE2F95EF", "8fb65ba"} {
		if _, err := ParseObservation(testServer(), release, testNow, sessions, panes); err == nil || !strings.Contains(err.Error(), "identity_invalid") {
			t.Fatalf("release %q admitted: %v", release, err)
		}
	}
	observation, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	observation.ObservingRuntimeReleaseSHA = strings.Repeat("a", 40)
	if err := observation.Validate(); err == nil || !strings.Contains(err.Error(), "digest_invalid") {
		t.Fatalf("changed valid release did not invalidate observation identity: %v", err)
	}
}

func TestObservationRefusesAliasedPaneIdentities(t *testing.T) {
	tests := []struct {
		name string
		edit func(int, string, []string) []string
	}{
		{name: "duplicate pane id", edit: editSeat("principal", 3, "%1")},
		{name: "aliased process identity", edit: func(_ int, seat string, fields []string) []string {
			if seat == "principal" {
				master := paneFields(0, "master", 0)
				fields[6], fields[7], fields[8] = master[6], master[7], master[8]
			}
			return fields
		}},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			sessions, panes, _ := inventoryFixture(1, tc.edit)
			if _, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes); err == nil || !strings.Contains(err.Error(), "identity_aliased") {
				t.Fatalf("aliased identity admitted: %v", err)
			}
		})
	}
	sessions, panes, _ := inventoryFixture(1, nil)
	panes = append(panes, panes...)
	if _, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes); err == nil {
		t.Fatal("exact duplicate pane records admitted")
	}
}

func TestObservationRefusesWindowIDAcrossSessions(t *testing.T) {
	sessions, panes, _ := inventoryFixture(2, func(session int, _ string, fields []string) []string {
		if session == 1 {
			fields[2] = "@1"
		}
		return fields
	})
	if _, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes); err == nil || !strings.Contains(err.Error(), "window_identity_conflict") {
		t.Fatalf("cross-session window id admitted: %v", err)
	}
}

func TestStoreReplayIsImmutableAndLifecycleNonInterfering(t *testing.T) {
	root := canonicalTestRoot(t)
	sentinel := filepath.Join(root, "sentinel")
	if err := os.WriteFile(sentinel, []byte("unchanged"), 0o600); err != nil {
		t.Fatal(err)
	}
	sessions, panes, names := inventoryFixture(1, nil)
	observation, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	plan, err := BuildAdoptionPlan(observation, names, testNow.Add(time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	store := Store{Root: root}
	firstObservation, err := store.PersistObservation(observation)
	if err != nil || firstObservation.Idempotent {
		t.Fatalf("first observation persistence: %+v %v", firstObservation, err)
	}
	firstPlan, err := store.PersistPlan(plan)
	if err != nil || firstPlan.Idempotent {
		t.Fatalf("first plan persistence: %+v %v", firstPlan, err)
	}
	secondObservation, err := store.PersistObservation(observation)
	if err != nil || !secondObservation.Idempotent {
		t.Fatalf("observation replay: %+v %v", secondObservation, err)
	}
	secondPlan, err := store.PersistPlan(plan)
	if err != nil || !secondPlan.Idempotent {
		t.Fatalf("plan replay: %+v %v", secondPlan, err)
	}
	status, err := store.Status(plan.PlanID, observation, testNow.Add(time.Minute))
	if err != nil || status.Plan.PlanID != plan.PlanID || status.PlannedObservation.ObservationID != observation.ObservationID || status.CurrentObservation.ObservationID != observation.ObservationID {
		t.Fatalf("status: %+v %v", status, err)
	}
	for _, forbidden := range []string{"lifecycle", "endpoints", "endpoint-runs", "bindings", "allocations", "assignments", "credentials"} {
		if _, err := os.Lstat(filepath.Join(root, forbidden)); !errors.Is(err, os.ErrNotExist) {
			t.Fatalf("forbidden authority path %s exists: %v", forbidden, err)
		}
	}
	data, err := os.ReadFile(sentinel)
	if err != nil || string(data) != "unchanged" {
		t.Fatalf("sentinel changed: %q %v", data, err)
	}
	paths := []string{}
	if err := filepath.WalkDir(filepath.Join(root, "terminal"), func(path string, _ os.DirEntry, err error) error {
		if err == nil {
			paths = append(paths, strings.TrimPrefix(path, root+string(filepath.Separator)))
		}
		return err
	}); err != nil {
		t.Fatal(err)
	}
	want := []string{"terminal", "terminal/adoption-plans", "terminal/adoption-plans/" + plan.PlanID + ".json", "terminal/observations", "terminal/observations/" + observation.ObservationID + ".json"}
	if !reflect.DeepEqual(paths, want) {
		t.Fatalf("unexpected persistence surface:\n got %v\nwant %v", paths, want)
	}
}

func TestStatusRequiresFreshUnchangedCurrentObservation(t *testing.T) {
	sessions, panes, names := inventoryFixture(1, nil)
	planned, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	plan, err := BuildAdoptionPlan(planned, names, testNow.Add(time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	store := Store{Root: canonicalTestRoot(t)}
	if _, err := store.PersistObservation(planned); err != nil {
		t.Fatal(err)
	}
	if _, err := store.PersistPlan(plan); err != nil {
		t.Fatal(err)
	}
	valid, err := ParseObservation(testServer(), testReleaseSHA, testNow.Add(2*time.Minute), sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	if _, err := store.Status(plan.PlanID, valid, testNow.Add(3*time.Minute)); err != nil {
		t.Fatalf("valid current observation refused: %v", err)
	}
	tests := []struct {
		name    string
		source  ServerIdentity
		release string
		edit    func(int, string, []string) []string
		now     time.Time
	}{
		{name: "runtime provenance", source: testServer(), release: strings.Repeat("a", 40)},
		{name: "server pid", source: ServerIdentity{Socket: testServer().Socket, PID: 999, ServerStartedAt: testServer().ServerStartedAt}, release: testReleaseSHA},
		{name: "server generation", source: ServerIdentity{Socket: testServer().Socket, PID: testServer().PID, ServerStartedAt: testServer().ServerStartedAt.Add(time.Second)}, release: testReleaseSHA},
		{name: "missing", source: testServer(), release: testReleaseSHA, edit: removeSeat("master")},
		{name: "reused", source: testServer(), release: testReleaseSHA, edit: editSeat("master", 6, "424242")},
		{name: "dead", source: testServer(), release: testReleaseSHA, edit: editSeat("master", 5, "1")},
		{name: "seat tag", source: testServer(), release: testReleaseSHA, edit: editSeat("master", 4, "operator")},
		{name: "tty", source: testServer(), release: testReleaseSHA, edit: editSeat("master", 8, "/dev/ttys999")},
		{name: "command", source: testServer(), release: testReleaseSHA, edit: editSeat("master", 9, "bash")},
		{name: "path", source: testServer(), release: testReleaseSHA, edit: editSeat("master", 10, "/other")},
		{name: "window name", source: testServer(), release: testReleaseSHA, edit: editSeat("master", 11, "ops")},
		{name: "stale", source: testServer(), release: testReleaseSHA, now: testNow.Add(8 * time.Minute)},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			source := tc.source
			if source.Socket == "" {
				source = testServer()
			}
			release := tc.release
			if release == "" {
				release = testReleaseSHA
			}
			_, changedPanes, _ := inventoryFixture(1, tc.edit)
			current, parseErr := ParseObservation(source, release, testNow.Add(2*time.Minute), sessions, changedPanes)
			if parseErr != nil {
				t.Fatal(parseErr)
			}
			now := tc.now
			if now.IsZero() {
				now = testNow.Add(3 * time.Minute)
			}
			if _, err := store.Status(plan.PlanID, current, now); err == nil {
				t.Fatal("changed or stale current observation admitted")
			}
		})
	}
}

func TestPlanPersistenceRequiresStoredExactObservation(t *testing.T) {
	root := canonicalTestRoot(t)
	sessions, panes, names := inventoryFixture(1, nil)
	observation, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	plan, err := BuildAdoptionPlan(observation, names, testNow.Add(time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	store := Store{Root: root}
	if _, err := store.PersistPlan(plan); err == nil {
		t.Fatal("plan persisted without its exact observation")
	}
	if _, err := os.Lstat(filepath.Join(root, "terminal")); !errors.Is(err, os.ErrNotExist) {
		t.Fatalf("refusal mutated store: %v", err)
	}
}

func TestStoreRefusesFilenameContentIdentityMismatch(t *testing.T) {
	root := canonicalTestRoot(t)
	sessions, panes, names := inventoryFixture(1, nil)
	observationA, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	observationB, err := ParseObservation(testServer(), testReleaseSHA, testNow.Add(time.Second), sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	planA, err := BuildAdoptionPlan(observationA, names, testNow.Add(time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	planB, err := BuildAdoptionPlan(observationB, names, testNow.Add(time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	store := Store{Root: root}
	if _, err := store.PersistObservation(observationB); err != nil {
		t.Fatal(err)
	}
	if _, err := store.PersistPlan(planB); err != nil {
		t.Fatal(err)
	}
	observationBData, _ := canonicalJSON(observationB)
	observationAPath := filepath.Join(root, "terminal", "observations", observationA.ObservationID+".json")
	if err := os.WriteFile(observationAPath, observationBData, 0o600); err != nil {
		t.Fatal(err)
	}
	if _, err := store.Observation(observationA.ObservationID); err == nil || !strings.Contains(err.Error(), "filename_identity_mismatch") {
		t.Fatalf("observation B at path A admitted: %v", err)
	}
	planBData, _ := canonicalJSON(planB)
	planAPath := filepath.Join(root, "terminal", "adoption-plans", planA.PlanID+".json")
	if err := os.WriteFile(planAPath, planBData, 0o600); err != nil {
		t.Fatal(err)
	}
	if _, err := store.Plan(planA.PlanID); err == nil || !strings.Contains(err.Error(), "filename_identity_mismatch") {
		t.Fatalf("plan B at path A admitted: %v", err)
	}
}

func TestStoreRefusesEqualContentSymlinkAsIdempotentRecord(t *testing.T) {
	root := canonicalTestRoot(t)
	sessions, panes, _ := inventoryFixture(1, nil)
	observation, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	store := Store{Root: root}
	if _, err := store.PersistObservation(observation); err != nil {
		t.Fatal(err)
	}
	path := filepath.Join(root, "terminal", "observations", observation.ObservationID+".json")
	target := filepath.Join(root, "equal-content.json")
	if err := os.Rename(path, target); err != nil {
		t.Fatal(err)
	}
	if err := os.Symlink(target, path); err != nil {
		t.Fatal(err)
	}
	if _, err := store.PersistObservation(observation); err == nil || !strings.Contains(err.Error(), "record_path_unsafe") {
		t.Fatalf("equal-content symlink admitted as idempotent: %v", err)
	}
}

func TestContractFixturesCarryExactDerivedIdentities(t *testing.T) {
	observationData, err := os.ReadFile("../../contracts/fixtures/terminal-observation-v2.json")
	if err != nil {
		t.Fatal(err)
	}
	var observation Observation
	if err := json.Unmarshal(observationData, &observation); err != nil {
		t.Fatal(err)
	}
	identity, err := observationIdentityBytes(observation)
	if err != nil {
		t.Fatal(err)
	}
	wantObservation, err := derivedID("observation", identity)
	if err != nil {
		t.Fatal(err)
	}
	if observation.ObservationID != wantObservation {
		t.Fatalf("observation fixture id=%s want=%s", observation.ObservationID, wantObservation)
	}
	if err := observation.Validate(); err != nil {
		t.Fatal(err)
	}

	planData, err := os.ReadFile("../../contracts/fixtures/terminal-adoption-plan-v2.json")
	if err != nil {
		t.Fatal(err)
	}
	var plan AdoptionPlan
	if err := json.Unmarshal(planData, &plan); err != nil {
		t.Fatal(err)
	}
	identity, err = adoptionPlanIdentityBytes(plan)
	if err != nil {
		t.Fatal(err)
	}
	wantPlan, err := derivedID("adoptionplan", identity)
	if err != nil {
		t.Fatal(err)
	}
	if plan.PlanID != wantPlan {
		t.Fatalf("plan fixture id=%s want=%s", plan.PlanID, wantPlan)
	}
	if err := plan.Validate(); err != nil {
		t.Fatal(err)
	}
	if err := plan.ValidateAgainst(observation); err != nil {
		t.Fatal(err)
	}
}

func inventoryFixture(count int, edit func(int, string, []string) []string) ([]byte, []byte, []string) {
	var sessions []string
	var panes []string
	var names []string
	for index := 0; index < count; index++ {
		name := fmt.Sprintf("team-%02d", index)
		names = append(names, name)
		sessions = append(sessions, strings.Join([]string{fmt.Sprintf("$%d", index+1), name}, separator))
		for seatIndex, seat := range expectedSeatTags {
			fields := paneFields(index, seat, seatIndex)
			if edit != nil {
				fields = edit(index, seat, fields)
			}
			if fields != nil {
				panes = append(panes, strings.Join(fields, separator))
			}
		}
	}
	sort.Strings(names)
	return []byte(strings.Join(sessions, "\n") + "\n"), []byte(strings.Join(panes, "\n") + "\n"), names
}

func paneFields(sessionIndex int, seat string, paneOffset int) []string {
	paneNumber := sessionIndex*10 + paneOffset + 1
	return []string{
		fmt.Sprintf("$%d", sessionIndex+1), fmt.Sprintf("team-%02d", sessionIndex), fmt.Sprintf("@%d", sessionIndex+1), fmt.Sprintf("%%%d", paneNumber), seat,
		"0", fmt.Sprint(10000 + paneNumber), fmt.Sprint(testNow.Add(-time.Hour).Unix()), fmt.Sprintf("/dev/ttys%03d", paneNumber), "zsh", fmt.Sprintf("/work/team-%02d", sessionIndex), "team",
	}
}

func testServer() ServerIdentity {
	return ServerIdentity{Socket: "/private/tmp/tmux-501/default", PID: 37351, ServerStartedAt: time.Unix(1780000000, 0).UTC()}
}

func serverFixture() []byte {
	return []byte(fmt.Sprintf("%d%s%d\n", testServer().PID, separator, testServer().ServerStartedAt.Unix()))
}

func cleanBuildIdentitySource() buildidentity.Source {
	return buildidentity.SourceFunc(func() buildidentity.Identity {
		return buildidentity.Identity{Revision: testReleaseSHA, Available: true}
	})
}

func editSeat(wantSeat string, field int, value string) func(int, string, []string) []string {
	return func(_ int, seat string, fields []string) []string {
		if seat == wantSeat {
			fields[field] = value
		}
		return fields
	}
}

func removeSeat(wantSeat string) func(int, string, []string) []string {
	return func(_ int, seat string, fields []string) []string {
		if seat == wantSeat {
			return nil
		}
		return fields
	}
}

func canonicalTestRoot(t *testing.T) string {
	t.Helper()
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	return root
}

func findEntry(t *testing.T, plan AdoptionPlan, session, seat string) AdoptionPlanEntry {
	t.Helper()
	for _, entry := range plan.Entries {
		if entry.SessionName == session && entry.SeatTag == seat {
			return entry
		}
	}
	t.Fatalf("missing entry %s/%s", session, seat)
	return AdoptionPlanEntry{}
}
```

### Source: `internal/terminal/types.go`

SHA-256: `85e5429b53613f0d2fcee10ea7ab86b280724bb34131bccdf6af42946b89fcf9`. Full file, 301 original lines.

```go
// Package terminal records provider-free observations of inherited terminal
// processes. Its records are evidence only: they confer no lifecycle,
// credential, provider, binding, or control authority.
package terminal

import (
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"path/filepath"
	"regexp"
	"sort"
	"strings"
	"time"
)

const (
	ObservationSchema  = "zeo.terminal-observation/v2"
	AdoptionPlanSchema = "zeo.terminal-adoption-plan/v2"

	CredentialUnknown = "UNKNOWN"
	ControlUnknown    = "UNKNOWN"
	ProcessPreserve   = "PRESERVE"
	ObservedUnmanaged = "OBSERVED_UNMANAGED"
	TmuxReferenceOnly = "TMUX_PANE_PID_AND_OS_START_SECONDS"
	SeatTagMetadata   = "OBSERVED_METADATA"
)

type Disposition string

const (
	DispositionAdopt        Disposition = "ADOPT"
	DispositionCreateNeeded Disposition = "CREATE_REQUIRED"
	DispositionConflict     Disposition = "CONFLICT"
	DispositionUnverifiable Disposition = "UNVERIFIABLE"
)

var recordID = regexp.MustCompile(`^(observation|adoptionplan)_[0-9a-f]{64}$`)
var releaseSHA = regexp.MustCompile(`^[0-9a-f]{40}$`)

var expectedSeatTags = []string{"master", "principal", "sparring", "steward"}

type ServerIdentity struct {
	Socket          string    `json:"socket"`
	PID             int       `json:"pid"`
	ServerStartedAt time.Time `json:"server_started_at"`
}

type SessionObservation struct {
	SessionID   string `json:"session_id"`
	SessionName string `json:"session_name"`
}

type PaneObservation struct {
	SessionID            string    `json:"session_id"`
	SessionName          string    `json:"session_name"`
	WindowID             string    `json:"window_id"`
	WindowName           string    `json:"window_name"`
	PaneID               string    `json:"pane_id"`
	SeatTag              string    `json:"seat_tag"`
	Dead                 bool      `json:"dead"`
	PanePID              int       `json:"pane_pid"`
	PaneProcessStartedAt time.Time `json:"pane_process_started_at"`
	PaneTTY              string    `json:"pane_tty"`
	CurrentCommand       string    `json:"current_command"`
	CurrentPath          string    `json:"current_path"`
}

type Observation struct {
	Schema                     string               `json:"schema"`
	ObservationID              string               `json:"observation_id"`
	ObservingRuntimeReleaseSHA string               `json:"observing_runtime_release_sha"`
	ObservedAt                 time.Time            `json:"observed_at"`
	Source                     ServerIdentity       `json:"source"`
	Sessions                   []SessionObservation `json:"sessions"`
	Panes                      []PaneObservation    `json:"panes"`
}

type PaneReference struct {
	SessionID            string    `json:"session_id"`
	WindowID             string    `json:"window_id"`
	WindowName           string    `json:"window_name"`
	PaneID               string    `json:"pane_id"`
	PanePID              int       `json:"pane_pid"`
	PaneProcessStartedAt time.Time `json:"pane_process_started_at"`
	PaneTTY              string    `json:"pane_tty"`
}

type AdoptionPlanEntry struct {
	SessionName       string          `json:"session_name"`
	SeatTag           string          `json:"seat_tag"`
	SeatTagAuthority  string          `json:"seat_tag_authority"`
	Disposition       Disposition     `json:"disposition"`
	Reason            string          `json:"reason"`
	Panes             []PaneReference `json:"panes"`
	LifecycleState    string          `json:"lifecycle_state"`
	IdentityAssurance string          `json:"identity_assurance"`
	CredentialState   string          `json:"credential_state"`
	ControlState      string          `json:"control_state"`
}

type AdoptionPlan struct {
	Schema             string              `json:"schema"`
	PlanID             string              `json:"plan_id"`
	ObservationID      string              `json:"observation_id"`
	Source             ServerIdentity      `json:"source"`
	PlannedAt          time.Time           `json:"planned_at"`
	MaximumAgeSeconds  int64               `json:"maximum_age_seconds"`
	ExpectedSessions   []string            `json:"expected_sessions"`
	ProcessDisposition string              `json:"process_disposition"`
	Entries            []AdoptionPlanEntry `json:"entries"`
}

type PersistResult struct {
	ID         string `json:"id"`
	Idempotent bool   `json:"idempotent"`
}

type Status struct {
	Plan               AdoptionPlan `json:"plan"`
	PlannedObservation Observation  `json:"planned_observation"`
	CurrentObservation Observation  `json:"current_observation"`
	ValidatedAt        time.Time    `json:"validated_at"`
}

func (o Observation) Validate() error {
	if o.Schema != ObservationSchema || !releaseSHA.MatchString(o.ObservingRuntimeReleaseSHA) || o.ObservedAt.IsZero() || o.ObservedAt.Location() != time.UTC {
		return errors.New("terminal.observation_identity_invalid")
	}
	if err := o.Source.validate(); err != nil {
		return err
	}
	if len(o.Sessions) == 0 || len(o.Panes) == 0 || !sort.SliceIsSorted(o.Sessions, func(i, j int) bool {
		return sessionKey(o.Sessions[i]) < sessionKey(o.Sessions[j])
	}) || !sort.SliceIsSorted(o.Panes, func(i, j int) bool { return paneKey(o.Panes[i]) < paneKey(o.Panes[j]) }) {
		return errors.New("terminal.observation_noncanonical_order")
	}
	sessionIDs := map[string]string{}
	sessionNames := map[string]string{}
	windowSessions := map[string]string{}
	paneIDs := map[string]bool{}
	processIdentities := map[string]bool{}
	for _, session := range o.Sessions {
		if !opaqueID(session.SessionID, '$') || !safeName(session.SessionName) || sessionIDs[session.SessionID] != "" || sessionNames[session.SessionName] != "" {
			return errors.New("terminal.observation_session_invalid")
		}
		sessionIDs[session.SessionID] = session.SessionName
		sessionNames[session.SessionName] = session.SessionID
	}
	for _, pane := range o.Panes {
		if sessionIDs[pane.SessionID] != pane.SessionName || !opaqueID(pane.WindowID, '@') || !opaqueID(pane.PaneID, '%') || pane.PanePID < 1 || pane.PaneProcessStartedAt.IsZero() || pane.PaneProcessStartedAt.Location() != time.UTC || !safeOptionalText(pane.SeatTag) || !safeOptionalText(pane.WindowName) || !safeText(pane.PaneTTY) || !safeText(pane.CurrentCommand) || !filepath.IsAbs(pane.CurrentPath) {
			return errors.New("terminal.observation_pane_invalid")
		}
		processIdentity := fmt.Sprintf("%d\x00%s\x00%s", pane.PanePID, pane.PaneProcessStartedAt.Format(time.RFC3339Nano), pane.PaneTTY)
		windowSession := pane.SessionID + "\x00" + pane.SessionName
		if existing := windowSessions[pane.WindowID]; existing != "" && existing != windowSession {
			return errors.New("terminal.observation_window_identity_conflict")
		}
		if paneIDs[pane.PaneID] || processIdentities[processIdentity] {
			return errors.New("terminal.observation_pane_identity_aliased")
		}
		windowSessions[pane.WindowID] = windowSession
		paneIDs[pane.PaneID] = true
		processIdentities[processIdentity] = true
	}
	identity, err := observationIdentityBytes(o)
	if err != nil {
		return errors.New("terminal.observation_digest_invalid")
	}
	want, err := derivedID("observation", identity)
	if err != nil || !recordID.MatchString(o.ObservationID) || o.ObservationID != want {
		return errors.New("terminal.observation_digest_invalid")
	}
	return nil
}

func (p AdoptionPlan) Validate() error {
	if p.Schema != AdoptionPlanSchema || p.PlannedAt.IsZero() || p.PlannedAt.Location() != time.UTC || p.MaximumAgeSeconds < 1 || p.ProcessDisposition != ProcessPreserve || !recordID.MatchString(p.ObservationID) || len(p.ExpectedSessions) == 0 || len(p.Entries) == 0 {
		return errors.New("terminal.adoption_plan_identity_invalid")
	}
	if err := p.Source.validate(); err != nil {
		return err
	}
	if !sort.StringsAreSorted(p.ExpectedSessions) || hasDuplicateStrings(p.ExpectedSessions) || !sort.SliceIsSorted(p.Entries, func(i, j int) bool { return planEntryKey(p.Entries[i]) < planEntryKey(p.Entries[j]) }) {
		return errors.New("terminal.adoption_plan_noncanonical_order")
	}
	for _, session := range p.ExpectedSessions {
		if !safeName(session) {
			return errors.New("terminal.adoption_plan_session_invalid")
		}
	}
	for _, entry := range p.Entries {
		if !safeName(entry.SessionName) || !safeOptionalText(entry.SeatTag) || entry.SeatTagAuthority != SeatTagMetadata || !safeText(entry.Reason) || entry.LifecycleState != ObservedUnmanaged || entry.IdentityAssurance != TmuxReferenceOnly || entry.CredentialState != CredentialUnknown || entry.ControlState != ControlUnknown {
			return errors.New("terminal.adoption_plan_entry_invalid")
		}
		switch entry.Disposition {
		case DispositionAdopt:
			if len(entry.Panes) != 1 || entry.SeatTag == "" || entry.Panes[0].WindowName != "team" {
				return errors.New("terminal.adoption_plan_adopt_identity_invalid")
			}
		case DispositionCreateNeeded:
			if len(entry.Panes) != 0 {
				return errors.New("terminal.adoption_plan_create_identity_invalid")
			}
		case DispositionConflict, DispositionUnverifiable:
		default:
			return errors.New("terminal.adoption_plan_disposition_invalid")
		}
		if entry.SeatTag == "" && entry.Disposition != DispositionConflict {
			return errors.New("terminal.adoption_plan_entry_invalid")
		}
		for _, pane := range entry.Panes {
			if !opaqueID(pane.SessionID, '$') || !opaqueID(pane.WindowID, '@') || !safeOptionalText(pane.WindowName) || !opaqueID(pane.PaneID, '%') || pane.PanePID < 1 || pane.PaneProcessStartedAt.IsZero() || pane.PaneProcessStartedAt.Location() != time.UTC || !safeText(pane.PaneTTY) {
				return errors.New("terminal.adoption_plan_pane_invalid")
			}
		}
	}
	identity, err := adoptionPlanIdentityBytes(p)
	if err != nil {
		return errors.New("terminal.adoption_plan_digest_invalid")
	}
	want, err := derivedID("adoptionplan", identity)
	if err != nil || !recordID.MatchString(p.PlanID) || p.PlanID != want {
		return errors.New("terminal.adoption_plan_digest_invalid")
	}
	return nil
}

func (s ServerIdentity) validate() error {
	if err := validateSocket(s.Socket); err != nil || s.PID < 1 || s.ServerStartedAt.IsZero() || s.ServerStartedAt.Location() != time.UTC {
		return errors.New("terminal.tmux_server_identity_invalid")
	}
	return nil
}

func validateSocket(socket string) error {
	if !filepath.IsAbs(socket) || filepath.Clean(socket) != socket {
		return errors.New("terminal.tmux_socket_invalid")
	}
	return nil
}

func observationIdentityBytes(o Observation) ([]byte, error) {
	o.ObservationID = ""
	return json.Marshal(o)
}

func adoptionPlanIdentityBytes(p AdoptionPlan) ([]byte, error) {
	p.PlanID = ""
	return json.Marshal(p)
}

func derivedID(prefix string, data []byte) (string, error) {
	digest := sha256.Sum256(data)
	return prefix + "_" + hex.EncodeToString(digest[:]), nil
}

func sessionKey(s SessionObservation) string { return s.SessionName + "\x00" + s.SessionID }

func paneKey(p PaneObservation) string {
	return strings.Join([]string{p.SessionName, p.SeatTag, p.PaneID, fmt.Sprint(p.PanePID), p.PaneProcessStartedAt.Format(time.RFC3339Nano)}, "\x00")
}

func planEntryKey(e AdoptionPlanEntry) string {
	return e.SessionName + "\x00" + e.SeatTag + "\x00" + string(e.Disposition)
}

func safeName(value string) bool {
	return safeText(value) && value != "." && value != ".." && !strings.ContainsAny(value, "/\\")
}

func safeText(value string) bool {
	return value != "" && strings.TrimSpace(value) == value && !strings.ContainsAny(value, "\x00\n\r")
}

func safeOptionalText(value string) bool {
	return value == "" || safeText(value)
}

func opaqueID(value string, prefix byte) bool {
	if len(value) < 2 || value[0] != prefix {
		return false
	}
	for _, r := range value[1:] {
		if r < '0' || r > '9' {
			return false
		}
	}
	return true
}

func hasDuplicateStrings(values []string) bool {
	for i := 1; i < len(values); i++ {
		if values[i] == values[i-1] {
			return true
		}
	}
	return false
}
```

### Source: `internal/terminalactivation/cancel.go`

SHA-256: `3d57102c204071f2eb16cc974cd9bc7abfb9b02e2f14e6bf95a05544679129be`. Full file, 37 original lines.

```go
package terminalactivation

import (
	"errors"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
)

func canCancel(event Event) bool {
	return allowed(event.State, Cancelled) && event.Verification == (seatprofile.Verification{}) && event.Provider == (processidentity.Identity{})
}

// CancelPending revokes an unredeemed launch under the same lock as Redeem.
// It neither observes nor terminates a process. A cancelled launch can never
// activate, even if its child is alive or an in-flight tmux creation completes.
// Its old ID and nonce remain reserved permanently; only target/workspace are
// reusable by a fresh intent. This does not establish physical target vacancy.
func (s *Store) CancelPending(id string, now time.Time) (Event, error) {
	unlock, err := s.lock()
	if err != nil {
		return Event{}, err
	}
	defer unlock()
	current, err := s.current(id)
	if err != nil {
		return Event{}, err
	}
	if current.State == Cancelled {
		return current, nil
	}
	if now.IsZero() || now.Before(current.RecordedAt) || !canCancel(current) {
		return Event{}, errors.New("activation.cancellation_refused")
	}
	return s.next(current, Cancelled, current.Binding, now)
}
```

### Source: `internal/terminalactivation/cancel_test.go`

SHA-256: `db63aa324149f8ff5dbcd92d4c8c046a39f9029ee8ae143cefae252234b4737b`. Full file, 211 original lines.

```go
package terminalactivation

import (
	"errors"
	"sync"
	"testing"
	"time"
)

func TestCancelPendingReleasesOnlyFreshTargetAndWorkspaceClaims(t *testing.T) {
	for _, state := range []State{Intended, Reserved, ChildStarted, RecoveryRequired} {
		t.Run(string(state), func(t *testing.T) {
			s, intent, nonce, b, now := fixture(t)
			if _, err := s.Begin(intent, now); err != nil {
				t.Fatal(err)
			}
			if state != Intended {
				if _, err := s.Advance(intent.ID, Intended, Reserved, Binding{}, now); err != nil {
					t.Fatal(err)
				}
			}
			if state == ChildStarted || state == RecoveryRequired {
				if _, err := s.Advance(intent.ID, Reserved, ChildStarted, b, now); err != nil {
					t.Fatal(err)
				}
			}
			if state == RecoveryRequired {
				if _, err := s.Advance(intent.ID, ChildStarted, RecoveryRequired, b, now); err != nil {
					t.Fatal(err)
				}
			}
			at := intent.ExpiresAt.Add(time.Second)
			event, err := s.CancelPending(intent.ID, at)
			if err != nil || event.State != Cancelled || event.Authority != "NONE" {
				t.Fatalf("cancel failed: %v %v", event.State, err)
			}
			reopened, err := NewStore(s.path)
			if err != nil {
				t.Fatal(err)
			}
			defer reopened.Close()
			again, err := reopened.CancelPending(intent.ID, at.Add(time.Second))
			if err != nil || again != event {
				t.Fatal("cancel replay appended or changed receipt")
			}
			if _, err := reopened.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now)); err == nil {
				t.Fatal("cancelled nonce redeemed")
			}
			if _, err := reopened.Advance(intent.ID, Cancelled, Reserved, Binding{}, at); err == nil {
				t.Fatal("cancelled intent became spawnable")
			}
			old, err := reopened.Begin(intent, now)
			if err != nil || old.State != Cancelled {
				t.Fatal("old intent not permanently cancelled")
			}
			next := intent
			next.ID = "launch-next"
			next.ExpiresAt = at.Add(time.Minute)
			if _, err := reopened.Begin(next, at); err == nil {
				t.Fatal("old nonce reused")
			}
			_, next.NonceHash, err = Nonce()
			if err != nil {
				t.Fatal(err)
			}
			if _, err := reopened.Begin(next, at); err != nil {
				t.Fatalf("fresh target/workspace reuse refused: %v", err)
			}
		})
	}
}

func TestCancelCannotBypassOrUndoActivation(t *testing.T) {
	for _, state := range []State{Activated, RecoveryRequired, Stopped} {
		t.Run(string(state), func(t *testing.T) {
			s, intent, nonce, b, now := fixture(t)
			prepareChild(t, s, intent, b, now)
			if _, err := s.Advance(intent.ID, ChildStarted, Cancelled, b, now); err == nil {
				t.Fatal("generic transition bypassed cancellation method")
			}
			if _, err := s.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now)); err != nil {
				t.Fatal(err)
			}
			if state != Activated {
				if _, err := s.Advance(intent.ID, Activated, RecoveryRequired, b, now); err != nil {
					t.Fatal(err)
				}
			}
			if state == Stopped {
				if _, err := s.Advance(intent.ID, RecoveryRequired, Stopped, b, now); err != nil {
					t.Fatal(err)
				}
			}
			if _, err := s.CancelPending(intent.ID, now.Add(time.Second)); err == nil {
				t.Fatal("activated history cancelled")
			}
			current, err := s.Status(intent.ID)
			if err != nil || current.State != state {
				t.Fatal("refusal changed state")
			}
			next := intent
			next.ID = "launch-next"
			_, next.NonceHash, _ = Nonce()
			if _, err := s.Begin(next, now); err == nil {
				t.Fatal("post-activation reservation released")
			}
		})
	}
}

func TestCancelAndRedeemHaveExactlyOneWinner(t *testing.T) {
	for n := 0; n < 32; n++ {
		s, intent, nonce, b, now := fixture(t)
		prepareChild(t, s, intent, b, now)
		other, err := NewStore(s.path)
		if err != nil {
			t.Fatal(err)
		}
		start := make(chan struct{})
		results := make(chan error, 2)
		var wg sync.WaitGroup
		wg.Add(2)
		go func() { defer wg.Done(); <-start; _, err := s.CancelPending(intent.ID, now); results <- err }()
		go func() {
			defer wg.Done()
			<-start
			_, err := other.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now))
			results <- err
		}()
		close(start)
		wg.Wait()
		close(results)
		other.Close()
		wins := 0
		for err := range results {
			if err == nil {
				wins++
			}
		}
		current, err := s.Status(intent.ID)
		if wins != 1 || err != nil || current.State != Cancelled && current.State != Activated {
			t.Fatalf("race winners=%d state=%s err=%v", wins, current.State, err)
		}
	}
}

func TestCancelFaultsReconcileWithoutLosingTheReservationFence(t *testing.T) {
	for _, point := range []string{"written", "synced", "linked", "directory_synced"} {
		t.Run(point, func(t *testing.T) {
			s, intent, nonce, b, now := fixture(t)
			prepareChild(t, s, intent, b, now)
			s.fault = func(step string) error {
				if step == point {
					return errors.New("simulated interruption")
				}
				return nil
			}
			if _, err := s.CancelPending(intent.ID, now); err == nil {
				t.Fatal("fault not exercised")
			}
			reopened, err := NewStore(s.path)
			if err != nil {
				t.Fatal(err)
			}
			defer reopened.Close()
			state, err := reopened.Status(intent.ID)
			if err != nil {
				t.Fatal(err)
			}
			next := intent
			next.ID = "launch-next"
			_, next.NonceHash, _ = Nonce()
			_, beginErr := reopened.Begin(next, now)
			if point == "written" || point == "synced" {
				if state.State != ChildStarted || beginErr == nil {
					t.Fatal("precommit interruption released reservation")
				}
			} else {
				if state.State != Cancelled || beginErr != nil {
					t.Fatal("committed cancellation not reconciled")
				}
				if _, err := reopened.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now)); err == nil {
					t.Fatal("committed cancellation redeemed")
				}
			}
			if _, err := reopened.CancelPending(intent.ID, now); err != nil {
				t.Fatal(err)
			}
		})
	}
}

// Keep expiry and timestamp guards satisfied so only cancellation can refuse
// this live, otherwise-valid nonce. A state-fence mutant must fail this test.
func TestCancelledUnexpiredNonceAndLateStartRemainRevoked(t *testing.T) {
	s, intent, nonce, b, now := fixture(t)
	prepareChild(t, s, intent, b, now)
	if _, err := s.CancelPending(intent.ID, now); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now)); err == nil {
		t.Fatal("unexpired cancelled nonce redeemed")
	}
	if _, err := s.Advance(intent.ID, Reserved, ChildStarted, b, now); err == nil {
		t.Fatal("late launcher advanced cancelled intent")
	}
	state, err := s.Status(intent.ID)
	if err != nil || state.State != Cancelled {
		t.Fatal("cancelled state changed")
	}
}
```

### Source: `internal/terminalactivation/local_verification_test.go`

SHA-256: `1afa072d60273368d273fa5b36f355e8247966622389a433f804fbe46de3e26d`. Full file, 73 original lines.

```go
package terminalactivation

import (
	"context"
	"encoding/json"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"os"
	"path/filepath"
	"testing"
	"time"
)

func TestLocalVerificationDoesNotInvokeNetworkExecutables(t *testing.T) {
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	if err := os.Chmod(root, 0700); err != nil {
		t.Fatal(err)
	}
	file := func(name, body string, mode os.FileMode) seatprofile.FileReference {
		t.Helper()
		path := filepath.Join(root, name)
		if err := os.WriteFile(path, []byte(body), mode); err != nil {
			t.Fatal(err)
		}
		if err := os.Chmod(path, mode); err != nil {
			t.Fatal(err)
		}
		return seatprofile.FileReference{Path: path, SHA256: hash([]byte(body))}
	}
	git, err := filepath.EvalSymlinks("/usr/bin/git")
	if err != nil {
		t.Fatal(err)
	}
	data, err := os.ReadFile(git)
	if err != nil {
		t.Fatal(err)
	}
	network := file("network", "#!/bin/sh\necho invoked > "+filepath.Join(root, "network-called")+"\nexit 1\n", 0700)
	profile := seatprofile.Profile{Schema: seatprofile.Schema, ID: "local-test", Seat: "test", Enabled: true, Account: "fixture", AccountID: 1, Home: root, GHDirectory: root, GHFiles: []seatprofile.FileReference{file("hosts.yml", "fixture", 0600), file("config.yml", "fixture", 0600)}, GH: network, SSH: network, Git: seatprofile.FileReference{Path: git, SHA256: hash(data)}, SSHKey: file("key", "fixture", 0600), KnownHosts: file("hosts", "fixture", 0600), SSHRemoteHost: "github-fixture", AuthorName: "Fixture", AuthorEmail: "fixture@example.invalid", MaximumAge: 60}
	data, _ = json.Marshal(profile)
	manifest := file("profile.json", string(data), 0600)
	work := filepath.Join(root, "work")
	if err := os.Mkdir(work, 0700); err != nil {
		t.Fatal(err)
	}
	for _, args := range [][]string{{"init", "-b", "seat/test"}, {"commit", "--allow-empty", "-m", "Fixture"}} {
		if r := (seatprofile.ExecRunner{}).Run(context.Background(), git, args, profile.Environment(), work); r.Code != 0 {
			t.Fatal("git fixture failed")
		}
	}
	snapshot, err := profile.CaptureWorkspace(context.Background(), seatprofile.ExecRunner{}, seatprofile.Workspace{Path: work, Branch: "seat/test"}, true)
	if err != nil {
		t.Fatal(err)
	}
	spec := ConsoleSpec{Schema: "zeo.operator-console-spec/v2", ID: "local-test", Mode: "OPERATOR_CONSOLE", Session: "local-test", ProfileFile: manifest.Path, ProfileDigest: manifest.SHA256, Workspace: snapshot, Tmux: network, Provider: network}
	ctx, cancel := context.WithTimeout(context.Background(), time.Second)
	defer cancel()
	if _, err := spec.VerifyLocal(ctx); err != nil {
		t.Fatal(err)
	}
	if _, err := os.Stat(filepath.Join(root, "network-called")); !os.IsNotExist(err) {
		t.Fatal("local verification executed network tool")
	}
	// Positive control proves the same fixture detects an attempted remote check.
	if _, _, err := spec.Verify(context.Background()); err == nil {
		t.Fatal("fixture authentication should fail")
	}
	if _, err := os.Stat(filepath.Join(root, "network-called")); err != nil {
		t.Fatal("positive control did not invoke network tool")
	}
}
```

### Source: `internal/terminalactivation/spec.go`

SHA-256: `b3378f787dbd47b57b10cd145d7c25ad63583401a570be058a5201fc2afca1aa`. Full file, 95 original lines.

```go
package terminalactivation

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"io"
	"path/filepath"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
)

// ConsoleSpec is private host launch configuration. Its seat is presentation and
// credential selection; an operator console is not an admitted ActorEndpoint.
type ConsoleSpec struct {
	Schema        string                        `json:"schema"`
	ID            string                        `json:"id"`
	Mode          string                        `json:"mode"`
	Session       string                        `json:"session"`
	ProfileFile   string                        `json:"profile_file"`
	ProfileDigest string                        `json:"profile_digest"`
	Workspace     seatprofile.WorkspaceSnapshot `json:"workspace"`
	Tmux          seatprofile.FileReference     `json:"tmux"`
	Provider      seatprofile.FileReference     `json:"provider"`
	Arguments     []string                      `json:"arguments"`
}

func LoadSpec(path string) (ConsoleSpec, string, error) {
	data, err := seatprofile.ReadPrivateDocument(path)
	if err != nil {
		return ConsoleSpec{}, "", errors.New("activation.spec_unavailable")
	}
	var spec ConsoleSpec
	decoder := json.NewDecoder(bytes.NewReader(data))
	decoder.DisallowUnknownFields()
	if decoder.Decode(&spec) != nil || decoder.Decode(new(any)) != io.EOF {
		return ConsoleSpec{}, "", errors.New("activation.spec_invalid")
	}
	if err := spec.Validate(); err != nil {
		return ConsoleSpec{}, "", err
	}
	return spec, hash(data), nil
}

func (s ConsoleSpec) Validate() error {
	if s.Schema != "zeo.operator-console-spec/v2" || s.Mode != "OPERATOR_CONSOLE" || !identifier.MatchString(s.ID) || !identifier.MatchString(s.Session) || !filepath.IsAbs(s.ProfileFile) || !digestPattern.MatchString(s.ProfileDigest) || len(s.Arguments) > 64 || s.Workspace.Worktree.Inode == 0 || s.Workspace.Repository.Inode == 0 || s.Workspace.Registration.Inode == 0 || s.Workspace.Branch == "" || s.Workspace.Head == "" || !digestPattern.MatchString(s.Workspace.StatusDigest) || !digestPattern.MatchString(s.Workspace.RoutingDigest) {
		return errors.New("activation.spec_invalid")
	}
	for _, arg := range s.Arguments {
		if strings.ContainsAny(arg, "\x00\r\n") || len(arg) > 16384 {
			return errors.New("activation.provider_arguments_invalid")
		}
	}
	return nil
}

func (s ConsoleSpec) VerifyLocal(ctx context.Context) (seatprofile.Loaded, error) {
	if err := s.Validate(); err != nil {
		return seatprofile.Loaded{}, err
	}
	profile, err := seatprofile.Load(s.ProfileFile)
	if err != nil || profile.Digest != s.ProfileDigest {
		return seatprofile.Loaded{}, errors.New("activation.profile_changed")
	}
	for _, ref := range []seatprofile.FileReference{s.Tmux, s.Provider} {
		if seatprofile.ValidateExecutable(ref) != nil {
			return seatprofile.Loaded{}, errors.New("activation.executable_changed")
		}
	}
	workspace := seatprofile.Workspace{Path: s.Workspace.Worktree.Path, Branch: s.Workspace.Branch, Head: s.Workspace.Head}
	current, err := profile.Profile.CaptureWorkspace(ctx, seatprofile.ExecRunner{}, workspace, true)
	if err != nil {
		return seatprofile.Loaded{}, err
	}
	if current != s.Workspace {
		return seatprofile.Loaded{}, errors.New("activation.workspace_changed")
	}
	return profile, nil
}

func (s ConsoleSpec) Verify(ctx context.Context) (seatprofile.Loaded, seatprofile.Verification, error) {
	profile, err := s.VerifyLocal(ctx)
	if err != nil {
		return seatprofile.Loaded{}, seatprofile.Verification{}, err
	}
	verification, err := profile.Verify(ctx, seatprofile.ExecRunner{}, time.Now().UTC())
	if err != nil {
		return seatprofile.Loaded{}, seatprofile.Verification{}, err
	}
	verification.Authorship = "GIT_IDENT_VERIFIED"
	return profile, verification, nil
}
```

### Source: `internal/terminalactivation/spec_test.go`

SHA-256: `4abaa336e932f772340fa995476d42e87a9adc369bf1c6d89d9dfb0ca0ecdd0f`. Full file, 48 original lines.

```go
package terminalactivation

import (
	"encoding/json"
	"os"
	"path/filepath"
	"strings"
	"testing"

	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
)

func TestConsoleSpecStrictPrivateAndNonauthoritative(t *testing.T) {
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	if err := os.Chmod(root, 0700); err != nil {
		t.Fatal(err)
	}
	directory := seatprofile.DirectoryIdentity{Path: root, Device: 1, Inode: 2}
	spec := ConsoleSpec{Schema: "zeo.operator-console-spec/v2", ID: "test", Mode: "OPERATOR_CONSOLE", Session: "test", ProfileFile: filepath.Join(root, "profile"), ProfileDigest: strings.Repeat("a", 64), Workspace: seatprofile.WorkspaceSnapshot{Worktree: directory, Repository: directory, Registration: directory, Branch: "seat/test", Head: strings.Repeat("a", 40), StatusDigest: strings.Repeat("b", 64), RoutingDigest: strings.Repeat("c", 64)}}
	data, _ := json.Marshal(spec)
	path := filepath.Join(root, "spec")
	if err := os.WriteFile(path, data, 0600); err != nil {
		t.Fatal(err)
	}
	if _, _, err := LoadSpec(path); err != nil {
		t.Fatal(err)
	}
	for _, bad := range []string{string(data) + " {}", strings.TrimSuffix(string(data), "}") + `,"authority":"ADMITTED"}`, strings.Replace(string(data), "OPERATOR_CONSOLE", "MANAGED_ACTOR", 1)} {
		if err := os.WriteFile(path, []byte(bad), 0600); err != nil {
			t.Fatal(err)
		}
		if _, _, err := LoadSpec(path); err == nil {
			t.Fatal("ambiguous or authority-bearing spec accepted")
		}
	}
	if err := os.WriteFile(path, data, 0600); err != nil {
		t.Fatal(err)
	}
	if err := os.Chmod(path, 0644); err != nil {
		t.Fatal(err)
	}
	if _, _, err := LoadSpec(path); err == nil {
		t.Fatal("public host profile accepted")
	}
}
```

### Source: `internal/terminalactivation/store.go`

SHA-256: `fe2e639acff5705ea49803fef054ddf123d1ea436f0ee3d2cd4928ba77691f20`. Full file, 481 original lines.

```go
// Package terminalactivation journals launcher activation separately from actor
// admission. No state in this package grants organizational or effect authority.
package terminalactivation

import (
	"bytes"
	"crypto/rand"
	"crypto/sha256"
	"crypto/subtle"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"regexp"
	"sort"
	"strings"
	"sync"
	"syscall"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"golang.org/x/sys/unix"
)

type State string

const (
	Intended         State = "INTENDED"
	Reserved         State = "TARGET_RESERVED"
	ChildStarted     State = "CHILD_STARTED"
	Activated        State = "ACTIVATED"
	ProviderStarted  State = "PROVIDER_STARTED"
	RecoveryRequired State = "RECOVERY_REQUIRED"
	Stopped          State = "STOPPED"
	Cancelled        State = "CANCELLED"
)

var identifier = regexp.MustCompile(`^[a-z][a-z0-9_-]{0,95}$`)
var digestPattern = regexp.MustCompile(`^[0-9a-f]{64}$`)
var paneIdentifier = regexp.MustCompile(`^%[0-9]+$`)
var releasePattern = regexp.MustCompile(`^[0-9a-f]{40}$`)

type Intent struct {
	ID                string    `json:"id"`
	Target            string    `json:"target"`
	WorkspaceIdentity string    `json:"workspace_identity"`
	SpecDigest        string    `json:"spec_digest"`
	ProfileDigest     string    `json:"profile_digest"`
	RuntimeReleaseSHA string    `json:"runtime_release_sha"`
	NonceHash         string    `json:"nonce_hash"`
	ExpiresAt         time.Time `json:"expires_at"`
}

type Binding struct {
	Server processidentity.Identity `json:"server"`
	PaneID string                   `json:"pane_id"`
	Child  processidentity.Identity `json:"child"`
}

type Event struct {
	Schema         string                   `json:"schema"`
	Intent         Intent                   `json:"intent"`
	Sequence       int                      `json:"sequence"`
	PreviousDigest string                   `json:"previous_digest"`
	State          State                    `json:"state"`
	Binding        Binding                  `json:"binding"`
	Provider       processidentity.Identity `json:"provider"`
	Verification   seatprofile.Verification `json:"verification"`
	RecordedAt     time.Time                `json:"recorded_at"`
	Authority      string                   `json:"authority"`
}

type Store struct {
	root     *os.Root
	identity os.FileInfo
	path     string
	mu       sync.Mutex
	// Tests inject interruption at write/sync/link boundaries; a post-link error
	// is ambiguous to the caller and must be reconciled by reading the journal.
	fault func(string) error
}

func NewStore(path string) (*Store, error) {
	if err := seatprofile.ValidatePrivateDirectory(path); err != nil {
		return nil, errors.New("activation.root_unsafe")
	}
	root, err := os.OpenRoot(path)
	if err != nil {
		return nil, errors.New("activation.root_unavailable")
	}
	identity, err := root.Stat(".")
	if err != nil {
		root.Close()
		return nil, errors.New("activation.root_unavailable")
	}
	return &Store{root: root, identity: identity, path: path}, nil
}

func (s *Store) Close() error { return s.root.Close() }

func (s *Store) PutSpec(id string, data []byte) error {
	if !identifier.MatchString(id) || len(data) > 1024*1024 {
		return errors.New("activation.spec_invalid")
	}
	unlock, err := s.lock()
	if err != nil {
		return err
	}
	defer unlock()
	name := id + ".spec"
	if _, err := s.root.Lstat(name); err == nil {
		file, err := s.root.OpenFile(name, os.O_RDONLY|unix.O_NOFOLLOW, 0)
		if err != nil {
			return errors.New("activation.spec_unsafe")
		}
		defer file.Close()
		info, err := file.Stat()
		if err != nil || !privateFile(info) {
			return errors.New("activation.spec_unsafe")
		}
		existing, err := io.ReadAll(io.LimitReader(file, 1024*1024+1))
		if err != nil || !bytes.Equal(existing, data) {
			return errors.New("activation.spec_conflict")
		}
		return nil
	} else if !errors.Is(err, os.ErrNotExist) {
		return errors.New("activation.spec_unsafe")
	}
	return s.write(name, data)
}

func Nonce() (string, string, error) {
	var value [32]byte
	if _, err := rand.Read(value[:]); err != nil {
		return "", "", errors.New("activation.nonce_unavailable")
	}
	nonce := hex.EncodeToString(value[:])
	return nonce, hash([]byte(nonce)), nil
}

func (s *Store) Begin(intent Intent, now time.Time) (Event, error) {
	if !identifier.MatchString(intent.ID) || !digestPattern.MatchString(intent.SpecDigest) || !digestPattern.MatchString(intent.ProfileDigest) || !releasePattern.MatchString(intent.RuntimeReleaseSHA) || !digestPattern.MatchString(intent.NonceHash) || intent.Target == "" || intent.WorkspaceIdentity == "" || strings.ContainsAny(intent.Target+intent.WorkspaceIdentity, "\x00\r\n") || now.IsZero() || !intent.ExpiresAt.After(now) || intent.ExpiresAt.Sub(now) > 5*time.Minute {
		return Event{}, errors.New("activation.intent_invalid")
	}
	unlock, err := s.lock()
	if err != nil {
		return Event{}, err
	}
	defer unlock()
	latest, err := s.all()
	if err != nil {
		return Event{}, err
	}
	for _, existing := range latest {
		if existing.Intent.ID == intent.ID {
			if existing.Intent != intent {
				return Event{}, errors.New("activation.intent_conflict")
			}
			return existing, nil
		}
		if existing.Intent.NonceHash == intent.NonceHash || existing.State != Cancelled && (existing.Intent.Target == intent.Target || existing.Intent.WorkspaceIdentity == intent.WorkspaceIdentity) {
			return Event{}, errors.New("activation.target_or_workspace_reserved")
		}
	}
	event := Event{Schema: "zeo.terminal-activation-event/v1", Intent: intent, State: Intended, RecordedAt: now.UTC(), Authority: "NONE"}
	return event, s.append(event)
}

func (s *Store) Status(id string) (Event, error) {
	unlock, err := s.lock()
	if err != nil {
		return Event{}, err
	}
	defer unlock()
	return s.current(id)
}

func (s *Store) Advance(id string, expected, next State, binding Binding, now time.Time) (Event, error) {
	unlock, err := s.lock()
	if err != nil {
		return Event{}, err
	}
	defer unlock()
	current, err := s.current(id)
	if err != nil {
		return Event{}, err
	}
	if current.State != expected || !allowed(expected, next) || next == Activated || next == ProviderStarted || next == Cancelled || now.Before(current.RecordedAt) {
		return Event{}, errors.New("activation.transition_refused")
	}
	if (next == Reserved || next == ChildStarted || next == ProviderStarted) && !current.Intent.ExpiresAt.After(now) {
		return Event{}, errors.New("activation.intent_expired")
	}
	if next == ChildStarted {
		if !validBinding(binding) {
			return Event{}, errors.New("activation.child_binding_invalid")
		}
	} else if binding != current.Binding {
		return Event{}, errors.New("activation.binding_changed")
	}
	return s.next(current, next, binding, now)
}

// Redeem requires the authenticated socket peer supplied by the API layer and
// the exact live target re-observed by the controller. Neither comes from JSON.
// A successful redemption is never replayed, even for the same process: a lost
// acknowledgement requires reconciliation and cannot authorize a second exec.
func (s *Store) Redeem(id, nonce, profileDigest string, peer processidentity.Identity, live Binding, now time.Time, proof seatprofile.Verification) (Event, error) {
	unlock, err := s.lock()
	if err != nil {
		return Event{}, err
	}
	defer unlock()
	current, err := s.current(id)
	if err != nil {
		return Event{}, err
	}
	if current.State != ChildStarted || !current.Intent.ExpiresAt.After(now) || now.Before(current.RecordedAt) || subtle.ConstantTimeCompare([]byte(hash([]byte(nonce))), []byte(current.Intent.NonceHash)) != 1 || profileDigest != current.Intent.ProfileDigest || peer != current.Binding.Child || live != current.Binding || !validBinding(live) {
		return Event{}, errors.New("activation.redemption_refused")
	}
	if !validVerification(proof, profileDigest, now) {
		return Event{}, errors.New("activation.verification_refused")
	}
	data, _ := json.Marshal(current)
	event := current
	event.Sequence++
	event.PreviousDigest = hash(data)
	event.State = Activated
	event.Verification = proof
	event.RecordedAt = now.UTC()
	return event, s.append(event)
}

func (s *Store) RecordProvider(id, expectedExecutable string, observed processidentity.Identity, now time.Time) (Event, error) {
	unlock, err := s.lock()
	if err != nil {
		return Event{}, err
	}
	defer unlock()
	current, err := s.current(id)
	if err != nil {
		return Event{}, err
	}
	expected := current.Binding.Child
	expected.Executable = expectedExecutable
	if current.State != Activated || observed != expected || processidentity.Verify(observed) != nil || now.Before(current.RecordedAt) {
		return Event{}, errors.New("activation.provider_identity_refused")
	}
	data, _ := json.Marshal(current)
	event := current
	event.Sequence++
	event.PreviousDigest = hash(data)
	event.State = ProviderStarted
	event.Provider = observed
	event.RecordedAt = now.UTC()
	return event, s.append(event)
}

func allowed(from, to State) bool {
	if to == Cancelled {
		return from == Intended || from == Reserved || from == ChildStarted || from == RecoveryRequired
	}
	if to == RecoveryRequired {
		return from != Stopped && from != RecoveryRequired && from != Cancelled
	}
	return (from == Intended && to == Reserved) || (from == Reserved && to == ChildStarted) || (from == ChildStarted && to == Activated) || (from == Activated && to == ProviderStarted) || ((from == ProviderStarted || from == RecoveryRequired) && to == Stopped)
}

func validBinding(b Binding) bool {
	return b.Server.PID > 0 && b.Server.Birth != "" && b.Server.Executable != "" && b.Child.PID > 0 && b.Child.PID != b.Server.PID && b.Child.Birth != "" && b.Child.Executable != "" && b.Server.UID == b.Child.UID && b.Child.ParentPID == b.Server.PID && paneIdentifier.MatchString(b.PaneID)
}

func validVerification(proof seatprofile.Verification, profileDigest string, now time.Time) bool {
	return proof.Schema == "zeo.seat-profile-verification/v1" && proof.ProfileDigest == profileDigest && proof.ProfileID != "" && proof.Seat != "" && proof.Account != "" && proof.AccountID > 0 && proof.API == "AUTHENTICATED" && proof.SSH == "AUTHENTICATED" && proof.Authority == "NONE" && !proof.ObservedAt.IsZero() && !proof.ObservedAt.After(now) && proof.ExpiresAt.After(now) && proof.ExpiresAt.Sub(proof.ObservedAt) <= 5*time.Minute
}

func (s *Store) next(previous Event, state State, binding Binding, now time.Time) (Event, error) {
	data, _ := json.Marshal(previous)
	event := previous
	event.Sequence++
	event.PreviousDigest = hash(data)
	event.State = state
	event.Binding = binding
	event.RecordedAt = now.UTC()
	return event, s.append(event)
}

func (s *Store) lock() (func(), error) {
	s.mu.Lock()
	fail := func() (func(), error) { s.mu.Unlock(); return nil, errors.New("activation.store_fence_unavailable") }
	current, err := os.Lstat(s.path)
	if err != nil || !os.SameFile(current, s.identity) || seatprofile.ValidatePrivateDirectory(s.path) != nil {
		return fail()
	}
	file, err := s.root.OpenFile("launch.lock", os.O_CREATE|os.O_RDWR|unix.O_NOFOLLOW, 0o600)
	if err != nil {
		return fail()
	}
	info, err := file.Stat()
	if err != nil || !privateFile(info) {
		file.Close()
		return fail()
	}
	if err := unix.Flock(int(file.Fd()), unix.LOCK_EX); err != nil {
		file.Close()
		return fail()
	}
	linked, err := s.root.Lstat("launch.lock")
	if err != nil || !os.SameFile(info, linked) {
		unix.Flock(int(file.Fd()), unix.LOCK_UN)
		file.Close()
		return fail()
	}
	return func() { _ = unix.Flock(int(file.Fd()), unix.LOCK_UN); _ = file.Close(); s.mu.Unlock() }, nil
}

func (s *Store) current(id string) (Event, error) {
	if !identifier.MatchString(id) {
		return Event{}, errors.New("activation.id_invalid")
	}
	all, err := s.all()
	if err != nil {
		return Event{}, err
	}
	for _, event := range all {
		if event.Intent.ID == id {
			return event, nil
		}
	}
	return Event{}, errors.New("activation.intent_missing")
}

func (s *Store) all() ([]Event, error) {
	dir, err := s.root.Open(".")
	if err != nil {
		return nil, errors.New("activation.journal_unavailable")
	}
	entries, err := dir.ReadDir(-1)
	dir.Close()
	if err != nil {
		return nil, errors.New("activation.journal_unavailable")
	}
	sort.Slice(entries, func(i, j int) bool { return entries[i].Name() < entries[j].Name() })
	latest := map[string]Event{}
	for _, entry := range entries {
		if !strings.HasSuffix(entry.Name(), ".json") {
			continue
		}
		file, err := s.root.OpenFile(entry.Name(), os.O_RDONLY|unix.O_NOFOLLOW, 0)
		if err != nil {
			return nil, errors.New("activation.journal_unsafe")
		}
		info, statErr := file.Stat()
		data, readErr := io.ReadAll(io.LimitReader(file, 1024*1024+1))
		file.Close()
		if statErr != nil || !privateFile(info) || readErr != nil || len(data) > 1024*1024 {
			return nil, errors.New("activation.journal_unsafe")
		}
		var event Event
		decoder := json.NewDecoder(bytes.NewReader(data))
		decoder.DisallowUnknownFields()
		if decoder.Decode(&event) != nil {
			return nil, errors.New("activation.journal_invalid")
		}
		canonical, _ := json.Marshal(event)
		if !bytes.Equal(data, canonical) || event.Schema != "zeo.terminal-activation-event/v1" || event.Authority != "NONE" || !identifier.MatchString(event.Intent.ID) || entry.Name() != eventName(event) {
			return nil, errors.New("activation.journal_invalid")
		}
		previous, ok := latest[event.Intent.ID]
		if !ok {
			if event.Sequence != 0 || event.State != Intended || event.PreviousDigest != "" || event.Binding != (Binding{}) || event.Provider != (processidentity.Identity{}) || event.Verification != (seatprofile.Verification{}) || event.RecordedAt.IsZero() || !digestPattern.MatchString(event.Intent.SpecDigest) || !digestPattern.MatchString(event.Intent.ProfileDigest) || !releasePattern.MatchString(event.Intent.RuntimeReleaseSHA) || !digestPattern.MatchString(event.Intent.NonceHash) || event.Intent.Target == "" || event.Intent.WorkspaceIdentity == "" || !event.Intent.ExpiresAt.After(event.RecordedAt) || event.Intent.ExpiresAt.Sub(event.RecordedAt) > 5*time.Minute {
				return nil, errors.New("activation.journal_gap")
			}
		} else {
			before, _ := json.Marshal(previous)
			if event.Sequence != previous.Sequence+1 || event.Intent != previous.Intent || event.PreviousDigest != hash(before) || !allowed(previous.State, event.State) || event.RecordedAt.Before(previous.RecordedAt) {
				return nil, errors.New("activation.journal_gap")
			}
			if event.State == Cancelled && !canCancel(previous) {
				return nil, errors.New("activation.journal_cancellation_invalid")
			}
			if (event.State == ChildStarted && !validBinding(event.Binding)) || (event.State != ChildStarted && event.Binding != previous.Binding) {
				return nil, errors.New("activation.journal_binding_changed")
			}
			if event.State == ProviderStarted {
				expected := previous.Binding.Child
				expected.Executable = event.Provider.Executable
				if event.Provider.Executable == "" || event.Provider != expected {
					return nil, errors.New("activation.journal_provider_changed")
				}
			} else if event.Provider != previous.Provider {
				return nil, errors.New("activation.journal_provider_changed")
			}
			if event.State == Activated {
				if !validVerification(event.Verification, event.Intent.ProfileDigest, event.RecordedAt) {
					return nil, errors.New("activation.journal_verification_invalid")
				}
			} else if event.Verification != previous.Verification {
				return nil, errors.New("activation.journal_verification_changed")
			}
			if (event.State == Reserved || event.State == ChildStarted || event.State == Activated) && !event.Intent.ExpiresAt.After(event.RecordedAt) {
				return nil, errors.New("activation.journal_activation_expired")
			}
		}
		latest[event.Intent.ID] = event
	}
	out := make([]Event, 0, len(latest))
	for _, event := range latest {
		out = append(out, event)
	}
	return out, nil
}

func (s *Store) append(event Event) error {
	data, err := json.Marshal(event)
	if err != nil {
		return errors.New("activation.event_invalid")
	}
	return s.write(eventName(event), data)
}

func (s *Store) write(name string, data []byte) error {
	var random [16]byte
	if _, err := rand.Read(random[:]); err != nil {
		return errors.New("activation.temp_unavailable")
	}
	temp := ".pending-" + hex.EncodeToString(random[:])
	file, err := s.root.OpenFile(temp, os.O_CREATE|os.O_EXCL|os.O_WRONLY, 0o600)
	if err != nil {
		return errors.New("activation.write_failed")
	}
	defer s.root.Remove(temp)
	if _, err = file.Write(data); err == nil {
		err = s.hit("written")
	}
	if err == nil {
		err = file.Sync()
	}
	if err == nil {
		err = s.hit("synced")
	}
	closeErr := file.Close()
	if err != nil || closeErr != nil {
		return errors.New("activation.write_failed")
	}
	if err = s.root.Link(temp, name); err != nil {
		return errors.New("activation.commit_failed")
	}
	if err = s.hit("linked"); err != nil {
		return errors.New("activation.commit_ambiguous")
	}
	dir, err := s.root.Open(".")
	if err != nil {
		return errors.New("activation.commit_ambiguous")
	}
	err = dir.Sync()
	dir.Close()
	if err != nil || s.hit("directory_synced") != nil {
		return errors.New("activation.commit_ambiguous")
	}
	return nil
}

func (s *Store) hit(step string) error {
	if s.fault != nil {
		return s.fault(step)
	}
	return nil
}
func eventName(e Event) string { return fmt.Sprintf("%s-%08d.json", e.Intent.ID, e.Sequence) }
func hash(data []byte) string  { sum := sha256.Sum256(data); return hex.EncodeToString(sum[:]) }
func privateFile(info os.FileInfo) bool {
	if info == nil || !info.Mode().IsRegular() || info.Mode().Perm()&0o077 != 0 {
		return false
	}
	stat, ok := info.Sys().(*syscall.Stat_t)
	return ok && int(stat.Uid) == os.Getuid()
}
```

### Source: `internal/terminalactivation/store_test.go`

SHA-256: `42504a126570176df5fdad52b2c067c80020ac01183d674f5ed38cf58481744d`. Full file, 255 original lines.

```go
package terminalactivation

import (
	"errors"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
)

func fixture(t *testing.T) (*Store, Intent, string, Binding, time.Time) {
	t.Helper()
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	if err := os.Chmod(root, 0o700); err != nil {
		t.Fatal(err)
	}
	store, err := NewStore(root)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = store.Close() })
	nonce, hash, err := Nonce()
	if err != nil {
		t.Fatal(err)
	}
	now := time.Now().UTC()
	intent := Intent{ID: "launch-test", Target: "socket:session", WorkspaceIdentity: "repo-device-inode:worktree-device-inode", SpecDigest: strings.Repeat("a", 64), ProfileDigest: strings.Repeat("b", 64), RuntimeReleaseSHA: strings.Repeat("a", 40), NonceHash: hash, ExpiresAt: now.Add(time.Minute)}
	binding := Binding{Server: processidentity.Identity{PID: 100, UID: 501, ParentPID: 1, Birth: "boot:100", Executable: "/pinned/tmux"}, PaneID: "%0", Child: processidentity.Identity{PID: 101, UID: 501, ParentPID: 100, Birth: "boot:101", Executable: "/pinned/zeo"}}
	return store, intent, nonce, binding, now
}

func prepareChild(t *testing.T, s *Store, intent Intent, b Binding, now time.Time) {
	t.Helper()
	if _, err := s.Begin(intent, now); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Advance(intent.ID, Intended, Reserved, Binding{}, now); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Advance(intent.ID, Reserved, ChildStarted, b, now); err != nil {
		t.Fatal(err)
	}
}

func TestSingleUseRedemptionSurvivesReopen(t *testing.T) {
	s, intent, nonce, b, now := fixture(t)
	prepareChild(t, s, intent, b, now)
	event, err := s.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now))
	if err != nil || event.State != Activated || event.Authority != "NONE" {
		t.Fatalf("redemption: %+v %v", event, err)
	}
	reopened, err := NewStore(s.path)
	if err != nil {
		t.Fatal(err)
	}
	defer reopened.Close()
	if _, err := reopened.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now)); err == nil {
		t.Fatal("nonce replay after controller restart")
	}
	if _, err := reopened.Advance(intent.ID, Activated, ChildStarted, b, now); err == nil {
		t.Fatal("activated child was re-spawnable")
	}
	for _, entry := range mustEntries(t, s.path) {
		if strings.HasSuffix(entry.Name(), ".json") {
			data, err := os.ReadFile(filepath.Join(s.path, entry.Name()))
			if err != nil {
				t.Fatal(err)
			}
			if strings.Contains(string(data), nonce) {
				t.Fatal("raw nonce persisted")
			}
		}
	}
}

func TestWrongPeerBirthNonceProfileAndServerRefuse(t *testing.T) {
	for _, mode := range []string{"peer", "birth", "nonce", "profile", "server", "expired"} {
		t.Run(mode, func(t *testing.T) {
			s, intent, nonce, b, now := fixture(t)
			prepareChild(t, s, intent, b, now)
			peer := b.Child
			live := b
			profile := intent.ProfileDigest
			switch mode {
			case "peer":
				peer.PID++
			case "birth":
				peer.Birth += "-new"
			case "nonce":
				nonce = "wrong"
			case "profile":
				profile = strings.Repeat("c", 64)
			case "server":
				live.Server.Birth += "-new"
			case "expired":
				now = intent.ExpiresAt
			}
			if _, err := s.Redeem(intent.ID, nonce, profile, peer, live, now, proofFor(intent, now)); err == nil {
				t.Fatal("wrong activation accepted")
			}
			state, err := s.Status(intent.ID)
			if err != nil || state.State != ChildStarted {
				t.Fatalf("failed redemption mutated state: %+v %v", state, err)
			}
		})
	}
}

func TestConcurrentStoresCannotReserveSameTargetOrWorkspace(t *testing.T) {
	for _, collision := range []string{"target", "workspace"} {
		t.Run(collision, func(t *testing.T) {
			s, intent, _, _, now := fixture(t)
			other, err := NewStore(s.path)
			if err != nil {
				t.Fatal(err)
			}
			defer other.Close()
			second := intent
			second.ID = "launch-second"
			second.NonceHash = strings.Repeat("d", 64)
			if collision == "target" {
				second.WorkspaceIdentity = "other-workspace"
			} else {
				second.Target = "other-target"
			}
			var wg sync.WaitGroup
			results := make(chan error, 2)
			for n, store := range []*Store{s, other} {
				wg.Add(1)
				go func(n int, store *Store) {
					defer wg.Done()
					candidate := intent
					if n == 1 {
						candidate = second
					}
					_, err := store.Begin(candidate, now)
					results <- err
				}(n, store)
			}
			wg.Wait()
			close(results)
			success := 0
			for err := range results {
				if err == nil {
					success++
				}
			}
			if success != 1 {
				t.Fatalf("%d concurrent reservations succeeded", success)
			}
		})
	}
}

func TestActivationFaultBoundariesNeverAllowDuplicateRedemption(t *testing.T) {
	for _, point := range []string{"written", "synced", "linked", "directory_synced"} {
		t.Run(point, func(t *testing.T) {
			s, intent, nonce, b, now := fixture(t)
			prepareChild(t, s, intent, b, now)
			s.fault = func(step string) error {
				if step == point {
					return errors.New("simulated crash")
				}
				return nil
			}
			if _, err := s.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now)); err == nil {
				t.Fatal("fault not exercised")
			}
			reopened, err := NewStore(s.path)
			if err != nil {
				t.Fatal(err)
			}
			defer reopened.Close()
			state, err := reopened.Status(intent.ID)
			if err != nil {
				t.Fatal(err)
			}
			_, redeemErr := reopened.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now))
			if point == "written" || point == "synced" {
				if state.State != ChildStarted || redeemErr != nil {
					t.Fatalf("precommit failure lost exact prior state: %s %v", state.State, redeemErr)
				}
			} else {
				if state.State != Activated || redeemErr == nil {
					t.Fatalf("postcommit failure allowed replay: %s %v", state.State, redeemErr)
				}
			}
		})
	}
}

func TestUnresolvedCreationNeverReturnsToSpawnableState(t *testing.T) {
	s, intent, _, _, now := fixture(t)
	if _, err := s.Begin(intent, now); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Advance(intent.ID, Intended, Reserved, Binding{}, now); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Advance(intent.ID, Reserved, RecoveryRequired, Binding{}, now); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Advance(intent.ID, RecoveryRequired, Reserved, Binding{}, now); err == nil {
		t.Fatal("ambiguous child allowed automatic respawn")
	}
}

func TestMovedRootAndChangedJournalRefuse(t *testing.T) {
	s, intent, _, _, now := fixture(t)
	if _, err := s.Begin(intent, now); err != nil {
		t.Fatal(err)
	}
	name := eventName(Event{Intent: intent})
	if err := os.WriteFile(filepath.Join(s.path, name), []byte("{}"), 0o600); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Status(intent.ID); err == nil {
		t.Fatal("changed journal accepted")
	}
	moved := s.path + "-moved"
	if err := os.Rename(s.path, moved); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = os.RemoveAll(moved) })
	if err := os.Mkdir(s.path, 0o700); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Status(intent.ID); err == nil {
		t.Fatal("replacement root accepted")
	}
	if entries := mustEntries(t, s.path); len(entries) != 0 {
		t.Fatal("replacement root mutated")
	}
}

func mustEntries(t *testing.T, path string) []os.DirEntry {
	t.Helper()
	entries, err := os.ReadDir(path)
	if err != nil {
		t.Fatal(err)
	}
	return entries
}

func proofFor(intent Intent, now time.Time) seatprofile.Verification {
	return seatprofile.Verification{Schema: "zeo.seat-profile-verification/v1", ProfileDigest: intent.ProfileDigest, ProfileID: "fixture-profile", Seat: "review", Account: "fixture-account", AccountID: 42, API: "AUTHENTICATED", SSH: "AUTHENTICATED", Authority: "NONE", ObservedAt: now, ExpiresAt: now.Add(time.Minute)}
}
```

## Exact pending cancellation patch from current trunk PR 90

````diff
diff --git a/.release/terminal-pending-cancellation.md b/.release/terminal-pending-cancellation.md
new file mode 100644
index 0000000..7f4efb4
--- /dev/null
+++ b/.release/terminal-pending-cancellation.md
@@ -0,0 +1,7 @@
+# Cancel unactivated console launches durably
+
+kind: patch
+
+Add terminal cancel-pending to revoke a pending launch and release its target and
+workspace reservation for a fresh intent. Cancellation races atomically with
+activation, preserves the old ID and nonce, and never kills terminal resources.
diff --git a/cmd/zeo/terminal.go b/cmd/zeo/terminal.go
index 9dd6f95..3a96dde 100644
--- a/cmd/zeo/terminal.go
+++ b/cmd/zeo/terminal.go
@@ -11,25 +11,25 @@ import (
 	"strings"
 	"time"
 
 	"github.com/zeroemployeeorg/zero-employee/internal/terminal"
 )
 
 // terminalCommand inspects infrastructure and launches explicit operator consoles.
 // Console state never registers an actor or grants organizational authority.
 func terminalCommand(args []string) error {
 	if len(args) > 0 && args[0] == "prepare-console" {
 		return prepareConsole(args[1:])
 	}
-	if len(args) > 0 && (args[0] == "launch" || args[0] == "console-status" || args[0] == "child") {
+	if len(args) > 0 && (args[0] == "launch" || args[0] == "console-status" || args[0] == "cancel-pending" || args[0] == "child") {
 		return terminalConsoleCommand(args)
 	}
 	if len(args) > 0 && args[0] == "profile-check" {
 		return terminalProfileCheck(args[1:])
 	}
 	return runTerminalCommand(args, terminal.Inspector{
 		Runner: terminal.ExecRunner{}, Now: time.Now,
 	}, os.Stdout)
 }
 
 func runTerminalCommand(args []string, inspector terminal.Inspector, out io.Writer) error {
 	if len(args) == 0 {
diff --git a/cmd/zeo/terminal_console.go b/cmd/zeo/terminal_console.go
index 8e61aaf..305719d 100644
--- a/cmd/zeo/terminal_console.go
+++ b/cmd/zeo/terminal_console.go
@@ -29,24 +29,29 @@ func terminalConsoleCommand(args []string) error {
 	if err := flags.Parse(args[1:]); err != nil {
 		return err
 	}
 	if flags.NArg() != 0 || !filepath.IsAbs(*root) || filepath.Clean(*root) != *root {
 		return errors.New("terminal.explicit_runtime_root_required")
 	}
 	switch args[0] {
 	case "launch":
 		if *spec == "" || *id != "" {
 			return errors.New("terminal.launch_options_invalid")
 		}
 		return callActor(*root, "terminal.launch", service.TerminalRequest{SpecFile: *spec})
+	case "cancel-pending":
+		if *id == "" || *spec != "" {
+			return errors.New("terminal.cancel_options_invalid")
+		}
+		return callActor(*root, "terminal.cancel-pending", service.TerminalRequest{ID: *id})
 	case "console-status":
 		if *id == "" || *spec != "" {
 			return errors.New("terminal.status_options_invalid")
 		}
 		return callActor(*root, "terminal.status", service.TerminalRequest{ID: *id})
 	case "child":
 		if *id == "" || *spec != "" || strings.ContainsAny(*id, "/\\.\x00\r\n") {
 			return errors.New("terminal.child_options_invalid")
 		}
 		return terminalChild(*root, *id)
 	}
 	return errors.New("terminal.console_command_unknown")
diff --git a/docs/terminal-pending-cancellation-20260907.md b/docs/terminal-pending-cancellation-20260907.md
new file mode 100644
index 0000000..84d57a7
--- /dev/null
+++ b/docs/terminal-pending-cancellation-20260907.md
@@ -0,0 +1,43 @@
+# Cancel an unactivated console launch
+
+Created 2026-09-07. This operation recovers reservations from pending launches;
+full provider retirement and restoration remain separate lifecycle operations.
+
+```
+zeo terminal cancel-pending --runtime-root /absolute/private/runtime --id launch-id
+```
+
+The authenticated runtime-owner API accepts only the recorded ID. It appends
+CANCELLED under the same journal lock as activation redemption. Eligible states
+are INTENDED, TARGET_RESERVED, CHILD_STARTED, or RECOVERY_REQUIRED with no prior
+activation verification or provider evidence. Expiry does not prevent cancellation.
+If activation won first, cancellation refuses. Activated, provider-started and
+stopped histories retain their reservations. Generic Advance cannot bypass these
+checks, and journal replay validates the same invariants.
+
+A successful cancellation permanently revokes the old intent and nonce. Repeating
+it returns the same receipt without appending another event. A new ID, immutable
+specification and fresh nonce may reuse the target/workspace claim. Reusing the old
+ID returns its cancelled state; it never restarts. Reusing the old nonce is refused.
+The cancelled spec and journal remain on disk as evidence.
+
+No process observation is interpreted as proof of death. Cancellation neither
+signals nor deletes any process, pane, session, worktree or organizational binding.
+It revokes pending launch permission; it does not prove physical target vacancy.
+An old in-flight tmux creation can still finish, but the cancelled intent cannot
+advance or redeem. If a target remains occupied, normal new-session refusal
+preserves it. Use a fresh launch only after the target is actually available;
+never respawn or kill a pane to make the cancellation receipt look successful.
+
+A lost reply is reconciled by repeating cancel-pending or reading the journal.
+Before durable linking, a write failure leaves the old reservation. After linking,
+the complete cancellation is visible; replay accepts the event and old activation
+remains refused. These are process-interruption tests, not a universal power-loss
+or storage-hardware claim.
+
+This retains the existing same-UID private-socket operator boundary and grants no
+organizational/effect authority. It is not a per-seat authorization mechanism.
+No production actor is terminated by this command. Older binaries do not recognize
+CANCELLED and fail closed when reading such a journal; mixed-version execution or
+rollback requires the existing controlled-cutover gate. Development and canaries
+use isolated journals; no production journal is migrated here.
diff --git a/internal/service/terminal.go b/internal/service/terminal.go
index 0ad784f..3f1447f 100644
--- a/internal/service/terminal.go
+++ b/internal/service/terminal.go
@@ -66,24 +66,35 @@ func (c *Coordinator) handleTerminal(ctx context.Context, request RequestEnvelop
 		}
 		result, err = c.launchConsole(ctx, store, params.SpecFile)
 	case "terminal.challenge":
 		if params.ID == "" || params.Nonce != "" || params.SpecFile != "" {
 			return refuse("terminal.request_invalid")
 		}
 		result, err = c.consoleChallenge(store, params.ID, ctx.Value(terminalPeerKey{}).(processidentity.Identity))
 	case "terminal.activate":
 		if params.ID == "" || params.Nonce == "" || params.SpecFile != "" {
 			return refuse("terminal.request_invalid")
 		}
 		result, err = c.activateConsole(ctx, store, params, ctx.Value(terminalPeerKey{}).(processidentity.Identity))
+	case "terminal.cancel-pending":
+		if params.ID == "" || params.Nonce != "" || params.SpecFile != "" {
+			return refuse("terminal.request_invalid")
+		}
+		result, err = store.CancelPending(params.ID, time.Now().UTC())
+		if err == nil {
+			c.terminalNonceMu.Lock()
+			delete(c.terminalNonces, params.ID)
+			delete(c.terminalProofs, params.ID)
+			c.terminalNonceMu.Unlock()
+		}
 	case "terminal.status":
 		if params.ID == "" || params.Nonce != "" || params.SpecFile != "" {
 			return refuse("terminal.request_invalid")
 		}
 		result, err = c.consoleStatus(ctx, store, params.ID)
 	default:
 		return refuse("terminal.method_unknown")
 	}
 	if err != nil {
 		// Terminal functions return fixed diagnostic codes. Never forward raw
 		// provider, filesystem, decoder or subprocess errors onto this socket.
 		code := err.Error()
@@ -321,24 +332,28 @@ func (c *Coordinator) consoleStatus(ctx context.Context, store *terminalactivati
 	if event.State == terminalactivation.Activated {
 		live, observeErr := consoleBinding(ctx, spec, filepath.Join(c.RuntimeRoot, "terminal.sock"), event.Binding.PaneID)
 		expected := event.Binding.Child
 		expected.Executable = spec.Provider.Path
 		if observeErr == nil && live.Server == event.Binding.Server && live.Child == expected && seatprofile.ValidateExecutable(spec.Provider) == nil {
 			event, err = store.RecordProvider(id, spec.Provider.Path, live.Child, time.Now().UTC())
 			if err != nil {
 				return TerminalStatus{}, err
 			}
 		}
 	}
 	status := TerminalStatus{ID: id, State: event.State, Process: "UNVERIFIED", Credential: "STALE", Authority: "NONE", Socket: filepath.Join(c.RuntimeRoot, "terminal.sock"), Session: spec.Session}
+	if event.State == terminalactivation.Cancelled {
+		status.Process = "NOT_ACTIVATED"
+		status.Credential = "NOT_ACTIVATED"
+	}
 	if event.Verification.ExpiresAt.After(time.Now().UTC()) {
 		profile, err := seatprofile.Load(spec.ProfileFile)
 		if err == nil && profile.Digest == event.Intent.ProfileDigest {
 			status.Credential = "LAUNCH_VERIFIED"
 		} else {
 			status.Credential = "PROFILE_CHANGED"
 		}
 	}
 	if event.State == terminalactivation.ProviderStarted {
 		live, err := consoleBinding(ctx, spec, status.Socket, event.Binding.PaneID)
 		if err == nil && live.Server == event.Binding.Server && live.Child == event.Provider && live.PaneID == event.Binding.PaneID {
 			status.Process = "VERIFIED_RUNNING"
diff --git a/internal/service/terminal_cancel_test.go b/internal/service/terminal_cancel_test.go
new file mode 100644
index 0000000..3dac311
--- /dev/null
+++ b/internal/service/terminal_cancel_test.go
@@ -0,0 +1,97 @@
+package service
+
+import (
+	"context"
+	"encoding/json"
+	"os"
+	"path/filepath"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
+)
+
+func TestCancelPendingOverAuthenticatedSocket(t *testing.T) {
+	root, err := os.MkdirTemp("/tmp", "zeo-cancel-")
+	if err != nil {
+		t.Fatal(err)
+	}
+	defer os.RemoveAll(root)
+	root, err = filepath.EvalSymlinks(root)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := os.Chmod(root, 0700); err != nil {
+		t.Fatal(err)
+	}
+	path := filepath.Join(root, "terminal-activation")
+	if err := os.Mkdir(path, 0700); err != nil {
+		t.Fatal(err)
+	}
+	store, err := terminalactivation.NewStore(path)
+	if err != nil {
+		t.Fatal(err)
+	}
+	defer store.Close()
+	nonce, hash, err := terminalactivation.Nonce()
+	if err != nil {
+		t.Fatal(err)
+	}
+	now := time.Now().UTC()
+	intent := terminalactivation.Intent{ID: "pending", Target: "fixture-target", WorkspaceIdentity: "fixture-workspace", SpecDigest: strings.Repeat("a", 64), ProfileDigest: strings.Repeat("b", 64), RuntimeReleaseSHA: strings.Repeat("c", 40), NonceHash: hash, ExpiresAt: now.Add(time.Minute)}
+	if _, err := store.Begin(intent, now); err != nil {
+		t.Fatal(err)
+	}
+	peer, err := processidentity.Observe(os.Getpid())
+	if err != nil {
+		t.Fatal(err)
+	}
+	c := &Coordinator{RuntimeRoot: root, terminalNonces: map[string]string{intent.ID: nonce}, terminalProofs: map[string]seatprofile.Verification{intent.ID: {ProfileDigest: intent.ProfileDigest}}}
+	payload, _ := json.Marshal(TerminalRequest{ID: intent.ID})
+	request := RequestEnvelope{APIVersion: APIVersion, Method: "terminal.cancel-pending", Params: payload}
+	if response := c.handleTerminal(context.Background(), request); response.Error == nil || response.Error.Code != "terminal.authenticated_peer_required" {
+		t.Fatal("missing peer accepted")
+	}
+	bad := request
+	bad.Params = []byte(`{"id":"pending","nonce":"unexpected"}`)
+	if response := c.handleTerminal(context.WithValue(context.Background(), terminalPeerKey{}, peer), bad); response.Error == nil {
+		t.Fatal("unexpected cancellation parameters accepted")
+	}
+	api := NewAPIServer(root, c.handle)
+	if err := api.Listen(); err != nil {
+		t.Fatal(err)
+	}
+	ctx, cancel := context.WithCancel(context.Background())
+	done := make(chan error, 1)
+	go func() { done <- api.Serve(ctx) }()
+	defer func() { cancel(); api.Close(); <-done }()
+	for n := 0; n < 2; n++ {
+		response, err := Call(ctx, api.SocketPath(), request)
+		if err != nil || response.Error != nil {
+			t.Fatalf("cancel socket: %v %+v", err, response.Error)
+		}
+		data, _ := json.Marshal(response.Result)
+		var event terminalactivation.Event
+		if json.Unmarshal(data, &event) != nil || event.State != terminalactivation.Cancelled || event.Authority != "NONE" || event.Sequence != 1 {
+			t.Fatal("wrong cancellation receipt")
+		}
+	}
+	c.terminalNonceMu.Lock()
+	retained := len(c.terminalNonces) != 0 || len(c.terminalProofs) != 0
+	c.terminalNonceMu.Unlock()
+	if retained {
+		t.Fatal("pending secret/proof cache retained")
+	}
+	if processidentity.Verify(peer) != nil {
+		t.Fatal("cancellation changed caller process")
+	}
+	next := intent
+	next.ID = "fresh"
+	_, next.NonceHash, _ = terminalactivation.Nonce()
+	if _, err := store.Begin(next, now.Add(time.Second)); err != nil {
+		t.Fatal("API cancellation did not free pending reservation")
+	}
+}
diff --git a/internal/service/terminal_live_test.go b/internal/service/terminal_live_test.go
index f689ed0..d2675e9 100644
--- a/internal/service/terminal_live_test.go
+++ b/internal/service/terminal_live_test.go
@@ -1,20 +1,21 @@
 package service
 
 import (
 	"bufio"
 	"context"
 	"crypto/sha256"
 	"encoding/hex"
 	"encoding/json"
+	"errors"
 	"fmt"
 	"os"
 	"os/exec"
 	"path/filepath"
 	"strings"
 	"syscall"
 	"testing"
 	"time"
 
 	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
 	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
@@ -141,25 +142,59 @@ func TestLiveConsoleLaunchAndCoordinatorCrash(t *testing.T) {
 	call := func(method string, params TerminalRequest) ResponseEnvelope {
 		t.Helper()
 		data, _ := json.Marshal(params)
 		response, err := Call(ctx, filepath.Join(root, "service", "zeo.sock"), RequestEnvelope{APIVersion: APIVersion, Method: method, Params: data})
 		if err != nil {
 			t.Fatal("canary RPC transport failed", err)
 		}
 		if response.Error != nil {
 			t.Fatalf("canary %s refused: %s", method, response.Error.Code)
 		}
 		return response
 	}
+	// Seed an unactivated predecessor on the same exact target/workspace. The
+	// real CLI must cancel it before a fresh launch can acquire that reservation.
+	activationDir := filepath.Join(root, "terminal-activation")
+	if err := os.Mkdir(activationDir, 0700); err != nil && !errors.Is(err, os.ErrExist) {
+		t.Fatal(err)
+	}
+	pending, err := terminalactivation.NewStore(activationDir)
+	if err != nil {
+		t.Fatal(err)
+	}
+	_, nonceHash, err := terminalactivation.Nonce()
+	if err != nil {
+		pending.Close()
+		t.Fatal(err)
+	}
+	digest := sha256.Sum256(data)
+	prior := terminalactivation.Intent{ID: "cancelled-predecessor", Target: filepath.Join(root, "terminal.sock") + ":" + spec.Session, WorkspaceIdentity: spec.Workspace.ReservationKey(), SpecDigest: hex.EncodeToString(digest[:]), ProfileDigest: spec.ProfileDigest, RuntimeReleaseSHA: expectedSHA, NonceHash: nonceHash, ExpiresAt: time.Now().UTC().Add(time.Minute)}
+	if _, err := pending.Begin(prior, time.Now().UTC()); err != nil {
+		pending.Close()
+		t.Fatal(err)
+	}
+	for n := 0; n < 2; n++ {
+		command := exec.Command(binary, "terminal", "cancel-pending", "--runtime-root", root, "--id", prior.ID)
+		if _, err := command.Output(); err != nil {
+			pending.Close()
+			t.Fatal("real pending cancellation failed")
+		}
+	}
+	cancelled, cancelErr := pending.Status(prior.ID)
+	pending.Close()
+	if cancelErr != nil || cancelled.State != terminalactivation.Cancelled || cancelled.Sequence != 1 {
+		t.Fatal("pending cancellation was not durable and idempotent")
+	}
 	call("terminal.launch", TerminalRequest{SpecFile: specFile})
+	t.Log("CANARY_PENDING_CANCELLATION fresh_launch_reused_reservation=true")
 	// Every destructive cleanup below is confined to this recorded canary server.
 	journal, err := terminalactivation.NewStore(filepath.Join(root, "terminal-activation"))
 	if err != nil {
 		t.Fatal(err)
 	}
 	defer journal.Close()
 	recorded, err := journal.Status(spec.ID)
 	if err != nil {
 		t.Fatal(err)
 	}
 	if recorded.State != terminalactivation.ChildStarted && recorded.State != terminalactivation.Activated && recorded.State != terminalactivation.ProviderStarted {
 		t.Fatalf("unexpected launch state %s", recorded.State)
@@ -349,24 +384,33 @@ func TestLiveConsoleLaunchAndCoordinatorCrash(t *testing.T) {
 			}
 			for _, hash := range hashes {
 				if hash == before.Intent.NonceHash {
 					t.Fatal("provider inherited nonce")
 				}
 			}
 			foundHashes = true
 		}
 	}
 	if !foundHashes {
 		t.Fatal("missing provider input hash evidence")
 	}
+	refusedCancel := exec.Command(binary, "terminal", "cancel-pending", "--runtime-root", root, "--id", spec.ID)
+	if err := refusedCancel.Run(); err == nil {
+		t.Fatal("cancellation accepted an active provider")
+	}
+	unchanged, cancelErr := journal.Status(spec.ID)
+	if cancelErr != nil || unchanged != before || processidentity.Verify(before.Provider) != nil {
+		t.Fatal("refused cancellation changed live provider")
+	}
+	t.Log("CANARY_ACTIVE_CANCELLATION refused_and_provider_preserved=true")
 	t.Log("CANARY_NONCE_INPUT_HASH_COMPARISON absent=true")
 	stopProcess(t, coordinator, syscall.SIGKILL)
 	coordinator = nil
 	if processidentity.Verify(before.Provider) != nil {
 		t.Fatal("provider died with coordinator")
 	}
 	coordinator = startCoordinator(t, binary, root)
 	if got := status(); got.Process != "VERIFIED_RUNNING" {
 		t.Fatalf("restart lost exact provider: %+v", got)
 	}
 	call("terminal.launch", TerminalRequest{SpecFile: specFile})
 	after, err := journal.Status(spec.ID)
diff --git a/internal/terminalactivation/cancel.go b/internal/terminalactivation/cancel.go
new file mode 100644
index 0000000..34d93f1
--- /dev/null
+++ b/internal/terminalactivation/cancel.go
@@ -0,0 +1,37 @@
+package terminalactivation
+
+import (
+	"errors"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+func canCancel(event Event) bool {
+	return allowed(event.State, Cancelled) && event.Verification == (seatprofile.Verification{}) && event.Provider == (processidentity.Identity{})
+}
+
+// CancelPending revokes an unredeemed launch under the same lock as Redeem.
+// It neither observes nor terminates a process. A cancelled launch can never
+// activate, even if its child is alive or an in-flight tmux creation completes.
+// Its old ID and nonce remain reserved permanently; only target/workspace are
+// reusable by a fresh intent. This does not establish physical target vacancy.
+func (s *Store) CancelPending(id string, now time.Time) (Event, error) {
+	unlock, err := s.lock()
+	if err != nil {
+		return Event{}, err
+	}
+	defer unlock()
+	current, err := s.current(id)
+	if err != nil {
+		return Event{}, err
+	}
+	if current.State == Cancelled {
+		return current, nil
+	}
+	if now.IsZero() || now.Before(current.RecordedAt) || !canCancel(current) {
+		return Event{}, errors.New("activation.cancellation_refused")
+	}
+	return s.next(current, Cancelled, current.Binding, now)
+}
diff --git a/internal/terminalactivation/cancel_test.go b/internal/terminalactivation/cancel_test.go
new file mode 100644
index 0000000..1eaf333
--- /dev/null
+++ b/internal/terminalactivation/cancel_test.go
@@ -0,0 +1,211 @@
+package terminalactivation
+
+import (
+	"errors"
+	"sync"
+	"testing"
+	"time"
+)
+
+func TestCancelPendingReleasesOnlyFreshTargetAndWorkspaceClaims(t *testing.T) {
+	for _, state := range []State{Intended, Reserved, ChildStarted, RecoveryRequired} {
+		t.Run(string(state), func(t *testing.T) {
+			s, intent, nonce, b, now := fixture(t)
+			if _, err := s.Begin(intent, now); err != nil {
+				t.Fatal(err)
+			}
+			if state != Intended {
+				if _, err := s.Advance(intent.ID, Intended, Reserved, Binding{}, now); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if state == ChildStarted || state == RecoveryRequired {
+				if _, err := s.Advance(intent.ID, Reserved, ChildStarted, b, now); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if state == RecoveryRequired {
+				if _, err := s.Advance(intent.ID, ChildStarted, RecoveryRequired, b, now); err != nil {
+					t.Fatal(err)
+				}
+			}
+			at := intent.ExpiresAt.Add(time.Second)
+			event, err := s.CancelPending(intent.ID, at)
+			if err != nil || event.State != Cancelled || event.Authority != "NONE" {
+				t.Fatalf("cancel failed: %v %v", event.State, err)
+			}
+			reopened, err := NewStore(s.path)
+			if err != nil {
+				t.Fatal(err)
+			}
+			defer reopened.Close()
+			again, err := reopened.CancelPending(intent.ID, at.Add(time.Second))
+			if err != nil || again != event {
+				t.Fatal("cancel replay appended or changed receipt")
+			}
+			if _, err := reopened.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now)); err == nil {
+				t.Fatal("cancelled nonce redeemed")
+			}
+			if _, err := reopened.Advance(intent.ID, Cancelled, Reserved, Binding{}, at); err == nil {
+				t.Fatal("cancelled intent became spawnable")
+			}
+			old, err := reopened.Begin(intent, now)
+			if err != nil || old.State != Cancelled {
+				t.Fatal("old intent not permanently cancelled")
+			}
+			next := intent
+			next.ID = "launch-next"
+			next.ExpiresAt = at.Add(time.Minute)
+			if _, err := reopened.Begin(next, at); err == nil {
+				t.Fatal("old nonce reused")
+			}
+			_, next.NonceHash, err = Nonce()
+			if err != nil {
+				t.Fatal(err)
+			}
+			if _, err := reopened.Begin(next, at); err != nil {
+				t.Fatalf("fresh target/workspace reuse refused: %v", err)
+			}
+		})
+	}
+}
+
+func TestCancelCannotBypassOrUndoActivation(t *testing.T) {
+	for _, state := range []State{Activated, RecoveryRequired, Stopped} {
+		t.Run(string(state), func(t *testing.T) {
+			s, intent, nonce, b, now := fixture(t)
+			prepareChild(t, s, intent, b, now)
+			if _, err := s.Advance(intent.ID, ChildStarted, Cancelled, b, now); err == nil {
+				t.Fatal("generic transition bypassed cancellation method")
+			}
+			if _, err := s.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now)); err != nil {
+				t.Fatal(err)
+			}
+			if state != Activated {
+				if _, err := s.Advance(intent.ID, Activated, RecoveryRequired, b, now); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if state == Stopped {
+				if _, err := s.Advance(intent.ID, RecoveryRequired, Stopped, b, now); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if _, err := s.CancelPending(intent.ID, now.Add(time.Second)); err == nil {
+				t.Fatal("activated history cancelled")
+			}
+			current, err := s.Status(intent.ID)
+			if err != nil || current.State != state {
+				t.Fatal("refusal changed state")
+			}
+			next := intent
+			next.ID = "launch-next"
+			_, next.NonceHash, _ = Nonce()
+			if _, err := s.Begin(next, now); err == nil {
+				t.Fatal("post-activation reservation released")
+			}
+		})
+	}
+}
+
+func TestCancelAndRedeemHaveExactlyOneWinner(t *testing.T) {
+	for n := 0; n < 32; n++ {
+		s, intent, nonce, b, now := fixture(t)
+		prepareChild(t, s, intent, b, now)
+		other, err := NewStore(s.path)
+		if err != nil {
+			t.Fatal(err)
+		}
+		start := make(chan struct{})
+		results := make(chan error, 2)
+		var wg sync.WaitGroup
+		wg.Add(2)
+		go func() { defer wg.Done(); <-start; _, err := s.CancelPending(intent.ID, now); results <- err }()
+		go func() {
+			defer wg.Done()
+			<-start
+			_, err := other.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now))
+			results <- err
+		}()
+		close(start)
+		wg.Wait()
+		close(results)
+		other.Close()
+		wins := 0
+		for err := range results {
+			if err == nil {
+				wins++
+			}
+		}
+		current, err := s.Status(intent.ID)
+		if wins != 1 || err != nil || current.State != Cancelled && current.State != Activated {
+			t.Fatalf("race winners=%d state=%s err=%v", wins, current.State, err)
+		}
+	}
+}
+
+func TestCancelFaultsReconcileWithoutLosingTheReservationFence(t *testing.T) {
+	for _, point := range []string{"written", "synced", "linked", "directory_synced"} {
+		t.Run(point, func(t *testing.T) {
+			s, intent, nonce, b, now := fixture(t)
+			prepareChild(t, s, intent, b, now)
+			s.fault = func(step string) error {
+				if step == point {
+					return errors.New("simulated interruption")
+				}
+				return nil
+			}
+			if _, err := s.CancelPending(intent.ID, now); err == nil {
+				t.Fatal("fault not exercised")
+			}
+			reopened, err := NewStore(s.path)
+			if err != nil {
+				t.Fatal(err)
+			}
+			defer reopened.Close()
+			state, err := reopened.Status(intent.ID)
+			if err != nil {
+				t.Fatal(err)
+			}
+			next := intent
+			next.ID = "launch-next"
+			_, next.NonceHash, _ = Nonce()
+			_, beginErr := reopened.Begin(next, now)
+			if point == "written" || point == "synced" {
+				if state.State != ChildStarted || beginErr == nil {
+					t.Fatal("precommit interruption released reservation")
+				}
+			} else {
+				if state.State != Cancelled || beginErr != nil {
+					t.Fatal("committed cancellation not reconciled")
+				}
+				if _, err := reopened.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now)); err == nil {
+					t.Fatal("committed cancellation redeemed")
+				}
+			}
+			if _, err := reopened.CancelPending(intent.ID, now); err != nil {
+				t.Fatal(err)
+			}
+		})
+	}
+}
+
+// Keep expiry and timestamp guards satisfied so only cancellation can refuse
+// this live, otherwise-valid nonce. A state-fence mutant must fail this test.
+func TestCancelledUnexpiredNonceAndLateStartRemainRevoked(t *testing.T) {
+	s, intent, nonce, b, now := fixture(t)
+	prepareChild(t, s, intent, b, now)
+	if _, err := s.CancelPending(intent.ID, now); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now)); err == nil {
+		t.Fatal("unexpired cancelled nonce redeemed")
+	}
+	if _, err := s.Advance(intent.ID, Reserved, ChildStarted, b, now); err == nil {
+		t.Fatal("late launcher advanced cancelled intent")
+	}
+	state, err := s.Status(intent.ID)
+	if err != nil || state.State != Cancelled {
+		t.Fatal("cancelled state changed")
+	}
+}
diff --git a/internal/terminalactivation/store.go b/internal/terminalactivation/store.go
index efd53b4..5c0f133 100644
--- a/internal/terminalactivation/store.go
+++ b/internal/terminalactivation/store.go
@@ -26,24 +26,25 @@ import (
 )
 
 type State string
 
 const (
 	Intended         State = "INTENDED"
 	Reserved         State = "TARGET_RESERVED"
 	ChildStarted     State = "CHILD_STARTED"
 	Activated        State = "ACTIVATED"
 	ProviderStarted  State = "PROVIDER_STARTED"
 	RecoveryRequired State = "RECOVERY_REQUIRED"
 	Stopped          State = "STOPPED"
+	Cancelled        State = "CANCELLED"
 )
 
 var identifier = regexp.MustCompile(`^[a-z][a-z0-9_-]{0,95}$`)
 var digestPattern = regexp.MustCompile(`^[0-9a-f]{64}$`)
 var paneIdentifier = regexp.MustCompile(`^%[0-9]+$`)
 var releasePattern = regexp.MustCompile(`^[0-9a-f]{40}$`)
 
 type Intent struct {
 	ID                string    `json:"id"`
 	Target            string    `json:"target"`
 	WorkspaceIdentity string    `json:"workspace_identity"`
 	SpecDigest        string    `json:"spec_digest"`
@@ -151,25 +152,25 @@ func (s *Store) Begin(intent Intent, now time.Time) (Event, error) {
 	defer unlock()
 	latest, err := s.all()
 	if err != nil {
 		return Event{}, err
 	}
 	for _, existing := range latest {
 		if existing.Intent.ID == intent.ID {
 			if existing.Intent != intent {
 				return Event{}, errors.New("activation.intent_conflict")
 			}
 			return existing, nil
 		}
-		if existing.Intent.Target == intent.Target || existing.Intent.WorkspaceIdentity == intent.WorkspaceIdentity || existing.Intent.NonceHash == intent.NonceHash {
+		if existing.Intent.NonceHash == intent.NonceHash || existing.State != Cancelled && (existing.Intent.Target == intent.Target || existing.Intent.WorkspaceIdentity == intent.WorkspaceIdentity) {
 			return Event{}, errors.New("activation.target_or_workspace_reserved")
 		}
 	}
 	event := Event{Schema: "zeo.terminal-activation-event/v1", Intent: intent, State: Intended, RecordedAt: now.UTC(), Authority: "NONE"}
 	return event, s.append(event)
 }
 
 func (s *Store) Status(id string) (Event, error) {
 	unlock, err := s.lock()
 	if err != nil {
 		return Event{}, err
 	}
@@ -178,25 +179,25 @@ func (s *Store) Status(id string) (Event, error) {
 }
 
 func (s *Store) Advance(id string, expected, next State, binding Binding, now time.Time) (Event, error) {
 	unlock, err := s.lock()
 	if err != nil {
 		return Event{}, err
 	}
 	defer unlock()
 	current, err := s.current(id)
 	if err != nil {
 		return Event{}, err
 	}
-	if current.State != expected || !allowed(expected, next) || next == Activated || next == ProviderStarted || now.Before(current.RecordedAt) {
+	if current.State != expected || !allowed(expected, next) || next == Activated || next == ProviderStarted || next == Cancelled || now.Before(current.RecordedAt) {
 		return Event{}, errors.New("activation.transition_refused")
 	}
 	if (next == Reserved || next == ChildStarted || next == ProviderStarted) && !current.Intent.ExpiresAt.After(now) {
 		return Event{}, errors.New("activation.intent_expired")
 	}
 	if next == ChildStarted {
 		if !validBinding(binding) {
 			return Event{}, errors.New("activation.child_binding_invalid")
 		}
 	} else if binding != current.Binding {
 		return Event{}, errors.New("activation.binding_changed")
 	}
@@ -250,26 +251,29 @@ func (s *Store) RecordProvider(id, expectedExecutable string, observed processid
 	}
 	data, _ := json.Marshal(current)
 	event := current
 	event.Sequence++
 	event.PreviousDigest = hash(data)
 	event.State = ProviderStarted
 	event.Provider = observed
 	event.RecordedAt = now.UTC()
 	return event, s.append(event)
 }
 
 func allowed(from, to State) bool {
+	if to == Cancelled {
+		return from == Intended || from == Reserved || from == ChildStarted || from == RecoveryRequired
+	}
 	if to == RecoveryRequired {
-		return from != Stopped && from != RecoveryRequired
+		return from != Stopped && from != RecoveryRequired && from != Cancelled
 	}
 	return (from == Intended && to == Reserved) || (from == Reserved && to == ChildStarted) || (from == ChildStarted && to == Activated) || (from == Activated && to == ProviderStarted) || ((from == ProviderStarted || from == RecoveryRequired) && to == Stopped)
 }
 
 func validBinding(b Binding) bool {
 	return b.Server.PID > 0 && b.Server.Birth != "" && b.Server.Executable != "" && b.Child.PID > 0 && b.Child.PID != b.Server.PID && b.Child.Birth != "" && b.Child.Executable != "" && b.Server.UID == b.Child.UID && b.Child.ParentPID == b.Server.PID && paneIdentifier.MatchString(b.PaneID)
 }
 
 func validVerification(proof seatprofile.Verification, profileDigest string, now time.Time) bool {
 	return proof.Schema == "zeo.seat-profile-verification/v1" && proof.ProfileDigest == profileDigest && proof.ProfileID != "" && proof.Seat != "" && proof.Account != "" && proof.AccountID > 0 && proof.API == "AUTHENTICATED" && proof.SSH == "AUTHENTICATED" && proof.Authority == "NONE" && !proof.ObservedAt.IsZero() && !proof.ObservedAt.After(now) && proof.ExpiresAt.After(now) && proof.ExpiresAt.Sub(proof.ObservedAt) <= 5*time.Minute
 }
 
@@ -366,24 +370,27 @@ func (s *Store) all() ([]Event, error) {
 			return nil, errors.New("activation.journal_invalid")
 		}
 		previous, ok := latest[event.Intent.ID]
 		if !ok {
 			if event.Sequence != 0 || event.State != Intended || event.PreviousDigest != "" || event.Binding != (Binding{}) || event.Provider != (processidentity.Identity{}) || event.Verification != (seatprofile.Verification{}) || event.RecordedAt.IsZero() || !digestPattern.MatchString(event.Intent.SpecDigest) || !digestPattern.MatchString(event.Intent.ProfileDigest) || !releasePattern.MatchString(event.Intent.RuntimeReleaseSHA) || !digestPattern.MatchString(event.Intent.NonceHash) || event.Intent.Target == "" || event.Intent.WorkspaceIdentity == "" || !event.Intent.ExpiresAt.After(event.RecordedAt) || event.Intent.ExpiresAt.Sub(event.RecordedAt) > 5*time.Minute {
 				return nil, errors.New("activation.journal_gap")
 			}
 		} else {
 			before, _ := json.Marshal(previous)
 			if event.Sequence != previous.Sequence+1 || event.Intent != previous.Intent || event.PreviousDigest != hash(before) || !allowed(previous.State, event.State) || event.RecordedAt.Before(previous.RecordedAt) {
 				return nil, errors.New("activation.journal_gap")
 			}
+			if event.State == Cancelled && !canCancel(previous) {
+				return nil, errors.New("activation.journal_cancellation_invalid")
+			}
 			if (event.State == ChildStarted && !validBinding(event.Binding)) || (event.State != ChildStarted && event.Binding != previous.Binding) {
 				return nil, errors.New("activation.journal_binding_changed")
 			}
 			if event.State == ProviderStarted {
 				expected := previous.Binding.Child
 				expected.Executable = event.Provider.Executable
 				if event.Provider.Executable == "" || event.Provider != expected {
 					return nil, errors.New("activation.journal_provider_changed")
 				}
 			} else if event.Provider != previous.Provider {
 				return nil, errors.New("activation.journal_provider_changed")
 			}
````

## Actual evidence: pending-cancel-focused-v2.log

Original SHA-256: `bb7871f8f5a6a34c741c1d8e182e70cc5cca5a3f2d7e2f825d89c1cbb66b2b34`. ANSI escapes removed only.

```text
=== RUN   TestCancelPendingReleasesOnlyFreshTargetAndWorkspaceClaims
=== RUN   TestCancelPendingReleasesOnlyFreshTargetAndWorkspaceClaims/INTENDED
=== RUN   TestCancelPendingReleasesOnlyFreshTargetAndWorkspaceClaims/TARGET_RESERVED
=== RUN   TestCancelPendingReleasesOnlyFreshTargetAndWorkspaceClaims/CHILD_STARTED
=== RUN   TestCancelPendingReleasesOnlyFreshTargetAndWorkspaceClaims/RECOVERY_REQUIRED
--- PASS: TestCancelPendingReleasesOnlyFreshTargetAndWorkspaceClaims (0.24s)
    --- PASS: TestCancelPendingReleasesOnlyFreshTargetAndWorkspaceClaims/INTENDED (0.08s)
    --- PASS: TestCancelPendingReleasesOnlyFreshTargetAndWorkspaceClaims/TARGET_RESERVED (0.04s)
    --- PASS: TestCancelPendingReleasesOnlyFreshTargetAndWorkspaceClaims/CHILD_STARTED (0.06s)
    --- PASS: TestCancelPendingReleasesOnlyFreshTargetAndWorkspaceClaims/RECOVERY_REQUIRED (0.07s)
=== RUN   TestCancelCannotBypassOrUndoActivation
=== RUN   TestCancelCannotBypassOrUndoActivation/ACTIVATED
=== RUN   TestCancelCannotBypassOrUndoActivation/RECOVERY_REQUIRED
=== RUN   TestCancelCannotBypassOrUndoActivation/STOPPED
--- PASS: TestCancelCannotBypassOrUndoActivation (0.19s)
    --- PASS: TestCancelCannotBypassOrUndoActivation/ACTIVATED (0.04s)
    --- PASS: TestCancelCannotBypassOrUndoActivation/RECOVERY_REQUIRED (0.06s)
    --- PASS: TestCancelCannotBypassOrUndoActivation/STOPPED (0.09s)
=== RUN   TestCancelAndRedeemHaveExactlyOneWinner
--- PASS: TestCancelAndRedeemHaveExactlyOneWinner (1.32s)
=== RUN   TestCancelFaultsReconcileWithoutLosingTheReservationFence
=== RUN   TestCancelFaultsReconcileWithoutLosingTheReservationFence/written
=== RUN   TestCancelFaultsReconcileWithoutLosingTheReservationFence/synced
=== RUN   TestCancelFaultsReconcileWithoutLosingTheReservationFence/linked
=== RUN   TestCancelFaultsReconcileWithoutLosingTheReservationFence/directory_synced
--- PASS: TestCancelFaultsReconcileWithoutLosingTheReservationFence (0.19s)
    --- PASS: TestCancelFaultsReconcileWithoutLosingTheReservationFence/written (0.04s)
    --- PASS: TestCancelFaultsReconcileWithoutLosingTheReservationFence/synced (0.05s)
    --- PASS: TestCancelFaultsReconcileWithoutLosingTheReservationFence/linked (0.05s)
    --- PASS: TestCancelFaultsReconcileWithoutLosingTheReservationFence/directory_synced (0.06s)
=== RUN   TestCancelledUnexpiredNonceAndLateStartRemainRevoked
--- PASS: TestCancelledUnexpiredNonceAndLateStartRemainRevoked (0.04s)
PASS
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	3.261s
=== RUN   TestCancelPendingOverAuthenticatedSocket
--- PASS: TestCancelPendingOverAuthenticatedSocket (0.07s)
PASS
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.681s
```

## Actual evidence: pending-cancel-verify-v2.log

Original SHA-256: `ee71529b229b66891507f7f866f7897e813c8b2e36d30486a22c2d1829f9b98e`. ANSI escapes removed only.

```text
project registry valid
  zeo-runtime: ACTIVE (verify-runtime, verify-projects)
  zeo-app: PLANNED (verify-app)
Running Python doctrine gate...

[1/5] format-check
Checking formatting with ruff...
169 files already formatted

[2/5] lint
Running ruff linter...
All checks passed!

[3/5] release-fragment
release-fragment: patch covers 2 public path(s)

[4/5] test
Running pytest suite via uv...
........................................................................ [  6%]
........................................................................ [ 12%]
........................................................................ [ 18%]
........................................................................ [ 24%]
...s.................................................................... [ 31%]
........................................................................ [ 37%]
........................................................................ [ 43%]
........................................................................ [ 49%]
........................................................................ [ 56%]
........................................................................ [ 62%]
........................................................................ [ 68%]
........................................................................ [ 74%]
........................................................................ [ 80%]
........................................................................ [ 87%]
........................................................................ [ 93%]
........................................................................ [ 99%]
.....                                                                    [100%]
=========================== short test summary info ============================
SKIPPED [1] tests/test_digest_item4.py:187: sibling org repo's tools/hooks/zeo-digest.sh not found - structural tests above still cover the port
1156 passed, 1 skipped in 64.86s (0:01:04)

[5/5] Python distribution coexistence
Building source distribution...
Building wheel from source distribution...
Successfully built /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-susgdf7g/dist/zero_employee-0.12.0.tar.gz
Successfully built /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-susgdf7g/dist/zero_employee-0.12.0-py3-none-any.whl
Using CPython 3.12.13
Creating virtual environment at: /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-susgdf7g/venv
Activate with: source /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-susgdf7g/venv/bin/activate
Using Python 3.12.13 environment at: /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-susgdf7g/venv
Resolved 21 packages in 77ms
Prepared 1 package in 4ms
Installed 21 packages in 21ms
 + annotated-doc==0.0.5
 + annotated-types==0.8.0
 + certifi==2026.7.22
 + charset-normalizer==3.5.1
 + idna==3.19
 + markdown-it-py==4.2.0
 + mdurl==0.1.2
 + pydantic==2.13.5
 + pydantic-core==2.46.5
 + pygments==2.21.0
 + pyyaml==6.0.3
 + regex==2026.9.3
 + requests==2.34.2
 + rich==15.0.0
 + shellingham==1.5.4
 + tiktoken==0.14.0
 + typer==0.27.2
 + typing-extensions==4.16.0
 + typing-inspection==0.4.4
 + urllib3==2.7.0
 + zero-employee==0.12.0 (from file:///var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-susgdf7g/dist/zero_employee-0.12.0-py3-none-any.whl)
0.12.0
python-distribution: wheel/sdist isolated; installed zeo entry point works

=== make verify-python GREEN ===
Running Go Unit 1 gate...
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	4.417s
ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.794s
ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	2.278s
ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.268s
ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	2.457s
ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	2.741s
ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	3.809s
ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	1.799s
ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	23.041s
ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	2.009s
ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	25.600s
ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	16.991s
ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	3.630s
ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	2.823s
ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	77.010s
ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	3.298s
ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	4.147s
?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	3.177s
ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	3.115s
ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	17.134s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	28.241s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	2.354s
ok  	github.com/zeroemployeeorg/zero-employee/internal/store	3.202s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	2.635s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	7.029s
=== make verify-go GREEN ===

=== make verify GREEN (registry + active projects) ===
```

## Actual evidence: pending-cancel-canary-94ee889.log

Original SHA-256: `ab6a01dc7e4e4756bc69c1a828b5320ff0a54b0d7adfa8648cf900abb7e9e028`. ANSI escapes removed only.

```text
PROFILE_CANARY=master
=== RUN   TestLiveConsoleLaunchAndCoordinatorCrash
    terminal_live_test.go:40: CANARY_EXPECTED_RUNTIME_SHA=94ee8896f19d81e9691aae36869a656e7424cd59
    terminal_live_test.go:63: CANARY_PRINCIPAL_PRESERVATION enabled=true
    terminal_live_test.go:119: CANARY_BINARY_SHA256=bccca7588a2eb1689777d805c45b43b8954b29a89e67bcf7c0e4a4804806b87e TMUX_SHA256=d2c8cff1aeba41d4a63e29b62e8d16bf95512f8c835865028b990811f9207b2a
    terminal_live_test.go:135: CANARY_VERIFY_LOCAL duration_ms=263.253 tracked_files=512 cache=coldness_not_controlled
    terminal_live_test.go:188: CANARY_PENDING_CANCELLATION fresh_launch_reused_reservation=true
    terminal_live_test.go:205: CANARY_RECORDED_RUNTIME_SHA=94ee8896f19d81e9691aae36869a656e7424cd59
    terminal_live_test.go:356: CANARY_COMMIT_READBACK=matorclawson <261499607+matorclawson@users.noreply.github.com>|matorclawson <261499607+matorclawson@users.noreply.github.com>
    terminal_live_test.go:370: CANARY_WRAPPER_REGRESSION abbreviated_options=true
    terminal_live_test.go:370: CANARY_WRAPPER_REGRESSION hook_enforced=true
    terminal_live_test.go:370: CANARY_WRAPPER_REGRESSION unchanged_head=true
    terminal_live_test.go:370: CANARY_WRAPPER_REGRESSION gh_mutations_refused=true
    terminal_live_test.go:370: CANARY_WRAPPER_REGRESSION implicit_push_refused=true
    terminal_live_test.go:370: CANARY_WRAPPER_REGRESSION unassigned_push_refused=true
    terminal_live_test.go:370: CANARY_WRAPPER_REGRESSION kernel_cwd=true
    terminal_live_test.go:370: CANARY_WRAPPER_REGRESSION ordinary_subdirectory=true
    terminal_live_test.go:370: CANARY_WRAPPER_REGRESSION nested_repository_refused=true
    terminal_live_test.go:370: CANARY_WRAPPER_REGRESSION submodule_gitfile_refused=true
    terminal_live_test.go:404: CANARY_ACTIVE_CANCELLATION refused_and_provider_preserved=true
    terminal_live_test.go:405: CANARY_NONCE_INPUT_HASH_COMPARISON absent=true
    terminal_live_test.go:439: real console input, single birth across exec and coordinator SIGKILL, repeat launch, and server-loss no-respawn passed
    terminal_live_test.go:68: CANARY_PRINCIPAL_PRESERVATION unchanged=true
--- PASS: TestLiveConsoleLaunchAndCoordinatorCrash (8.24s)
PASS
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	8.531s
PROFILE_CANARY=sparring
=== RUN   TestLiveConsoleLaunchAndCoordinatorCrash
    terminal_live_test.go:40: CANARY_EXPECTED_RUNTIME_SHA=94ee8896f19d81e9691aae36869a656e7424cd59
    terminal_live_test.go:63: CANARY_PRINCIPAL_PRESERVATION enabled=true
    terminal_live_test.go:119: CANARY_BINARY_SHA256=bccca7588a2eb1689777d805c45b43b8954b29a89e67bcf7c0e4a4804806b87e TMUX_SHA256=d2c8cff1aeba41d4a63e29b62e8d16bf95512f8c835865028b990811f9207b2a
    terminal_live_test.go:135: CANARY_VERIFY_LOCAL duration_ms=266.368 tracked_files=512 cache=coldness_not_controlled
    terminal_live_test.go:188: CANARY_PENDING_CANCELLATION fresh_launch_reused_reservation=true
    terminal_live_test.go:205: CANARY_RECORDED_RUNTIME_SHA=94ee8896f19d81e9691aae36869a656e7424cd59
    terminal_live_test.go:356: CANARY_COMMIT_READBACK=profrod-sparring <210677307+profrod-sparring@users.noreply.github.com>|profrod-sparring <210677307+profrod-sparring@users.noreply.github.com>
    terminal_live_test.go:370: CANARY_WRAPPER_REGRESSION abbreviated_options=true
    terminal_live_test.go:370: CANARY_WRAPPER_REGRESSION hook_enforced=true
    terminal_live_test.go:370: CANARY_WRAPPER_REGRESSION unchanged_head=true
    terminal_live_test.go:370: CANARY_WRAPPER_REGRESSION gh_mutations_refused=true
    terminal_live_test.go:370: CANARY_WRAPPER_REGRESSION implicit_push_refused=true
    terminal_live_test.go:370: CANARY_WRAPPER_REGRESSION unassigned_push_refused=true
    terminal_live_test.go:370: CANARY_WRAPPER_REGRESSION kernel_cwd=true
    terminal_live_test.go:370: CANARY_WRAPPER_REGRESSION ordinary_subdirectory=true
    terminal_live_test.go:370: CANARY_WRAPPER_REGRESSION nested_repository_refused=true
    terminal_live_test.go:370: CANARY_WRAPPER_REGRESSION submodule_gitfile_refused=true
    terminal_live_test.go:404: CANARY_ACTIVE_CANCELLATION refused_and_provider_preserved=true
    terminal_live_test.go:405: CANARY_NONCE_INPUT_HASH_COMPARISON absent=true
    terminal_live_test.go:439: real console input, single birth across exec and coordinator SIGKILL, repeat launch, and server-loss no-respawn passed
    terminal_live_test.go:68: CANARY_PRINCIPAL_PRESERVATION unchanged=true
--- PASS: TestLiveConsoleLaunchAndCoordinatorCrash (7.62s)
PASS
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	7.839s
```

## Final exact-head CI snapshot

SKIPPED is not PASS. Host canaries are separate, opt-in checks.

```json
{
  "headRefOid": "94ee8896f19d81e9691aae36869a656e7424cd59",
  "statusCheckRollup": [
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T22:12:14Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34165804518/job/101876484754",
      "name": "python",
      "startedAt": "2026-09-07T22:11:36Z",
      "status": "COMPLETED",
      "workflowName": "CI"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T22:12:18Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34165804511/job/101876484795",
      "name": "zeo",
      "startedAt": "2026-09-07T22:11:47Z",
      "status": "COMPLETED",
      "workflowName": "zeo"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T22:11:34Z",
      "conclusion": "SKIPPED",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34165804511/job/101876485697",
      "name": "zeo-deep-governance",
      "startedAt": "2026-09-07T22:11:35Z",
      "status": "COMPLETED",
      "workflowName": "zeo"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T22:14:37Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34165804518/job/101876484906",
      "name": "go",
      "startedAt": "2026-09-07T22:11:36Z",
      "status": "COMPLETED",
      "workflowName": "CI"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T22:12:37Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34165804518/job/101876484827",
      "name": "macos-unit1",
      "startedAt": "2026-09-07T22:11:42Z",
      "status": "COMPLETED",
      "workflowName": "CI"
    }
  ],
  "url": "https://github.com/rodriveracom/zero-employee/pull/92"
}
```



## Complete changes since the reviewed head

```diff
diff --git a/.release/operator-console-review.md b/.release/operator-console-review.md
new file mode 100644
index 0000000..0118e46
--- /dev/null
+++ b/.release/operator-console-review.md
@@ -0,0 +1 @@
+Fix expired console admissions hiding valid rows and enforce the snapshot byte cap through the actual subprocess copy path. Refresh the read-only roster, retry transient geometry changes and explicitly label unverified authority. Add server replacement, pane movement, timeout, output limit and renderer callback proof.
diff --git a/Makefile b/Makefile
index 754b26d..348ebd2 100644
--- a/Makefile
+++ b/Makefile
@@ -353,4 +353,5 @@ clean-all: clean ## Remove build artifacts and virtual environment
 verify-console: ## Opt-in native Operator console feasibility and isolated real tmux proof
 	@ZEO_RUN_CONSOLE_VIEW_TEST=1 go test -race -count=1 ./internal/consoleview ./internal/service
 	@./app/ZEOPlayground/build-operator-console-v2.sh
+	@swift test --package-path app/ConsoleRenderer -c release --disable-automatic-resolution
 	@./app/ZEOPlayground/test-operator-console-v1.sh
diff --git a/app/ConsoleRenderer/Package.swift b/app/ConsoleRenderer/Package.swift
index 170f27f..9e77474 100644
--- a/app/ConsoleRenderer/Package.swift
+++ b/app/ConsoleRenderer/Package.swift
@@ -11,6 +11,8 @@ let package = Package(
     ],
     targets: [.target(name: "ZEOConsoleRenderer", dependencies: [
         .product(name: "SwiftTerm", package: "SwiftTerm")
+    ]), .testTarget(name: "ConsoleRendererTests", dependencies: ["ZEOConsoleRenderer",
+        .product(name: "SwiftTerm", package: "SwiftTerm")
     ])],
     swiftLanguageModes: [.v5]
 )
diff --git a/app/ConsoleRenderer/Tests/ConsoleRendererTests/EffectsTests.swift b/app/ConsoleRenderer/Tests/ConsoleRendererTests/EffectsTests.swift
new file mode 100644
index 0000000..9f2b9a4
--- /dev/null
+++ b/app/ConsoleRenderer/Tests/ConsoleRendererTests/EffectsTests.swift
@@ -0,0 +1,47 @@
+import AppKit
+import XCTest
+import SwiftTerm
+import ZEOConsoleRenderer
+
+@MainActor
+final class EffectsTests: XCTestCase {
+    func testHostileBytesReachCallbacksButCannotChangeClipboard() {
+        _ = NSApplication.shared
+        let bytes = Array("\u{1b}]52;c;Y2FuYXJ5\u{7}\u{1b}]52;c;?\u{7}\u{1b}[6n\u{7}".utf8)
+        let probe = EffectProbe()
+        let terminal = TerminalView(frame: NSRect(x: 0, y: 0, width: 800, height: 400))
+        terminal.terminalDelegate = probe
+        terminal.feed(byteArray: bytes[...])
+        XCTAssertGreaterThan(probe.copies, 0, "fixture must exercise OSC clipboard callback")
+        XCTAssertGreaterThan(probe.sends, 0, "fixture must exercise terminal reply callback")
+        XCTAssertGreaterThan(probe.bells, 0, "fixture must exercise bell callback")
+        let board = NSPasteboard.general
+        let before = board.changeCount
+        let screen = ConsoleScreen(frame: terminal.frame)
+        screen.display(screen: Data(bytes), columns: 80, rows: 24, cursorX: 0, cursorY: 0)
+        XCTAssertEqual(board.changeCount, before)
+        XCTAssertNil(screen.clipboardRead(source: terminal))
+        // Exercise delegated interaction callbacks as well as terminal bytes.
+        screen.send(source: terminal, data: bytes[...])
+        screen.requestOpenLink(source: terminal, link: "https://example.invalid/console-canary", params: [:])
+        screen.iTermContent(source: terminal, content: bytes[...])
+        XCTAssertEqual(board.changeCount, before)
+    }
+}
+
+private final class EffectProbe: TerminalViewDelegate {
+    var copies = 0
+    var sends = 0
+    var bells = 0
+    func sizeChanged(source: TerminalView, newCols: Int, newRows: Int) {}
+    func setTerminalTitle(source: TerminalView, title: String) {}
+    func hostCurrentDirectoryUpdate(source: TerminalView, directory: String?) {}
+    func send(source: TerminalView, data: ArraySlice<UInt8>) { sends += 1 }
+    func scrolled(source: TerminalView, position: Double) {}
+    func requestOpenLink(source: TerminalView, link: String, params: [String: String]) {}
+    func bell(source: TerminalView) { bells += 1 }
+    func clipboardCopy(source: TerminalView, content: Data) { copies += 1 }
+    func clipboardRead(source: TerminalView) -> Data? { nil }
+    func iTermContent(source: TerminalView, content: ArraySlice<UInt8>) {}
+    func rangeChanged(source: TerminalView, startY: Int, endY: Int) {}
+}
diff --git a/app/ZEOPlayground/OperatorConsole.swift b/app/ZEOPlayground/OperatorConsole.swift
index c970137..f5f5e2a 100644
--- a/app/ZEOPlayground/OperatorConsole.swift
+++ b/app/ZEOPlayground/OperatorConsole.swift
@@ -26,6 +26,7 @@ struct ConsoleSnapshot: Decodable, Sendable {
 enum ConsoleSocket {
     struct Failure: Error, LocalizedError {
         let message: String
+        var code: String = ""
         var errorDescription: String? { message }
     }
 
@@ -105,11 +106,11 @@ enum ConsoleSocket {
             case "console.endpoint_changed": explanation = "The admitted process changed. Its replacement is not admitted to this view."
             case "console.admission_expired": explanation = "This console's viewing permission has expired."
             case "console.admission_changed", "console.admission_unavailable": explanation = "This console's admission was withdrawn or changed."
-            case "console.geometry_changed": explanation = "The pane changed size during capture. Reconnect to refresh."
+            case "console.geometry_changed": explanation = "The pane is resizing. Waiting for a stable screen…"
             case "console.unsafe_store", "console.invalid_admission": explanation = "The runtime console configuration needs repair."
             default: explanation = "This console is unavailable. Check its admission and reconnect."
             }
-            throw Failure(message: explanation)
+            throw Failure(message: explanation, code: detail)
         }
         guard let result = envelope["result"] else { throw Failure(message: "Runtime response is incomplete.") }
         return try JSONDecoder().decode(T.self, from: JSONSerialization.data(withJSONObject: result))
@@ -163,7 +164,7 @@ struct OperatorConsoleWindow: View {
             HStack {
                 Text(message)
                 Spacer()
-                Text("Input disabled · Seat authority and credentials unverified")
+                Text("Operator-configured viewing · Input disabled · Authority unverified")
             }.font(.caption).foregroundStyle(.secondary).padding()
         }
         .frame(minWidth: 850, minHeight: 550)
@@ -171,17 +172,27 @@ struct OperatorConsoleWindow: View {
             snapshot = nil; seats = []; selected = nil
             guard !root.isEmpty else { return }
             let socket = socketPath
-            do {
-                let loaded: [ConsoleSeat] = try await Task.detached {
-                    try ConsoleSocket.call(socket, method: "console.list")
-                }.value
-                guard !Task.isCancelled else { return }
-                seats = loaded
-                selected = seats.first?.id
-                message = seats.isEmpty ? "No admitted panes. Unmapped panes are hidden." : "Select an admitted seat."
-            } catch {
-                guard !Task.isCancelled else { return }
-                message = error.localizedDescription
+            while !Task.isCancelled {
+                do {
+                    let loaded: [ConsoleSeat] = try await Task.detached {
+                        try ConsoleSocket.call(socket, method: "console.list")
+                    }.value
+                    guard !Task.isCancelled else { return }
+                    seats = loaded
+                    if let id = selected, !seats.contains(where: { $0.id == id }) {
+                        snapshot = nil
+                        selected = nil
+                    }
+                    // Do not silently move to another actor when admission ends.
+                    if seats.isEmpty { message = "No admitted panes. Unmapped and expired panes are hidden." }
+                    else if selected == nil { message = "Select an admitted seat." }
+                    try await Task.sleep(for: .seconds(3))
+                } catch {
+                    guard !Task.isCancelled else { return }
+                    seats = []; selected = nil; snapshot = nil
+                    message = error.localizedDescription
+                    return
+                }
             }
         }
         .task(id: (selected ?? "") + root + revision.uuidString) {
@@ -205,6 +216,13 @@ struct OperatorConsoleWindow: View {
                     guard !Task.isCancelled else { return }
                     snapshot = nil
                     message = error.localizedDescription
+                    if let failure = error as? ConsoleSocket.Failure,
+                       failure.code == "console.geometry_changed" {
+                        // Clear the mismatched frame. Retry only this transient
+                        // condition; every retry repeats full admission checks.
+                        try? await Task.sleep(for: .seconds(1))
+                        continue
+                    }
                     return // No silent successor attachment or indefinite stale display.
                 }
             }
diff --git a/app/ZEOPlayground/test-real-console-read-v1.sh b/app/ZEOPlayground/test-real-console-read-v1.sh
new file mode 100755
index 0000000..3f59888
--- /dev/null
+++ b/app/ZEOPlayground/test-real-console-read-v1.sh
@@ -0,0 +1,14 @@
+#!/bin/bash
+# Explicitly selected one-seat read trial; never admit or send input here.
+set -euo pipefail
+cd "$(dirname "$0")/../.."
+[[ $# == 3 ]] || { echo "usage: $0 SOCKET ADMISSION_ID PRIVATE_PNG" >&2; exit 2; }
+renderer="$(swift build --package-path app/ConsoleRenderer -c release --show-bin-path)"
+swiftc -parse-as-library -D ZEO_OPERATOR_CONSOLE -warnings-as-errors \
+  -target arm64-apple-macos14.0 \
+  -I "$renderer/Modules" -L "$renderer" -lZEOConsoleRenderer \
+  -Xlinker -rpath -Xlinker "$renderer" \
+  -framework SwiftUI -framework AppKit -framework CryptoKit \
+  app/ZEOPlayground/OperatorConsole.swift app/ZEOPlaygroundTests/ConsoleRealRead.swift \
+  -o build/console-feasibility/real-read
+build/console-feasibility/real-read "$1" "$2" "$3"
diff --git a/app/ZEOPlaygroundTests/ConsoleRealRead.swift b/app/ZEOPlaygroundTests/ConsoleRealRead.swift
new file mode 100644
index 0000000..b22b236
--- /dev/null
+++ b/app/ZEOPlaygroundTests/ConsoleRealRead.swift
@@ -0,0 +1,42 @@
+#if ZEO_OPERATOR_CONSOLE
+import Foundation
+import AppKit
+import CryptoKit
+import ZEOConsoleRenderer
+
+@main
+struct ConsoleRealRead {
+    @MainActor
+    static func main() throws {
+        guard CommandLine.arguments.count == 4 else { fatalError("socket, admission ID and private PNG destination required") }
+        let socket = CommandLine.arguments[1], id = CommandLine.arguments[2]
+        let rows: [ConsoleSeat] = try ConsoleSocket.call(socket, method: "console.list")
+        guard rows.count == 1, rows[0].id == id else { fatalError("trial requires exactly one explicitly selected admission") }
+        _ = NSApplication.shared
+        let window = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 1400, height: 900),
+                              styleMask: [.titled], backing: .buffered, defer: false)
+        window.title = "ZEO real-seat read-only trial — authority unverified"
+        let view = ConsoleScreen(frame: NSRect(x: 0, y: 0, width: 1400, height: 900))
+        window.contentView = view
+        window.orderFront(nil)
+        view.layoutSubtreeIfNeeded()
+        var hashes = Set<String>()
+        for _ in 0..<10 {
+            let snapshot: ConsoleSnapshot = try ConsoleSocket.call(socket, method: "console.snapshot", id: id)
+            guard snapshot.id == id, !snapshot.screen.isEmpty else { fatalError("wrong or empty frame") }
+            hashes.insert(SHA256.hash(data: snapshot.screen).map { String(format: "%02x", $0) }.joined())
+            view.display(screen: snapshot.screen, columns: snapshot.columns, rows: snapshot.rows,
+                         cursorX: snapshot.cursor_x, cursorY: snapshot.cursor_y)
+            RunLoop.current.run(until: Date().addingTimeInterval(1))
+        }
+        guard let bitmap = view.bitmapImageRepForCachingDisplay(in: view.bounds) else { fatalError("no render") }
+        view.cacheDisplay(in: view.bounds, to: bitmap)
+        guard let png = bitmap.representation(using: .png, properties: [:]) else { fatalError("no PNG") }
+        let destination = URL(fileURLWithPath: CommandLine.arguments[3])
+        try png.write(to: destination, options: .atomic)
+        try FileManager.default.setAttributes([.posixPermissions: 0o600], ofItemAtPath: destination.path)
+        window.orderOut(nil)
+        print("PASS real admitted seat: 10 native socket/render observations; distinct frames=\(hashes.count); no input; perceptual verdict pending")
+    }
+}
+#endif
diff --git a/docs/operator-console-review-20260907.md b/docs/operator-console-review-20260907.md
new file mode 100644
index 0000000..3c0fd15
--- /dev/null
+++ b/docs/operator-console-review-20260907.md
@@ -0,0 +1,15 @@
+# Operator console postmerge review
+
+Created: 2026-09-07. Status: implementation review. Supersedes no historical evidence; supplements operator-console-feasibility.md and merged PR 90.
+
+Admission is trusted local operator configuration. Evidence and entitlement are nonempty bounded text, not typed or resolved authority references. This read-only experiment establishes process continuity using OS birth identities, not seat authority, GitHub identity or protection against another process running as the same user. Only explicit admissions appear; expiry and withdrawal remove ordinary rows within the next three-second roster refresh. Selection is never transferred to another row automatically. Malformed files still report repair required.
+
+Only the selected pane is captured, once per second after completion. No background capture occurs for other admitted rows. A roster refresh reads admission files every three seconds. Changed geometry clears the old image, says the pane is resizing, and retries after one second with full identity/admission checks. Other refusals clear the image and require reconnection. These UI branches require Rod's perceptual verdict.
+
+Capture uses an exact absolute socket and numeric pane ID. Moving the same pane process between tmux sessions preserves admission; session/window names are not its authority boundary. A server replacement at the same socket, even reusing the pane number, refuses. Pane-root process replacement also refuses. Same-user admission-file mutation is outside this experiment's security boundary.
+
+The 256 KiB subprocess cap now wraps a private bytes.Buffer rather than embedding it. Embedding promoted ReadFrom, which allowed os/exec's io.Copy fast path to bypass Write; a real subprocess emitting 768 KiB demonstrated the defect. New tests fail against merged PR 90 and pass with this fix. The two-second subprocess timeout is separately exercised with a stalled helper. Each capture uses up to three subprocesses; this is not an end-to-end two-second deadline. The native socket has three-second per-I/O timeouts, not a total transaction deadline against a malicious same-user server.
+
+SwiftTerm callback tests use real OSC 52, DSR and bell bytes and a positive-control delegate. Production rendering leaves clipboard changeCount unchanged and returns nil for clipboard reads. Reply, link, bell and iTerm delegates have no external action implementations. The test exercises these callbacks; it does not instrument the whole operating system to prove absence of every possible side effect. No PTY, process-terminal or input writer exists in this wrapper.
+
+The real read harness requires exactly one already-configured admission ID, renders ten snapshots and writes a private PNG. It never admits arbitrary panes, sends input or terminates actors. This proof and synthetic tests do not establish lossless streaming, spinner fidelity, deliberate input, sleep recovery or daily-use acceptance.
diff --git a/docs/terminal-pending-cancellation-20260907.md b/docs/terminal-pending-cancellation-20260907.md
index 84d57a7..a7d973b 100644
--- a/docs/terminal-pending-cancellation-20260907.md
+++ b/docs/terminal-pending-cancellation-20260907.md
@@ -32,8 +32,9 @@ never respawn or kill a pane to make the cancellation receipt look successful.
 A lost reply is reconciled by repeating cancel-pending or reading the journal.
 Before durable linking, a write failure leaves the old reservation. After linking,
 the complete cancellation is visible; replay accepts the event and old activation
-remains refused. These are process-interruption tests, not a universal power-loss
-or storage-hardware claim.
+remains refused. The tests inject error returns at hooks after successful storage
+operations. They do not interrupt the process or force write, sync or link system
+calls to fail, and do not establish power-loss or storage-hardware guarantees.
 
 This retains the existing same-UID private-socket operator boundary and grants no
 organizational/effect authority. It is not a per-seat authorization mechanism.
diff --git a/internal/consoleview/review_test.go b/internal/consoleview/review_test.go
new file mode 100644
index 0000000..51aba90
--- /dev/null
+++ b/internal/consoleview/review_test.go
@@ -0,0 +1,173 @@
+package consoleview
+
+import (
+	"context"
+	"encoding/json"
+	"os"
+	"os/exec"
+	"path/filepath"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+)
+
+func TestRosterOmitsExpiredButRetainsValidAdmissions(t *testing.T) {
+	root, err := filepath.EvalSymlinks(t.TempDir())
+	if err != nil {
+		t.Fatal(err)
+	}
+	s := Store{Root: root}
+	if err := os.Mkdir(s.dir(), 0o700); err != nil {
+		t.Fatal(err)
+	}
+	a := Admission{ID: "view_00000000000000000000000000000001", Organization: "fixture", Project: "fixture", Seat: "one", Evidence: "operator attestation", Entitlement: "configured, not verified", Tmux: "/usr/bin/unused", Socket: "/unused", Pane: "%1", Server: processidentity.Identity{PID: 1}, Process: processidentity.Identity{PID: 2}, ExpiresAt: time.Now().Add(time.Hour)}
+	write := func(a Admission) {
+		t.Helper()
+		data, _ := json.Marshal(a)
+		if err := os.WriteFile(filepath.Join(s.dir(), a.ID+".json"), data, 0o600); err != nil {
+			t.Fatal(err)
+		}
+	}
+	write(a)
+	expired := a
+	expired.ID = "view_00000000000000000000000000000002"
+	expired.ExpiresAt = time.Now().Add(-time.Minute)
+	write(expired)
+	rows, err := s.List()
+	if err != nil || len(rows) != 1 || rows[0].ID != a.ID {
+		t.Fatalf("expired entry poisoned live roster: rows=%v err=%v", rows, err)
+	}
+	if _, err := s.Load(expired.ID); err == nil {
+		t.Fatal("expiry no longer refuses content")
+	}
+	if err := os.Remove(filepath.Join(s.dir(), a.ID+".json")); err != nil {
+		t.Fatal(err)
+	}
+	rows, err = s.List()
+	if err != nil || len(rows) != 0 {
+		t.Fatalf("withdrawal not removed: %v %v", rows, err)
+	}
+	if err := os.WriteFile(filepath.Join(s.dir(), a.ID+".json"), []byte("broken"), 0o600); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.List(); err == nil {
+		t.Fatal("corruption silently hidden")
+	}
+}
+
+func TestCaptureProcessOutputAndTimeoutBounds(t *testing.T) {
+	// The test binary itself acts as the admitted executable; no provider or
+	// provider runs. A shell wrapper execs the helper; both cases must refuse promptly.
+	if os.Getenv("ZEO_VIEW_HELPER") != "" {
+		t.Fatal("helper environment must not leak into tests")
+	}
+	exe, err := os.Executable()
+	if err != nil {
+		t.Fatal(err)
+	}
+	for _, mode := range []string{"oversize", "stall"} {
+		t.Run(mode, func(t *testing.T) {
+			ctx, cancel := context.WithTimeout(context.Background(), 3*time.Second)
+			defer cancel()
+			start := time.Now()
+			// A short, private executable wrapper selects a test-only helper.
+			wrapper := filepath.Join(t.TempDir(), "helper")
+			body := "#!/bin/sh\nexec " + shellQuote(exe) + " -test.run=TestConsoleCommandHelper -- " + mode + "\n"
+			if err := os.WriteFile(wrapper, []byte(body), 0o700); err != nil {
+				t.Fatal(err)
+			}
+			data, err := command(ctx, Admission{Tmux: wrapper, Socket: "/unused"}, "unused")
+			if err == nil || len(data) != 0 || time.Since(start) > 2800*time.Millisecond {
+				t.Fatalf("limit failed: bytes=%d err=%v elapsed=%v", len(data), err, time.Since(start))
+			}
+		})
+	}
+}
+
+func TestConsoleCommandHelper(t *testing.T) {
+	args := os.Args
+	if len(args) < 2 {
+		return
+	}
+	switch args[len(args)-1] {
+	case "oversize":
+		_, _ = os.Stdout.Write([]byte(strings.Repeat("x", MaxSnapshot*3)))
+		os.Exit(0)
+	case "stall":
+		time.Sleep(10 * time.Second)
+		os.Exit(0)
+	}
+}
+
+func shellQuote(value string) string { return "'" + strings.ReplaceAll(value, "'", "'\\''") + "'" }
+
+func TestLiveServerReplacementAndPaneMovement(t *testing.T) {
+	if os.Getenv("ZEO_RUN_CONSOLE_VIEW_TEST") != "1" {
+		t.Skip("isolated real tmux test")
+	}
+	tmux, err := exec.LookPath("tmux")
+	if err != nil {
+		t.Fatal(err)
+	}
+	tmp, err := os.MkdirTemp("/tmp", "zeo-view-review-")
+	if err != nil {
+		t.Fatal(err)
+	}
+	root, err := filepath.EvalSymlinks(tmp)
+	if err != nil {
+		t.Fatal(err)
+	}
+	t.Cleanup(func() { os.RemoveAll(root) })
+	socket := filepath.Join(root, "test.sock")
+	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
+	defer cancel()
+	run := func(args ...string) string {
+		t.Helper()
+		data, err := exec.CommandContext(ctx, tmux, append([]string{"-S", socket, "-f", "/dev/null"}, args...)...).CombinedOutput()
+		if err != nil {
+			t.Fatalf("tmux fixture: %v %s", err, data)
+		}
+		return strings.TrimSpace(string(data))
+	}
+	identity := ""
+	t.Cleanup(func() {
+		data, err := exec.Command(tmux, "-S", socket, "display-message", "-p", "#{pid}:#{start_time}").Output()
+		if err == nil && strings.TrimSpace(string(data)) == identity {
+			_ = exec.Command(tmux, "-S", socket, "kill-server").Run()
+		}
+	})
+	start := func() string {
+		pane := run("new-session", "-d", "-s", "one", "-P", "-F", "#{pane_id}", "/bin/sleep", "120")
+		identity = run("display-message", "-p", "#{pid}:#{start_time}")
+		time.Sleep(50 * time.Millisecond)
+		return pane
+	}
+	pane := start()
+	s := Store{Root: root}
+	a, err := s.Admit(ctx, Admission{Organization: "fixture", Project: "fixture", Seat: "one", Evidence: "test-owned", Entitlement: "test-owned", Tmux: tmux, Socket: socket, Pane: pane, ExpiresAt: time.Now().Add(time.Hour)})
+	if err != nil {
+		t.Fatal(err)
+	}
+	run("new-session", "-d", "-s", "two", "/bin/sleep", "120")
+	run("move-pane", "-d", "-s", pane, "-t", "two:")
+	if _, err := s.Capture(ctx, a.ID); err != nil {
+		t.Fatalf("same process moved to another session: %v", err)
+	}
+	// A new server can allocate the same pane number on the same socket path.
+	run("kill-server")
+	for i := 0; i < 100; i++ {
+		if _, err := os.Stat(socket); os.IsNotExist(err) {
+			break
+		}
+		time.Sleep(10 * time.Millisecond)
+	}
+	replacement := start()
+	if replacement != pane {
+		t.Fatalf("fixture did not reuse pane ID: %s vs %s", replacement, pane)
+	}
+	if frame, err := s.Capture(ctx, a.ID); err == nil || len(frame.Screen) != 0 {
+		t.Fatal("replacement server inherited admission")
+	}
+}
diff --git a/internal/consoleview/view.go b/internal/consoleview/view.go
index e225e91..64e04d4 100644
--- a/internal/consoleview/view.go
+++ b/internal/consoleview/view.go
@@ -27,6 +27,9 @@ import (
 
 const MaxSnapshot = 256 << 10
 
+var errExpired = errors.New("console.admission_expired")
+var errWithdrawn = errors.New("console.admission_unavailable")
+
 var idPattern = regexp.MustCompile(`^view_[0-9a-f]{32}$`)
 var panePattern = regexp.MustCompile(`^%[0-9]+$`)
 
@@ -143,6 +146,9 @@ func (s Store) Load(id string) (Admission, error) {
 	}
 	data, err := seatprofile.ReadPrivateDocument(filepath.Join(s.dir(), id+".json"))
 	if err != nil {
+		if _, statErr := os.Lstat(filepath.Join(s.dir(), id+".json")); errors.Is(statErr, os.ErrNotExist) {
+			return Admission{}, errWithdrawn
+		}
 		return Admission{}, errors.New("console.admission_unavailable")
 	}
 	var a Admission
@@ -152,7 +158,7 @@ func (s Store) Load(id string) (Admission, error) {
 		return Admission{}, errors.New("console.invalid_admission")
 	}
 	if !time.Now().Before(a.ExpiresAt) {
-		return Admission{}, errors.New("console.admission_expired")
+		return Admission{}, errExpired
 	}
 	return a, nil
 }
@@ -171,8 +177,11 @@ func (s Store) List() ([]Row, error) {
 			continue
 		}
 		a, err := s.Load(strings.TrimSuffix(entry.Name(), ".json"))
+		if errors.Is(err, errExpired) || errors.Is(err, errWithdrawn) {
+			continue // No content or ordinary roster entry after expiry/withdrawal.
+		}
 		if err != nil {
-			return nil, err // A corrupt or expired admission is never silently omitted.
+			return nil, err // Malformed admissions remain an explicit repair state.
 		}
 		rows = append(rows, Row{a.ID, a.Organization, a.Project, a.Seat, a.ExpiresAt, "READ_ONLY_SNAPSHOT"})
 	}
@@ -246,13 +255,17 @@ func (s Store) Capture(ctx context.Context, id string) (Snapshot, error) {
 	return Snapshot{id, time.Now().UTC(), after.columns, after.rows, after.x, after.y, data}, nil
 }
 
-type limitedBuffer struct{ bytes.Buffer }
+// Do not embed bytes.Buffer: its promoted ReadFrom bypasses Write in io.Copy.
+type limitedBuffer struct{ buffer bytes.Buffer }
+
+func (b *limitedBuffer) Len() int      { return b.buffer.Len() }
+func (b *limitedBuffer) Bytes() []byte { return b.buffer.Bytes() }
 
 func (b *limitedBuffer) Write(p []byte) (int, error) {
 	if b.Len()+len(p) > MaxSnapshot {
 		return 0, errors.New("console.output_limit")
 	}
-	return b.Buffer.Write(p)
+	return b.buffer.Write(p)
 }
 
 func command(ctx context.Context, a Admission, args ...string) ([]byte, error) {
diff --git a/internal/service/launchd/launchd_test.go b/internal/service/launchd/launchd_test.go
index 1656a61..a3425b1 100644
--- a/internal/service/launchd/launchd_test.go
+++ b/internal/service/launchd/launchd_test.go
@@ -151,9 +151,21 @@ func TestInstallRefusesUnsafeExistingBindingRoot(t *testing.T) {
 			name: "unsafe mode",
 			setup: func(t *testing.T, path string) {
 				t.Helper()
-				if err := os.Mkdir(path, 0o755); err != nil {
+				if err := os.Mkdir(path, 0o700); err != nil {
+					t.Fatal(err)
+				}
+				// Creation permissions are filtered by umask; set the unsafe
+				// fixture explicitly without changing the process-wide mask.
+				if err := os.Chmod(path, 0o755); err != nil {
 					t.Fatal(err)
 				}
+				info, err := os.Stat(path)
+				if err != nil {
+					t.Fatal(err)
+				}
+				if info.Mode().Perm() != 0o755 {
+					t.Fatalf("unsafe fixture mode = %04o, want 0755", info.Mode().Perm())
+				}
 			},
 			uid: os.Getuid,
 		},

```

## Current complete replacement and additional files

### .release/operator-console-review.md

SHA-256: 625b73afc8784aac98d31d69a19b89850eabd5f491d575e2a45e0a05ef89f217

``````text
Fix expired console admissions hiding valid rows and enforce the snapshot byte cap through the actual subprocess copy path. Refresh the read-only roster, retry transient geometry changes and explicitly label unverified authority. Add server replacement, pane movement, timeout, output limit and renderer callback proof.

``````

### Makefile

SHA-256: fd4212cdb620db75a11717cc206a4efafcc0d016a3c46d20026a5bb8cd9382a7

``````text
# ============================================================
# sovereignagents — zeo Makefile
# ============================================================

GREEN  := $(shell tput -Txterm setaf 2 2>/dev/null || echo "")
YELLOW := $(shell tput -Txterm setaf 3 2>/dev/null || echo "")
WHITE  := $(shell tput -Txterm setaf 7 2>/dev/null || echo "")
BLUE   := $(shell tput -Txterm setaf 4 2>/dev/null || echo "")
RED    := $(shell tput -Txterm setaf 1 2>/dev/null || echo "")
RESET  := $(shell tput -Txterm sgr0 2>/dev/null || echo "")

SHELL := /bin/bash

VENV_NAME := .venv
REPO_ROOT := $(shell pwd)
PYTHON := $(REPO_ROOT)/$(VENV_NAME)/bin/python
UV := $(shell command -v uv 2>/dev/null || echo "uv")

# APP-V0 never reads a secret from Make. The transaction contains only
# non-secret identifiers and governed receipts; the private key stays in the
# macOS Keychain. Use an absolute path so a wrong checkout cannot select an
# unintended file.
APP_V0_TRANSACTION ?=
APP_V0_CONFIRM ?=
CI_USAGE_ROOT ?= $(HOME)/.local/share/zeo
CI_USAGE_SNAPSHOT ?=
CI_USAGE_DATE ?=

SRC := src/zero_employee
TESTS := tests

.DEFAULT_GOAL := help

help: ## Show this help menu
	@echo ""
	@echo "${YELLOW}zero-employee — Development & Governance Guide${RESET}"
	@echo ""
	@echo "${YELLOW}Setup:${RESET}"
	@echo "  ${GREEN}make setup${RESET}             - Full dev setup (venv + editable install + dev deps)"
	@echo "  ${GREEN}make check-env${RESET}         - Verify virtual environment & imports"
	@echo ""
	@echo "${YELLOW}THE GATE (run before every commit):${RESET}"
	@echo "  ${GREEN}make verify${RESET}            - Umbrella gate (project registry + active projects)"
	@echo "  ${GREEN}make verify-projects${RESET}   - Validate monorepo project topology"
	@echo "  ${GREEN}make verify-runtime${RESET}    - zeo-runtime gate (Python + Go)"
	@echo "  ${GREEN}make verify-app${RESET}        - Build and test the frontend-only voice POC"
	@echo "  ${GREEN}make verify-python${RESET}     - Python format, lint, tests, and distribution"
	@echo "  ${GREEN}make verify-go${RESET}         - Go format, vet, race tests, and crash gate"
	@echo "  ${GREEN}make meeting-runtime-test${RESET} - Focused meeting ledger, protocol, and socket tests"
	@echo "  ${GREEN}make verify-full${RESET}       - Clean caches + reinstall + full verify"
	@echo ""
	@echo "${YELLOW}Individual Checks:${RESET}"
	@echo "  ${GREEN}make format${RESET}            - Auto-fix code formatting (ruff)"
	@echo "  ${GREEN}make format-check${RESET}      - Check formatting only"
	@echo "  ${GREEN}make lint${RESET}              - Run ruff linting checks"
	@echo "  ${GREEN}make typecheck${RESET}         - Run mypy type checking"
	@echo "  ${GREEN}make test${RESET}              - Run pytest suite via uv"
	@echo "  ${GREEN}make dogfood${RESET}           - Run zeo on sovereignagents corpus"
	@echo ""
	@echo "${YELLOW}Tool Installation:${RESET}"
	@echo "  ${GREEN}make install-tool${RESET}      - Install zeo globally via uv tool"
	@echo ""
	@echo "${YELLOW}APP-V0 GitHub delivery:${RESET}"
	@echo "  ${GREEN}make app-v0-help${RESET}       - Print the safe activation sequence"
	@echo "  ${GREEN}make app-v0-build${RESET}      - Build the local Go delivery binary"
	@echo "  ${GREEN}make app-v0-daemon-status${RESET} - Report launchd state without changing it"
	@echo "  ${GREEN}make app-v0-preflight APP_V0_TRANSACTION=/absolute/path.json${RESET}"
	@echo "                            - Check local prerequisites without contacting GitHub"
	@echo ""
	@echo "${YELLOW}CI usage measurement:${RESET}"
	@echo "  ${GREEN}make ci-usage-help${RESET}       - Print the safe CI-C2 receipt walkthrough"
	@echo "  ${GREEN}make ci-usage-record CI_USAGE_SNAPSHOT=/absolute/path.json${RESET}"
	@echo "  ${GREEN}make ci-usage-show CI_USAGE_DATE=YYYY-MM-DD${RESET}"
	@echo ""
	@echo "${YELLOW}Clean:${RESET}"
	@echo "  ${GREEN}make clean-caches${RESET}      - Remove test/lint caches and pyc files"
	@echo "  ${GREEN}make clean${RESET}             - Remove build artifacts and caches"
	@echo "  ${GREEN}make clean-all${RESET}         - Remove build artifacts and .venv"
	@echo ""
	@awk 'BEGIN {FS = ":.*## "} /^[a-zA-Z0-9_.-]+:.*## / {printf "  ${YELLOW}%-20s${GREEN}%s${RESET}\n", $$1, $$2}' $(MAKEFILE_LIST)
	@echo ""

.PHONY: env
env: ## Create virtual environment using uv
	@echo "${BLUE}Creating virtual environment with uv...${RESET}"
	# --clear: never prompt when .venv already exists. An interactive "replace it?"
	# confirmation during `make verify-full` leaves leftover keystrokes (e.g. typing
	# "yes" when only "y" is consumed) in the shell buffer as a bogus next command.
	@$(UV) venv --clear $(VENV_NAME)
	@echo "${GREEN}✓ Virtual environment created in $(VENV_NAME)${RESET}"

.PHONY: install
install: ## Install zeo in editable mode, plus the dev dependency group
	@echo "${BLUE}Installing zero-employee in editable mode...${RESET}"
	@if [ ! -d "$(VENV_NAME)" ]; then $(MAKE) --no-print-directory env; fi
	@$(UV) pip install -e . --python $(PYTHON)
	@$(UV) pip install --group dev --python $(PYTHON)
	@echo "${GREEN}✓ zeo installed${RESET}"

.PHONY: hooks
hooks: ## Activate the tracked git hooks in .githooks (survives a fresh clone)
	@echo "${BLUE}Activating tracked git hooks...${RESET}"
	@git config core.hooksPath .githooks
	@chmod +x .githooks/* 2>/dev/null || true
	@echo "${GREEN}✓ core.hooksPath = .githooks (pre-commit: format+lint, pre-push: tests + changed governance files)${RESET}"

.PHONY: setup
setup: ## Create environment and install all dependencies
	@echo "${BLUE}Setting up zeo development environment...${RESET}"
	@$(MAKE) --no-print-directory env
	@$(MAKE) --no-print-directory install
	@$(MAKE) --no-print-directory hooks
	@$(MAKE) --no-print-directory check-env

.PHONY: check-env
check-env: ## Verify virtual environment is active and zero_employee is importable
	@echo "${BLUE}Checking environment...${RESET}"
	@if [ ! -f "$(PYTHON)" ]; then echo "${RED}Virtual environment not found at $(PYTHON). Run 'make setup'.${RESET}"; exit 1; fi
	@$(PYTHON) --version
	@$(PYTHON) -c "import zero_employee; print(f'OK: zero_employee at {zero_employee.__file__}')" || (echo "${RED}Import failed — run 'make setup'${RESET}" && exit 1)
	@echo "${GREEN}✓ Environment check passed${RESET}"

.PHONY: verify
verify: verify-projects verify-runtime ## Umbrella verification gate: topology + every ACTIVE project
	@echo ""
	@echo "${GREEN}=== make verify GREEN (registry + active projects) ===${RESET}"

.PHONY: verify-projects
verify-projects: ## Validate projection-only project manifests and path ownership
	@$(UV) run python scripts/check_project_registry.py

.PHONY: verify-runtime
verify-runtime: verify-python verify-go ## zeo-runtime gate: Python compatibility plus Go runtime

.PHONY: verify-app
verify-app: app-test app-build ## Build and test the frontend-only ZEO voice POC
	@echo "${GREEN}=== make verify-app GREEN ===${RESET}"

.PHONY: app-build app-test app-local-voice app-local-voice-models app-local-summary-model app-local-summary-test app-local-voice-test app-recording-transcriber-test app-live-speech-test protocol-check
app-build: ## Build the native ZEO app without launching it
	@NO_LAUNCH=1 ./app/ZEOPlayground/build-playground.sh

app-test: ## Run deterministic voice-command and architecture checks
	@./app/ZEOPlayground/test-playground.sh

app-local-voice: ## Build pinned llama.cpp and the native NeuCodec decoder
	@./app/ZEOPlayground/build-local-voice.sh

app-local-voice-models: ## Fetch gated NeuTTS weights and verify upstream digests
	@./app/ZEOPlayground/prepare-local-voice.sh

app-local-summary-model: ## Fetch the pinned local meeting-summary model
	@./app/ZEOPlayground/prepare-local-summary.sh

app-local-summary-test: ## Exercise llama.cpp summary generation against a grounded meeting fixture
	@./app/ZEOPlayground/test-local-summary.sh

app-local-voice-test: ## Verify native binaries, linkage, refusal and installed model digests
	@./app/ZEOPlayground/test-local-voice.sh

app-recording-transcriber-test: ## Exercise macOS 26 long-form transcription on a local audio fixture
	@./app/ZEOPlayground/test-recording-transcriber.sh

app-live-speech-test: ## Stream audio buffers through the macOS 26 long-form transcription channel
	@./app/ZEOPlayground/test-live-speech-transcriber.sh

protocol-check: ## Frontend POC has no runtime protocol adapter
	@! rg -n 'URLSession|zeo\.surface-spec|zeo\.surface-moment' app/ZEOPlayground

.PHONY: verify-python
verify-python: ## Python format, lint, tests, wheel/sdist isolation, and installed entry point
	@echo "${BLUE}Running Python doctrine gate...${RESET}"
	@echo ""
	@echo "${BLUE}[1/5] format-check${RESET}"
	@$(MAKE) --no-print-directory format-check
	@echo ""
	@echo "${BLUE}[2/5] lint${RESET}"
	@$(MAKE) --no-print-directory lint
	@echo ""
	@echo "${BLUE}[3/5] release-fragment${RESET}"
	@$(UV) run python scripts/check_release_fragment.py
	@echo ""
	@echo "${BLUE}[4/5] test${RESET}"
	@$(MAKE) --no-print-directory test
	@echo ""
	@echo "${BLUE}[5/5] Python distribution coexistence${RESET}"
	@$(UV) run python scripts/check_python_distribution.py
	@echo ""
	@echo "${GREEN}=== make verify-python GREEN ===${RESET}"

.PHONY: build-go
build-go: ## Build the Go product binary without replacing Python zeo on PATH
	@mkdir -p bin
	@go build -o bin/zeo ./cmd/zeo

.PHONY: app-v0-help app-v0-build app-v0-daemon-install app-v0-daemon-start app-v0-daemon-stop app-v0-daemon-status app-v0-preflight app-v0-integrate
app-v0-help: ## Print the APP-V0 activation and canary sequence
	@echo ""
	@echo "${YELLOW}APP-V0 safe path${RESET}"
	@echo "  1. Read docs/github-app-delivery.md completely."
	@echo "  2. Run: make app-v0-build"
	@echo "  3. Run once: make app-v0-daemon-install"
	@echo "  4. Run: make app-v0-daemon-start"
	@echo "  5. Verify: make app-v0-daemon-status"
	@echo "  6. Complete the documented GitHub App and Keychain ceremony."
	@echo "  7. Obtain a machine-generated, secret-free transaction JSON. Do not hand-author it."
	@echo "  8. Run: make app-v0-preflight APP_V0_TRANSACTION=/absolute/path.json"
	@echo "  9. Canary only: make app-v0-integrate APP_V0_TRANSACTION=/absolute/path.json APP_V0_CONFIRM=MERGE_EXACT_HEAD"
	@echo " 10. Require the two App checks only after the canary is independently certified."
	@echo ""
	@echo "The integrate target can merge a PR. The preflight target cannot."

app-v0-build: build-go ## Build bin/zeo for APP-V0 without installing or starting anything
	@echo "${GREEN}APP-V0 binary ready at $(REPO_ROOT)/bin/zeo${RESET}"

app-v0-daemon-install: app-v0-build ## Install the local launchd definition; does not start it
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}APP-V0 daemon installation requires macOS${RESET}"; exit 1)
	@./bin/zeo daemon install
	@echo "${GREEN}launchd definition installed; run make app-v0-daemon-start${RESET}"

app-v0-daemon-start: app-v0-build ## Start or restart the installed ZEO launchd service
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}APP-V0 daemon start requires macOS${RESET}"; exit 1)
	@./bin/zeo daemon start
	@./bin/zeo daemon status

app-v0-daemon-stop: app-v0-build ## Stop the ZEO launchd service without deleting its state
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}APP-V0 daemon stop requires macOS${RESET}"; exit 1)
	@./bin/zeo daemon stop
	@./bin/zeo daemon status

app-v0-daemon-status: app-v0-build ## Read launchd installed/loaded/running state; never mutates it
	@./bin/zeo daemon status

app-v0-preflight: app-v0-build ## Check local APP-V0 prerequisites; never contacts GitHub or merges
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}APP-V0 production activation requires macOS${RESET}"; exit 1)
	@test -x /usr/bin/security || (echo "${RED}macOS Keychain command not found${RESET}"; exit 1)
	@test -n "$(APP_V0_TRANSACTION)" || (echo "${RED}Set APP_V0_TRANSACTION to an absolute transaction JSON path${RESET}"; exit 1)
	@case "$(APP_V0_TRANSACTION)" in /*) ;; *) echo "${RED}APP_V0_TRANSACTION must be an absolute path${RESET}"; exit 1;; esac
	@test -f "$(APP_V0_TRANSACTION)" || (echo "${RED}Transaction file not found: $(APP_V0_TRANSACTION)${RESET}"; exit 1)
	@python3 scripts/check_app_v0_transaction.py "$(APP_V0_TRANSACTION)"
	@./bin/zeo daemon status | python3 -c 'import json,sys; s=json.load(sys.stdin); assert s == {"installed": True, "loaded": True, "running": True}, f"daemon is not ready: {s}"'
	@echo "${GREEN}APP-V0 local preflight passed; GitHub installation and live authority are still verified by the integrate command${RESET}"

app-v0-integrate: app-v0-preflight ## CAN MERGE: execute one exact-head governed delivery transaction
	@test "$(APP_V0_CONFIRM)" = "MERGE_EXACT_HEAD" || (echo "${RED}Refusing: set APP_V0_CONFIRM=MERGE_EXACT_HEAD after reading the canary checklist${RESET}"; exit 1)
	@./bin/zeo delivery integrate --file "$(APP_V0_TRANSACTION)"

.PHONY: ci-usage-help ci-usage-build ci-usage-record ci-usage-show
ci-usage-help: ## Print the CI usage receipt walkthrough
	@sed -n '1,240p' docs/ci-usage.md

ci-usage-build: build-go ## Build the local binary used for CI usage receipts
	@echo "${GREEN}CI usage binary ready at $(REPO_ROOT)/bin/zeo${RESET}"

ci-usage-record: ci-usage-build ## Validate and persist one provider-neutral daily CI snapshot
	@test -n "$(CI_USAGE_SNAPSHOT)" || (echo "${RED}Set CI_USAGE_SNAPSHOT to a JSON file${RESET}"; exit 1)
	@./bin/zeo ci usage record --runtime-root "$(CI_USAGE_ROOT)" --file "$(CI_USAGE_SNAPSHOT)"

ci-usage-show: ci-usage-build ## Show persisted CI usage receipts for one UTC day
	@test -n "$(CI_USAGE_DATE)" || (echo "${RED}Set CI_USAGE_DATE to YYYY-MM-DD${RESET}"; exit 1)
	@./bin/zeo ci usage show --runtime-root "$(CI_USAGE_ROOT)" --date "$(CI_USAGE_DATE)"

.PHONY: verify-go meeting-runtime-test
meeting-runtime-test: ## Verify meeting protocol, ledger, authority, replay, and Unix-socket API
	@go test -count=1 ./internal/meetings ./internal/service

verify-go: ## Go format, vet, race tests, and portable Unit 1 crash gate
	@echo "${BLUE}Running Go Unit 1 gate...${RESET}"
	@test -z "$$(gofmt -l cmd contracts internal)" || (echo "${RED}Go files require gofmt${RESET}"; gofmt -l cmd contracts internal; exit 1)
	@go vet ./...
	@go test -count=1 -race ./...
	@echo "${GREEN}=== make verify-go GREEN ===${RESET}"

.PHONY: go-unit1-gate
go-unit1-gate: verify-go ## Portable Unit 1 gate

.PHONY: go-unit1-gate-macos
go-unit1-gate-macos: build-go ## Real macOS launchd, UDS, permission, restart, and fencing gate
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}go-unit1-gate-macos requires macOS${RESET}"; exit 1)
	@ZEO_RUN_LAUNCHD_TEST=1 ZEO_TEST_BINARY="$(REPO_ROOT)/bin/zeo" go test -count=1 -v ./internal/service/launchd -run TestRealLaunchdSmoke
	@echo "${GREEN}=== make go-unit1-gate-macos GREEN ===${RESET}"

.PHONY: verify-full
verify-full: ## Full gate: clean caches + fresh install + verify
	@echo "${BLUE}Running FULL verification (fresh install)...${RESET}"
	@$(MAKE) --no-print-directory clean-caches
	@$(MAKE) --no-print-directory setup
	@$(MAKE) --no-print-directory verify
	@echo ""
	@echo "${GREEN}=== make verify-full GREEN ===${RESET}"

.PHONY: format
format: ## Format code with ruff
	@echo "${BLUE}Formatting code with ruff...${RESET}"
	@if $(UV) run ruff --version >/dev/null 2>&1; then $(UV) run ruff format $(SRC) $(TESTS); $(UV) run ruff check --fix $(SRC) $(TESTS); else echo "${YELLOW}ruff not found, skipping format${RESET}"; fi

.PHONY: format-check
format-check: ## Check formatting only
	@echo "${BLUE}Checking formatting with ruff...${RESET}"
	@if $(UV) run ruff --version >/dev/null 2>&1; then $(UV) run ruff format --check $(SRC) $(TESTS); else echo "${YELLOW}ruff not found, skipping format-check${RESET}"; fi

.PHONY: lint
lint: ## Run ruff linter
	@echo "${BLUE}Running ruff linter...${RESET}"
	@if $(UV) run ruff --version >/dev/null 2>&1; then $(UV) run ruff check $(SRC) $(TESTS); else echo "${YELLOW}ruff not found, skipping lint${RESET}"; fi

.PHONY: typecheck
typecheck: ## Run mypy strict type checking
	@echo "${BLUE}Running mypy...${RESET}"
	@if $(UV) run mypy --version >/dev/null 2>&1; then $(UV) run mypy $(SRC); else echo "${YELLOW}mypy not found, skipping typecheck${RESET}"; fi

.PHONY: test
test: ## Run test suite via uv pytest
	@echo "${BLUE}Running pytest suite via uv...${RESET}"
	@$(UV) run pytest -q

.PHONY: dogfood
dogfood: ## Run zeo against sovereignagents sows repo
	@echo "${BLUE}Dogfooding zeo...${RESET}"
	@if [ -d "../sovereignagents-sows" ]; then $(UV) run zeo ../sovereignagents-sows; elif [ -d "../org" ]; then $(UV) run zeo ../org; else echo "${YELLOW}No target corpus found at ../sovereignagents-sows or ../org${RESET}"; fi

.PHONY: check-base-fresh
check-base-fresh: ## branch-gates (RULING-324): fail if HEAD's merge-base with origin/main is behind main's tip
	@$(UV) run zeo check-base-fresh .

.PHONY: install-tool
install-tool: ## Install zeo CLI globally via uv tool
	@echo "${BLUE}Installing zero-employee as global uv tool...${RESET}"
	@$(UV) tool install --force .
	@echo "${GREEN}✓ zeo installed as global uv tool${RESET}"

.PHONY: clean-caches
clean-caches: ## Clear test, lint, and Python bytecode caches
	@echo "${BLUE}Clearing caches...${RESET}"
	@rm -rf .coverage .mypy_cache .pytest_cache .ruff_cache
	@find . -type d -name "__pycache__" -not -path "./$(VENV_NAME)/*" -exec rm -rf {} + 2>/dev/null || true
	@find . -type f -name "*.pyc" -not -path "./$(VENV_NAME)/*" -delete 2>/dev/null || true
	@echo "${GREEN}✓ Caches cleared${RESET}"

.PHONY: clean
clean: clean-caches ## Remove build artifacts and caches
	@echo "${BLUE}Cleaning build artifacts...${RESET}"
	@rm -rf build/ dist/ *.egg-info src/*.egg-info
	@echo "${GREEN}✓ Clean complete${RESET}"

.PHONY: clean-all
clean-all: clean ## Remove build artifacts and virtual environment
	@echo "${BLUE}Removing virtual environment...${RESET}"
	@rm -rf $(VENV_NAME)
	@echo "${GREEN}✓ Clean all complete${RESET}"

.PHONY: verify-console
verify-console: ## Opt-in native Operator console feasibility and isolated real tmux proof
	@ZEO_RUN_CONSOLE_VIEW_TEST=1 go test -race -count=1 ./internal/consoleview ./internal/service
	@./app/ZEOPlayground/build-operator-console-v2.sh
	@swift test --package-path app/ConsoleRenderer -c release --disable-automatic-resolution
	@./app/ZEOPlayground/test-operator-console-v1.sh

``````

### app/ConsoleRenderer/Package.swift

SHA-256: a504d447598d71ac84a04bd1983cffe1782527bbf6dc8f5ee4092ce73d75e6bf

``````text
// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "ZEOConsoleRenderer",
    platforms: [.macOS(.v14)],
    products: [.library(name: "ZEOConsoleRenderer", type: .dynamic, targets: ["ZEOConsoleRenderer"])],
    dependencies: [
        .package(url: "https://github.com/migueldeicaza/SwiftTerm.git",
                 revision: "5d14406844143538cd8f8851d2d8a67c1fe443e5")
    ],
    targets: [.target(name: "ZEOConsoleRenderer", dependencies: [
        .product(name: "SwiftTerm", package: "SwiftTerm")
    ]), .testTarget(name: "ConsoleRendererTests", dependencies: ["ZEOConsoleRenderer",
        .product(name: "SwiftTerm", package: "SwiftTerm")
    ])],
    swiftLanguageModes: [.v5]
)

``````

### app/ConsoleRenderer/Tests/ConsoleRendererTests/EffectsTests.swift

SHA-256: d18255d1869b9664163ad74dc042a5527bb482990c7d7f327fcb139b5d0baeb5

``````text
import AppKit
import XCTest
import SwiftTerm
import ZEOConsoleRenderer

@MainActor
final class EffectsTests: XCTestCase {
    func testHostileBytesReachCallbacksButCannotChangeClipboard() {
        _ = NSApplication.shared
        let bytes = Array("\u{1b}]52;c;Y2FuYXJ5\u{7}\u{1b}]52;c;?\u{7}\u{1b}[6n\u{7}".utf8)
        let probe = EffectProbe()
        let terminal = TerminalView(frame: NSRect(x: 0, y: 0, width: 800, height: 400))
        terminal.terminalDelegate = probe
        terminal.feed(byteArray: bytes[...])
        XCTAssertGreaterThan(probe.copies, 0, "fixture must exercise OSC clipboard callback")
        XCTAssertGreaterThan(probe.sends, 0, "fixture must exercise terminal reply callback")
        XCTAssertGreaterThan(probe.bells, 0, "fixture must exercise bell callback")
        let board = NSPasteboard.general
        let before = board.changeCount
        let screen = ConsoleScreen(frame: terminal.frame)
        screen.display(screen: Data(bytes), columns: 80, rows: 24, cursorX: 0, cursorY: 0)
        XCTAssertEqual(board.changeCount, before)
        XCTAssertNil(screen.clipboardRead(source: terminal))
        // Exercise delegated interaction callbacks as well as terminal bytes.
        screen.send(source: terminal, data: bytes[...])
        screen.requestOpenLink(source: terminal, link: "https://example.invalid/console-canary", params: [:])
        screen.iTermContent(source: terminal, content: bytes[...])
        XCTAssertEqual(board.changeCount, before)
    }
}

private final class EffectProbe: TerminalViewDelegate {
    var copies = 0
    var sends = 0
    var bells = 0
    func sizeChanged(source: TerminalView, newCols: Int, newRows: Int) {}
    func setTerminalTitle(source: TerminalView, title: String) {}
    func hostCurrentDirectoryUpdate(source: TerminalView, directory: String?) {}
    func send(source: TerminalView, data: ArraySlice<UInt8>) { sends += 1 }
    func scrolled(source: TerminalView, position: Double) {}
    func requestOpenLink(source: TerminalView, link: String, params: [String: String]) {}
    func bell(source: TerminalView) { bells += 1 }
    func clipboardCopy(source: TerminalView, content: Data) { copies += 1 }
    func clipboardRead(source: TerminalView) -> Data? { nil }
    func iTermContent(source: TerminalView, content: ArraySlice<UInt8>) {}
    func rangeChanged(source: TerminalView, startY: Int, endY: Int) {}
}

``````

### app/ZEOPlayground/OperatorConsole.swift

SHA-256: 6a8b20e21b80379e7f37a1f67a7aaafdf44972014b811d52709fe1d096f13600

``````text
#if ZEO_OPERATOR_CONSOLE
import SwiftUI
import AppKit
import Darwin
import ZEOConsoleRenderer

struct ConsoleSeat: Decodable, Identifiable, Sendable {
    let id: String
    let organization: String
    let project: String
    let seat: String
    let expires_at: String
    let access: String
}

struct ConsoleSnapshot: Decodable, Sendable {
    let id: String
    let observed_at: String
    let columns: Int
    let rows: Int
    let cursor_x: Int
    let cursor_y: Int
    let screen: Data
}

enum ConsoleSocket {
    struct Failure: Error, LocalizedError {
        let message: String
        var code: String = ""
        var errorDescription: String? { message }
    }

    /// A local Unix socket only. The selected runtime is in the same-user trust
    /// domain. This does not authenticate a human or grant organizational access.
    static func call<T: Decodable & Sendable>(_ socketPath: String, method: String,
                                              id: String? = nil) throws -> T {
        let fd = Darwin.socket(AF_UNIX, SOCK_STREAM, 0)
        guard fd >= 0 else { throw Failure(message: "Cannot open the runtime connection.") }
        defer { Darwin.close(fd) }
        var timeout = timeval(tv_sec: 3, tv_usec: 0)
        var one: Int32 = 1
        setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &timeout, socklen_t(MemoryLayout.size(ofValue: timeout)))
        setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &timeout, socklen_t(MemoryLayout.size(ofValue: timeout)))
        setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, &one, socklen_t(MemoryLayout.size(ofValue: one)))
        var address = sockaddr_un()
        address.sun_family = sa_family_t(AF_UNIX)
        address.sun_len = UInt8(MemoryLayout<sockaddr_un>.size)
        let path = Array(socketPath.utf8) + [0]
        guard path.count <= MemoryLayout.size(ofValue: address.sun_path) else {
            throw Failure(message: "The runtime socket path is too long.")
        }
        withUnsafeMutableBytes(of: &address.sun_path) { $0.copyBytes(from: path) }
        let connected = withUnsafePointer(to: &address) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) {
                Darwin.connect(fd, $0, socklen_t(MemoryLayout<sockaddr_un>.size))
            }
        }
        guard connected == 0 else { throw Failure(message: "Runtime unavailable. Reconnect when it is running.") }
        var uid: uid_t = 0
        var gid: gid_t = 0
        guard getpeereid(fd, &uid, &gid) == 0, uid == getuid() else {
            throw Failure(message: "Runtime belongs to a different local user.")
        }
        let requestID = UUID().uuidString
        let params: [String: String] = id.map { ["id": $0] } ?? [:]
        let body = try JSONSerialization.data(withJSONObject: [
            "api_version": 1, "request_id": requestID, "method": method, "params": params
        ])
        var length = UInt32(body.count).bigEndian
        var packet = withUnsafeBytes(of: &length) { Data($0) }
        packet.append(body)
        try packet.withUnsafeBytes { raw in
            var offset = 0
            while offset < raw.count {
                let written = Darwin.write(fd, raw.baseAddress!.advanced(by: offset), raw.count - offset)
                if written < 0 && errno == EINTR { continue }
                guard written > 0 else { throw Failure(message: "Runtime connection interrupted.") }
                offset += written
            }
        }
        func read(_ count: Int) throws -> Data {
            var bytes = [UInt8](repeating: 0, count: count)
            try bytes.withUnsafeMutableBytes { raw in
                var offset = 0
                while offset < count {
                    let received = Darwin.read(fd, raw.baseAddress!.advanced(by: offset), count - offset)
                    if received < 0 && errno == EINTR { continue }
                    guard received > 0 else { throw Failure(message: "Runtime connection interrupted.") }
                    offset += received
                }
            }
            return Data(bytes)
        }
        let header = try read(4)
        let size = header.reduce(0) { ($0 << 8) | Int($1) }
        guard size > 0 && size <= 1 << 20 else { throw Failure(message: "Runtime response exceeded its limit.") }
        let data = try read(size)
        guard let envelope = try JSONSerialization.jsonObject(with: data) as? [String: Any],
              envelope["api_version"] as? Int == 1, envelope["request_id"] as? String == requestID else {
            throw Failure(message: "Runtime response did not match this request.")
        }
        if let error = envelope["error"] as? [String: String] {
            let detail = error["message"] ?? ""
            let explanation: String
            switch detail {
            case "console.endpoint_changed": explanation = "The admitted process changed. Its replacement is not admitted to this view."
            case "console.admission_expired": explanation = "This console's viewing permission has expired."
            case "console.admission_changed", "console.admission_unavailable": explanation = "This console's admission was withdrawn or changed."
            case "console.geometry_changed": explanation = "The pane is resizing. Waiting for a stable screen…"
            case "console.unsafe_store", "console.invalid_admission": explanation = "The runtime console configuration needs repair."
            default: explanation = "This console is unavailable. Check its admission and reconnect."
            }
            throw Failure(message: explanation, code: detail)
        }
        guard let result = envelope["result"] else { throw Failure(message: "Runtime response is incomplete.") }
        return try JSONDecoder().decode(T.self, from: JSONSerialization.data(withJSONObject: result))
    }
}

@MainActor
struct OperatorConsoleWindow: View {
    @AppStorage("operatorConsoleRuntimeRoot") private var root = ""
    @State private var seats: [ConsoleSeat] = []
    @State private var selected: String?
    @State private var snapshot: ConsoleSnapshot?
    @State private var message = "Choose an explicitly configured runtime folder."
    @State private var revision = UUID()
    @State private var paused = false

    private var socketPath: String { root + "/service/zeo.sock" }

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Operator consoles").font(.headline)
                Text("Read-only feasibility").foregroundStyle(.secondary)
                Spacer()
                Button("Choose Runtime…", action: chooseRuntime)
                Button("Reconnect") { revision = UUID() }
            }.padding()
            HSplitView {
                List(seats, selection: $selected) { seat in
                    VStack(alignment: .leading) {
                        Text(seat.seat).font(.headline)
                        Text("\(seat.organization) / \(seat.project)").font(.caption)
                        Text(String(seat.id.suffix(8))).font(.caption2).foregroundStyle(.secondary)
                    }.tag(seat.id)
                }.frame(minWidth: 210, idealWidth: 240)
                VStack(alignment: .leading) {
                    if let snapshot {
                        ConsoleScreenView(snapshot: snapshot)
                            .accessibilityLabel("Read-only terminal snapshot")
                        HStack {
                            Text("Observed \(snapshot.observed_at) · \(snapshot.columns) × \(snapshot.rows)")
                            Spacer()
                            Toggle("Pause updates to select text", isOn: $paused)
                        }.font(.caption)
                    } else {
                        ContentUnavailableView("No console displayed", systemImage: "terminal",
                                               description: Text(message))
                    }
                }.padding(12).frame(minWidth: 550)
            }
            HStack {
                Text(message)
                Spacer()
                Text("Operator-configured viewing · Input disabled · Authority unverified")
            }.font(.caption).foregroundStyle(.secondary).padding()
        }
        .frame(minWidth: 850, minHeight: 550)
        .task(id: root + revision.uuidString) {
            snapshot = nil; seats = []; selected = nil
            guard !root.isEmpty else { return }
            let socket = socketPath
            while !Task.isCancelled {
                do {
                    let loaded: [ConsoleSeat] = try await Task.detached {
                        try ConsoleSocket.call(socket, method: "console.list")
                    }.value
                    guard !Task.isCancelled else { return }
                    seats = loaded
                    if let id = selected, !seats.contains(where: { $0.id == id }) {
                        snapshot = nil
                        selected = nil
                    }
                    // Do not silently move to another actor when admission ends.
                    if seats.isEmpty { message = "No admitted panes. Unmapped and expired panes are hidden." }
                    else if selected == nil { message = "Select an admitted seat." }
                    try await Task.sleep(for: .seconds(3))
                } catch {
                    guard !Task.isCancelled else { return }
                    seats = []; selected = nil; snapshot = nil
                    message = error.localizedDescription
                    return
                }
            }
        }
        .task(id: (selected ?? "") + root + revision.uuidString) {
            snapshot = nil; paused = false
            guard let id = selected else { return }
            let socket = socketPath
            while !Task.isCancelled {
                do {
                    let observed: ConsoleSnapshot = try await Task.detached {
                        try ConsoleSocket.call(socket, method: "console.snapshot", id: id)
                    }.value
                    guard !Task.isCancelled, selected == id, observed.id == id else { return }
                    guard observed.columns > 0, observed.columns <= 1000, observed.rows > 0,
                          observed.rows <= 500, observed.screen.count <= 256 << 10 else {
                        throw ConsoleSocket.Failure(message: "Console observation exceeded its limits.")
                    }
                    if !paused { snapshot = observed }
                    message = paused ? "Display paused. Admission is still checked." : "Screen snapshots only; closing this window leaves the actor running."
                    try await Task.sleep(for: .seconds(1))
                } catch {
                    guard !Task.isCancelled else { return }
                    snapshot = nil
                    message = error.localizedDescription
                    if let failure = error as? ConsoleSocket.Failure,
                       failure.code == "console.geometry_changed" {
                        // Clear the mismatched frame. Retry only this transient
                        // condition; every retry repeats full admission checks.
                        try? await Task.sleep(for: .seconds(1))
                        continue
                    }
                    return // No silent successor attachment or indefinite stale display.
                }
            }
        }
    }

    private func chooseRuntime() {
        let panel = NSOpenPanel()
        panel.canChooseDirectories = true
        panel.canChooseFiles = false
        panel.allowsMultipleSelection = false
        panel.message = "Choose the runtime folder containing service/zeo.sock and its explicit console admissions."
        if panel.runModal() == .OK, let url = panel.url {
            root = url.resolvingSymlinksInPath().path
            revision = UUID()
        }
    }
}

private struct ConsoleScreenView: NSViewRepresentable {
    let snapshot: ConsoleSnapshot
    func makeNSView(context: Context) -> ConsoleScreen { ConsoleScreen(frame: .zero) }
    func updateNSView(_ view: ConsoleScreen, context: Context) {
        view.display(screen: snapshot.screen, columns: snapshot.columns, rows: snapshot.rows,
                     cursorX: snapshot.cursor_x, cursorY: snapshot.cursor_y)
    }
}

struct OperatorConsoleCommands: Commands {
    @Environment(\.openWindow) private var openWindow
    var body: some Commands {
        CommandMenu("Operator") {
            Button("Open Consoles") { openWindow(id: "operator-consoles") }
                .keyboardShortcut("k", modifiers: [.command, .shift])
        }
    }
}
#endif

``````

### app/ZEOPlayground/test-real-console-read-v1.sh

SHA-256: dafab78c4604d56b3457a22e69ce61d230f11a7f12e6472e5197515c82c843a6

``````text
#!/bin/bash
# Explicitly selected one-seat read trial; never admit or send input here.
set -euo pipefail
cd "$(dirname "$0")/../.."
[[ $# == 3 ]] || { echo "usage: $0 SOCKET ADMISSION_ID PRIVATE_PNG" >&2; exit 2; }
renderer="$(swift build --package-path app/ConsoleRenderer -c release --show-bin-path)"
swiftc -parse-as-library -D ZEO_OPERATOR_CONSOLE -warnings-as-errors \
  -target arm64-apple-macos14.0 \
  -I "$renderer/Modules" -L "$renderer" -lZEOConsoleRenderer \
  -Xlinker -rpath -Xlinker "$renderer" \
  -framework SwiftUI -framework AppKit -framework CryptoKit \
  app/ZEOPlayground/OperatorConsole.swift app/ZEOPlaygroundTests/ConsoleRealRead.swift \
  -o build/console-feasibility/real-read
build/console-feasibility/real-read "$1" "$2" "$3"

``````

### app/ZEOPlaygroundTests/ConsoleRealRead.swift

SHA-256: 6adca4a21705cc2751d90d81ffbb3378408f54f9ab7f8c68ea8dee961d897803

``````text
#if ZEO_OPERATOR_CONSOLE
import Foundation
import AppKit
import CryptoKit
import ZEOConsoleRenderer

@main
struct ConsoleRealRead {
    @MainActor
    static func main() throws {
        guard CommandLine.arguments.count == 4 else { fatalError("socket, admission ID and private PNG destination required") }
        let socket = CommandLine.arguments[1], id = CommandLine.arguments[2]
        let rows: [ConsoleSeat] = try ConsoleSocket.call(socket, method: "console.list")
        guard rows.count == 1, rows[0].id == id else { fatalError("trial requires exactly one explicitly selected admission") }
        _ = NSApplication.shared
        let window = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 1400, height: 900),
                              styleMask: [.titled], backing: .buffered, defer: false)
        window.title = "ZEO real-seat read-only trial — authority unverified"
        let view = ConsoleScreen(frame: NSRect(x: 0, y: 0, width: 1400, height: 900))
        window.contentView = view
        window.orderFront(nil)
        view.layoutSubtreeIfNeeded()
        var hashes = Set<String>()
        for _ in 0..<10 {
            let snapshot: ConsoleSnapshot = try ConsoleSocket.call(socket, method: "console.snapshot", id: id)
            guard snapshot.id == id, !snapshot.screen.isEmpty else { fatalError("wrong or empty frame") }
            hashes.insert(SHA256.hash(data: snapshot.screen).map { String(format: "%02x", $0) }.joined())
            view.display(screen: snapshot.screen, columns: snapshot.columns, rows: snapshot.rows,
                         cursorX: snapshot.cursor_x, cursorY: snapshot.cursor_y)
            RunLoop.current.run(until: Date().addingTimeInterval(1))
        }
        guard let bitmap = view.bitmapImageRepForCachingDisplay(in: view.bounds) else { fatalError("no render") }
        view.cacheDisplay(in: view.bounds, to: bitmap)
        guard let png = bitmap.representation(using: .png, properties: [:]) else { fatalError("no PNG") }
        let destination = URL(fileURLWithPath: CommandLine.arguments[3])
        try png.write(to: destination, options: .atomic)
        try FileManager.default.setAttributes([.posixPermissions: 0o600], ofItemAtPath: destination.path)
        window.orderOut(nil)
        print("PASS real admitted seat: 10 native socket/render observations; distinct frames=\(hashes.count); no input; perceptual verdict pending")
    }
}
#endif

``````

### docs/operator-console-review-20260907.md

SHA-256: e1c0f6cd509793e32c7af648b915ce6fd940d70e5c424973c4a7024566837824

``````text
# Operator console postmerge review

Created: 2026-09-07. Status: implementation review. Supersedes no historical evidence; supplements operator-console-feasibility.md and merged PR 90.

Admission is trusted local operator configuration. Evidence and entitlement are nonempty bounded text, not typed or resolved authority references. This read-only experiment establishes process continuity using OS birth identities, not seat authority, GitHub identity or protection against another process running as the same user. Only explicit admissions appear; expiry and withdrawal remove ordinary rows within the next three-second roster refresh. Selection is never transferred to another row automatically. Malformed files still report repair required.

Only the selected pane is captured, once per second after completion. No background capture occurs for other admitted rows. A roster refresh reads admission files every three seconds. Changed geometry clears the old image, says the pane is resizing, and retries after one second with full identity/admission checks. Other refusals clear the image and require reconnection. These UI branches require Rod's perceptual verdict.

Capture uses an exact absolute socket and numeric pane ID. Moving the same pane process between tmux sessions preserves admission; session/window names are not its authority boundary. A server replacement at the same socket, even reusing the pane number, refuses. Pane-root process replacement also refuses. Same-user admission-file mutation is outside this experiment's security boundary.

The 256 KiB subprocess cap now wraps a private bytes.Buffer rather than embedding it. Embedding promoted ReadFrom, which allowed os/exec's io.Copy fast path to bypass Write; a real subprocess emitting 768 KiB demonstrated the defect. New tests fail against merged PR 90 and pass with this fix. The two-second subprocess timeout is separately exercised with a stalled helper. Each capture uses up to three subprocesses; this is not an end-to-end two-second deadline. The native socket has three-second per-I/O timeouts, not a total transaction deadline against a malicious same-user server.

SwiftTerm callback tests use real OSC 52, DSR and bell bytes and a positive-control delegate. Production rendering leaves clipboard changeCount unchanged and returns nil for clipboard reads. Reply, link, bell and iTerm delegates have no external action implementations. The test exercises these callbacks; it does not instrument the whole operating system to prove absence of every possible side effect. No PTY, process-terminal or input writer exists in this wrapper.

The real read harness requires exactly one already-configured admission ID, renders ten snapshots and writes a private PNG. It never admits arbitrary panes, sends input or terminates actors. This proof and synthetic tests do not establish lossless streaming, spinner fidelity, deliberate input, sleep recovery or daily-use acceptance.

``````

### docs/terminal-pending-cancellation-20260907.md

SHA-256: 4910cf90a43066953625e8690572f34b909b43c32869377743da5e9053ef61bb

``````text
# Cancel an unactivated console launch

Created 2026-09-07. This operation recovers reservations from pending launches;
full provider retirement and restoration remain separate lifecycle operations.

```
zeo terminal cancel-pending --runtime-root /absolute/private/runtime --id launch-id
```

The authenticated runtime-owner API accepts only the recorded ID. It appends
CANCELLED under the same journal lock as activation redemption. Eligible states
are INTENDED, TARGET_RESERVED, CHILD_STARTED, or RECOVERY_REQUIRED with no prior
activation verification or provider evidence. Expiry does not prevent cancellation.
If activation won first, cancellation refuses. Activated, provider-started and
stopped histories retain their reservations. Generic Advance cannot bypass these
checks, and journal replay validates the same invariants.

A successful cancellation permanently revokes the old intent and nonce. Repeating
it returns the same receipt without appending another event. A new ID, immutable
specification and fresh nonce may reuse the target/workspace claim. Reusing the old
ID returns its cancelled state; it never restarts. Reusing the old nonce is refused.
The cancelled spec and journal remain on disk as evidence.

No process observation is interpreted as proof of death. Cancellation neither
signals nor deletes any process, pane, session, worktree or organizational binding.
It revokes pending launch permission; it does not prove physical target vacancy.
An old in-flight tmux creation can still finish, but the cancelled intent cannot
advance or redeem. If a target remains occupied, normal new-session refusal
preserves it. Use a fresh launch only after the target is actually available;
never respawn or kill a pane to make the cancellation receipt look successful.

A lost reply is reconciled by repeating cancel-pending or reading the journal.
Before durable linking, a write failure leaves the old reservation. After linking,
the complete cancellation is visible; replay accepts the event and old activation
remains refused. The tests inject error returns at hooks after successful storage
operations. They do not interrupt the process or force write, sync or link system
calls to fail, and do not establish power-loss or storage-hardware guarantees.

This retains the existing same-UID private-socket operator boundary and grants no
organizational/effect authority. It is not a per-seat authorization mechanism.
No production actor is terminated by this command. Older binaries do not recognize
CANCELLED and fail closed when reading such a journal; mixed-version execution or
rollback requires the existing controlled-cutover gate. Development and canaries
use isolated journals; no production journal is migrated here.

``````

### internal/consoleview/review_test.go

SHA-256: 10bc6a2ae8d46b9558bf1d6e78df022d140527025dc1ad0e16b7eae8140c9edb

``````text
package consoleview

import (
	"context"
	"encoding/json"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
)

func TestRosterOmitsExpiredButRetainsValidAdmissions(t *testing.T) {
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	s := Store{Root: root}
	if err := os.Mkdir(s.dir(), 0o700); err != nil {
		t.Fatal(err)
	}
	a := Admission{ID: "view_00000000000000000000000000000001", Organization: "fixture", Project: "fixture", Seat: "one", Evidence: "operator attestation", Entitlement: "configured, not verified", Tmux: "/usr/bin/unused", Socket: "/unused", Pane: "%1", Server: processidentity.Identity{PID: 1}, Process: processidentity.Identity{PID: 2}, ExpiresAt: time.Now().Add(time.Hour)}
	write := func(a Admission) {
		t.Helper()
		data, _ := json.Marshal(a)
		if err := os.WriteFile(filepath.Join(s.dir(), a.ID+".json"), data, 0o600); err != nil {
			t.Fatal(err)
		}
	}
	write(a)
	expired := a
	expired.ID = "view_00000000000000000000000000000002"
	expired.ExpiresAt = time.Now().Add(-time.Minute)
	write(expired)
	rows, err := s.List()
	if err != nil || len(rows) != 1 || rows[0].ID != a.ID {
		t.Fatalf("expired entry poisoned live roster: rows=%v err=%v", rows, err)
	}
	if _, err := s.Load(expired.ID); err == nil {
		t.Fatal("expiry no longer refuses content")
	}
	if err := os.Remove(filepath.Join(s.dir(), a.ID+".json")); err != nil {
		t.Fatal(err)
	}
	rows, err = s.List()
	if err != nil || len(rows) != 0 {
		t.Fatalf("withdrawal not removed: %v %v", rows, err)
	}
	if err := os.WriteFile(filepath.Join(s.dir(), a.ID+".json"), []byte("broken"), 0o600); err != nil {
		t.Fatal(err)
	}
	if _, err := s.List(); err == nil {
		t.Fatal("corruption silently hidden")
	}
}

func TestCaptureProcessOutputAndTimeoutBounds(t *testing.T) {
	// The test binary itself acts as the admitted executable; no provider or
	// provider runs. A shell wrapper execs the helper; both cases must refuse promptly.
	if os.Getenv("ZEO_VIEW_HELPER") != "" {
		t.Fatal("helper environment must not leak into tests")
	}
	exe, err := os.Executable()
	if err != nil {
		t.Fatal(err)
	}
	for _, mode := range []string{"oversize", "stall"} {
		t.Run(mode, func(t *testing.T) {
			ctx, cancel := context.WithTimeout(context.Background(), 3*time.Second)
			defer cancel()
			start := time.Now()
			// A short, private executable wrapper selects a test-only helper.
			wrapper := filepath.Join(t.TempDir(), "helper")
			body := "#!/bin/sh\nexec " + shellQuote(exe) + " -test.run=TestConsoleCommandHelper -- " + mode + "\n"
			if err := os.WriteFile(wrapper, []byte(body), 0o700); err != nil {
				t.Fatal(err)
			}
			data, err := command(ctx, Admission{Tmux: wrapper, Socket: "/unused"}, "unused")
			if err == nil || len(data) != 0 || time.Since(start) > 2800*time.Millisecond {
				t.Fatalf("limit failed: bytes=%d err=%v elapsed=%v", len(data), err, time.Since(start))
			}
		})
	}
}

func TestConsoleCommandHelper(t *testing.T) {
	args := os.Args
	if len(args) < 2 {
		return
	}
	switch args[len(args)-1] {
	case "oversize":
		_, _ = os.Stdout.Write([]byte(strings.Repeat("x", MaxSnapshot*3)))
		os.Exit(0)
	case "stall":
		time.Sleep(10 * time.Second)
		os.Exit(0)
	}
}

func shellQuote(value string) string { return "'" + strings.ReplaceAll(value, "'", "'\\''") + "'" }

func TestLiveServerReplacementAndPaneMovement(t *testing.T) {
	if os.Getenv("ZEO_RUN_CONSOLE_VIEW_TEST") != "1" {
		t.Skip("isolated real tmux test")
	}
	tmux, err := exec.LookPath("tmux")
	if err != nil {
		t.Fatal(err)
	}
	tmp, err := os.MkdirTemp("/tmp", "zeo-view-review-")
	if err != nil {
		t.Fatal(err)
	}
	root, err := filepath.EvalSymlinks(tmp)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { os.RemoveAll(root) })
	socket := filepath.Join(root, "test.sock")
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	run := func(args ...string) string {
		t.Helper()
		data, err := exec.CommandContext(ctx, tmux, append([]string{"-S", socket, "-f", "/dev/null"}, args...)...).CombinedOutput()
		if err != nil {
			t.Fatalf("tmux fixture: %v %s", err, data)
		}
		return strings.TrimSpace(string(data))
	}
	identity := ""
	t.Cleanup(func() {
		data, err := exec.Command(tmux, "-S", socket, "display-message", "-p", "#{pid}:#{start_time}").Output()
		if err == nil && strings.TrimSpace(string(data)) == identity {
			_ = exec.Command(tmux, "-S", socket, "kill-server").Run()
		}
	})
	start := func() string {
		pane := run("new-session", "-d", "-s", "one", "-P", "-F", "#{pane_id}", "/bin/sleep", "120")
		identity = run("display-message", "-p", "#{pid}:#{start_time}")
		time.Sleep(50 * time.Millisecond)
		return pane
	}
	pane := start()
	s := Store{Root: root}
	a, err := s.Admit(ctx, Admission{Organization: "fixture", Project: "fixture", Seat: "one", Evidence: "test-owned", Entitlement: "test-owned", Tmux: tmux, Socket: socket, Pane: pane, ExpiresAt: time.Now().Add(time.Hour)})
	if err != nil {
		t.Fatal(err)
	}
	run("new-session", "-d", "-s", "two", "/bin/sleep", "120")
	run("move-pane", "-d", "-s", pane, "-t", "two:")
	if _, err := s.Capture(ctx, a.ID); err != nil {
		t.Fatalf("same process moved to another session: %v", err)
	}
	// A new server can allocate the same pane number on the same socket path.
	run("kill-server")
	for i := 0; i < 100; i++ {
		if _, err := os.Stat(socket); os.IsNotExist(err) {
			break
		}
		time.Sleep(10 * time.Millisecond)
	}
	replacement := start()
	if replacement != pane {
		t.Fatalf("fixture did not reuse pane ID: %s vs %s", replacement, pane)
	}
	if frame, err := s.Capture(ctx, a.ID); err == nil || len(frame.Screen) != 0 {
		t.Fatal("replacement server inherited admission")
	}
}

``````

### internal/consoleview/view.go

SHA-256: 44a72948008cb47c02cb5678f6b6fa584bd951dd2a3488f1a361611ce72c6dfe

``````text
// Package consoleview exposes explicitly admitted, read-only tmux snapshots.
// It never launches actors, sends input, changes geometry, or attaches a tmux
// client. Admissions are local Operator configuration, not seat authority.
package consoleview

import (
	"bytes"
	"context"
	"crypto/rand"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
)

const MaxSnapshot = 256 << 10

var errExpired = errors.New("console.admission_expired")
var errWithdrawn = errors.New("console.admission_unavailable")

var idPattern = regexp.MustCompile(`^view_[0-9a-f]{32}$`)
var panePattern = regexp.MustCompile(`^%[0-9]+$`)

type Admission struct {
	ID           string                   `json:"id"`
	Organization string                   `json:"organization"`
	Project      string                   `json:"project"`
	Seat         string                   `json:"seat"`
	Evidence     string                   `json:"evidence"`
	Entitlement  string                   `json:"entitlement"`
	Tmux         string                   `json:"tmux"`
	Socket       string                   `json:"socket"`
	Pane         string                   `json:"pane"`
	Server       processidentity.Identity `json:"server"`
	Process      processidentity.Identity `json:"process"`
	ExpiresAt    time.Time                `json:"expires_at"`
}

type Row struct {
	ID           string    `json:"id"`
	Organization string    `json:"organization"`
	Project      string    `json:"project"`
	Seat         string    `json:"seat"`
	ExpiresAt    time.Time `json:"expires_at"`
	Access       string    `json:"access"`
}

type Snapshot struct {
	ID         string    `json:"id"`
	ObservedAt time.Time `json:"observed_at"`
	Columns    int       `json:"columns"`
	Rows       int       `json:"rows"`
	CursorX    int       `json:"cursor_x"`
	CursorY    int       `json:"cursor_y"`
	Screen     []byte    `json:"screen"`
}

type Store struct{ Root string }

func (s Store) dir() string { return filepath.Join(s.Root, "console-view") }

func (a Admission) validate() error {
	if !idPattern.MatchString(a.ID) || !panePattern.MatchString(a.Pane) || !filepath.IsAbs(a.Socket) || !filepath.IsAbs(a.Tmux) || a.ExpiresAt.IsZero() || a.Server.PID < 1 || a.Process.PID < 1 {
		return errors.New("console.invalid_admission")
	}
	for _, value := range []string{a.Organization, a.Project, a.Seat, a.Evidence, a.Entitlement} {
		if strings.TrimSpace(value) == "" || len(value) > 1024 || strings.ContainsAny(value, "\x00\r\n") {
			return errors.New("console.invalid_admission")
		}
	}
	return nil
}

// Admit captures kernel process births before writing an immutable mapping.
// The caller must already have independently established data entitlement.
func (s Store) Admit(ctx context.Context, a Admission) (Admission, error) {
	if !filepath.IsAbs(s.Root) || !a.ExpiresAt.After(time.Now()) || a.ExpiresAt.After(time.Now().Add(24*time.Hour)) {
		return Admission{}, errors.New("console.invalid_expiry_or_root")
	}
	canonicalRoot, err := filepath.EvalSymlinks(s.Root)
	if err != nil || canonicalRoot != s.Root {
		return Admission{}, errors.New("console.canonical_existing_root_required")
	}
	key := make([]byte, 16)
	if _, err := rand.Read(key); err != nil {
		return Admission{}, err
	}
	a.ID = "view_" + hex.EncodeToString(key)
	if !filepath.IsAbs(a.Tmux) || !filepath.IsAbs(a.Socket) || !panePattern.MatchString(a.Pane) {
		return Admission{}, errors.New("console.invalid_target")
	}
	current, err := inspect(ctx, a)
	if err != nil {
		return Admission{}, err
	}
	a.Server, a.Process = current.server, current.process
	if err := a.validate(); err != nil {
		return Admission{}, err
	}
	if err := os.MkdirAll(s.dir(), 0o700); err != nil {
		return Admission{}, err
	}
	if err := privateDir(s.dir()); err != nil {
		return Admission{}, err
	}
	data, err := json.Marshal(a)
	if err != nil {
		return Admission{}, err
	}
	file, err := os.OpenFile(filepath.Join(s.dir(), a.ID+".json"), os.O_WRONLY|os.O_CREATE|os.O_EXCL, 0o600)
	if err != nil {
		return Admission{}, err
	}
	_, writeErr := file.Write(data)
	syncErr := file.Sync()
	closeErr := file.Close()
	return a, errors.Join(writeErr, syncErr, closeErr)
}

func privateDir(path string) error {
	info, err := os.Lstat(path)
	if err != nil || !info.IsDir() || info.Mode().Perm()&0o077 != 0 {
		return errors.New("console.unsafe_store")
	}
	return nil
}

func (s Store) Load(id string) (Admission, error) {
	if !idPattern.MatchString(id) {
		return Admission{}, errors.New("console.invalid_id")
	}
	if err := privateDir(s.dir()); err != nil {
		return Admission{}, err
	}
	data, err := seatprofile.ReadPrivateDocument(filepath.Join(s.dir(), id+".json"))
	if err != nil {
		if _, statErr := os.Lstat(filepath.Join(s.dir(), id+".json")); errors.Is(statErr, os.ErrNotExist) {
			return Admission{}, errWithdrawn
		}
		return Admission{}, errors.New("console.admission_unavailable")
	}
	var a Admission
	d := json.NewDecoder(bytes.NewReader(data))
	d.DisallowUnknownFields()
	if d.Decode(&a) != nil || d.Decode(new(any)) != io.EOF || a.ID != id || a.validate() != nil {
		return Admission{}, errors.New("console.invalid_admission")
	}
	if !time.Now().Before(a.ExpiresAt) {
		return Admission{}, errExpired
	}
	return a, nil
}

func (s Store) List() ([]Row, error) {
	rows := []Row{}
	entries, err := os.ReadDir(s.dir())
	if errors.Is(err, os.ErrNotExist) {
		return rows, nil
	}
	if err != nil || privateDir(s.dir()) != nil {
		return nil, errors.New("console.unsafe_store")
	}
	for _, entry := range entries {
		if !strings.HasSuffix(entry.Name(), ".json") {
			continue
		}
		a, err := s.Load(strings.TrimSuffix(entry.Name(), ".json"))
		if errors.Is(err, errExpired) || errors.Is(err, errWithdrawn) {
			continue // No content or ordinary roster entry after expiry/withdrawal.
		}
		if err != nil {
			return nil, err // Malformed admissions remain an explicit repair state.
		}
		rows = append(rows, Row{a.ID, a.Organization, a.Project, a.Seat, a.ExpiresAt, "READ_ONLY_SNAPSHOT"})
	}
	sort.Slice(rows, func(i, j int) bool { return rows[i].ID < rows[j].ID })
	return rows, nil
}

type observation struct {
	server, process processidentity.Identity
	columns, rows   int
	x, y            int
}

func inspect(ctx context.Context, a Admission) (observation, error) {
	data, err := command(ctx, a, "display-message", "-p", "-t", a.Pane, "#{pid}|#{pane_id}|#{pane_pid}|#{pane_dead}|#{pane_width}|#{pane_height}|#{cursor_x}|#{cursor_y}")
	if err != nil {
		return observation{}, err
	}
	fields := strings.Split(strings.TrimSpace(string(data)), "|")
	if len(fields) != 8 || fields[1] != a.Pane || fields[3] != "0" {
		return observation{}, errors.New("console.pane_unavailable")
	}
	values := make([]int, 8)
	for _, i := range []int{0, 2, 4, 5, 6, 7} {
		values[i], err = strconv.Atoi(fields[i])
		if err != nil || values[i] < 0 {
			return observation{}, errors.New("console.geometry_invalid")
		}
	}
	if values[4] < 1 || values[5] < 1 || values[4] > 1000 || values[5] > 500 || values[6] >= values[4] || values[7] >= values[5] {
		return observation{}, errors.New("console.geometry_invalid")
	}
	server, err := processidentity.Observe(values[0])
	if err != nil {
		return observation{}, errors.New("console.server_unavailable")
	}
	process, err := processidentity.Observe(values[2])
	if err != nil || server.UID != uint32(os.Getuid()) || process.UID != server.UID {
		return observation{}, errors.New("console.process_unavailable")
	}
	return observation{server, process, values[4], values[5], values[6], values[7]}, nil
}

func (s Store) Capture(ctx context.Context, id string) (Snapshot, error) {
	a, err := s.Load(id)
	if err != nil {
		return Snapshot{}, err
	}
	before, err := inspect(ctx, a)
	if err != nil || before.server != a.Server || before.process != a.Process {
		return Snapshot{}, errors.New("console.endpoint_changed")
	}
	// Screen only: no global pane enumeration, no user buffer, and no control-mode
	// subscription to sibling panes. -e retains SGR, not arbitrary OSC content.
	data, err := command(ctx, a, "capture-pane", "-p", "-e", "-N", "-t", a.Pane)
	if err != nil {
		return Snapshot{}, err
	}
	after, err := inspect(ctx, a)
	if err != nil || after.server != a.Server || after.process != a.Process {
		return Snapshot{}, errors.New("console.endpoint_changed")
	}
	if after.columns != before.columns || after.rows != before.rows {
		return Snapshot{}, errors.New("console.geometry_changed")
	}
	// Revalidate withdrawal/expiry after subprocess work, before returning content.
	confirmed, err := s.Load(id)
	if err != nil || confirmed != a {
		return Snapshot{}, errors.New("console.admission_changed")
	}
	return Snapshot{id, time.Now().UTC(), after.columns, after.rows, after.x, after.y, data}, nil
}

// Do not embed bytes.Buffer: its promoted ReadFrom bypasses Write in io.Copy.
type limitedBuffer struct{ buffer bytes.Buffer }

func (b *limitedBuffer) Len() int      { return b.buffer.Len() }
func (b *limitedBuffer) Bytes() []byte { return b.buffer.Bytes() }

func (b *limitedBuffer) Write(p []byte) (int, error) {
	if b.Len()+len(p) > MaxSnapshot {
		return 0, errors.New("console.output_limit")
	}
	return b.buffer.Write(p)
}

func command(ctx context.Context, a Admission, args ...string) ([]byte, error) {
	ctx, cancel := context.WithTimeout(ctx, 2*time.Second)
	defer cancel()
	cmd := exec.CommandContext(ctx, a.Tmux, append([]string{"-N", "-S", a.Socket}, args...)...)
	cmd.Env = []string{"PATH=/usr/bin:/bin", "LC_ALL=C.UTF-8"}
	var output limitedBuffer
	cmd.Stdout = &output
	// Never reflect raw process errors or pane content through diagnostics.
	if err := cmd.Run(); err != nil {
		return nil, fmt.Errorf("console.capture_unavailable")
	}
	return output.Bytes(), nil
}

``````

### internal/service/launchd/launchd.go

SHA-256: 5573b080b891b9439239ae21c5c584ec4b2b02c8ce225d35c0c4d61bf221b83d

``````text
package launchd

import (
	"bytes"
	"context"
	"encoding/xml"
	"errors"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"strconv"
	"strings"

	"golang.org/x/sys/unix"
)

type Runner interface {
	Run(context.Context, string, ...string) ([]byte, error)
}

type ExecRunner struct{}

func (ExecRunner) Run(ctx context.Context, name string, args ...string) ([]byte, error) {
	return exec.CommandContext(ctx, name, args...).CombinedOutput()
}

type Config struct {
	Label                string
	Executable           string
	RuntimeRoot          string
	PlistPath            string
	Debug                bool
	SearchPath           string
	ClaudePermissionMode string
}

type Status struct {
	Installed bool `json:"installed"`
	Loaded    bool `json:"loaded"`
	Running   bool `json:"running"`
}

type Manager struct {
	Config             Config
	Runner             Runner
	UID                int
	afterInstallCommit func() error
}

func New(config Config) *Manager {
	if config.Label == "" {
		config.Label = "org.zeroemployee.zeo"
	}
	if config.PlistPath == "" {
		home, _ := os.UserHomeDir()
		config.PlistPath = filepath.Join(home, "Library", "LaunchAgents", config.Label+".plist")
	}
	return &Manager{Config: config, Runner: ExecRunner{}, UID: os.Getuid()}
}

func (m *Manager) domain() string  { return "gui/" + strconv.Itoa(m.UID) }
func (m *Manager) service() string { return m.domain() + "/" + m.Config.Label }

func (m *Manager) Install() error {
	data, err := Render(m.Config)
	if err != nil {
		return err
	}
	if err := os.MkdirAll(m.Config.RuntimeRoot, 0o700); err != nil {
		return err
	}
	if err := os.Chmod(m.Config.RuntimeRoot, 0o700); err != nil {
		return err
	}
	bindingRoot, err := openPrivateOwnedDirectory(filepath.Join(m.Config.RuntimeRoot, "bindings"), m.UID)
	if err != nil {
		return fmt.Errorf("binding root: %w", err)
	}
	defer bindingRoot.Close()
	if err := os.MkdirAll(filepath.Join(m.Config.RuntimeRoot, "service"), 0o700); err != nil {
		return err
	}
	dir := filepath.Dir(m.Config.PlistPath)
	if err := os.MkdirAll(dir, 0o700); err != nil {
		return err
	}
	file, err := os.CreateTemp(dir, ".zeo-plist-*")
	if err != nil {
		return err
	}
	temp := file.Name()
	defer os.Remove(temp)
	if err := file.Chmod(0o600); err != nil {
		file.Close()
		return err
	}
	if _, err := file.Write(data); err != nil {
		file.Close()
		return err
	}
	if err := file.Sync(); err != nil {
		file.Close()
		return err
	}
	if err := file.Close(); err != nil {
		return err
	}
	prior, err := capturePriorPlist(m.Config.PlistPath)
	if err != nil {
		return err
	}
	if err := bindingRoot.Revalidate(); err != nil {
		return fmt.Errorf("binding root changed before plist install: %w", err)
	}
	if err := os.Rename(temp, m.Config.PlistPath); err != nil {
		return err
	}
	if m.afterInstallCommit != nil {
		if err := m.afterInstallCommit(); err != nil {
			return rollbackInstallError(dir, m.Config.PlistPath, prior, err)
		}
	}
	parent, err := os.Open(dir)
	if err == nil {
		err = parent.Sync()
		parent.Close()
	}
	if err != nil {
		return err
	}
	if err := bindingRoot.Revalidate(); err != nil {
		return rollbackInstallError(dir, m.Config.PlistPath, prior, fmt.Errorf("binding root changed during plist install: %w", err))
	}
	return nil
}

type privateOwnedDirectory struct {
	path string
	uid  int
	fd   int
	stat unix.Stat_t
}

func openPrivateOwnedDirectory(path string, uid int) (*privateOwnedDirectory, error) {
	var observed unix.Stat_t
	err := unix.Lstat(path, &observed)
	if errors.Is(err, os.ErrNotExist) {
		if err := os.Mkdir(path, 0o700); err != nil && !errors.Is(err, os.ErrExist) {
			return nil, err
		}
		err = unix.Lstat(path, &observed)
	}
	if err != nil {
		return nil, err
	}
	if observed.Mode&unix.S_IFMT == unix.S_IFLNK {
		return nil, errors.New("symlink refused")
	}
	if observed.Mode&unix.S_IFMT != unix.S_IFDIR {
		return nil, errors.New("non-directory refused")
	}
	fd, err := unix.Open(path, unix.O_RDONLY|unix.O_DIRECTORY|unix.O_NOFOLLOW|unix.O_CLOEXEC, 0)
	if err != nil {
		return nil, fmt.Errorf("unsafe object refused: %w", err)
	}
	directory := &privateOwnedDirectory{path: path, uid: uid, fd: fd, stat: observed}
	if err := directory.Revalidate(); err != nil {
		directory.Close()
		return nil, err
	}
	return directory, nil
}

func (d *privateOwnedDirectory) Close() error { return unix.Close(d.fd) }

func (d *privateOwnedDirectory) Revalidate() error {
	var observed unix.Stat_t
	if err := unix.Lstat(d.path, &observed); err != nil {
		return fmt.Errorf("path unavailable or replaced: %w", err)
	}
	if observed.Mode&unix.S_IFMT == unix.S_IFLNK {
		return errors.New("symlink refused")
	}
	if observed.Mode&unix.S_IFMT != unix.S_IFDIR || observed.Dev != d.stat.Dev || observed.Ino != d.stat.Ino {
		return errors.New("replaced directory refused")
	}
	var opened unix.Stat_t
	if err := unix.Fstat(d.fd, &opened); err != nil {
		return err
	}
	if opened.Dev != d.stat.Dev || opened.Ino != d.stat.Ino {
		return errors.New("replaced directory refused")
	}
	if int(opened.Uid) != d.uid {
		return errors.New("wrong owner refused")
	}
	if opened.Mode&0o7777 != 0o700 {
		return fmt.Errorf("unsafe mode %04o refused", opened.Mode&0o7777)
	}
	return nil
}

type priorPlist struct {
	exists bool
	data   []byte
	mode   os.FileMode
}

func capturePriorPlist(path string) (priorPlist, error) {
	info, err := os.Lstat(path)
	if errors.Is(err, os.ErrNotExist) {
		return priorPlist{}, nil
	}
	if err != nil {
		return priorPlist{}, err
	}
	if !info.Mode().IsRegular() {
		return priorPlist{}, errors.New("existing plist is not a regular file")
	}
	data, err := os.ReadFile(path)
	if err != nil {
		return priorPlist{}, err
	}
	return priorPlist{exists: true, data: data, mode: info.Mode().Perm()}, nil
}

func rollbackInstallError(dir, path string, prior priorPlist, installErr error) error {
	var rollbackErr error
	if prior.exists {
		file, err := os.CreateTemp(dir, ".zeo-plist-rollback-*")
		if err != nil {
			rollbackErr = err
		} else {
			temp := file.Name()
			defer os.Remove(temp)
			if err = file.Chmod(prior.mode); err == nil {
				_, err = file.Write(prior.data)
			}
			if err == nil {
				err = file.Sync()
			}
			if closeErr := file.Close(); err == nil {
				err = closeErr
			}
			if err == nil {
				err = os.Rename(temp, path)
			}
			rollbackErr = err
		}
	} else {
		rollbackErr = os.Remove(path)
		if errors.Is(rollbackErr, os.ErrNotExist) {
			rollbackErr = nil
		}
	}
	if rollbackErr == nil {
		parent, err := os.Open(dir)
		if err == nil {
			rollbackErr = parent.Sync()
			if closeErr := parent.Close(); rollbackErr == nil {
				rollbackErr = closeErr
			}
		} else {
			rollbackErr = err
		}
	}
	if rollbackErr != nil {
		return fmt.Errorf("%w; plist rollback failed: %v", installErr, rollbackErr)
	}
	return installErr
}

func (m *Manager) Start(ctx context.Context) error {
	status, err := m.Status(ctx)
	if err != nil {
		return err
	}
	if !status.Installed {
		return errors.New("launchd definition is not installed")
	}
	if status.Loaded {
		output, err := m.Runner.Run(ctx, "launchctl", "kickstart", "-k", m.service())
		if err != nil {
			return fmt.Errorf("launchctl kickstart: %s: %w", strings.TrimSpace(string(output)), err)
		}
		return nil
	}
	output, err := m.Runner.Run(ctx, "launchctl", "bootstrap", m.domain(), m.Config.PlistPath)
	if err != nil {
		return fmt.Errorf("launchctl bootstrap: %s: %w", strings.TrimSpace(string(output)), err)
	}
	return nil
}

func (m *Manager) Stop(ctx context.Context) error {
	status, err := m.Status(ctx)
	if err != nil {
		return err
	}
	if !status.Loaded {
		return nil
	}
	output, err := m.Runner.Run(ctx, "launchctl", "bootout", m.service())
	if err != nil {
		return fmt.Errorf("launchctl bootout: %s: %w", strings.TrimSpace(string(output)), err)
	}
	return nil
}

func (m *Manager) Status(ctx context.Context) (Status, error) {
	_, statErr := os.Stat(m.Config.PlistPath)
	status := Status{Installed: statErr == nil}
	if statErr != nil && !errors.Is(statErr, os.ErrNotExist) {
		return status, statErr
	}
	output, err := m.Runner.Run(ctx, "launchctl", "print", m.service())
	if err != nil {
		if isServiceNotFound(output) {
			return status, nil
		}
		return status, fmt.Errorf("launchctl print %s: %s: %w", m.service(), strings.TrimSpace(string(output)), err)
	}
	status.Loaded = true
	switch {
	case bytes.Contains(output, []byte("state = running")):
		status.Running = true
	case bytes.Contains(output, []byte("state = ")):
		status.Running = false
	default:
		return status, fmt.Errorf("launchctl print %s returned no parseable service state", m.service())
	}
	return status, nil
}

func isServiceNotFound(output []byte) bool {
	message := strings.ToLower(string(output))
	return strings.Contains(message, "could not find service") ||
		strings.Contains(message, "service not found")
}

type plist struct {
	XMLName xml.Name `xml:"plist"`
	Version string   `xml:"version,attr"`
	Dict    dict     `xml:"dict"`
}

type dict struct {
	Entries []entry `xml:",any"`
}

type entry struct {
	XMLName xml.Name
	Value   string `xml:",chardata"`
}

func Render(config Config) ([]byte, error) {
	args := []string{config.Executable, "daemon", "run", "--runtime-root", config.RuntimeRoot}
	if config.Debug {
		args = append(args, "--debug")
	}
	if config.ClaudePermissionMode != "" {
		args = append(args, "--claude-permission-mode", config.ClaudePermissionMode)
	}
	var body strings.Builder
	body.WriteString(`<?xml version="1.0" encoding="UTF-8"?>` + "\n")
	body.WriteString(`<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">` + "\n")
	body.WriteString(`<plist version="1.0"><dict>` + "\n")
	writeKeyString(&body, "Label", config.Label)
	body.WriteString("<key>ProgramArguments</key><array>\n")
	for _, arg := range args {
		body.WriteString("<string>" + escape(arg) + "</string>\n")
	}
	body.WriteString("</array>\n")
	if config.SearchPath != "" {
		body.WriteString("<key>EnvironmentVariables</key><dict>\n")
		writeKeyString(&body, "PATH", config.SearchPath)
		body.WriteString("</dict>\n")
	}
	body.WriteString("<key>RunAtLoad</key><true/>\n<key>KeepAlive</key><true/>\n")
	writeKeyString(&body, "StandardOutPath", filepath.Join(config.RuntimeRoot, "service", "daemon.stdout.log"))
	writeKeyString(&body, "StandardErrorPath", filepath.Join(config.RuntimeRoot, "service", "daemon.stderr.log"))
	body.WriteString("</dict></plist>\n")
	return []byte(body.String()), nil
}

func writeKeyString(builder *strings.Builder, key, value string) {
	builder.WriteString("<key>" + escape(key) + "</key><string>" + escape(value) + "</string>\n")
}

func escape(value string) string {
	var buffer bytes.Buffer
	_ = xml.EscapeText(&buffer, []byte(value))
	return buffer.String()
}

``````

### internal/service/launchd/launchd_test.go

SHA-256: f3ab54717c8a46d8fcb69cd0a33bb450816d687a907611f83cf2064257358d99

``````text
package launchd

import (
	"context"
	"errors"
	"os"
	"path/filepath"
	"strings"
	"testing"
)

type fakeRunner struct {
	loaded  bool
	running bool
	calls   []string
}

func (f *fakeRunner) Run(_ context.Context, name string, args ...string) ([]byte, error) {
	f.calls = append(f.calls, name+" "+strings.Join(args, " "))
	switch args[0] {
	case "print":
		if !f.loaded {
			return []byte(`Could not find service "org.zeroemployee.test" in domain for user`), errors.New("exit status 113")
		}
		if f.running {
			return []byte("state = running"), nil
		}
		return []byte("state = waiting"), nil
	case "bootstrap", "kickstart":
		f.loaded, f.running = true, true
		return nil, nil
	case "bootout":
		f.loaded, f.running = false, false
		return nil, nil
	default:
		return nil, nil
	}
}

type errorRunner struct {
	output []byte
	err    error
}

func (r errorRunner) Run(context.Context, string, ...string) ([]byte, error) {
	return r.output, r.err
}

func TestStatusSurfacesLaunchctlAndMalformedStateErrors(t *testing.T) {
	manager := New(Config{Label: "org.zeroemployee.test", PlistPath: filepath.Join(t.TempDir(), "missing.plist")})
	manager.Runner = errorRunner{output: []byte("Not privileged to inspect service"), err: errors.New("exit status 1")}
	if _, err := manager.Status(context.Background()); err == nil || !strings.Contains(err.Error(), "Not privileged") {
		t.Fatalf("permission error was hidden: %v", err)
	}
	manager.Runner = errorRunner{output: []byte("service payload without state")}
	if _, err := manager.Status(context.Background()); err == nil || !strings.Contains(err.Error(), "no parseable service state") {
		t.Fatalf("malformed state was hidden: %v", err)
	}
}

func TestIdempotentLifecycleAndDistinctStatus(t *testing.T) {
	root := filepath.Join(t.TempDir(), "runtime")
	runner := &fakeRunner{}
	manager := New(Config{
		Label:       "org.zeroemployee.test",
		Executable:  "/tmp/zeo",
		RuntimeRoot: root,
		PlistPath:   filepath.Join(t.TempDir(), "zeo.plist"),
	})
	manager.Runner = runner
	if err := manager.Install(); err != nil {
		t.Fatal(err)
	}
	if err := manager.Install(); err != nil {
		t.Fatalf("safe reinstall failed: %v", err)
	}
	status, err := manager.Status(context.Background())
	if err != nil || !status.Installed || status.Loaded || status.Running {
		t.Fatalf("installed status: %+v err=%v", status, err)
	}
	if err := manager.Start(context.Background()); err != nil {
		t.Fatal(err)
	}
	if err := manager.Start(context.Background()); err != nil {
		t.Fatal(err)
	}
	status, err = manager.Status(context.Background())
	if err != nil || !status.Installed || !status.Loaded || !status.Running {
		t.Fatalf("running status: %+v err=%v", status, err)
	}
	if err := manager.Stop(context.Background()); err != nil {
		t.Fatal(err)
	}
	if err := manager.Stop(context.Background()); err != nil {
		t.Fatal(err)
	}
	if len(runner.calls) == 0 {
		t.Fatal("launchctl was not invoked")
	}
	info, err := os.Stat(root)
	if err != nil {
		t.Fatal(err)
	}
	if info.Mode().Perm() != 0o700 {
		t.Fatalf("runtime root mode=%o, want 700", info.Mode().Perm())
	}
	bindingInfo, err := os.Lstat(filepath.Join(root, "bindings"))
	if err != nil || !bindingInfo.IsDir() || bindingInfo.Mode().Perm() != 0o700 {
		t.Fatalf("binding root info=%v err=%v", bindingInfo, err)
	}
}

func TestInstallRefusesUnsafeExistingBindingRoot(t *testing.T) {
	for _, test := range []struct {
		name  string
		setup func(*testing.T, string)
		uid   func() int
	}{
		{
			name: "symlink",
			setup: func(t *testing.T, path string) {
				t.Helper()
				target := t.TempDir()
				if err := os.Symlink(target, path); err != nil {
					t.Fatal(err)
				}
			},
			uid: os.Getuid,
		},
		{
			name: "wrong type",
			setup: func(t *testing.T, path string) {
				t.Helper()
				if err := os.WriteFile(path, []byte("not a directory"), 0o600); err != nil {
					t.Fatal(err)
				}
			},
			uid: os.Getuid,
		},
		{
			name: "wrong owner",
			setup: func(t *testing.T, path string) {
				t.Helper()
				if err := os.Mkdir(path, 0o700); err != nil {
					t.Fatal(err)
				}
			},
			uid: func() int { return os.Getuid() + 1 },
		},
		{
			name: "unsafe mode",
			setup: func(t *testing.T, path string) {
				t.Helper()
				if err := os.Mkdir(path, 0o700); err != nil {
					t.Fatal(err)
				}
				// Creation permissions are filtered by umask; set the unsafe
				// fixture explicitly without changing the process-wide mask.
				if err := os.Chmod(path, 0o755); err != nil {
					t.Fatal(err)
				}
				info, err := os.Stat(path)
				if err != nil {
					t.Fatal(err)
				}
				if info.Mode().Perm() != 0o755 {
					t.Fatalf("unsafe fixture mode = %04o, want 0755", info.Mode().Perm())
				}
			},
			uid: os.Getuid,
		},
	} {
		t.Run(test.name, func(t *testing.T) {
			runtimeRoot := filepath.Join(t.TempDir(), "runtime")
			if err := os.Mkdir(runtimeRoot, 0o700); err != nil {
				t.Fatal(err)
			}
			test.setup(t, filepath.Join(runtimeRoot, "bindings"))
			plistPath := filepath.Join(t.TempDir(), "zeo.plist")
			manager := New(Config{Label: "org.zeroemployee.test", Executable: "/tmp/zeo", RuntimeRoot: runtimeRoot, PlistPath: plistPath})
			manager.UID = test.uid()
			if err := manager.Install(); err == nil || !strings.Contains(err.Error(), "refused") {
				t.Fatalf("unsafe binding root admitted: %v", err)
			}
			if _, err := os.Stat(plistPath); !errors.Is(err, os.ErrNotExist) {
				t.Fatalf("plist installed despite refusal: %v", err)
			}
		})
	}
}

func TestInstallRefusesBindingRootSwapAndRollsBackPlist(t *testing.T) {
	for _, prior := range []bool{false, true} {
		name := "new plist"
		if prior {
			name = "existing plist"
		}
		t.Run(name, func(t *testing.T) {
			runtimeRoot := filepath.Join(t.TempDir(), "runtime")
			bindingRoot := filepath.Join(runtimeRoot, "bindings")
			if err := os.MkdirAll(bindingRoot, 0o700); err != nil {
				t.Fatal(err)
			}
			plistPath := filepath.Join(t.TempDir(), "zeo.plist")
			priorBytes := []byte("prior plist bytes\n")
			if prior {
				if err := os.WriteFile(plistPath, priorBytes, 0o600); err != nil {
					t.Fatal(err)
				}
			}
			manager := New(Config{Label: "org.zeroemployee.test", Executable: "/tmp/zeo", RuntimeRoot: runtimeRoot, PlistPath: plistPath})
			manager.afterInstallCommit = func() error {
				if err := os.Rename(bindingRoot, bindingRoot+"-held"); err != nil {
					return err
				}
				return os.Symlink(t.TempDir(), bindingRoot)
			}
			if err := manager.Install(); err == nil || !strings.Contains(err.Error(), "binding root changed during plist install") {
				t.Fatalf("in-call binding swap admitted: %v", err)
			}
			data, err := os.ReadFile(plistPath)
			if prior {
				if err != nil || string(data) != string(priorBytes) {
					t.Fatalf("prior plist not restored: data=%q err=%v", data, err)
				}
			} else if !errors.Is(err, os.ErrNotExist) {
				t.Fatalf("new plist survived refused install: data=%q err=%v", data, err)
			}
		})
	}
}

func TestRenderEscapesArguments(t *testing.T) {
	data, err := Render(Config{Label: "org.zeroemployee.test", Executable: "/tmp/zeo&x", RuntimeRoot: "/tmp/root path"})
	if err != nil {
		t.Fatal(err)
	}
	text := string(data)
	if !strings.Contains(text, "/tmp/zeo&amp;x") || !strings.Contains(text, "/tmp/root path") {
		t.Fatalf("unexpected plist: %s", text)
	}
}

func TestRenderCarriesProviderSearchPath(t *testing.T) {
	data, err := Render(Config{Label: "org.zeroemployee.test", Executable: "/tmp/zeo", RuntimeRoot: "/tmp/root", SearchPath: "/opt/homebrew/bin:/usr/bin:/bin"})
	if err != nil {
		t.Fatal(err)
	}
	text := string(data)
	if !strings.Contains(text, "<key>EnvironmentVariables</key>") || !strings.Contains(text, "<key>PATH</key><string>/opt/homebrew/bin:/usr/bin:/bin</string>") {
		t.Fatalf("provider PATH absent: %s", text)
	}
}

func TestRenderCarriesExplicitClaudePermissionMode(t *testing.T) {
	data, err := Render(Config{Label: "org.zeroemployee.test", Executable: "/tmp/zeo", RuntimeRoot: "/tmp/root", ClaudePermissionMode: "bypassPermissions"})
	if err != nil {
		t.Fatal(err)
	}
	text := string(data)
	if !strings.Contains(text, "<string>--claude-permission-mode</string>") || !strings.Contains(text, "<string>bypassPermissions</string>") {
		t.Fatalf("managed permission mode absent: %s", text)
	}
}

``````

### internal/service/launchd/real_darwin_test.go

SHA-256: 6d6b097a472260c495de24cb5d9198ec59c0ea9b4a0d0312ff250792350d6391

``````text
//go:build darwin

package launchd_test

import (
	"context"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/service"
	"github.com/zeroemployeeorg/zero-employee/internal/service/launchd"
)

func TestRealLaunchdSmoke(t *testing.T) {
	if os.Getenv("ZEO_RUN_LAUNCHD_TEST") != "1" {
		t.Skip("set ZEO_RUN_LAUNCHD_TEST=1 to exercise real launchd")
	}
	binary := os.Getenv("ZEO_TEST_BINARY")
	if binary == "" {
		t.Fatal("ZEO_TEST_BINARY is required")
	}
	root, err := os.MkdirTemp("/tmp", "zeo-launchd-*")
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = os.RemoveAll(root) })
	label := fmt.Sprintf("org.zeroemployee.unit1.%d", os.Getpid())
	plist := filepath.Join(t.TempDir(), label+".plist")
	manager := launchd.New(launchd.Config{
		Label:       label,
		Executable:  binary,
		RuntimeRoot: root,
		PlistPath:   plist,
		Debug:       true,
	})
	t.Cleanup(func() {
		_ = manager.Stop(context.Background())
		_ = os.Remove(plist)
	})

	if err := manager.Install(); err != nil {
		t.Fatal(err)
	}
	if err := manager.Install(); err != nil {
		t.Fatalf("idempotent install: %v", err)
	}
	status, err := manager.Status(context.Background())
	if err != nil || !status.Installed || status.Loaded || status.Running {
		t.Fatalf("installed status=%+v err=%v", status, err)
	}
	if err := manager.Start(context.Background()); err != nil {
		t.Fatal(err)
	}
	waitForAPI(t, root)
	waitForStatus(t, manager, true, true)

	info, err := os.Stat(root)
	if err != nil {
		t.Fatal(err)
	}
	if info.Mode().Perm() != 0o700 {
		t.Fatalf("runtime root mode=%o, want 700", info.Mode().Perm())
	}
	socketInfo, err := os.Stat(filepath.Join(root, "service", "zeo.sock"))
	if err != nil {
		t.Fatal(err)
	}
	if socketInfo.Mode().Perm() != 0o600 {
		t.Fatalf("socket mode=%o, want 600", socketInfo.Mode().Perm())
	}

	ctx, cancel := context.WithTimeout(context.Background(), 3*time.Second)
	defer cancel()
	output, err := exec.CommandContext(ctx, binary, "daemon", "run", "--runtime-root", root).CombinedOutput()
	if err == nil || !strings.Contains(string(output), "already has a coordinator owner") {
		t.Fatalf("second coordinator was not fenced: err=%v output=%s", err, output)
	}

	// Loaded start uses kickstart -k and therefore restarts the daemon.
	if err := manager.Start(context.Background()); err != nil {
		t.Fatal(err)
	}
	waitForAPI(t, root)

	if err := manager.Stop(context.Background()); err != nil {
		t.Fatal(err)
	}
	if err := manager.Stop(context.Background()); err != nil {
		t.Fatalf("idempotent stop: %v", err)
	}
	waitForStatus(t, manager, false, false)
}

func waitForAPI(t *testing.T, root string) {
	t.Helper()
	socket := filepath.Join(root, "service", "zeo.sock")
	deadline := time.Now().Add(10 * time.Second)
	for time.Now().Before(deadline) {
		response, err := service.Call(context.Background(), socket, service.RequestEnvelope{
			APIVersion: service.APIVersion,
			RequestID:  "macos_smoke",
			Method:     "status",
		})
		if err == nil && response.Error == nil {
			return
		}
		time.Sleep(50 * time.Millisecond)
	}
	t.Fatalf("launchd daemon API did not become ready at %s", socket)
}

func waitForStatus(t *testing.T, manager *launchd.Manager, loaded, running bool) {
	t.Helper()
	deadline := time.Now().Add(10 * time.Second)
	for time.Now().Before(deadline) {
		status, err := manager.Status(context.Background())
		if err == nil && status.Loaded == loaded && status.Running == running {
			return
		}
		time.Sleep(50 * time.Millisecond)
	}
	status, err := manager.Status(context.Background())
	t.Fatalf("launchd status did not converge: status=%+v err=%v", status, err)
}

``````

## Initial failed gate and focused fixture regression evidence

### pr92-acceptance-verify-v1.log

```text
project registry valid
  zeo-runtime: ACTIVE (verify-runtime, verify-projects)
  zeo-app: PLANNED (verify-app)
[34mRunning Python doctrine gate...(B[m

[34m[1/5] format-check(B[m
[34mChecking formatting with ruff...(B[m
169 files already formatted

[34m[2/5] lint(B[m
[34mRunning ruff linter...(B[m
All checks passed!

[34m[3/5] release-fragment(B[m
release-fragment: no public-surface paths in the diff

[34m[4/5] test(B[m
[34mRunning pytest suite via uv...(B[m
........................................................................ [  6%]
........................................................................ [ 12%]
........................................................................ [ 18%]
........................................................................ [ 24%]
...s.................................................................... [ 31%]
........................................................................ [ 37%]
........................................................................ [ 43%]
........................................................................ [ 49%]
........................................................................ [ 56%]
........................................................................ [ 62%]
........................................................................ [ 68%]
........................................................................ [ 74%]
........................................................................ [ 80%]
........................................................................ [ 87%]
........................................................................ [ 93%]
........................................................................ [ 99%]
.....                                                                    [100%]
=========================== short test summary info ============================
SKIPPED [1] tests/test_digest_item4.py:187: sibling org repo's tools/hooks/zeo-digest.sh not found - structural tests above still cover the port
1156 passed, 1 skipped in 58.63s

[34m[5/5] Python distribution coexistence(B[m
Building source distribution...
Building wheel from source distribution...
Successfully built /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-njkoznnk/dist/zero_employee-0.12.0.tar.gz
Successfully built /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-njkoznnk/dist/zero_employee-0.12.0-py3-none-any.whl
Using CPython 3.12.13
Creating virtual environment at: /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-njkoznnk/venv
Activate with: source /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-njkoznnk/venv/bin/activate
Using Python 3.12.13 environment at: /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-njkoznnk/venv
Resolved 21 packages in 59ms
Prepared 1 package in 5ms
Installed 21 packages in 50ms
 + annotated-doc==0.0.5
 + annotated-types==0.8.0
 + certifi==2026.7.22
 + charset-normalizer==3.5.1
 + idna==3.19
 + markdown-it-py==4.2.0
 + mdurl==0.1.2
 + pydantic==2.13.5
 + pydantic-core==2.46.5
 + pygments==2.21.0
 + pyyaml==6.0.3
 + regex==2026.9.3
 + requests==2.34.2
 + rich==15.0.0
 + shellingham==1.5.4
 + tiktoken==0.14.0
 + typer==0.27.2
 + typing-extensions==4.16.0
 + typing-inspection==0.4.4
 + urllib3==2.7.0
 + zero-employee==0.12.0 (from file:///var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-njkoznnk/dist/zero_employee-0.12.0-py3-none-any.whl)
0.12.0
python-distribution: wheel/sdist isolated; installed zeo entry point works

[32m=== make verify-python GREEN ===(B[m
[34mRunning Go Unit 1 gate...(B[m
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	2.916s
ok  	github.com/zeroemployeeorg/zero-employee/contracts	2.886s
ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.949s
ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	3.749s
ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	3.327s
ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	2.902s
ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	5.299s
ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.060s
ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	19.883s
ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	3.537s
ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	23.303s
ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	16.659s
ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	2.896s
ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	2.490s
ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	67.839s
ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	2.608s
ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	3.628s
?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	2.609s
ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	2.621s
ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	16.290s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	26.945s
--- FAIL: TestInstallRefusesUnsafeExistingBindingRoot (0.01s)
    --- FAIL: TestInstallRefusesUnsafeExistingBindingRoot/unsafe_mode (0.01s)
        launchd_test.go:171: unsafe binding root admitted: <nil>
FAIL
FAIL	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.474s
ok  	github.com/zeroemployeeorg/zero-employee/internal/store	3.243s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	2.409s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	6.650s
FAIL
make: *** [verify-go] Error 1

```

### pr92-acceptance-launchd-umask077-v1.log

```text
ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.418s

```

### pr92-acceptance-launchd-umask022-v1.log

```text
ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.303s

```

## Successful local full verification of the final correction source tree

```text
project registry valid
  zeo-runtime: ACTIVE (verify-runtime, verify-projects)
  zeo-app: PLANNED (verify-app)
[34mRunning Python doctrine gate...(B[m

[34m[1/5] format-check(B[m
[34mChecking formatting with ruff...(B[m
169 files already formatted

[34m[2/5] lint(B[m
[34mRunning ruff linter...(B[m
All checks passed!

[34m[3/5] release-fragment(B[m
release-fragment: no public-surface paths in the diff

[34m[4/5] test(B[m
[34mRunning pytest suite via uv...(B[m
........................................................................ [  6%]
........................................................................ [ 12%]
........................................................................ [ 18%]
........................................................................ [ 24%]
...s.................................................................... [ 31%]
........................................................................ [ 37%]
........................................................................ [ 43%]
........................................................................ [ 49%]
........................................................................ [ 56%]
........................................................................ [ 62%]
........................................................................ [ 68%]
........................................................................ [ 74%]
........................................................................ [ 80%]
........................................................................ [ 87%]
........................................................................ [ 93%]
........................................................................ [ 99%]
.....                                                                    [100%]
=========================== short test summary info ============================
SKIPPED [1] tests/test_digest_item4.py:187: sibling org repo's tools/hooks/zeo-digest.sh not found - structural tests above still cover the port
1156 passed, 1 skipped in 59.60s

[34m[5/5] Python distribution coexistence(B[m
Building source distribution...
Building wheel from source distribution...
Successfully built /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-9vhwdk2c/dist/zero_employee-0.12.0.tar.gz
Successfully built /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-9vhwdk2c/dist/zero_employee-0.12.0-py3-none-any.whl
Using CPython 3.12.13
Creating virtual environment at: /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-9vhwdk2c/venv
Activate with: source /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-9vhwdk2c/venv/bin/activate
Using Python 3.12.13 environment at: /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-9vhwdk2c/venv
Resolved 21 packages in 3ms
Prepared 1 package in 5ms
Installed 21 packages in 16ms
 + annotated-doc==0.0.5
 + annotated-types==0.8.0
 + certifi==2026.7.22
 + charset-normalizer==3.5.1
 + idna==3.19
 + markdown-it-py==4.2.0
 + mdurl==0.1.2
 + pydantic==2.13.5
 + pydantic-core==2.46.5
 + pygments==2.21.0
 + pyyaml==6.0.3
 + regex==2026.9.3
 + requests==2.34.2
 + rich==15.0.0
 + shellingham==1.5.4
 + tiktoken==0.14.0
 + typer==0.27.2
 + typing-extensions==4.16.0
 + typing-inspection==0.4.4
 + urllib3==2.7.0
 + zero-employee==0.12.0 (from file:///var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-9vhwdk2c/dist/zero_employee-0.12.0-py3-none-any.whl)
0.12.0
python-distribution: wheel/sdist isolated; installed zeo entry point works

[32m=== make verify-python GREEN ===(B[m
[34mRunning Go Unit 1 gate...(B[m
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	2.719s
ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.877s
ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	2.410s
ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	2.597s
ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	2.143s
ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.934s
ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.895s
ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.861s
ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	20.882s
ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	3.839s
ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	23.415s
ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	16.538s
ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	3.088s
ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	2.754s
ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	67.047s
ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	3.298s
ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	4.131s
?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	3.274s
ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	3.304s
ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	15.836s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	26.789s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	2.486s
ok  	github.com/zeroemployeeorg/zero-employee/internal/store	3.324s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	2.396s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	6.739s
[32m=== make verify-go GREEN ===(B[m

[32m=== make verify GREEN (registry + active projects) ===(B[m

```

<!-- ZEO602-INLINE-EVIDENCE-V1 -->
```json
{
  "head": "edc73d0c5da1651568e31a65ba452debcee836cb",
  "merged": "185e37fdc4c1b74bd9e8d889497fe791470d42c1",
  "reviewed": "94ee8896f19d81e9691aae36869a656e7424cd59",
  "pr92_head": "5fcba6cfde4270df82ac367ac9263b5797ba47e5",
  "source_region": {
    "offset": 2708,
    "bytes": 787970,
    "sha256": "87ef7c615d52a1a635df7522694a0b709e970e6e5fd0f938d14967ea96b063e4"
  },
  "sources": [
    {
      "path": ".github/workflows/ci.yml",
      "sha256": "a7da76040c0a76fe31b7a5edb6bc1a96940fc6829a282c687746b0b291ef1b1a",
      "content_start_byte": 32645,
      "content_end_byte": 34332
    },
    {
      "path": ".github/workflows/zeo.yml",
      "sha256": "b4b5c4c1040b914bdc5b591a36df0f6ee5abd79686528e8f77ccf6f71b9df848",
      "content_start_byte": 34495,
      "content_end_byte": 39960
    },
    {
      "path": ".release/operator-console-feasibility.md",
      "sha256": "897ac12f1831d8f26a2731ebdd10a0cdd2620908f3c40d0d90b7f3e6f10d5e5d",
      "content_start_byte": 40136,
      "content_end_byte": 40453
    },
    {
      "path": ".release/operator-console-review.md",
      "sha256": "625b73afc8784aac98d31d69a19b89850eabd5f491d575e2a45e0a05ef89f217",
      "content_start_byte": 692543,
      "content_end_byte": 692863
    },
    {
      "path": ".release/seat-profile-verification.md",
      "sha256": "4ceede0f27bf6b34af36ae85f1c3b31a19cec8f59024987d036f4ec693248cc4",
      "content_start_byte": 40626,
      "content_end_byte": 41006
    },
    {
      "path": ".release/terminal-accepted-followups.md",
      "sha256": "fde5984f1cc5817959f3be6583159963116b812ae1445c6b9a650d94016cd98b",
      "content_start_byte": 41181,
      "content_end_byte": 41580
    },
    {
      "path": ".release/terminal-action-identity.md",
      "sha256": "e91bbc8e0eb596b2fb4a47a4e0cd42b14b8692e22eaf00b305d03e9d5a34bf9e",
      "content_start_byte": 41753,
      "content_end_byte": 42377
    },
    {
      "path": ".release/terminal-activation-journal.md",
      "sha256": "b2431b830f476bd1c31a73c254f4a38cf92558a40bc19f8abdf2ee1388fb886c",
      "content_start_byte": 42552,
      "content_end_byte": 42875
    },
    {
      "path": ".release/terminal-commit-option-clusters.md",
      "sha256": "bbad47f067ccea7974248a095ad594ad8a82f128dfdd0419e2498ba14000fc8d",
      "content_start_byte": 43054,
      "content_end_byte": 43345
    },
    {
      "path": ".release/terminal-console-canary-readiness.md",
      "sha256": "468b71a7cc3d12c6215f4430c0363f78801ff7736fec05c7699cb88bb6e37967",
      "content_start_byte": 43526,
      "content_end_byte": 43946
    },
    {
      "path": ".release/terminal-inspection-cli.md",
      "sha256": "c5911d70c97d369b4cb6806cc16081cea5142984eda402a3ac8e1eb824c50faa",
      "content_start_byte": 44117,
      "content_end_byte": 44406
    },
    {
      "path": ".release/terminal-no-follow-tags.md",
      "sha256": "e2307bfb0bd15126da20ddda4428db22bcb5b4a51610899b10d77cfac70335b2",
      "content_start_byte": 44577,
      "content_end_byte": 44878
    },
    {
      "path": ".release/terminal-operator-console.md",
      "sha256": "5919d7c77bec628d0433882dc193bdc3d65d90c4a510f2b44e2e68cf7ea7b862",
      "content_start_byte": 45052,
      "content_end_byte": 45598
    },
    {
      "path": ".release/terminal-os-process-start.md",
      "sha256": "d5204e2636a04e9b371becb6ef5b7fddcce8adda850899e9d582e4f6c9372085",
      "content_start_byte": 45771,
      "content_end_byte": 46238
    },
    {
      "path": ".release/terminal-pending-cancellation.md",
      "sha256": "b33fe3d9d024c4c5c89d6ca2d553dd9e495ae2e5144d3d265a4ee0d52e642a26",
      "content_start_byte": 46415,
      "content_end_byte": 46714
    },
    {
      "path": ".release/terminal-recursion-and-deadline.md",
      "sha256": "0bdebeb35e5828abe98bd2d1dd59e1cde58f246d14ddf08cf1715fe239523272",
      "content_start_byte": 46893,
      "content_end_byte": 47191
    },
    {
      "path": ".release/terminal-review-corrections.md",
      "sha256": "6dc685a126f367d73d94fea0f48a924e20b08930f633bf20782236d136f80867",
      "content_start_byte": 47366,
      "content_end_byte": 47716
    },
    {
      "path": "Makefile",
      "sha256": "fd4212cdb620db75a11717cc206a4efafcc0d016a3c46d20026a5bb8cd9382a7",
      "content_start_byte": 692972,
      "content_end_byte": 711284
    },
    {
      "path": "app/ConsoleRenderer/.gitignore",
      "sha256": "acc718146d21aae829cba1761475e05de39d73209d83af2ab8487a74843cead0",
      "content_start_byte": 66250,
      "content_end_byte": 66268
    },
    {
      "path": "app/ConsoleRenderer/Package.resolved",
      "sha256": "c40c6de624e82a8c3ba97618836cd35de2b601678728230849a5ef446686cec3",
      "content_start_byte": 66441,
      "content_end_byte": 67088
    },
    {
      "path": "app/ConsoleRenderer/Package.swift",
      "sha256": "a504d447598d71ac84a04bd1983cffe1782527bbf6dc8f5ee4092ce73d75e6bf",
      "content_start_byte": 711418,
      "content_end_byte": 712141
    },
    {
      "path": "app/ConsoleRenderer/Sources/ZEOConsoleRenderer/ConsoleScreen.swift",
      "sha256": "a7b24ef4174aeb33fb295ffdf7c3778cd0b3a715d2b3c5052731be3ea7415c0b",
      "content_start_byte": 68039,
      "content_end_byte": 70574
    },
    {
      "path": "app/ConsoleRenderer/Tests/ConsoleRendererTests/EffectsTests.swift",
      "sha256": "d18255d1869b9664163ad74dc042a5527bb482990c7d7f327fcb139b5d0baeb5",
      "content_start_byte": 712307,
      "content_end_byte": 714710
    },
    {
      "path": "app/ZEOPlayground/OperatorConsole.swift",
      "sha256": "6a8b20e21b80379e7f37a1f67a7aaafdf44972014b811d52709fe1d096f13600",
      "content_start_byte": 714850,
      "content_end_byte": 727530
    },
    {
      "path": "app/ZEOPlayground/ZEOPlaygroundApp.swift",
      "sha256": "679f859a297d8292206f8874d3b104305e4805a04845bfe88df474bc56580e42",
      "content_start_byte": 82601,
      "content_end_byte": 86164
    },
    {
      "path": "app/ZEOPlayground/build-operator-console-v1.sh",
      "sha256": "b0d4974ebf34d97d14cf0281e94306da86a40f8248d70a3b8285fbb861f8b718",
      "content_start_byte": 86347,
      "content_end_byte": 88434
    },
    {
      "path": "app/ZEOPlayground/build-operator-console-v2.sh",
      "sha256": "1a8efeacedc767fcc9d77e33237f2373b12ef90ff80d25717a06a93ffdb0b0e5",
      "content_start_byte": 88617,
      "content_end_byte": 90871
    },
    {
      "path": "app/ZEOPlayground/test-operator-console-v1.sh",
      "sha256": "7ea0cacd448abdd451b87c5563229da9dedfdfbf83c19f68e276686a5e71cd35",
      "content_start_byte": 91053,
      "content_end_byte": 94617
    },
    {
      "path": "app/ZEOPlayground/test-real-console-read-v1.sh",
      "sha256": "dafab78c4604d56b3457a22e69ce61d230f11a7f12e6472e5197515c82c843a6",
      "content_start_byte": 727677,
      "content_end_byte": 728432
    },
    {
      "path": "app/ZEOPlaygroundTests/ConsoleRealRead.swift",
      "sha256": "6adca4a21705cc2751d90d81ffbb3378408f54f9ab7f8c68ea8dee961d897803",
      "content_start_byte": 728577,
      "content_end_byte": 731001
    },
    {
      "path": "app/ZEOPlaygroundTests/ConsoleSocketSmoke.swift",
      "sha256": "58910bab3b459e9ec9f912ffd190d508978afb01da4ce9b77578313b7c77c0c3",
      "content_start_byte": 94801,
      "content_end_byte": 96950
    },
    {
      "path": "cmd/zeo/console_view.go",
      "sha256": "e1965172ed658a64c79dad6df557db559ce9a6947a1bd245f2d469c776e9d331",
      "content_start_byte": 97108,
      "content_end_byte": 98766
    },
    {
      "path": "cmd/zeo/main.go",
      "sha256": "1e3d6d2e7fcd62cfa716fff81183e1d9742786922413ba90b31df7fd5c73f4fe",
      "content_start_byte": 98917,
      "content_end_byte": 125683
    },
    {
      "path": "cmd/zeo/terminal.go",
      "sha256": "3bbc3c31affd73f15153d4fdb178266adfd3bf67dd084d767d0720da96ac26a2",
      "content_start_byte": 125838,
      "content_end_byte": 129447
    },
    {
      "path": "cmd/zeo/terminal_activation_budget_test.go",
      "sha256": "d9ab7e5466b5975b32c587d5789ff1211e0e9ed6078ea13b68e3b2374fb7e6a5",
      "content_start_byte": 129624,
      "content_end_byte": 132536
    },
    {
      "path": "cmd/zeo/terminal_activation_retry.go",
      "sha256": "3e1abadc2dc8d6faf904c935321ecb9b4fc439b27b7855501309014d25894209",
      "content_start_byte": 132707,
      "content_end_byte": 135217
    },
    {
      "path": "cmd/zeo/terminal_activation_retry_test.go",
      "sha256": "a9a524ae5e1b0b20979f8ffd1cd39db0300d30c91c8f02f3fbfb3d898d06afa5",
      "content_start_byte": 135393,
      "content_end_byte": 138462
    },
    {
      "path": "cmd/zeo/terminal_console.go",
      "sha256": "cfd77c70ea0562643fc184f36cba818cc2cc86467c9690cc85cc253b2e4028d1",
      "content_start_byte": 138625,
      "content_end_byte": 145859
    },
    {
      "path": "cmd/zeo/terminal_prepare.go",
      "sha256": "d7cd824e74a0f83427fc392c9f2bc6b8b18434290ef76d14f306f90e0298ebb9",
      "content_start_byte": 146022,
      "content_end_byte": 149981
    },
    {
      "path": "cmd/zeo/terminal_profile.go",
      "sha256": "0bb28e4cc7bca7ec75e2d7071323fc660014df4916aee7e5e4d71e862b829de3",
      "content_start_byte": 150143,
      "content_end_byte": 151573
    },
    {
      "path": "cmd/zeo/terminal_test.go",
      "sha256": "ce8e6815f38e02eb982c6c980d0dcb209e424ce7ebdc3bbf0eaca8ba76db2248",
      "content_start_byte": 151733,
      "content_end_byte": 156607
    },
    {
      "path": "cmd/zeo/terminal_tool.go",
      "sha256": "b1fe2073a1d3f13673dfbebf3857d87b1274cea444aea561e3f4a91fa71f59e3",
      "content_start_byte": 156767,
      "content_end_byte": 162605
    },
    {
      "path": "contracts/contracts_test.go",
      "sha256": "b3e7d47892fa4ee9912edba661adbb9daf270bc5da929e8abde0433759ff770c",
      "content_start_byte": 162768,
      "content_end_byte": 185053
    },
    {
      "path": "contracts/fixtures/terminal-adoption-plan-v2.json",
      "sha256": "fa18f885cdf5263bb58eccc25329d22d6d58681028caaea27e816eee84c1266c",
      "content_start_byte": 185239,
      "content_end_byte": 187758
    },
    {
      "path": "contracts/fixtures/terminal-observation-v2.json",
      "sha256": "3a2c6ccf03c2486b53d1fbfb702755993a7d95a7f2b33a6371d937fde5e5da24",
      "content_start_byte": 187942,
      "content_end_byte": 188845
    },
    {
      "path": "contracts/terminal_adoption_plan.schema.json",
      "sha256": "fee8db1f17d2439dd97b8f3b713e27ecda822f696cdd8b471685cd4686468085",
      "content_start_byte": 189026,
      "content_end_byte": 192118
    },
    {
      "path": "contracts/terminal_adoption_plan_v1.schema.json",
      "sha256": "82ff0eb03fbebb9519c5f194246f025f6b95a01cb0bccd77ad40d15aff8bcb50",
      "content_start_byte": 192302,
      "content_end_byte": 195370
    },
    {
      "path": "contracts/terminal_observation.schema.json",
      "sha256": "1f5612f8f709a7f5b8ba5bd5cf9e88ec74b5da1276b589a1d87568d8ce414a68",
      "content_start_byte": 195549,
      "content_end_byte": 198202
    },
    {
      "path": "contracts/terminal_observation_v1.schema.json",
      "sha256": "374643f883c2b278f85bc39fa36e6ae429ec13d9bf2db10978d4459eeaa6180d",
      "content_start_byte": 198384,
      "content_end_byte": 201024
    },
    {
      "path": "docs/console-accepted-followups-20260907-v1.md",
      "sha256": "8f3168887512ac21d165f1f3bf73273920c0b08d5d6aeadbf14332b0c24c8615",
      "content_start_byte": 201207,
      "content_end_byte": 203279
    },
    {
      "path": "docs/console-action-boundary-20260907.md",
      "sha256": "b79118f17bcbd5ebbd39066d649567b1479805bdb0143ea7ebbda0a4805ecbcd",
      "content_start_byte": 203456,
      "content_end_byte": 206054
    },
    {
      "path": "docs/console-review-corrections-20260907-v1.md",
      "sha256": "ecfd4ac7972d55e1d182c29655f7540706b9a6f149fe616bb30e0d96e86e761c",
      "content_start_byte": 206237,
      "content_end_byte": 211395
    },
    {
      "path": "docs/operator-console-feasibility.md",
      "sha256": "ccfa58b05d66cf95d9acf1a12fd3f40ae3fcd6a8eb4a0f0ded7f38edd2fe8353",
      "content_start_byte": 211570,
      "content_end_byte": 219024
    },
    {
      "path": "docs/operator-console-launch-20260907.md",
      "sha256": "1825812a162edde4eb0c9c2eb68d32c1e77dfde1c7c851689e722590271d35bc",
      "content_start_byte": 219202,
      "content_end_byte": 223303
    },
    {
      "path": "docs/operator-console-review-20260907.md",
      "sha256": "e1c0f6cd509793e32c7af648b915ce6fd940d70e5c424973c4a7024566837824",
      "content_start_byte": 731142,
      "content_end_byte": 734102
    },
    {
      "path": "docs/seat-profile-verification.md",
      "sha256": "f6d69aea41537fd030a56ccea6e02b96e2aec7a3adb234c087ff3dfa6b7b1f2b",
      "content_start_byte": 223473,
      "content_end_byte": 227143
    },
    {
      "path": "docs/terminal-activation-journal.md",
      "sha256": "63e7e2002360e121a6709a87a32e80c5f6ef8d1cb71cafb2ea69d5f13c7b4bd4",
      "content_start_byte": 227315,
      "content_end_byte": 230253
    },
    {
      "path": "docs/terminal-adoption.md",
      "sha256": "5a045ca09d001c93ac204ddfc60d7885bc653c3be9eb6b0c170ccaa2c83e6c4c",
      "content_start_byte": 230415,
      "content_end_byte": 236138
    },
    {
      "path": "docs/terminal-pending-cancellation-20260907.md",
      "sha256": "4910cf90a43066953625e8690572f34b909b43c32869377743da5e9053ef61bb",
      "content_start_byte": 734249,
      "content_end_byte": 736991
    },
    {
      "path": "docs/terminal-restoration-design-20260907.md",
      "sha256": "8fb4609583a42da2271cc817d9e43c487f4f7564ba9cfcb73e39d8262527151f",
      "content_start_byte": 239112,
      "content_end_byte": 242701
    },
    {
      "path": "docs/terminal-restoration-transitions-20260907.md",
      "sha256": "ae9fc1b9c077ab2c95034236c3b80fa45cd150e591075a005dbfe186fb790bce",
      "content_start_byte": 242887,
      "content_end_byte": 250259
    },
    {
      "path": "go.mod",
      "sha256": "8e492b97264d4c553dc8e95184bd0caf2c81d1bb90c70927389843202e08ff98",
      "content_start_byte": 250402,
      "content_end_byte": 251128
    },
    {
      "path": "go.sum",
      "sha256": "dc28342a2cc3799617c5ec722c6b083132225cafcca5c112bd0dc9db47f65ad9",
      "content_start_byte": 251271,
      "content_end_byte": 256373
    },
    {
      "path": "internal/buildidentity/buildidentity.go",
      "sha256": "06097da8819eee9511843edb0b0df99f1403131a3ac2a7e3c9f05de91b09509b",
      "content_start_byte": 256547,
      "content_end_byte": 258355
    },
    {
      "path": "internal/buildidentity/buildidentity_test.go",
      "sha256": "a54a422d4add820216360e3b2ba418a2262cad317306bbcc4dcd9afa02238a31",
      "content_start_byte": 258534,
      "content_end_byte": 260267
    },
    {
      "path": "internal/consoleview/review_test.go",
      "sha256": "10bc6a2ae8d46b9558bf1d6e78df022d140527025dc1ad0e16b7eae8140c9edb",
      "content_start_byte": 737127,
      "content_end_byte": 742889
    },
    {
      "path": "internal/consoleview/view.go",
      "sha256": "44a72948008cb47c02cb5678f6b6fa584bd951dd2a3488f1a361611ce72c6dfe",
      "content_start_byte": 743018,
      "content_end_byte": 752927
    },
    {
      "path": "internal/consoleview/view_test.go",
      "sha256": "1e827dce1c55075de7d5d44be06919bbe600c4ef7f9a1770a80aef6090c3cd29",
      "content_start_byte": 269914,
      "content_end_byte": 274580
    },
    {
      "path": "internal/domain/id.go",
      "sha256": "7e7baca2f4edf93f4dab69a6ef6b9a40faabf1df07523d65c2d1a278fc61225d",
      "content_start_byte": 274736,
      "content_end_byte": 276149
    },
    {
      "path": "internal/processidentity/identity.go",
      "sha256": "5b952fb7cfb331855327102eba4082e54af3bcad2483d95d1ec1cc5a25cb810c",
      "content_start_byte": 276320,
      "content_end_byte": 277438
    },
    {
      "path": "internal/processidentity/identity_darwin.go",
      "sha256": "b89cbd4b78b1312ad5c9d60cc9e2e3b0f3815452b2ba1b5e64f7433e0d50c92a",
      "content_start_byte": 277616,
      "content_end_byte": 280091
    },
    {
      "path": "internal/processidentity/identity_linux.go",
      "sha256": "a9a2cc944b7c871d0588e0d9930112f15cf0f1c4ceae3dd0e5fdd4a1e1cddefb",
      "content_start_byte": 280268,
      "content_end_byte": 282928
    },
    {
      "path": "internal/processidentity/identity_other.go",
      "sha256": "465e7b40154efa0bab64c3f2c88dccc6e9bb00be3e84a5592b5794619d4290b6",
      "content_start_byte": 283105,
      "content_end_byte": 283426
    },
    {
      "path": "internal/processidentity/identity_test.go",
      "sha256": "f386b4a68c880f2a624925217e15c12ce3fabf537001db742126122cb27a1583",
      "content_start_byte": 283602,
      "content_end_byte": 285946
    },
    {
      "path": "internal/seatprofile/action.go",
      "sha256": "c1cf18c815eeccfeaacb542cfaaacfcaa74d1780ff1d8f0ce84850f3645abee7",
      "content_start_byte": 286111,
      "content_end_byte": 288875
    },
    {
      "path": "internal/seatprofile/action_arguments.go",
      "sha256": "edbef6ef5a4e6a9a0dce9c77188eb720203d1872c19a4c9f54d9507d1d49b533",
      "content_start_byte": 289051,
      "content_end_byte": 296358
    },
    {
      "path": "internal/seatprofile/action_test.go",
      "sha256": "2bce0949beededc2b343c0ae07820b6d579d9f6b27f039d77be6581a18530f49",
      "content_start_byte": 296529,
      "content_end_byte": 300494
    },
    {
      "path": "internal/seatprofile/action_workspace.go",
      "sha256": "926c6d32b1f98ed7810cb2a174ad2bec818fc342b80524d8850330d5b12570e8",
      "content_start_byte": 300669,
      "content_end_byte": 303560
    },
    {
      "path": "internal/seatprofile/fetch_arguments.go",
      "sha256": "ba6e630479da5058339e15a319aa26b3ed9dd34f46bc476eb819b0d82a70553e",
      "content_start_byte": 303734,
      "content_end_byte": 304239
    },
    {
      "path": "internal/seatprofile/profile.go",
      "sha256": "1aa0160cbde4083951717597cbe7a1d2bcd5f87da4a2354d4542d572d6b39b51",
      "content_start_byte": 304406,
      "content_end_byte": 318740
    },
    {
      "path": "internal/seatprofile/profile_test.go",
      "sha256": "4a0cc31c3545f011bd9a9dbcc55370e6acf7491862684f3ba6b87d144c55bd4f",
      "content_start_byte": 318912,
      "content_end_byte": 327488
    },
    {
      "path": "internal/seatprofile/push_assignment.go",
      "sha256": "b5f1883f259fbb8315462b6d1fd47067b55b86e98493b0f2d91b836f7061f610",
      "content_start_byte": 327662,
      "content_end_byte": 328978
    },
    {
      "path": "internal/seatprofile/push_assignment_test.go",
      "sha256": "10e3e864230a8a9112e38ae7a07d4bf4756717287f004406a748ddec281c803e",
      "content_start_byte": 329158,
      "content_end_byte": 333275
    },
    {
      "path": "internal/seatprofile/review_regression_test.go",
      "sha256": "f882e745692f821274fdcdd94220142759a1c0fd1a1887241206b2ccfd258101",
      "content_start_byte": 333457,
      "content_end_byte": 338521
    },
    {
      "path": "internal/seatprofile/submodule_operations_test.go",
      "sha256": "dbf46f566d42bf96239291e0f4c505c063ca6a1fc14d1cf69220fdfcc36287af",
      "content_start_byte": 338706,
      "content_end_byte": 343967
    },
    {
      "path": "internal/seatprofile/workspace.go",
      "sha256": "fcff89a0bf412b4992250ef42e60b29ae880b2dd6547276bcb0b373f0b68df89",
      "content_start_byte": 344136,
      "content_end_byte": 350857
    },
    {
      "path": "internal/seatprofile/workspace_identity.go",
      "sha256": "68e0f82bcf026b8737862387ef15ae54349d804df3b6b6e06b66908badfeece0",
      "content_start_byte": 351035,
      "content_end_byte": 356754
    },
    {
      "path": "internal/seatprofile/workspace_identity_test.go",
      "sha256": "e513c4cb223ab7592ef250e5d439bdf5abfd8bb7b584f3b247a6297c523f98bf",
      "content_start_byte": 356936,
      "content_end_byte": 358599
    },
    {
      "path": "internal/service/activation_review_test.go",
      "sha256": "27c2b595fa1acccd6832b727d95ecaf5077c6a7237c75d55dd5ddf83c8630b01",
      "content_start_byte": 358776,
      "content_end_byte": 362842
    },
    {
      "path": "internal/service/api.go",
      "sha256": "28711b142b574702b358718d3cc2f4edc9eedbb4fd76d0bef3512a5ee32ba769",
      "content_start_byte": 363001,
      "content_end_byte": 369574
    },
    {
      "path": "internal/service/console_view.go",
      "sha256": "f1fc4ce738b5d14344ce26332a745c4e2bcceb7dd19b0d5bacb50e5df2331ee7",
      "content_start_byte": 369741,
      "content_end_byte": 370854
    },
    {
      "path": "internal/service/console_view_test.go",
      "sha256": "a1bc2b068d70a7120ca4ca54eff885654a1901b15d43b8ebbcb7bf1f9d3d657c",
      "content_start_byte": 371026,
      "content_end_byte": 372659
    },
    {
      "path": "internal/service/coordinator.go",
      "sha256": "162d6faf2d4608ed00abb1774023b35d77ec1e7142937ee0f10f7cd2e448b617",
      "content_start_byte": 372827,
      "content_end_byte": 427384
    },
    {
      "path": "internal/service/fence.go",
      "sha256": "12cd2530b5cc4216cf22a63aad479e17568fed17dc08db9089516cf6059c7837",
      "content_start_byte": 427544,
      "content_end_byte": 429592
    },
    {
      "path": "internal/service/launchd/launchd.go",
      "sha256": "5573b080b891b9439239ae21c5c584ec4b2b02c8ce225d35c0c4d61bf221b83d",
      "content_start_byte": 753063,
      "content_end_byte": 763785
    },
    {
      "path": "internal/service/launchd/launchd_test.go",
      "sha256": "f3ab54717c8a46d8fcb69cd0a33bb450816d687a907611f83cf2064257358d99",
      "content_start_byte": 763926,
      "content_end_byte": 772165
    },
    {
      "path": "internal/service/launchd/real_darwin_test.go",
      "sha256": "6d6b097a472260c495de24cb5d9198ec59c0ea9b4a0d0312ff250792350d6391",
      "content_start_byte": 772310,
      "content_end_byte": 775973
    },
    {
      "path": "internal/service/peer_darwin.go",
      "sha256": "f678a403e69826f6951451a0a97f9c4a55eec7c7d9912a016736b1dc64c33cde",
      "content_start_byte": 429758,
      "content_end_byte": 430375
    },
    {
      "path": "internal/service/peer_linux.go",
      "sha256": "24798ead67ff0693ead0838bb9be94e59205e5210cff5fac5b275dab15a6a618",
      "content_start_byte": 430540,
      "content_end_byte": 431152
    },
    {
      "path": "internal/service/peer_other.go",
      "sha256": "2d0955f45e2777ee67b2441f60fce56a42c538553b264baabd416d0c94f74ded",
      "content_start_byte": 431316,
      "content_end_byte": 431435
    },
    {
      "path": "internal/service/recovery_test.go",
      "sha256": "f88b862e78d1fe521d17275fcfcfc38a089e0c38643aaa033bc582906f8a4c6b",
      "content_start_byte": 431604,
      "content_end_byte": 450808
    },
    {
      "path": "internal/service/terminal.go",
      "sha256": "fdfa278305b2cd25abe691ee98e8615a1295f787b9d10257577d1761e49fe941",
      "content_start_byte": 450972,
      "content_end_byte": 468257
    },
    {
      "path": "internal/service/terminal_budget.go",
      "sha256": "01c050ccb05c18e1b66f82b14ec78ed4516128f71d5f3a1ddeea552570f82604",
      "content_start_byte": 468427,
      "content_end_byte": 469068
    },
    {
      "path": "internal/service/terminal_cancel_test.go",
      "sha256": "ddd3a16ccc2742a7aa8dbef1a700c3b5d5ba672b4fc16541c25ea1687548b2d5",
      "content_start_byte": 469243,
      "content_end_byte": 472698
    },
    {
      "path": "internal/service/terminal_live_test.go",
      "sha256": "037cde4cef9a67f1231fa80de65884ae9dc1e7b22d36b6efb760b1ef5da7bfa3",
      "content_start_byte": 472872,
      "content_end_byte": 490163
    },
    {
      "path": "internal/service/terminal_test.go",
      "sha256": "074fafbf92db0b44297ad453143aff228695fec8de088a1de9b015f51a11eeef",
      "content_start_byte": 490332,
      "content_end_byte": 494877
    },
    {
      "path": "internal/service/testdata/consoleprobe/main.go",
      "sha256": "b937f40990cef92576e13f0b0a7e69eb9b4e502984be3a6811cad8a61e6a4e61",
      "content_start_byte": 495059,
      "content_end_byte": 501477
    },
    {
      "path": "internal/terminal/inventory.go",
      "sha256": "9bd1ea106995d0a01d1d09372a08845d27a770490c6dda3eaee2e0cbc52cf421",
      "content_start_byte": 501643,
      "content_end_byte": 510783
    },
    {
      "path": "internal/terminal/live_tmux_test.go",
      "sha256": "9fb10edb7dce7e9a6e613d2ead46e267e1b39e6cb9055949e5ec87679f381853",
      "content_start_byte": 510953,
      "content_end_byte": 514168
    },
    {
      "path": "internal/terminal/plan.go",
      "sha256": "13dd0b7fcf51b0cb9cd1067b1f99b41c571f0cfe4327d885563984f17d377262",
      "content_start_byte": 514329,
      "content_end_byte": 522901
    },
    {
      "path": "internal/terminal/process_start_test.go",
      "sha256": "deaa668f3bdb6afd57f8f1bce5c35b0ae8a52721ce2386d4df9f04e7db8c9c6c",
      "content_start_byte": 523075,
      "content_end_byte": 525037
    },
    {
      "path": "internal/terminal/store.go",
      "sha256": "5f2e549bfcaa686afaf969c943d9df0b18fe5e500d85b855cbb392c0a89b98d7",
      "content_start_byte": 525199,
      "content_end_byte": 532288
    },
    {
      "path": "internal/terminal/terminal_test.go",
      "sha256": "952605077bb22134d33b1e7e0507392a893677839f3888fdc58d1a88ad189231",
      "content_start_byte": 532458,
      "content_end_byte": 560906
    },
    {
      "path": "internal/terminal/types.go",
      "sha256": "85e5429b53613f0d2fcee10ea7ab86b280724bb34131bccdf6af42946b89fcf9",
      "content_start_byte": 561068,
      "content_end_byte": 572890
    },
    {
      "path": "internal/terminalactivation/cancel.go",
      "sha256": "3d57102c204071f2eb16cc974cd9bc7abfb9b02e2f14e6bf95a05544679129be",
      "content_start_byte": 573062,
      "content_end_byte": 574321
    },
    {
      "path": "internal/terminalactivation/cancel_test.go",
      "sha256": "db63aa324149f8ff5dbcd92d4c8c046a39f9029ee8ae143cefae252234b4737b",
      "content_start_byte": 574499,
      "content_end_byte": 581197
    },
    {
      "path": "internal/terminalactivation/local_verification_test.go",
      "sha256": "1afa072d60273368d273fa5b36f355e8247966622389a433f804fbe46de3e26d",
      "content_start_byte": 581386,
      "content_end_byte": 584492
    },
    {
      "path": "internal/terminalactivation/spec.go",
      "sha256": "b3378f787dbd47b57b10cd145d7c25ad63583401a570be058a5201fc2afca1aa",
      "content_start_byte": 584662,
      "content_end_byte": 588462
    },
    {
      "path": "internal/terminalactivation/spec_test.go",
      "sha256": "4abaa336e932f772340fa995476d42e87a9adc369bf1c6d89d9dfb0ca0ecdd0f",
      "content_start_byte": 588637,
      "content_end_byte": 590369
    },
    {
      "path": "internal/terminalactivation/store.go",
      "sha256": "fe2e639acff5705ea49803fef054ddf123d1ea436f0ee3d2cd4928ba77691f20",
      "content_start_byte": 590541,
      "content_end_byte": 608278
    },
    {
      "path": "internal/terminalactivation/store_test.go",
      "sha256": "42504a126570176df5fdad52b2c067c80020ac01183d674f5ed38cf58481744d",
      "content_start_byte": 608455,
      "content_end_byte": 616356
    }
  ],
  "git_objects": {
    "edc73d0c5da1651568e31a65ba452debcee836cb": {
      "kind": "commit",
      "base64": "dHJlZSBjNzAwNjI2ZTg2YTQ1YWM0ZDUyNWUyYmUzOWYzYzRiZjg1NGNjNmI1CnBhcmVudCAxZjY1ODllYjg1NWUwZGU1ODhlYjNlY2JhZGY4NzdmNzNmMjBjMGI2CmF1dGhvciBNYXRvciBDbGF3c29uIDxtYXRvckBhaWF1dG9tYXRvcnMuY2x1Yj4gMTc4ODgzMDQ1OCArMDEwMApjb21taXR0ZXIgTWF0b3IgQ2xhd3NvbiA8bWF0b3JAYWlhdXRvbWF0b3JzLmNsdWI+IDE3ODg4MzA0NTggKzAxMDAKCk1ha2UgdW5zYWZlIGJpbmRpbmcgZml4dHVyZSBpbmRlcGVuZGVudCBvZiB0aGUgY2FsbGVyIHVtYXNrCg=="
    },
    "c700626e86a45ac4d525e2be39f3c4bf854cc6b5": {
      "kind": "tree",
      "base64": "NDAwMDAgLmdpdGhvb2tzAHWV3aLeLwEfMZSHNeZhzRITQe3INDAwMDAgLmdpdGh1YgAKq5hzogBr8RaELZACYk/QKizssjEwMDY0NCAuZ2l0aWdub3JlAEEauUAsdtAwH8CuCtP71wUl++bUMTAwNjQ0IC5weXRob24tdmVyc2lvbgDk+6IYNYciXyFu6tpMeN+ray5l9TQwMDAwIC5yZWxlYXNlABqBRVVxWEpYEW7O8LGE7saEVEHRMTAwNjQ0IENIQU5HRUxPRy5tZAAGyymlkLJMlXXqqVKvVaTQXytdEjEwMDY0NCBDT0RFX09GX0NPTkRVQ1QubWQAAzTNoX1Fyyrb4FtaNDQ++mOEucUxMDA2NDQgQ09OVEVYVC5tZACHF0LDIugIJnO4O2ZcWTOYGsPBIzEwMDY0NCBDT05UUklCVVRJTkcubWQAYLuxJrLNLGOFgK3mD4unz1KBYSUxMDA2NDQgTElDRU5TRQAklgfpg74mlwSydTXWhHoQo0J6kDEwMDY0NCBNYWtlZmlsZQA0jr0iK7n7vzYvYwn8IcvRdx8I3TEwMDY0NCBSRUFETUUubWQA7eoZJhxMZFIHQbDyJVzRLe9r6ukxMDA2NDQgU0VDVVJJVFkubWQA+EJo+R81digxJ+VutCBN+9OjfVM0MDAwMCBhcHAAKtZdlaDuylgnNlboMX9LmU9jNu40MDAwMCBjbWQAm/nwc8KTF+PL33r3ztfdowsb3iY0MDAwMCBjb250cmFjdHMAjMu3PgyscxocFJQOdGVm6TSWgd80MDAwMCBkb2NzAKa6XD0Ev4sJcjGfOsACVkgl3RC/MTAwNjQ0IGdvLm1vZABPDoxbnRYG6JlNCuIP1z0PeZs+/jEwMDY0NCBnby5zdW0AZ3MlM+y8/cM/NAB8gT8UZogBVVA0MDAwMCBpbnRlcm5hbAADAUtFA9R57sYHjccsIS1UYb7raDQwMDAwIHBhY2thZ2luZwDMb9lt0ifuPwpujcG7MMdr8++wHDQwMDAwIHByb2plY3RzAAd3k+4sP5kr0IemWmHY/Y+m2Xl/NDAwMDAgcHJvdG9jb2wAP9oXPaI/PzKTMc4/JNyG/3M7pG0xMDA2NDQgcHlwcm9qZWN0LnRvbWwAj3pUfQmO8r+wSxo/aqqnEihyBBU0MDAwMCBzY3JpcHRzAFkfAhS7n0SKyFnsJJxc7KXWWNCgNDAwMDAgc3JjALngAAc7uC8uZ43Cqu/JHjjFhxgQNDAwMDAgdGVzdGRhdGEAHyQ+QAZ+OcH+RNG8oX6PaOYQNtI0MDAwMCB0ZXN0cwBBhCk6XrdfiIrbM4w57wIQpO9InDEwMDY0NCB1di5sb2NrAAj6bu9+m7f9n7Giwh0FicLkJIkV"
    },
    "0aab9873a2006bf116842d9002624fd02a2cecb2": {
      "kind": "tree",
      "base64": "NDAwMDAgd29ya2Zsb3dzACRrzJIbHq6uE91SG2t3BJ6TWgAF"
    },
    "246bcc921b1eaeae13dd521b6b77049e935a0005": {
      "kind": "tree",
      "base64": "MTAwNjQ0IGNpLnltbAAT0OqPOwFrM3hA7gRfAp2mz8tfpzEwMDY0NCBwdWJsaXNoLnltbADP5uu3/yc8rc6NN8j/Y8BS20LKLzEwMDY0NCB6ZW8ueW1sAG6B3pjA2ifm1jiJ+XXGnNMlzxBc"
    },
    "1a81455571584a58116ecef0b184eec6845441d1": {
      "kind": "tree",
      "base64": "MTAwNjQ0IGFwcC12MC1vcGVyYXRvci1ndWlkZS5tZAC7ykBO1QLbYAqTmRMHEnHw7unXkDEwMDY0NCBjaS1jMi11c2FnZS1yZWNlaXB0cy5tZAAQR3xAdM917cMT0sf3rCYF0lQudDEwMDY0NCBjaS1mYXN0LXplby1nYXRlLm1kAJWjnPWxosobz84hXkpQGn4wOQu7MTAwNjQ0IGNvZGV4LXJlbGF5Lm1kADpdBATyLI1SOreoRzXS6Q+OT8ZSMTAwNjQ0IGNvZGV4LXNlYXQtbGF1bmNoLWRvYy1vcmRlci5tZAABSNyBlwZ+DWT04nqMWDPdUKQuoTEwMDY0NCBjb2xkLXN0YXJ0LWFkbWlzc2lvbi5tZABqYkSeDWcMNh67ItnKpTO5+qT96zEwMDY0NCBjb2xkLXN0YXJ0LWZ1bGwtc3VwZXJzZWRpbmctcmV2aXNpb24ubWQActu99gVvPnKdKdvglKMKBeD9C8sxMDA2NDQgY29sZC1zdGFydC1wcm9qZWN0LWNvbnRhaW5tZW50Lm1kAP7wZA5Jj3Nh37VpWuZVXoFLFGI5MTAwNjQ0IGNvbGQtc3RhcnQtcmVtb3RlLWdyYW1tYXItaGFyZGVuaW5nLm1kAEFUyfngGKiC5WRjPK+QLuesbZPcMTAwNjQ0IGNvbGQtc3RhcnQtcmVtb3RlLWhlbHBlci1ldmlkZW5jZS1yZXBhaXIubWQAQZNUk9DGXfe41TX0Hloq1EMIj10xMDA2NDQgY29sZC1zdGFydC1zdXJ2ZXktYWRtaXNzaW9uLWhhcmRlbmluZy5tZACNatIajjxguQ5pSIwOl7czuezvpjEwMDY0NCBjb21taXQtY2hlY2stYmF0Y2gubWQALVnbwXZEpYZfPKS+Eobg1g/XsQoxMDA2NDQgY29tbWl0LW1lc3NhZ2UtaG9vay1hdXRob3JpdHkubWQAOLhT6w2Fgh4asuPoYtLr3N8rH4QxMDA2NDQgZGVwYXJ0bWVudC1hdXRvbm9teS1rZXJuZWwubWQAifI2t9uLfdCtaJ+nOR4FVxtJlSgxMDA2NDQgZHgtZG9jcy1iZWdpbm5lci1wYXRoLm1kAIQdXkYHzC70aUc4yFuUq9FW34bqMTAwNjQ0IGV4ZWN1dGlvbi1jb250cmFjdHMubWQAKsGnlmIWTJ06qTShj0LnHZvXycIxMDA2NDQgZ28tdW5pdDEtc3Vic3RyYXRlLm1kABkPmF+snkKr/suCfX9o5LEjj6nAMTAwNjQ0IGdvLXVuaXQyYS1nb2xkZW4tY29tcGF0aWJpbGl0eS5tZAC+2SB+0XpuMPJUtQJxafbJ/eqQUzEwMDY0NCBnby11bml0MmItdHJhbnNhY3Rpb25hbC1hcHBseS5tZAAaQwqcTwPHuOOc6cpilZYpNK1B1zEwMDY0NCBnby11bml0MmMtZ292ZXJuYW5jZS1jbGkubWQAws8dBZIvf6fxcnIDed/BQWFo3xIxMDA2NDQgZ28tdW5pdDJjLWdvdmVybmFuY2UtZ2F0ZXMubWQA5hJWlsgQ8uy8yA45rXRsZIJ0mFoxMDA2NDQgZ28tdW5pdDJjLWxhdGVzdC1yZXZpZXctc2VsZWN0aW9uLm1kAJ2oN850d/dWjGlAzuMIU1cJOFxcMTAwNjQ0IGdvLXVuaXQyYy1zdGFnZTMtY2VydGlmaWNhdGlvbi5tZABTPrkbypxuR1KKJGkQG3FfRYWnPDEwMDY0NCBnby11bml0MmQtaWRlbnRpdHktYmluZGluZy5tZAAwrRiz1xstqlLaEMyAjWuiZsjLJTEwMDY0NCBnby11bml0MmQtd29yay1wYWNrZXQtc3Vic3RyYXRlLm1kAOUKS7DDZZ4pfd7AQHTuXVuzcdmYMTAwNjQ0IGtleWNoYWluLWhleC1kZWNvZGUubWQA77K3wUbJ3j3JR3y6kQ70bKq/dCMxMDA2NDQgbGNhLXAxYS1wcm9kdWN0aW9uLWFkbWlzc2lvbi5tZAAtyGiJiD06CYwspyqjvHfeZCyRlDEwMDY0NCBtYW5hZ2VkLWFjdG9yLWxpZmVjeWNsZS5tZABKtTvFoNrNmKnQ9giSYmZYxRP7DzEwMDY0NCBtZWV0aW5nLWRvY3VtZW50LWNoYW5nZS1zdWJtaXNzaW9uLm1kAIc5P+7c7y/I+RCljlfxukcun497MTAwNjQ0IG1lZXRpbmctdG8tZGVwYXJ0bWVudC1ydW50aW1lLm1kAM+o03kVQsXkubPFdtWpuiXcGkfYMTAwNjQ0IG9wZXJhdG9yLWNvbnNvbGUtZmVhc2liaWxpdHkubWQAwmCnyYTIEoKInJiu90lZL7q+yb4xMDA2NDQgb3BlcmF0b3ItY29uc29sZS1yZXZpZXcubWQAARjkZLfeJmofCJbSOJvG2eVFrC0xMDA2NDQgcHJvZHVjdGlvbi1hZG1pc3Npb24tYm9vdHN0cmFwLXJlcGFpcnMtcDAtZm9yd2FyZC5tZABL4G7UlSe8gMQwJFh7BWprihD+izEwMDY0NCBwcm9kdWN0aW9uLWFkbWlzc2lvbi1ib290c3RyYXAtcmVwYWlycy5tZAAqOskhOMoblM79/ONYdux845I+DTEwMDY0NCBwcm9kdWN0aW9uLWFkbWlzc2lvbi1ydW50aW1lLWJ1aWxkLWlkZW50aXR5Lm1kAJ7nPQhZDeOS5upsB7VZImZSutx/MTAwNjQ0IHByb3Zpc2lvbmluZy1idW5kbGVzLXNlYXQtbGF1bmNoLm1kAN/o4JqgFv7cV1jhzfkUUpVN0HX7MTAwNjQ0IHB5dGhvbi1nb3Zlcm5hbmNlLWdhdGVzLm1kAG4mz45alUTwlDsGPNuOCXGIbJDoMTAwNjQ0IHJ1bnRpbWUtaWRlbnRpdHktbGVhc2UtZXBvY2hzLm1kAGkx0i+nBpjjx6+zvlLYPDC5wYJlMTAwNjQ0IHNlYXQtbGF1bmNoLXNwYXJyaW5nLm1kAEmboUZbhhSKe2svv//UIjIZIttmMTAwNjQ0IHNlYXQtcG9sbC12ZXJiLm1kACUsBRpTeDRYAK9YoK7xgYKwmpunMTAwNjQ0IHNlYXQtcHJvZmlsZS12ZXJpZmljYXRpb24ubWQAi2oqUR671bz+YWVKpF0p2KICFgYxMDA2NDQgc2Vzc2lvbi1tZWNoYW5pY3MtMC45LjAubWQAftHei6eETZbvZnLy2cEns+0A2rcxMDA2NDQgdDAtcjAtc2NoZWR1bGVkLXRhc2stYWRhcHRlci5tZADTn56Eltcnko7EJD+/K/D4DQmzkzEwMDY0NCB0ZXJtaW5hbC1hY2NlcHRlZC1mb2xsb3d1cHMubWQA8WdhUV3J9qbT3TLw+0gW7PP0WpUxMDA2NDQgdGVybWluYWwtYWN0aW9uLWlkZW50aXR5Lm1kAKGvrF5zARs3M8QGPQmWq6+oRdWjMTAwNjQ0IHRlcm1pbmFsLWFjdGl2YXRpb24tam91cm5hbC5tZAA+0ayt3U2SdcYs+6Y76YFjsTnqljEwMDY0NCB0ZXJtaW5hbC1jb21taXQtb3B0aW9uLWNsdXN0ZXJzLm1kADsybB4cUKhnno+3ArEqA+h+uK5yMTAwNjQ0IHRlcm1pbmFsLWNvbnNvbGUtY2FuYXJ5LXJlYWRpbmVzcy5tZAAkWukrMPl9L+8wNz7QO7BM3Y7HTzEwMDY0NCB0ZXJtaW5hbC1pbnNwZWN0aW9uLWNsaS5tZAAPGe2MFaXif3hqgI8PbdbBxhixlzEwMDY0NCB0ZXJtaW5hbC1uby1mb2xsb3ctdGFncy5tZABAL85kknwyOjOY+c7OHeC6flRbtTEwMDY0NCB0ZXJtaW5hbC1vcGVyYXRvci1jb25zb2xlLm1kAMxOsxTFcSLzTQG4LZ0PRXmqel+FMTAwNjQ0IHRlcm1pbmFsLW9zLXByb2Nlc3Mtc3RhcnQubWQATFmVSpVbRUbJ6Tsn8M3/xqfhAsAxMDA2NDQgdGVybWluYWwtcGVuZGluZy1jYW5jZWxsYXRpb24ubWQAf077Tu6dlPYJWMjLnmHgDAXimhQxMDA2NDQgdGVybWluYWwtcmVjdXJzaW9uLWFuZC1kZWFkbGluZS5tZAAWKcUIufqsqbUet//gZ+HXCBuefjEwMDY0NCB0ZXJtaW5hbC1yZXZpZXctY29ycmVjdGlvbnMubWQAchLkp4c2XqcVLnMmA0GFWnfvFqYxMDA2NDQgdG11eC1pZC1hLXRlcm1pbmFsLWFkb3B0aW9uLm1kAH9xg83AH8saJITSLBx+BDWlpytvMTAwNjQ0IHotYXBwLWxpdmUwYS1jYW5kaWRhdGUtY29tcGlsZXIubWQADaVNtvD6vCEexsv8ULmIpEwvUekxMDA2NDQgemVvLXNvdy1ydWxpbmctZ2F0ZS1uYW1lLm1kAJydC19gzZxbBE//4MCfjRTtD88V"
    },
    "2ad65d95a0eeca58273656e8317f4b994f6336ee": {
      "kind": "tree",
      "base64": "NDAwMDAgQ29uc29sZVJlbmRlcmVyAOdVt749FBHfl+dlCCuu9hqrRa47MTAwNjQ0IFJFQURNRS5tZAAyo7/PXogJ6QuZ8eQYLZwSqhrd1jQwMDAwIFpFT1BsYXlncm91bmQAaR4VJ7qv9e5NUwBaS78j6GHmncU0MDAwMCBaRU9QbGF5Z3JvdW5kVGVzdHMA/gYWWIMbnE5ks3nJMpCs1ILhfW8="
    },
    "e755b7be3d1411df97e765082baef61aab45ae3b": {
      "kind": "tree",
      "base64": "MTAwNjQ0IC5naXRpZ25vcmUALZ8W4tJ2F51zyR7CAiojg0yuwYAxMDA2NDQgUGFja2FnZS5yZXNvbHZlZABM3iuf9JdnsVQVLEfAOGHkdHox8zEwMDY0NCBQYWNrYWdlLnN3aWZ0AJ53R0BcxOP/5ng4DcyNhQzkB7fiNDAwMDAgU291cmNlcwCzISgnZ8peeYmYGFlEFxvNQaJf7TQwMDAwIFRlc3RzAJ9HB5iVVmBCOukG5AtcsG9tckwN"
    },
    "b321282767ca5e798998185944171bcd41a25fed": {
      "kind": "tree",
      "base64": "NDAwMDAgWkVPQ29uc29sZVJlbmRlcmVyAM3SSc500a0C02nmdFDJvesjDLay"
    },
    "cdd249ce74d1ad02d369e67450c9bdeb230cb6b2": {
      "kind": "tree",
      "base64": "MTAwNjQ0IENvbnNvbGVTY3JlZW4uc3dpZnQA/I2VRgL4516MVe2OrGdn+aEPluQ="
    },
    "9f470798955660423ae906e40b5cb06f6d724c0d": {
      "kind": "tree",
      "base64": "NDAwMDAgQ29uc29sZVJlbmRlcmVyVGVzdHMAnbqmOM7w+DatoHXBry6RS6uPrT0="
    },
    "9dbaa638cef0f836ada075c1af2e914bab8fad3d": {
      "kind": "tree",
      "base64": "MTAwNjQ0IEVmZmVjdHNUZXN0cy5zd2lmdACfK5pCKgkNqBDTsw2XWaPzhOPdBg=="
    },
    "691e1527baaff5ee4d53005a4bbf23e861e69dc5": {
      "kind": "tree",
      "base64": "MTAwNjQ0IC5naXRpZ25vcmUAFXb5eKE1Lqx2ALZN2I+0euu0tZE0MDAwMCBBc3NldHMAdv7sZq/4i76ISh+ORAmC/S5jts8xMDA2NDQgQ0hBTkdFTE9HLm1kAKuzzh9RJOjY5BLJkWPU/3J+PMYWNDAwMDAgRXhwZXJpZW5jZQCxT8KPIKZBCxnrtMttjwHdiGSEqDEwMDY0NCBGaXJzdFJ1blN0b3JlLnN3aWZ0AK3+iIQ3yNsSBYzvAwpWxQPPFISoMTAwNjQ0IEZpcnN0UnVuVmlldy5zd2lmdAA7UrK67Ns6yMJTtwSNftJ4tTY31jQwMDAwIExvY2FsU3VtbWFyeQAIET06FMThkl6bQjBmeqa4y5wA6zQwMDAwIExvY2FsVm9pY2UATpsRgd3DM7eVaa8g6OA/Pg9iHOw0MDAwMCBNZWV0aW5nAOAQj8qvYZyvrF2KOJIJ+d23ATcAMTAwNjQ0IE9wZXJhdG9yQ29uc29sZS5zd2lmdAD19eKjrdVl/owuG4Tke955Igb3bjEwMDY0NCBRdWlldEF1dGhvcml0eS5zd2lmdAAKjZ8nine2G53LrnqIGIRI5qcewDEwMDY0NCBRdW90ZURvY3VtZW50Vmlldy5zd2lmdAC2xpetsySkxmyd5sxAgzYWkji5CjQwMDAwIFZvaWNlAGV/oXQtuWhEMUjkgEDyZtdqVDz7MTAwNjQ0IFZvaWNlTm90ZVN0b3JlLnN3aWZ0AGG+7CgA3zlw9YPQSlHfYJFESJ68MTAwNjQ0IFdpbmRzb3JRdW90ZS5zd2lmdAD502B/cFEH0HKXSU10IHeyib45FzEwMDY0NCBaRU9QbGF5Z3JvdW5kLmVudGl0bGVtZW50cwDzXy1Cicv34zk9OoKKSZZCYycfwDEwMDY0NCBaRU9QbGF5Z3JvdW5kQXBwLnN3aWZ0AAWjaa7I0uGFrtiXbtzcMO4ghxiOMTAwNzU1IGJ1aWxkLWxvY2FsLXZvaWNlLnNoAKQRPzAc4jfprh/f9SvKsBBlUeeHMTAwNzU1IGJ1aWxkLW1lZXRpbmctZml4dHVyZXMuc2gAqVPcHns7gXesC85Lyr1iSMI5knQxMDA3NTUgYnVpbGQtb3BlcmF0b3ItY29uc29sZS12MS5zaAAHZe7RhljRxekzEokiS3hkj6QgYjEwMDc1NSBidWlsZC1vcGVyYXRvci1jb25zb2xlLXYyLnNoAIg2MEgUMy9K+OdFmBHOl0SsIZLNMTAwNzU1IGJ1aWxkLXBsYXlncm91bmQuc2gARsYw/pdcV2wnBjbabnhM3ONOzYoxMDA3NTUgcGFja2FnZS1yZWxlYXNlLnNoAARSKMfWdkl+iAwK5aEVp4XfC3BMMTAwNzU1IHByZXBhcmUtbG9jYWwtc3VtbWFyeS5zaABC1/o2CpxvUNltsyDQi38PN1K9czEwMDc1NSBwcmVwYXJlLWxvY2FsLXZvaWNlLnNoAHCVcvetN0I448JjSevRIAZQN3sGMTAwNzU1IHJlbmRlci1ldmlkZW5jZS5zaAAEHNERqR/iHad72Bvoml8XwrcTGDEwMDc1NSB0ZXN0LWxpdmUtc3BlZWNoLXRyYW5zY3JpYmVyLnNoABCB3Is4kRgcNI0UHCtJ6DfGHCf2MTAwNzU1IHRlc3QtbG9jYWwtc3VtbWFyeS5zaAAPZJhQDlgmawYrOZcPinM3JLEhPjEwMDc1NSB0ZXN0LWxvY2FsLXZvaWNlLnNoABUbId2+ekYkidL7Jnu8vw6KCJ8wMTAwNzU1IHRlc3Qtb3BlcmF0b3ItY29uc29sZS12MS5zaAAlAbmG3FtTmKO16tqNSbIFr4serzEwMDc1NSB0ZXN0LXBsYXlncm91bmQuc2gAyu1zt4tNRFtR6s1KyATysHPKoDoxMDA3NTUgdGVzdC1yZWFsLWNvbnNvbGUtcmVhZC12MS5zaAA/WYiKMKqZDkusW8IP9DvxYS/OGjEwMDc1NSB0ZXN0LXJlY29yZGluZy10cmFuc2NyaWJlci5zaAATrOTeIFLDo05ULH3rAq49Qzowng=="
    },
    "fe061658831b9c4e64b379c93290acd482e17d6f": {
      "kind": "tree",
      "base64": "MTAwNjQ0IENvbnNvbGVSZWFsUmVhZC5zd2lmdACyKyNhCgr9LIIKuQpgew1kONmWejEwMDY0NCBDb25zb2xlU29ja2V0U21va2Uuc3dpZnQAivIoSMDJDpUlQBUkxhFFk8OgseoxMDA2NDQgRmlyc3RSdW5TdG9yZVRlc3RzLnN3aWZ0AN0uAVt41s2bcNisrtXg7mhp+Up1MTAwNjQ0IExpdmVTcGVlY2hUcmFuc2NyaWJlclNtb2tlLnN3aWZ0AH3MLTwQoiX1X3mEsHoGuElKL7wJMTAwNjQ0IExvY2FsVm9pY2VTbW9rZS5zd2lmdABFHaJFEwzG8ia5IKw1CDufKUxVFjEwMDY0NCBNZWV0aW5nTGlicmFyeUZpeHR1cmVCdWlsZGVyLnN3aWZ0AOC+9pZs4oG4khv9xLw1dq67dKqYMTAwNjQ0IE1lZXRpbmdTdG9yZVRlc3RzLnN3aWZ0AB288XckOUHaX5Dt5c1XmrQq83UfMTAwNjQ0IE1lZXRpbmdTdW1tYXJ5UnVudGltZVNtb2tlLnN3aWZ0AADSky6ePtA90biZlbm5hkmL7BqlMTAwNjQ0IFJlY29yZGluZ0NvbXBhbmlvblRlc3RzLnN3aWZ0ABImqzhXiOJOd4TWH9EA01iFtU+/MTAwNjQ0IFJlY29yZGluZ1RyYW5zY3JpYmVyU21va2Uuc3dpZnQAPFyFZSVUOe/ePk5rO6Q9QiPYaokxMDA2NDQgVmlzdWFsRXZpZGVuY2VSZW5kZXJlci5zd2lmdACDEbmIa+HveXvnIyIGkxwO1TsdhjEwMDY0NCBtYWluLnN3aWZ0AN6YNczkKQ2lFw5JokQtIxMtrElL"
    },
    "9bf9f073c29317e3cbdf7af7ced7dda30b1bde26": {
      "kind": "tree",
      "base64": "NDAwMDAgemVvAMNsrbsZQIUh/vBwOd6B96iozmIP"
    },
    "c36cadbb19408521fef07039de81f7a8a8ce620f": {
      "kind": "tree",
      "base64": "MTAwNjQ0IGFjdG9yX3Rlc3QuZ28ApM+odZhaVruzSXAl2KrSN4Szb1ExMDA2NDQgYXV0b25vbXkuZ28A/U3r/isJBNHVp5zv7OMPAbD26XkxMDA2NDQgY2FwYWJpbGl0eS5nbwDziSQk1MVe08+VDRhOHIvCsPbBvjEwMDY0NCBjaS5nbwA2a5SZI2mQphJ1qHwFD87Qsy5D2TEwMDY0NCBjb25zb2xlX3ZpZXcuZ28A7hQtoWw3/FvzUKSnia/oCCqfxd0xMDA2NDQgZGVsaXZlcnkuZ28AuRGcOeMJDPQ7k4MMdlS9XbmgDJYxMDA2NDQgZGVsaXZlcnlfdGVzdC5nbwCrGvrh8VifdvBGMXg5ouLN3HXfHTEwMDY0NCBnb3Zlcm5hbmNlLmdvAMZrZtVCfrjoWyUN12ZB305SDXtgMTAwNjQ0IGdvdmVybmFuY2VfdGVzdC5nbwDSu+vorrUIgHCxp0HM0n6fBSKdtTEwMDY0NCBrbm93bGVkZ2UuZ28AMKOzIWkNrDSK0XraK1U6SOfu9z0xMDA2NDQgbWFpbi5nbwCn+vPL8ddtD993kLLifO+lCF+szjEwMDY0NCBtaWdyYXRlX3Rlc3QuZ28AJPRo2xClv5Whw4rw0ZggQG92RPkxMDA2NDQgb3JnYW5pemF0aW9uLmdvAB3fSRjMFUole+lZwMHp1PLdYgJxMTAwNjQ0IG9yZ2FuaXphdGlvbl90ZXN0LmdvAN2TZDAaWFe9s8Ovq0ki2TfL/ythMTAwNjQ0IHRlcm1pbmFsLmdvADqW3emsjHNJdf1wWL2AimDinjpfMTAwNjQ0IHRlcm1pbmFsX2FjdGl2YXRpb25fYnVkZ2V0X3Rlc3QuZ28AAMu312DTrW+vyJkEyDdGavN5nGMxMDA2NDQgdGVybWluYWxfYWN0aXZhdGlvbl9yZXRyeS5nbwANsbUnXc9oS4DVaA04vtk9OHdbFzEwMDY0NCB0ZXJtaW5hbF9hY3RpdmF0aW9uX3JldHJ5X3Rlc3QuZ28Aje54PKhkga7VAdwj/wqNxUnXoWYxMDA2NDQgdGVybWluYWxfY29uc29sZS5nbwAwVxnallNDgyOabAZTG7SxTQZiUzEwMDY0NCB0ZXJtaW5hbF9wcmVwYXJlLmdvAHRkKfUS/uvQr0Xzjxy9M7GNrd6RMTAwNjQ0IHRlcm1pbmFsX3Byb2ZpbGUuZ28AAnARMl0UFAFhZA42/MNSplTs7joxMDA2NDQgdGVybWluYWxfdGVzdC5nbwDjq0dQa9AhFO0IAVKA0KZAXpKBdzEwMDY0NCB0ZXJtaW5hbF90b29sLmdvAMiZnm7i9pijmMvOQqMUWATLDxM/"
    },
    "8ccbb73e0cac731a1c14940e746566e9349681df": {
      "kind": "tree",
      "base64": "MTAwNjQ0IGNhcGFiaWxpdHktcHJvYmUuc2NoZW1hLmpzb24AR71iE+Nf13fS4rBr+Jt9by84il8xMDA2NDQgY29udHJhY3RzX3Rlc3QuZ28AMuRLkqxQdGvjv5K3psc6i1aiU9ExMDA2NDQgY29vcmRpbmF0b3ItbGVhc2Uuc2NoZW1hLmpzb24AWwQT+jstTQDzRwo3mpj4p6Xie/sxMDA2NDQgZXhlY3V0aW9uLXJlY2VpcHQuc2NoZW1hLmpzb24AOpKcPbfly5v6kcAbqDRofAV7UKAxMDA2NDQgZXhlY3V0aW9uLXJlcXVlc3Quc2NoZW1hLmpzb24AT/p1paJG74jZUBI0rrp5nNC6TJY0MDAwMCBmaXh0dXJlcwCvS622WfLIAGPkq1kRFqjtdnpgZDEwMDY0NCBnb3Zlcm5hbmNlX2F1dGhvcml6YXRpb24uc2NoZW1hLmpzb24AjXb2tyT+XlRcEsYYY4FsdNsuGuUxMDA2NDQgZ292ZXJuYW5jZV9tZXJnZV9zZXR0aW5nc19ldmlkZW5jZS5zY2hlbWEuanNvbgB7j7RhM/a778Oa+PJi67OxE9McsTEwMDY0NCBnb3Zlcm5hbmNlX3BvbGljeS5zY2hlbWEuanNvbgDd6qufO0m8W2mphhQomyjg3Xb0CDEwMDY0NCBnb3Zlcm5hbmNlX3Bvc3RfbWVyZ2VfZXZpZGVuY2Uuc2NoZW1hLmpzb24AIBzQ7M2Atp02YYuJw2TbrB+0qrsxMDA2NDQgZ292ZXJuYW5jZV9wb3N0X21lcmdlX3JlY29yZC5zY2hlbWEuanNvbgCV1tdPangaFv7hBHpnVNMXbVstWDEwMDY0NCBnb3Zlcm5hbmNlX3ByZXBhcmVfbWVyZ2VfcmVjb3JkLnNjaGVtYS5qc29uAAZi1kY+Qg8vDYGU68RXAzHN1Qu+MTAwNjQ0IGdvdmVybmFuY2VfcmVjZWlwdC5zY2hlbWEuanNvbgD0q+xdBeAx1olO/8mYbfKtmqnedzEwMDY0NCBnb3Zlcm5hbmNlX3Jldmlld19ldmlkZW5jZS5zY2hlbWEuanNvbgDAohxUaiBkBUCjiE0mSkIT3auoQTEwMDY0NCBnb3Zlcm5hbmNlX3Nlc3Npb24uc2NoZW1hLmpzb24Av4KMZCVCYraDquJo1/vJ0DtC4UgxMDA2NDQgbWlncmF0ZV9hcHBseV9yZXN1bHQuc2NoZW1hLmpzb24AAkT5SlvDmGr1m8Sq91226phiTBwxMDA2NDQgbWlncmF0ZV9hdXRob3JpdHlfYnVuZGxlLnNjaGVtYS5qc29uAI0JJTgv4cxe3fiPDO1kzdfpOyKtMTAwNjQ0IG1pZ3JhdGVfZ2NfcmVzdWx0LnNjaGVtYS5qc29uACTsxE+xMu0g0+VHw86JgKhpD0tUMTAwNjQ0IG1pZ3JhdGVfZ2VuZXJhdGlvbl9tYW5pZmVzdC5zY2hlbWEuanNvbgDNwXGwva+c8Ykd8rlR9zU8l079sDEwMDY0NCBtaWdyYXRlX2dlbmVyYXRpb25fcmVjZWlwdC5zY2hlbWEuanNvbgBcEKkllBjwDt5F62sepXoRyhNOWzEwMDY0NCBtaWdyYXRlX2dvdmVybmFuY2VfaW5kZXguc2NoZW1hLmpzb24A2btcZO8CDOkR9MRkYKc9yic0bT4xMDA2NDQgbWlncmF0ZV9pbnNwZWN0LnNjaGVtYS5qc29uAHJipvuxRgpFzb3lA+DxDnBAYi0UMTAwNjQ0IG1pZ3JhdGVfcHJvamVjdGlvbl9yZWJ1aWxkX3Jlc3VsdC5zY2hlbWEuanNvbgCXMM0vqSdhCFPzIk6xXPmPq8elsTEwMDY0NCBtaWdyYXRlX3JvbGxiYWNrX3Jlc3VsdC5zY2hlbWEuanNvbgBTfJtaDPZxHXq/NMavE/m1V4AaETEwMDY0NCBvcmdhbml6YXRpb25fYXR0ZW1wdC5zY2hlbWEuanNvbgDdJlI4TZMDPW8z2xM8UmYJMpa6WzEwMDY0NCBvcmdhbml6YXRpb25fYmluZGluZ19ldmVudC5zY2hlbWEuanNvbgDhXp9xN6EmJiPKp7Aotg9/938l7jEwMDY0NCBvcmdhbml6YXRpb25fYmluZGluZ19yZWNlaXB0LnNjaGVtYS5qc29uAOqR+orexdG6/T+8taugkSI5umitMTAwNjQ0IG9yZ2FuaXphdGlvbl9jdXRvdmVyX3JlY2VpcHQuc2NoZW1hLmpzb24ASR6Xfpnny8HXf0mQLzCf1D8i8c8xMDA2NDQgb3JnYW5pemF0aW9uX2RlbGl2ZXJ5X3Nlc3Npb24uc2NoZW1hLmpzb24An61MpLHkKaHpjfCyjHWLquCjJ3oxMDA2NDQgb3JnYW5pemF0aW9uX29jY3VwYW5jeV9ldmVudC5zY2hlbWEuanNvbgCiR9m0v5YJBuY5K237rb0sBJt9LjEwMDY0NCBvcmdhbml6YXRpb25fcHJvamVjdC5zY2hlbWEuanNvbgCpPEPvNBG5PMBfvaWDQm3p5BI06DEwMDY0NCBvcmdhbml6YXRpb25fd29ya19wYWNrZXQuc2NoZW1hLmpzb24A4tOG53xWHRGa6lv1CyYGk7zEzEExMDA2NDQgdGVybWluYWxfYWRvcHRpb25fcGxhbi5zY2hlbWEuanNvbgCiLimeGfb3JQn7Cv1db8EIjyF33DEwMDY0NCB0ZXJtaW5hbF9hZG9wdGlvbl9wbGFuX3YxLnNjaGVtYS5qc29uAChrAt+ZRnnlagyQvbl1W4Rk8kD+MTAwNjQ0IHRlcm1pbmFsX29ic2VydmF0aW9uLnNjaGVtYS5qc29uAKmnQ56NApgn9fjPu8eDSPyHqVERMTAwNjQ0IHRlcm1pbmFsX29ic2VydmF0aW9uX3YxLnNjaGVtYS5qc29uAP5TnpcveDUjgY/iGs/2mA06wb8ZMTAwNjQ0IHVuaXgtYXBpLWVudmVsb3BlLnNjaGVtYS5qc29uAMSSq2TIPkNNdS3KQXB37dB7p/8F"
    },
    "af4badb659f2c80063e4ab591116a8ed767a6064": {
      "kind": "tree",
      "base64": "MTAwNjQ0IGNhcGFiaWxpdHktcHJvYmUtdjEuanNvbgCSvNf352esbjvqjwEYfJ/zgYmQPTEwMDY0NCBjb29yZGluYXRvci1sZWFzZS12MS5qc29uAFBBEWg664KiUPG+jdNs5tGSCL9MMTAwNjQ0IGV4ZWN1dGlvbi1yZWNlaXB0LXYxLmpzb24AzyWP2JlJVIqOGTf/ptn+9N9qdEcxMDA2NDQgZXhlY3V0aW9uLXJlcXVlc3QtdjEuanNvbgCohzZ4zfTYGp+y5t3EgJjFqfUm3TEwMDY0NCBnb3Zlcm5hbmNlLWF1dGhvcml6YXRpb24tdjEuanNvbgA3lZcbV0FeNffvFRxkPgVpaRnUWDEwMDY0NCBnb3Zlcm5hbmNlLW1lcmdlLXNldHRpbmdzLWV2aWRlbmNlLXYxLmpzb24APiywzZOOZuY4K7oDFmJgL9lp9uQxMDA2NDQgZ292ZXJuYW5jZS1wb2xpY3ktdjEuanNvbgByryOO8aEmzQKPG+6YqyAWhACT5jEwMDY0NCBnb3Zlcm5hbmNlLXBvc3QtbWVyZ2UtZXZpZGVuY2UtdjEuanNvbgA7Vqk8mZar1pUIMX7YVYfSEEzTkzEwMDY0NCBnb3Zlcm5hbmNlLXBvc3QtbWVyZ2UtcmVjb3JkLXYxLmpzb24A6bd6914S/CpBNRKV49Dejiz7ihQxMDA2NDQgZ292ZXJuYW5jZS1wcmVwYXJlLW1lcmdlLXJlY29yZC12MS5qc29uAGhcdk5zEm273P4gLr4tLGKrOJWiMTAwNjQ0IGdvdmVybmFuY2UtcmVjZWlwdC12MS5qc29uAIAPtdZ1bSAG+4j6/VTe0fQf7RQTMTAwNjQ0IGdvdmVybmFuY2UtcmV2aWV3LWV2aWRlbmNlLXYxLmpzb24Aprhbj3Vd+WD8dwOTF+Qp802FFZoxMDA2NDQgZ292ZXJuYW5jZS1zZXNzaW9uLXYxLmpzb24AiCKsk4R9bQqjYAI0tweS0gWjLkcxMDA2NDQgbWlncmF0ZS1hcHBseS1yZXN1bHQtdjEuanNvbgBsCT+2CRTHrbW9+iJ/sDzu5/CTtjEwMDY0NCBtaWdyYXRlLWF1dGhvcml0eS1idW5kbGUtdjEuanNvbgBhktjpr0rgTNLEznd82thNCGmwjjEwMDY0NCBtaWdyYXRlLWdjLXJlc3VsdC12MS5qc29uABo4nOTxcengcHAxc2GjI9aoaU+hMTAwNjQ0IG1pZ3JhdGUtZ2VuZXJhdGlvbi1tYW5pZmVzdC12MS5qc29uAGg7rQd8sLUISW07nVHV0J5qecgAMTAwNjQ0IG1pZ3JhdGUtZ2VuZXJhdGlvbi1yZWNlaXB0LXYxLmpzb24AOQ2yhrUSnWcoFoGTu953ioGzUE0xMDA2NDQgbWlncmF0ZS1nb3Zlcm5hbmNlLWluZGV4LXYxLmpzb24AFRa7LLfjGQlKzeQ77vv+RodQf80xMDA2NDQgbWlncmF0ZS1pbnNwZWN0LWJsb2NrZWQtdjEuanNvbgA92w9QGjatlP3ySEuqw1bVEETxRTEwMDY0NCBtaWdyYXRlLWluc3BlY3QtcmVhZHktdjEuanNvbgAYcyHMZz7hCtbA6/rL+B6Db9OZjDEwMDY0NCBtaWdyYXRlLXByb2plY3Rpb24tcmVidWlsZC1yZXN1bHQtdjEuanNvbgCtb/fQzyxNs6tTEi9bKRX9T1D6RTEwMDY0NCBtaWdyYXRlLXJvbGxiYWNrLXJlc3VsdC12MS5qc29uAFOSm5wXwvTjNR6BG7b8T5Cw1fK/MTAwNjQ0IG9yZ2FuaXphdGlvbi1hdHRlbXB0LXYxLmpzb24AXfI7Md+NavBFyGBVOa4w5xXDq2MxMDA2NDQgb3JnYW5pemF0aW9uLWJpbmRpbmctZXZlbnQtdjEuanNvbgATWTx4O4iuPEaY+eNbRTgiZefkazEwMDY0NCBvcmdhbml6YXRpb24tYmluZGluZy1yZWNlaXB0LXYxLmpzb24A0F9tMOFhHmYHw2oqTgPrjwUInmExMDA2NDQgb3JnYW5pemF0aW9uLWN1dG92ZXItcmVjZWlwdC12MS5qc29uALckjrzNt7JxHImM2uojGlpPogp6MTAwNjQ0IG9yZ2FuaXphdGlvbi1kZWxpdmVyeS1zZXNzaW9uLXYxLmpzb24ATFdfSA9Nphjdy/mElCv9G02bBMQxMDA2NDQgb3JnYW5pemF0aW9uLW9jY3VwYW5jeS1ldmVudC12MS5qc29uADtFbZCGWuQ+zyGk8iWxJXCNLKA0MTAwNjQ0IG9yZ2FuaXphdGlvbi1wcm9qZWN0LXYxLmpzb24A5QE5O37PMlM/DJJYgSE+QSHY84YxMDA2NDQgb3JnYW5pemF0aW9uLXdvcmstcGFja2V0LXYxLmpzb24A7PUXSBSAUqqBr2ULhtMnyv63DzExMDA2NDQgdGVybWluYWwtYWRvcHRpb24tcGxhbi12MS5qc29uAOxf5iA+JiLebdSoSDHVZhkPzOJsMTAwNjQ0IHRlcm1pbmFsLWFkb3B0aW9uLXBsYW4tdjIuanNvbgAorOHXOy8jE7+V8s/s/3DIjfU5IDEwMDY0NCB0ZXJtaW5hbC1vYnNlcnZhdGlvbi12MS5qc29uAN/sGJQPk6LM2uQxcylXUlgTKS76MTAwNjQ0IHRlcm1pbmFsLW9ic2VydmF0aW9uLXYyLmpzb24A4ihl74lUk+GOd/hwrwKb4RoEvroxMDA2NDQgdW5peC1hcGktcmVxdWVzdC12MS5qc29uAPBpgK39sYtQH/Ae5vC2qwig12Ex"
    },
    "a6ba5c3d04bf8b0972319f3ac002564825dd10bf": {
      "kind": "tree",
      "base64": "MTAwNjQ0IGFjdG9yLWxpZmVjeWNsZS5tZACd8g5ePwgoRErDIeXIV2V/RpTE5DEwMDY0NCBjaS11c2FnZS5tZAC6BjXEo1y48urTXW0BkP2LMO40pDEwMDY0NCBjb2RleC1zd2FwLm1kABvdGN6rL9ce31J7PWqvs32+7+cUMTAwNjQ0IGNvbnNvbGUtYWNjZXB0ZWQtZm9sbG93dXBzLTIwMjYwOTA3LXYxLm1kAAtkQrmBToZgSeqrAcSjsKr/sBDpMTAwNjQ0IGNvbnNvbGUtYWN0aW9uLWJvdW5kYXJ5LTIwMjYwOTA3Lm1kAOY6p8+tu38QetyprHUxDw9rOSE4MTAwNjQ0IGNvbnNvbGUtcmV2aWV3LWNvcnJlY3Rpb25zLTIwMjYwOTA3LXYxLm1kAHPKpSb+vLJThoZ/+u6859O9EI0NNDAwMDAgZGVjaXNpb25zAPfkrkp6znsRDlIykL55pJmORqloNDAwMDAgZXZpZGVuY2UAA4lMuoC9Pe4My8yAWi6tf6Du7FI0MDAwMCBleGFtcGxlcwB1AzsWfmzYugr+aM4aKBSlQZu0VzEwMDY0NCBnZXR0aW5nLXN0YXJ0ZWQubWQAOp5sA6Ivjiz6K6XYenxT5E9LO/UxMDA2NDQgZ2l0aHViLWFwcC1kZWxpdmVyeS5tZAAmErYz1uOJoCW/34eYzOevWZqGajEwMDY0NCBnb3Zlcm5hbmNlLWNsaS5tZAAYgaiLnxeOSZ0VetHkLiMESW3JhzEwMDY0NCBtZWV0aW5nLWRvY3VtZW50LWNoYW5nZS5tZAC2xR3EheBVQvssYkHLfTAtS2MpqTEwMDY0NCBtZWV0aW5nLXRvLWRlcGFydG1lbnQtcnVudGltZS5tZACxgZOilvpDjBCuS3WrzBjIe+sOXjEwMDY0NCBtZW50YWwtbW9kZWwubWQAHGt/K6JmRQm6srn1vXQ9DcH3EMk0MDAwMCBub24tZ29hbHMAoutAyUiYNXhThH+BtH1kJZtEGEUxMDA2NDQgb3BlcmF0b3ItY29uc29sZS1mZWFzaWJpbGl0eS5tZADj2d0VvH8jAXONGvtWTajpnNdw9zEwMDY0NCBvcGVyYXRvci1jb25zb2xlLWxhdW5jaC0yMDI2MDkwNy5tZACmeS/liV+viWylzr/oAUTVrN5dFjEwMDY0NCBvcGVyYXRvci1jb25zb2xlLXJldmlldy0yMDI2MDkwNy5tZAA8D9FfTlfaNPCl1ms+xIlCnMCDUzEwMDY0NCByZWxlYXNpbmcubWQA2xsFISZwy5a60ECu/iDZXGiuBe00MDAwMCByZXZpZXdlci1ldmlkZW5jZQACQ8oaYI/hgs4q9dnXLVTdz0rnXTQwMDAwIHJ1bGluZ3MAWaxHdjKG37lyQoDY29a6mbItwlsxMDA2NDQgc2VhdC1wcm9maWxlLXZlcmlmaWNhdGlvbi5tZABeywJ6IuvDuwuSxCIQtPRDntfeyTEwMDY0NCBzZWF0cy5tZADq4K1uxiK79CEKAV1+2nhuu5yquzEwMDY0NCB0ZXJtaW5hbC1hY3RpdmF0aW9uLWpvdXJuYWwubWQA2AIVn9lX3cmaKCtw1S34S678rB8xMDA2NDQgdGVybWluYWwtYWRvcHRpb24ubWQArXFeY0fTdzhbP6Q6XjizNkCio7AxMDA2NDQgdGVybWluYWwtcGVuZGluZy1jYW5jZWxsYXRpb24tMjAyNjA5MDcubWQAp9lzs6vE5+qq2mYE1qeMsWZ8FAgxMDA2NDQgdGVybWluYWwtcmVzdG9yYXRpb24tZGVzaWduLTIwMjYwOTA3Lm1kACJuswsaThEGDc5uNhIjsBTYGXv5MTAwNjQ0IHRlcm1pbmFsLXJlc3RvcmF0aW9uLXRyYW5zaXRpb25zLTIwMjYwOTA3Lm1kABIql7EEiGY/MCWQucgc23/RdR5ANDAwMDAgdGhyZWF0LW1vZGVscwB/rZjZtKDCR7cuP2r2laJRQ4jJxjEwMDY0NCB0dXRvcmlhbC5tZAAog1fi1AQrWXSHQkGNrZsrxrGYVg=="
    },
    "03014b4503d479eec6078dc72c212d5461beeb68": {
      "kind": "tree",
      "base64": "NDAwMDAgYXV0b25vbXkADCIukQjWgvz+ybKwpTtAqtotz4I0MDAwMCBidWlsZGlkZW50aXR5AIKgBsZhTWHlSjOFRM+0xTQ7NTdqNDAwMDAgY2FwYWJpbGl0aWVzAKhxsKmO2EGRplmvTtfIRsopbGANNDAwMDAgY2l1c2FnZQAGM/eticZ2+fKI/2schoKd30yuVzQwMDAwIGNvbnNvbGV2aWV3AJ9GnyKNsfUS6zwY7qsicaziO51iNDAwMDAgY29udGV4dGxlZGdlcgAGMRjrSZehi2y83JWNuO5zdl5jtjQwMDAwIGRlbGl2ZXJ5ACTHMVtPBR2rdlotxCQ3Ktqef6aNNDAwMDAgZG9tYWluAKgLEzvNa7YR+1P+92ylQoblEGp/NDAwMDAgZ292ZXJuYW5jZQBpzPIVoCZmy2/+relVqVP3FKZN7jQwMDAwIGxpZmVjeWNsZQB0LQSLz6/NtLVlqyY+GiiSv1s/NjQwMDAwIG1lZXRpbmdzADpm1DhF1RvtyvC4CHoWVQAPrff3NDAwMDAgbWVtb3J5AIOtAFJL7ZK5SY8FPtIeQFMPMrNMNDAwMDAgbWlncmF0ZQA4UND38sCdYp/GTP7kU82XcOMAfDQwMDAwIG9yZ2FuaXphdGlvbgBS6Jyr3HKU1RFmQhnGWp9LGGaeFTQwMDAwIHByb2Nlc3NpZGVudGl0eQDjm+3Az18eYQirXK307LKdhB3oHjQwMDAwIHByb3ZpZGVycwC1k8oVHklwNdBgjX0537C2S2/p/jQwMDAwIHJlY29uY2lsZQAF5B99tCPhvAJfu9Rg01Om+lfAyzQwMDAwIHNlYXRwcm9maWxlAOPhJQBrkJsOfQPqS3M2pKAmA34fNDAwMDAgc2VydmljZQBER+nF0S0vucchWOwMUdRs8bJTdDQwMDAwIHN0b3JlABeGlmqN/1BrOlYlew3gsGdtLpNtNDAwMDAgdGVybWluYWwA2tyd5RuR3kbjXRfjqvam6vXPcoY0MDAwMCB0ZXJtaW5hbGFjdGl2YXRpb24AY89gvz5DiWXeakEcuNTt0OksiKM="
    },
    "82a006c6614d61e54a338544cfb4c5343b35376a": {
      "kind": "tree",
      "base64": "MTAwNjQ0IGJ1aWxkaWRlbnRpdHkuZ28ANkmaDZ7sCe8tlXdCMeJtYr/jz2sxMDA2NDQgYnVpbGRpZGVudGl0eV90ZXN0LmdvAAquHYXDfcDZ3js8+6pTB3Px8DPH"
    },
    "9f469f228db1f512eb3c18eeab2271ace23b9d62": {
      "kind": "tree",
      "base64": "MTAwNjQ0IHJldmlld190ZXN0LmdvAFGrqQz7wksQ6ZlJrUyOQPX2uk2eMTAwNjQ0IHZpZXcuZ28AZOBNRPECc1TT0uuM/0kLMhM9eTMxMDA2NDQgdmlld190ZXN0LmdvAFeMI038zbVM92sbpPs9UtJ5YlkJ"
    },
    "a80b133bcd6bb611fb53fef76ca54286e5106a7f": {
      "kind": "tree",
      "base64": "MTAwNjQ0IGV4ZWN1dGlvbi5nbwDkea/HZNV4e/tztLCxcuMpSIJVnjEwMDY0NCBleGVjdXRpb25fdGVzdC5nbwCN1oDWg519miFce8/NnF59rd340jEwMDY0NCBpZC5nbwAcTeVIczF+olSeHJ+yItU1Ysr4hA=="
    },
    "e39bedc0cf5f1e6108ab5cadf4ecb29d841de81e": {
      "kind": "tree",
      "base64": "MTAwNjQ0IGlkZW50aXR5LmdvADeKLgnhyhQ9/52j8rwvRqSNHDKhMTAwNjQ0IGlkZW50aXR5X2Rhcndpbi5nbwABPEWpVgScFVQOaQ+LyPzFEsgLLTEwMDY0NCBpZGVudGl0eV9saW51eC5nbwClA3xpqECWSz8+WuZFQguEtJNFrDEwMDY0NCBpZGVudGl0eV9vdGhlci5nbwDqUrXKQORufCBM4pcb/KGoL1TNFDEwMDY0NCBpZGVudGl0eV90ZXN0LmdvAGGb61Yk6z1WOUF9Blvce/rnSvUz"
    },
    "e3e125006b909b0e7d03ea4b7336a4a026037e1f": {
      "kind": "tree",
      "base64": "MTAwNjQ0IGFjdGlvbi5nbwDonDkz4XYH3UijsP41XJrDui2rKjEwMDY0NCBhY3Rpb25fYXJndW1lbnRzLmdvANB4C48Wpvwg/3NMCv0kx5cXRZAyMTAwNjQ0IGFjdGlvbl90ZXN0LmdvAJHKdRQBP5q4JRj0oXy0VuNhjqRxMTAwNjQ0IGFjdGlvbl93b3Jrc3BhY2UuZ28AWjewrD+iDbRHOcpcawS03qyxmV0xMDA2NDQgZmV0Y2hfYXJndW1lbnRzLmdvAL6q7ifCrRCcaGdOcKjMvLNtBMcgMTAwNjQ0IHByb2ZpbGUuZ28ABb6qJhLeVgTcc//LIB09sOUfK7kxMDA2NDQgcHJvZmlsZV90ZXN0LmdvAFigNCXLpXO/le9AdtofTT9e8frbMTAwNjQ0IHB1c2hfYXNzaWdubWVudC5nbwDO4HwoNyZ1YeyLUDLes+VaoM9hWDEwMDY0NCBwdXNoX2Fzc2lnbm1lbnRfdGVzdC5nbwCl9Fl5C3OqwfHacftZPZho6Vo66jEwMDY0NCByZXZpZXdfcmVncmVzc2lvbl90ZXN0LmdvAEdJhHXdLP5eibJNlAtG0ql2lKMXMTAwNjQ0IHN1Ym1vZHVsZV9vcGVyYXRpb25zX3Rlc3QuZ28A70t3Y5R31icre8N38oieJPxKG0cxMDA2NDQgd29ya3NwYWNlLmdvACYZKfGc0FHCzl6D0MTT/OdHFOuDMTAwNjQ0IHdvcmtzcGFjZV9pZGVudGl0eS5nbwC7WlTWlwvzdiBM6od28FUPKsl20TEwMDY0NCB3b3Jrc3BhY2VfaWRlbnRpdHlfdGVzdC5nbwB6ULpJHLHv92KLmn7FYxbIUzT/dQ=="
    },
    "4447e9c5d12d2fb9c72158ec0c51d46cf1b25374": {
      "kind": "tree",
      "base64": "MTAwNjQ0IGFjdGl2YXRpb25fcmV2aWV3X3Rlc3QuZ28ACqs55fhq3CjrmlHwDXCH9+7ncKYxMDA2NDQgYXBpLmdvAJl5tqEWgahY6TBIDW2/zvtQv+HeMTAwNjQ0IGNvZGV4X2FsbG9jYXRpb25fdGVzdC5nbwD7/i2YCGb8S2Yd8xcFWSMXfr5AdzEwMDY0NCBjb25zb2xlX3ZpZXcuZ28AJkJnYosmTKVSyKdqA2zp2COYzfoxMDA2NDQgY29uc29sZV92aWV3X3Rlc3QuZ28AwcaVIGPfUz23OF1po/Y5fhBL0kcxMDA2NDQgY29vcmRpbmF0b3IuZ28AYQR1mkZfKzhW6xxCgP7+UFJ/x0wxMDA2NDQgZG9jdW1lbnRfY2hhbmdlLmdvANEBc42tUz1Lpr86nkOeQfQ4w9roMTAwNjQ0IGZlbmNlLmdvAD0pzjlmzad9i4iKOrdlFUfB6kVpMTAwNjQ0IGZlbmNlX3Rlc3QuZ28ALBXHGAdkQZDz7SxfBDctiEIyiD00MDAwMCBsYXVuY2hkAA5MhQAsF9lbedoa+aoGSkFfqLCRMTAwNjQ0IGxpZmVjeWNsZV9yZXN0b3JlX3Rlc3QuZ28ApT6hY/4kLCfWvyAp87mKdrsSDOkxMDA2NDQgbWVldGluZ190ZXN0LmdvADDrd4QqzX7JJLB+IJyjua56M/huMTAwNjQ0IHBlZXJfZGFyd2luLmdvAH9vpMvLIFguBXSLnydDEYTxz3kOMTAwNjQ0IHBlZXJfbGludXguZ28AmAhJiK7iCfrUFzOt77nV8CH4LYIxMDA2NDQgcGVlcl9vdGhlci5nbwBW+RAcL32jpjS888dzJKWfW7nUkTEwMDY0NCBwcm9jZXNzLmdvAFDcKJ6Sti0Zf/jmMTuQ4Jq31WAaMTAwNjQ0IHByb2R1Y3Rpb25fYWRtaXNzaW9uX3Rlc3QuZ28APIjbf+TaC7NsjQASvaapkUDonooxMDA2NDQgcmVjb3ZlcnlfdGVzdC5nbwDHMcGs+qFQDHSKtFVH21ubzsPyXDEwMDY0NCB0ZXJtaW5hbC5nbwA/FEf2CixPph57F2daxOJs3ilJzzEwMDY0NCB0ZXJtaW5hbF9idWRnZXQuZ28AzY6ImUNEIoZ4RW1e5d6F/JevIRMxMDA2NDQgdGVybWluYWxfY2FuY2VsX3Rlc3QuZ28APawxFIOI2hFcFpXNJPq7LvlePLUxMDA2NDQgdGVybWluYWxfbGl2ZV90ZXN0LmdvANJnXp0YOzex7tqSLCDXEk7Laow+MTAwNjQ0IHRlcm1pbmFsX3Rlc3QuZ28AKeVSfrfIZt8b1aHvpwmJVkzpsaw0MDAwMCB0ZXN0ZGF0YQBGwSgZWJMCMy8pbatQkVQNeEStYA=="
    },
    "0e4c85002c17d95b79da1af9aa064a415fa8b091": {
      "kind": "tree",
      "base64": "MTAwNjQ0IGxhdW5jaGQuZ28AUAgTmQ9aGru+RyDMzSUGq3A7aUkxMDA2NDQgbGF1bmNoZF90ZXN0LmdvAKNCWxrsIGfWZXkYPeow8fJTlQVcMTAwNjQ0IHJlYWxfZGFyd2luX3Rlc3QuZ28A5Ju4yqWKTlyoooq8xtPp7oby5Js="
    },
    "46c12819589302332f296dab5091540d7844ad60": {
      "kind": "tree",
      "base64": "NDAwMDAgY29uc29sZXByb2JlAGCcSuSqR/EO1pCOIfbxYtNjCzEd"
    },
    "609c4ae4aa47f10ed6908e21f6f162d3630b311d": {
      "kind": "tree",
      "base64": "MTAwNjQ0IG1haW4uZ28AYX05QtQRhh09fy+k6VkD3ZJ+Zj0="
    },
    "dadc9de51b91de46e35d17e3aaf6a6eaf5cf7286": {
      "kind": "tree",
      "base64": "MTAwNjQ0IGludmVudG9yeS5nbwAoVygvDlRAOiAT2R3TgKEh59ljQDEwMDY0NCBsaXZlX3RtdXhfdGVzdC5nbwD3UqTsZu6KvA4DZIU4u5TPJhbASTEwMDY0NCBwbGFuLmdvAMefDV8Di9H0alD+0OYpMLmDgR9yMTAwNjQ0IHByb2Nlc3Nfc3RhcnRfdGVzdC5nbwCRKDlXEvrTpKF9PliHMWktf3+1uDEwMDY0NCBzdG9yZS5nbwA02Bf9YphkoHWmx0XuXENsbI68LjEwMDY0NCB0ZXJtaW5hbF90ZXN0LmdvABZewXHJuXZzpvaIaHEB6ppEXOn+MTAwNjQ0IHR5cGVzLmdvAAItmsQCBdlyCdidqGLmszUiMXYv"
    },
    "63cf60bf3e438965de6a411cb8d4edd0e92c88a3": {
      "kind": "tree",
      "base64": "MTAwNjQ0IGNhbmNlbC5nbwA02T8YuVp/WJIwSbBrIiFK8IRCXDEwMDY0NCBjYW5jZWxfdGVzdC5nbwAerzM9RUuTr4hdaY6V8KLnOFgBaTEwMDY0NCBsb2NhbF92ZXJpZmljYXRpb25fdGVzdC5nbwCzmzFzgbAEP5nK7CsUd45TNFbegzEwMDY0NCBzcGVjLmdvAKZE2/ejDMMI32r0yszjOVFVeXmkMTAwNjQ0IHNwZWNfdGVzdC5nbwDs4w2mD/3XnXaPgVbP4kWlLKL4vTEwMDY0NCBzdG9yZS5nbwBcDxM/yuMytk6RNp8JWikqXjydfjEwMDY0NCBzdG9yZV90ZXN0LmdvAGBiYqTwsIlj3YNk8GjxMyW6e2Bs"
    },
    "185e37fdc4c1b74bd9e8d889497fe791470d42c1": {
      "kind": "commit",
      "base64": "dHJlZSBjNzAwNjI2ZTg2YTQ1YWM0ZDUyNWUyYmUzOWYzYzRiZjg1NGNjNmI1CnBhcmVudCAzOTI4NGQ4ODFhN2VlMmE3MWNiYzdiODRlNmY5MGU2NGE2ZWEyYzkzCnBhcmVudCBlZGM3M2QwYzVkYTE2NTE1NjhlMzFhNjViYTQ1MmRlYmNlZTgzNmNiCmF1dGhvciBSb2QgUml2ZXJhIDxyb3JjZGUrZ2l0aHViQGdtYWlsLmNvbT4gMTc4ODgzMjU5NiArMDEwMApjb21taXR0ZXIgR2l0SHViIDxub3JlcGx5QGdpdGh1Yi5jb20+IDE3ODg4MzI1OTYgKzAxMDAKZ3Bnc2lnIC0tLS0tQkVHSU4gUEdQIFNJR05BVFVSRS0tLS0tCiAKIHdzRmNCQUFCQ0FBUUJRSnFuMnRVQ1JDMWFRN3V1NVVobEFBQTBOUVFBQ2h6cnBHeWZRZkJTRk5wd0swd2EyY3gKIEI2OS9xc09uamlvRWtSQ3lZRDdubld5Z0x5SGdDL0JTN3BrOUNYQWpocGsyTWxlT0l5WEQ3N2pJZU9aZm9uTE4KIEZtWXlzaVVjUTR5V1hEODY2NXNyeGdJSFBVbHp5anFOUHNJVnZjTTR3b0ZOSFh1RGFpM1IwSDZpNXFDdUNtSVYKIG1mRDJieHRqTFl1QkxzWFNDOFVLMHpEZVZRZWZtSURGS3g1ekdzRDU1QWhhWHJ0eTFFMFlxLzVyVitGeC9hNDgKIEtqTjdIMTJkMEdhMVNBMjJld1pIRHNyYTA2dEtTLzU4TEIwdDREUWVHWVc4cXdtTlFvLysrdVpyeHI0eGFyWjcKIGplT1BDblpCZlV2aG9iVTJIOUk3TDJMVFFQWGw2ZCttbnFoYmFBQklNcmdmVzEwUjNFT2c1elFGSHNqWjhpL1YKIGlaZjBRbGNOU05jRldrallQdk51WXRXUFNUSWZzcmdNM3hRVlQvUW4vMXE2SCtBdERBdkRRRWZlZEhrVnR6anYKIGJGNUJOb2loTUNyaGFVUEM4TGlzZ0tHblZ4eUhLMHdnYk1wWFc5T1p1Mk5oY0hLV2pRL0NqTXRrZkhpV3VrbG4KIEFTZ0JPcmRsWFlRRXVGUzVxazZ5Qmd5T0wxZ3FFREdDWmxNVHh4ZmRsZ0M3SXlrd1R2dGs0RkE5NnlCRW8yWHMKIEliN3Q3WUtjZzR1RFdNS1RRbDVWMkI5VkQ0R1R3MUZmdlYyc1lGaDZmbCtQTnNJUmExMkxVZDVIbm1pRVhZM2kKIERHVHQ3b3FhdCtwb2lCM2h3bWhVZnREN085M3FwYjRUVmFoV1BQcjNjcE91ZjVhbzlsQ29uOXpsLzAvOFZzSnQKIHpUMGQvdC80TUFDVlE2WVdFVXpvCiA9aCtMUAogLS0tLS1FTkQgUEdQIFNJR05BVFVSRS0tLS0tCiAKCk1lcmdlIHB1bGwgcmVxdWVzdCAjOTMgZnJvbSByb2RyaXZlcmFjb20vcHJpbmNpcGFsL3plby1ydW50aW1lL3JlY292ZXJ5LTIwMjYwOTA3CgpDbGFyaWZ5IGNhbmNlbGxhdGlvbiBldmlkZW5jZSBhbmQgc3RhYmlsaXplIHRoZSBsYXVuY2hkIHNhZmV0eSB0ZXN0"
    },
    "94ee8896f19d81e9691aae36869a656e7424cd59": {
      "kind": "commit",
      "base64": "dHJlZSBkYzRjZDc2YzExNDJjZGFiMjlkNDUzMTU5NWUyZWFlNWIzMTdkZjZmCnBhcmVudCA4YzEwNDkzOTJhNTBiYmVjNmYzNmE5ZTg5NmRmMzhmMzc3MGMzNTY4CnBhcmVudCA5MWRhNGY4NDAxNTAxYjQ3MTk3NzY5ZTcxNzdjZTdiYmJiZDFiNjc0CmF1dGhvciBNYXRvciBDbGF3c29uIDxtYXRvckBhaWF1dG9tYXRvcnMuY2x1Yj4gMTc4ODgxODgxOCArMDEwMApjb21taXR0ZXIgTWF0b3IgQ2xhd3NvbiA8bWF0b3JAYWlhdXRvbWF0b3JzLmNsdWI+IDE3ODg4MTg4MTggKzAxMDAKCkludGVncmF0ZSBuYXRpdmUgb3BlcmF0b3IgY29uc29sZSBvYnNlcnZhdGlvbiB3b3JrCg=="
    },
    "dc4cd76c1142cdab29d4531595e2eae5b317df6f": {
      "kind": "tree",
      "base64": "NDAwMDAgLmdpdGhvb2tzAHWV3aLeLwEfMZSHNeZhzRITQe3INDAwMDAgLmdpdGh1YgAKq5hzogBr8RaELZACYk/QKizssjEwMDY0NCAuZ2l0aWdub3JlAEEauUAsdtAwH8CuCtP71wUl++bUMTAwNjQ0IC5weXRob24tdmVyc2lvbgDk+6IYNYciXyFu6tpMeN+ray5l9TQwMDAwIC5yZWxlYXNlAPwLAxXJvjLjPjJlo8SejZzudeSdMTAwNjQ0IENIQU5HRUxPRy5tZAAGyymlkLJMlXXqqVKvVaTQXytdEjEwMDY0NCBDT0RFX09GX0NPTkRVQ1QubWQAAzTNoX1Fyyrb4FtaNDQ++mOEucUxMDA2NDQgQ09OVEVYVC5tZACHF0LDIugIJnO4O2ZcWTOYGsPBIzEwMDY0NCBDT05UUklCVVRJTkcubWQAYLuxJrLNLGOFgK3mD4unz1KBYSUxMDA2NDQgTElDRU5TRQAklgfpg74mlwSydTXWhHoQo0J6kDEwMDY0NCBNYWtlZmlsZQB1SybUP/C2EuamlaRQ6N2E+1xdYTEwMDY0NCBSRUFETUUubWQA7eoZJhxMZFIHQbDyJVzRLe9r6ukxMDA2NDQgU0VDVVJJVFkubWQA+EJo+R81digxJ+VutCBN+9OjfVM0MDAwMCBhcHAAAB3tHokLTQ3ZXvj/gpTFsnN1OHo0MDAwMCBjbWQAm/nwc8KTF+PL33r3ztfdowsb3iY0MDAwMCBjb250cmFjdHMAjMu3PgyscxocFJQOdGVm6TSWgd80MDAwMCBkb2NzAM8yrYOPSZ65W5rXGwquUo0XGn2MMTAwNjQ0IGdvLm1vZABPDoxbnRYG6JlNCuIP1z0PeZs+/jEwMDY0NCBnby5zdW0AZ3MlM+y8/cM/NAB8gT8UZogBVVA0MDAwMCBpbnRlcm5hbADB/PplyUNWfjJ2nPDo0Wj/kIb4RzQwMDAwIHBhY2thZ2luZwDMb9lt0ifuPwpujcG7MMdr8++wHDQwMDAwIHByb2plY3RzAAd3k+4sP5kr0IemWmHY/Y+m2Xl/NDAwMDAgcHJvdG9jb2wAP9oXPaI/PzKTMc4/JNyG/3M7pG0xMDA2NDQgcHlwcm9qZWN0LnRvbWwAj3pUfQmO8r+wSxo/aqqnEihyBBU0MDAwMCBzY3JpcHRzAFkfAhS7n0SKyFnsJJxc7KXWWNCgNDAwMDAgc3JjALngAAc7uC8uZ43Cqu/JHjjFhxgQNDAwMDAgdGVzdGRhdGEAHyQ+QAZ+OcH+RNG8oX6PaOYQNtI0MDAwMCB0ZXN0cwBBhCk6XrdfiIrbM4w57wIQpO9InDEwMDY0NCB1di5sb2NrAAj6bu9+m7f9n7Giwh0FicLkJIkV"
    },
    "fc0b0315c9be32e33e3265a3c49e8d9cee75e49d": {
      "kind": "tree",
      "base64": "MTAwNjQ0IGFwcC12MC1vcGVyYXRvci1ndWlkZS5tZAC7ykBO1QLbYAqTmRMHEnHw7unXkDEwMDY0NCBjaS1jMi11c2FnZS1yZWNlaXB0cy5tZAAQR3xAdM917cMT0sf3rCYF0lQudDEwMDY0NCBjaS1mYXN0LXplby1nYXRlLm1kAJWjnPWxosobz84hXkpQGn4wOQu7MTAwNjQ0IGNvZGV4LXJlbGF5Lm1kADpdBATyLI1SOreoRzXS6Q+OT8ZSMTAwNjQ0IGNvZGV4LXNlYXQtbGF1bmNoLWRvYy1vcmRlci5tZAABSNyBlwZ+DWT04nqMWDPdUKQuoTEwMDY0NCBjb2xkLXN0YXJ0LWFkbWlzc2lvbi5tZABqYkSeDWcMNh67ItnKpTO5+qT96zEwMDY0NCBjb2xkLXN0YXJ0LWZ1bGwtc3VwZXJzZWRpbmctcmV2aXNpb24ubWQActu99gVvPnKdKdvglKMKBeD9C8sxMDA2NDQgY29sZC1zdGFydC1wcm9qZWN0LWNvbnRhaW5tZW50Lm1kAP7wZA5Jj3Nh37VpWuZVXoFLFGI5MTAwNjQ0IGNvbGQtc3RhcnQtcmVtb3RlLWdyYW1tYXItaGFyZGVuaW5nLm1kAEFUyfngGKiC5WRjPK+QLuesbZPcMTAwNjQ0IGNvbGQtc3RhcnQtcmVtb3RlLWhlbHBlci1ldmlkZW5jZS1yZXBhaXIubWQAQZNUk9DGXfe41TX0Hloq1EMIj10xMDA2NDQgY29sZC1zdGFydC1zdXJ2ZXktYWRtaXNzaW9uLWhhcmRlbmluZy5tZACNatIajjxguQ5pSIwOl7czuezvpjEwMDY0NCBjb21taXQtY2hlY2stYmF0Y2gubWQALVnbwXZEpYZfPKS+Eobg1g/XsQoxMDA2NDQgY29tbWl0LW1lc3NhZ2UtaG9vay1hdXRob3JpdHkubWQAOLhT6w2Fgh4asuPoYtLr3N8rH4QxMDA2NDQgZGVwYXJ0bWVudC1hdXRvbm9teS1rZXJuZWwubWQAifI2t9uLfdCtaJ+nOR4FVxtJlSgxMDA2NDQgZHgtZG9jcy1iZWdpbm5lci1wYXRoLm1kAIQdXkYHzC70aUc4yFuUq9FW34bqMTAwNjQ0IGV4ZWN1dGlvbi1jb250cmFjdHMubWQAKsGnlmIWTJ06qTShj0LnHZvXycIxMDA2NDQgZ28tdW5pdDEtc3Vic3RyYXRlLm1kABkPmF+snkKr/suCfX9o5LEjj6nAMTAwNjQ0IGdvLXVuaXQyYS1nb2xkZW4tY29tcGF0aWJpbGl0eS5tZAC+2SB+0XpuMPJUtQJxafbJ/eqQUzEwMDY0NCBnby11bml0MmItdHJhbnNhY3Rpb25hbC1hcHBseS5tZAAaQwqcTwPHuOOc6cpilZYpNK1B1zEwMDY0NCBnby11bml0MmMtZ292ZXJuYW5jZS1jbGkubWQAws8dBZIvf6fxcnIDed/BQWFo3xIxMDA2NDQgZ28tdW5pdDJjLWdvdmVybmFuY2UtZ2F0ZXMubWQA5hJWlsgQ8uy8yA45rXRsZIJ0mFoxMDA2NDQgZ28tdW5pdDJjLWxhdGVzdC1yZXZpZXctc2VsZWN0aW9uLm1kAJ2oN850d/dWjGlAzuMIU1cJOFxcMTAwNjQ0IGdvLXVuaXQyYy1zdGFnZTMtY2VydGlmaWNhdGlvbi5tZABTPrkbypxuR1KKJGkQG3FfRYWnPDEwMDY0NCBnby11bml0MmQtaWRlbnRpdHktYmluZGluZy5tZAAwrRiz1xstqlLaEMyAjWuiZsjLJTEwMDY0NCBnby11bml0MmQtd29yay1wYWNrZXQtc3Vic3RyYXRlLm1kAOUKS7DDZZ4pfd7AQHTuXVuzcdmYMTAwNjQ0IGtleWNoYWluLWhleC1kZWNvZGUubWQA77K3wUbJ3j3JR3y6kQ70bKq/dCMxMDA2NDQgbGNhLXAxYS1wcm9kdWN0aW9uLWFkbWlzc2lvbi5tZAAtyGiJiD06CYwspyqjvHfeZCyRlDEwMDY0NCBtYW5hZ2VkLWFjdG9yLWxpZmVjeWNsZS5tZABKtTvFoNrNmKnQ9giSYmZYxRP7DzEwMDY0NCBtZWV0aW5nLWRvY3VtZW50LWNoYW5nZS1zdWJtaXNzaW9uLm1kAIc5P+7c7y/I+RCljlfxukcun497MTAwNjQ0IG1lZXRpbmctdG8tZGVwYXJ0bWVudC1ydW50aW1lLm1kAM+o03kVQsXkubPFdtWpuiXcGkfYMTAwNjQ0IG9wZXJhdG9yLWNvbnNvbGUtZmVhc2liaWxpdHkubWQAwmCnyYTIEoKInJiu90lZL7q+yb4xMDA2NDQgcHJvZHVjdGlvbi1hZG1pc3Npb24tYm9vdHN0cmFwLXJlcGFpcnMtcDAtZm9yd2FyZC5tZABL4G7UlSe8gMQwJFh7BWprihD+izEwMDY0NCBwcm9kdWN0aW9uLWFkbWlzc2lvbi1ib290c3RyYXAtcmVwYWlycy5tZAAqOskhOMoblM79/ONYdux845I+DTEwMDY0NCBwcm9kdWN0aW9uLWFkbWlzc2lvbi1ydW50aW1lLWJ1aWxkLWlkZW50aXR5Lm1kAJ7nPQhZDeOS5upsB7VZImZSutx/MTAwNjQ0IHByb3Zpc2lvbmluZy1idW5kbGVzLXNlYXQtbGF1bmNoLm1kAN/o4JqgFv7cV1jhzfkUUpVN0HX7MTAwNjQ0IHB5dGhvbi1nb3Zlcm5hbmNlLWdhdGVzLm1kAG4mz45alUTwlDsGPNuOCXGIbJDoMTAwNjQ0IHJ1bnRpbWUtaWRlbnRpdHktbGVhc2UtZXBvY2hzLm1kAGkx0i+nBpjjx6+zvlLYPDC5wYJlMTAwNjQ0IHNlYXQtbGF1bmNoLXNwYXJyaW5nLm1kAEmboUZbhhSKe2svv//UIjIZIttmMTAwNjQ0IHNlYXQtcG9sbC12ZXJiLm1kACUsBRpTeDRYAK9YoK7xgYKwmpunMTAwNjQ0IHNlYXQtcHJvZmlsZS12ZXJpZmljYXRpb24ubWQAi2oqUR671bz+YWVKpF0p2KICFgYxMDA2NDQgc2Vzc2lvbi1tZWNoYW5pY3MtMC45LjAubWQAftHei6eETZbvZnLy2cEns+0A2rcxMDA2NDQgdDAtcjAtc2NoZWR1bGVkLXRhc2stYWRhcHRlci5tZADTn56Eltcnko7EJD+/K/D4DQmzkzEwMDY0NCB0ZXJtaW5hbC1hY2NlcHRlZC1mb2xsb3d1cHMubWQA8WdhUV3J9qbT3TLw+0gW7PP0WpUxMDA2NDQgdGVybWluYWwtYWN0aW9uLWlkZW50aXR5Lm1kAKGvrF5zARs3M8QGPQmWq6+oRdWjMTAwNjQ0IHRlcm1pbmFsLWFjdGl2YXRpb24tam91cm5hbC5tZAA+0ayt3U2SdcYs+6Y76YFjsTnqljEwMDY0NCB0ZXJtaW5hbC1jb21taXQtb3B0aW9uLWNsdXN0ZXJzLm1kADsybB4cUKhnno+3ArEqA+h+uK5yMTAwNjQ0IHRlcm1pbmFsLWNvbnNvbGUtY2FuYXJ5LXJlYWRpbmVzcy5tZAAkWukrMPl9L+8wNz7QO7BM3Y7HTzEwMDY0NCB0ZXJtaW5hbC1pbnNwZWN0aW9uLWNsaS5tZAAPGe2MFaXif3hqgI8PbdbBxhixlzEwMDY0NCB0ZXJtaW5hbC1uby1mb2xsb3ctdGFncy5tZABAL85kknwyOjOY+c7OHeC6flRbtTEwMDY0NCB0ZXJtaW5hbC1vcGVyYXRvci1jb25zb2xlLm1kAMxOsxTFcSLzTQG4LZ0PRXmqel+FMTAwNjQ0IHRlcm1pbmFsLW9zLXByb2Nlc3Mtc3RhcnQubWQATFmVSpVbRUbJ6Tsn8M3/xqfhAsAxMDA2NDQgdGVybWluYWwtcGVuZGluZy1jYW5jZWxsYXRpb24ubWQAf077Tu6dlPYJWMjLnmHgDAXimhQxMDA2NDQgdGVybWluYWwtcmVjdXJzaW9uLWFuZC1kZWFkbGluZS5tZAAWKcUIufqsqbUet//gZ+HXCBuefjEwMDY0NCB0ZXJtaW5hbC1yZXZpZXctY29ycmVjdGlvbnMubWQAchLkp4c2XqcVLnMmA0GFWnfvFqYxMDA2NDQgdG11eC1pZC1hLXRlcm1pbmFsLWFkb3B0aW9uLm1kAH9xg83AH8saJITSLBx+BDWlpytvMTAwNjQ0IHotYXBwLWxpdmUwYS1jYW5kaWRhdGUtY29tcGlsZXIubWQADaVNtvD6vCEexsv8ULmIpEwvUekxMDA2NDQgemVvLXNvdy1ydWxpbmctZ2F0ZS1uYW1lLm1kAJydC19gzZxbBE//4MCfjRTtD88V"
    },
    "cf32ad838f499eb95b9ad71b0aae528d171a7d8c": {
      "kind": "tree",
      "base64": "MTAwNjQ0IGFjdG9yLWxpZmVjeWNsZS5tZACd8g5ePwgoRErDIeXIV2V/RpTE5DEwMDY0NCBjaS11c2FnZS5tZAC6BjXEo1y48urTXW0BkP2LMO40pDEwMDY0NCBjb2RleC1zd2FwLm1kABvdGN6rL9ce31J7PWqvs32+7+cUMTAwNjQ0IGNvbnNvbGUtYWNjZXB0ZWQtZm9sbG93dXBzLTIwMjYwOTA3LXYxLm1kAAtkQrmBToZgSeqrAcSjsKr/sBDpMTAwNjQ0IGNvbnNvbGUtYWN0aW9uLWJvdW5kYXJ5LTIwMjYwOTA3Lm1kAOY6p8+tu38QetyprHUxDw9rOSE4MTAwNjQ0IGNvbnNvbGUtcmV2aWV3LWNvcnJlY3Rpb25zLTIwMjYwOTA3LXYxLm1kAHPKpSb+vLJThoZ/+u6859O9EI0NNDAwMDAgZGVjaXNpb25zAPfkrkp6znsRDlIykL55pJmORqloNDAwMDAgZXZpZGVuY2UAA4lMuoC9Pe4My8yAWi6tf6Du7FI0MDAwMCBleGFtcGxlcwB1AzsWfmzYugr+aM4aKBSlQZu0VzEwMDY0NCBnZXR0aW5nLXN0YXJ0ZWQubWQAOp5sA6Ivjiz6K6XYenxT5E9LO/UxMDA2NDQgZ2l0aHViLWFwcC1kZWxpdmVyeS5tZAAmErYz1uOJoCW/34eYzOevWZqGajEwMDY0NCBnb3Zlcm5hbmNlLWNsaS5tZAAYgaiLnxeOSZ0VetHkLiMESW3JhzEwMDY0NCBtZWV0aW5nLWRvY3VtZW50LWNoYW5nZS5tZAC2xR3EheBVQvssYkHLfTAtS2MpqTEwMDY0NCBtZWV0aW5nLXRvLWRlcGFydG1lbnQtcnVudGltZS5tZACxgZOilvpDjBCuS3WrzBjIe+sOXjEwMDY0NCBtZW50YWwtbW9kZWwubWQAHGt/K6JmRQm6srn1vXQ9DcH3EMk0MDAwMCBub24tZ29hbHMAoutAyUiYNXhThH+BtH1kJZtEGEUxMDA2NDQgb3BlcmF0b3ItY29uc29sZS1mZWFzaWJpbGl0eS5tZADj2d0VvH8jAXONGvtWTajpnNdw9zEwMDY0NCBvcGVyYXRvci1jb25zb2xlLWxhdW5jaC0yMDI2MDkwNy5tZACmeS/liV+viWylzr/oAUTVrN5dFjEwMDY0NCByZWxlYXNpbmcubWQA2xsFISZwy5a60ECu/iDZXGiuBe00MDAwMCByZXZpZXdlci1ldmlkZW5jZQACQ8oaYI/hgs4q9dnXLVTdz0rnXTQwMDAwIHJ1bGluZ3MAWaxHdjKG37lyQoDY29a6mbItwlsxMDA2NDQgc2VhdC1wcm9maWxlLXZlcmlmaWNhdGlvbi5tZABeywJ6IuvDuwuSxCIQtPRDntfeyTEwMDY0NCBzZWF0cy5tZADq4K1uxiK79CEKAV1+2nhuu5yquzEwMDY0NCB0ZXJtaW5hbC1hY3RpdmF0aW9uLWpvdXJuYWwubWQA2AIVn9lX3cmaKCtw1S34S678rB8xMDA2NDQgdGVybWluYWwtYWRvcHRpb24ubWQArXFeY0fTdzhbP6Q6XjizNkCio7AxMDA2NDQgdGVybWluYWwtcGVuZGluZy1jYW5jZWxsYXRpb24tMjAyNjA5MDcubWQAhNV6d9TWCgH/6MR84KclYGRR2XAxMDA2NDQgdGVybWluYWwtcmVzdG9yYXRpb24tZGVzaWduLTIwMjYwOTA3Lm1kACJuswsaThEGDc5uNhIjsBTYGXv5MTAwNjQ0IHRlcm1pbmFsLXJlc3RvcmF0aW9uLXRyYW5zaXRpb25zLTIwMjYwOTA3Lm1kABIql7EEiGY/MCWQucgc23/RdR5ANDAwMDAgdGhyZWF0LW1vZGVscwB/rZjZtKDCR7cuP2r2laJRQ4jJxjEwMDY0NCB0dXRvcmlhbC5tZAAog1fi1AQrWXSHQkGNrZsrxrGYVg=="
    },
    "c1fcfa65c943567e32769cf0e8d168ff9086f847": {
      "kind": "tree",
      "base64": "NDAwMDAgYXV0b25vbXkADCIukQjWgvz+ybKwpTtAqtotz4I0MDAwMCBidWlsZGlkZW50aXR5AIKgBsZhTWHlSjOFRM+0xTQ7NTdqNDAwMDAgY2FwYWJpbGl0aWVzAKhxsKmO2EGRplmvTtfIRsopbGANNDAwMDAgY2l1c2FnZQAGM/eticZ2+fKI/2schoKd30yuVzQwMDAwIGNvbnNvbGV2aWV3APPX+rbo+g87uT2iuZn/WCmSbE96NDAwMDAgY29udGV4dGxlZGdlcgAGMRjrSZehi2y83JWNuO5zdl5jtjQwMDAwIGRlbGl2ZXJ5ACTHMVtPBR2rdlotxCQ3Ktqef6aNNDAwMDAgZG9tYWluAKgLEzvNa7YR+1P+92ylQoblEGp/NDAwMDAgZ292ZXJuYW5jZQBpzPIVoCZmy2/+relVqVP3FKZN7jQwMDAwIGxpZmVjeWNsZQB0LQSLz6/NtLVlqyY+GiiSv1s/NjQwMDAwIG1lZXRpbmdzADpm1DhF1RvtyvC4CHoWVQAPrff3NDAwMDAgbWVtb3J5AIOtAFJL7ZK5SY8FPtIeQFMPMrNMNDAwMDAgbWlncmF0ZQA4UND38sCdYp/GTP7kU82XcOMAfDQwMDAwIG9yZ2FuaXphdGlvbgBS6Jyr3HKU1RFmQhnGWp9LGGaeFTQwMDAwIHByb2Nlc3NpZGVudGl0eQDjm+3Az18eYQirXK307LKdhB3oHjQwMDAwIHByb3ZpZGVycwC1k8oVHklwNdBgjX0537C2S2/p/jQwMDAwIHJlY29uY2lsZQAF5B99tCPhvAJfu9Rg01Om+lfAyzQwMDAwIHNlYXRwcm9maWxlAOPhJQBrkJsOfQPqS3M2pKAmA34fNDAwMDAgc2VydmljZQBGJwwuz8t8RjRrLYjwCU0DTHRzezQwMDAwIHN0b3JlABeGlmqN/1BrOlYlew3gsGdtLpNtNDAwMDAgdGVybWluYWwA2tyd5RuR3kbjXRfjqvam6vXPcoY0MDAwMCB0ZXJtaW5hbGFjdGl2YXRpb24AY89gvz5DiWXeakEcuNTt0OksiKM="
    },
    "46270c2ecfcb7c46346b2d88f0094d034c74737b": {
      "kind": "tree",
      "base64": "MTAwNjQ0IGFjdGl2YXRpb25fcmV2aWV3X3Rlc3QuZ28ACqs55fhq3CjrmlHwDXCH9+7ncKYxMDA2NDQgYXBpLmdvAJl5tqEWgahY6TBIDW2/zvtQv+HeMTAwNjQ0IGNvZGV4X2FsbG9jYXRpb25fdGVzdC5nbwD7/i2YCGb8S2Yd8xcFWSMXfr5AdzEwMDY0NCBjb25zb2xlX3ZpZXcuZ28AJkJnYosmTKVSyKdqA2zp2COYzfoxMDA2NDQgY29uc29sZV92aWV3X3Rlc3QuZ28AwcaVIGPfUz23OF1po/Y5fhBL0kcxMDA2NDQgY29vcmRpbmF0b3IuZ28AYQR1mkZfKzhW6xxCgP7+UFJ/x0wxMDA2NDQgZG9jdW1lbnRfY2hhbmdlLmdvANEBc42tUz1Lpr86nkOeQfQ4w9roMTAwNjQ0IGZlbmNlLmdvAD0pzjlmzad9i4iKOrdlFUfB6kVpMTAwNjQ0IGZlbmNlX3Rlc3QuZ28ALBXHGAdkQZDz7SxfBDctiEIyiD00MDAwMCBsYXVuY2hkAJJNa5KZYa3imvUc1v5AZFdovQvCMTAwNjQ0IGxpZmVjeWNsZV9yZXN0b3JlX3Rlc3QuZ28ApT6hY/4kLCfWvyAp87mKdrsSDOkxMDA2NDQgbWVldGluZ190ZXN0LmdvADDrd4QqzX7JJLB+IJyjua56M/huMTAwNjQ0IHBlZXJfZGFyd2luLmdvAH9vpMvLIFguBXSLnydDEYTxz3kOMTAwNjQ0IHBlZXJfbGludXguZ28AmAhJiK7iCfrUFzOt77nV8CH4LYIxMDA2NDQgcGVlcl9vdGhlci5nbwBW+RAcL32jpjS888dzJKWfW7nUkTEwMDY0NCBwcm9jZXNzLmdvAFDcKJ6Sti0Zf/jmMTuQ4Jq31WAaMTAwNjQ0IHByb2R1Y3Rpb25fYWRtaXNzaW9uX3Rlc3QuZ28APIjbf+TaC7NsjQASvaapkUDonooxMDA2NDQgcmVjb3ZlcnlfdGVzdC5nbwDHMcGs+qFQDHSKtFVH21ubzsPyXDEwMDY0NCB0ZXJtaW5hbC5nbwA/FEf2CixPph57F2daxOJs3ilJzzEwMDY0NCB0ZXJtaW5hbF9idWRnZXQuZ28AzY6ImUNEIoZ4RW1e5d6F/JevIRMxMDA2NDQgdGVybWluYWxfY2FuY2VsX3Rlc3QuZ28APawxFIOI2hFcFpXNJPq7LvlePLUxMDA2NDQgdGVybWluYWxfbGl2ZV90ZXN0LmdvANJnXp0YOzex7tqSLCDXEk7Laow+MTAwNjQ0IHRlcm1pbmFsX3Rlc3QuZ28AKeVSfrfIZt8b1aHvpwmJVkzpsaw0MDAwMCB0ZXN0ZGF0YQBGwSgZWJMCMy8pbatQkVQNeEStYA=="
    },
    "5fcba6cfde4270df82ac367ac9263b5797ba47e5": {
      "kind": "commit",
      "base64": "dHJlZSBhNDNkM2I2NDgxMTc1YjEzMWJmNGI3NDA0Mjg0NzM5Yzk0ZTM1ZTcyCnBhcmVudCA5NGVlODg5NmYxOWQ4MWU5NjkxYWFlMzY4NjlhNjU2ZTc0MjRjZDU5CnBhcmVudCAwMTlkOTk4NmRjNzg2MzFlNDZlOWQ5Y2QwZmUwOTJiMTdiNDFmZWUyCmF1dGhvciBSb2QgUml2ZXJhIDxyb3JjZGUrZ2l0aHViQGdtYWlsLmNvbT4gMTc4ODgyNTQ5NyArMDEwMApjb21taXR0ZXIgR2l0SHViIDxub3JlcGx5QGdpdGh1Yi5jb20+IDE3ODg4MjU0OTcgKzAxMDAKZ3Bnc2lnIC0tLS0tQkVHSU4gUEdQIFNJR05BVFVSRS0tLS0tCiAKIHdzRmNCQUFCQ0FBUUJRSnFuMCtaQ1JDMWFRN3V1NVVobEFBQS9iMFFBSXJDNk8xL2tOenR4bEJmQm5BdXRmYTYKIFhDTVVoajV2dXBRWitGZDF6MXFJbG0xQi9GYzlteG5hNE5xdlZ5aWZEU1VpOVlqeUhicGNXVWJzMzh6UEdJSlMKIEszZTR6cFdHbzNCV3crMjU0cS9DUWhaMVBEZGR5RXM3eVFrbXA1cEFiSmFnVDgycm4xTS82K0dET1IrblVOVlkKIDlidHhnSXA2bFowWXVpT0tBMmo2VlcyK043cm90ampmaGtxQTJ3QklhNTFSVFpHY2lKRmZMTUZ6Zi9OUHZuUG4KIC8zV3I3cTAyekFqQjRSdnJ0R1BnQU1ubUpkUEpJRkcwQ1hqc1BpWXlLMHA1RC9veFZVT05ydXBCZGY5TzNlUHAKIEhkNm1GUk8rc0xWQ0MyQ1ZNQ2NnTmJaa3l1RzFodUxucmlRTWFMS0pBQndHSEYyYnUvYzF3M1hlQnBFKzRFUkQKIDltcytOU3UzdHR6a0dsT3VtQTJiZW13b1FuK2RFVjhtaEw1KzRMYVVubno1eDBwQ3hVR0dZejFNeVRHZHV1YVAKIHNXVUlkNldIY0lnQ3NQaVJIS1hOMU5VYW10MDlBNHhiMzQ1S0VOZ2V1Y2NGS2ErSWF6bSs3N2ZUSitpWHpjK20KIFIySlJ3L1NpRksvV2UwWHdtRHcrUGZMejFUeGhiZEh3UjJEdC83MGdrMC83c2JkaDhET0ZJeTcvVDF0cncwdjgKIHhXRHg2T1NPK281TUhZS3hTeE1YSDg0cVdmdEdxR0RSK0o0VzBwM0dWWjRpQXQ1TWlVRzFBbWtXM1Z3WG9JR0oKIHVRMkZnbitNSDExNVNpandva2wva0tNcjdlMFVnYzhsNGZMNytUY3h0ZTVIY1JjUlJJSVAyMllvVTEwNDJZSzkKIE9MR3pHeHhIMFB1QkpNUW1mc281CiA9UUEzcwogLS0tLS1FTkQgUEdQIFNJR05BVFVSRS0tLS0tCiAKCk1lcmdlIGJyYW5jaCAnbWFpbicgaW50byBwcmluY2lwYWwvemVvLXJ1bnRpbWUvcmVjb3ZlcnktMjAyNjA5MDc="
    },
    "a43d3b6481175b131bf4b7404284739c94e35e72": {
      "kind": "tree",
      "base64": "NDAwMDAgLmdpdGhvb2tzAHWV3aLeLwEfMZSHNeZhzRITQe3INDAwMDAgLmdpdGh1YgAKq5hzogBr8RaELZACYk/QKizssjEwMDY0NCAuZ2l0aWdub3JlAEEauUAsdtAwH8CuCtP71wUl++bUMTAwNjQ0IC5weXRob24tdmVyc2lvbgDk+6IYNYciXyFu6tpMeN+ray5l9TQwMDAwIC5yZWxlYXNlABqBRVVxWEpYEW7O8LGE7saEVEHRMTAwNjQ0IENIQU5HRUxPRy5tZAAGyymlkLJMlXXqqVKvVaTQXytdEjEwMDY0NCBDT0RFX09GX0NPTkRVQ1QubWQAAzTNoX1Fyyrb4FtaNDQ++mOEucUxMDA2NDQgQ09OVEVYVC5tZACHF0LDIugIJnO4O2ZcWTOYGsPBIzEwMDY0NCBDT05UUklCVVRJTkcubWQAYLuxJrLNLGOFgK3mD4unz1KBYSUxMDA2NDQgTElDRU5TRQAklgfpg74mlwSydTXWhHoQo0J6kDEwMDY0NCBNYWtlZmlsZQA0jr0iK7n7vzYvYwn8IcvRdx8I3TEwMDY0NCBSRUFETUUubWQA7eoZJhxMZFIHQbDyJVzRLe9r6ukxMDA2NDQgU0VDVVJJVFkubWQA+EJo+R81digxJ+VutCBN+9OjfVM0MDAwMCBhcHAAKtZdlaDuylgnNlboMX9LmU9jNu40MDAwMCBjbWQAm/nwc8KTF+PL33r3ztfdowsb3iY0MDAwMCBjb250cmFjdHMAjMu3PgyscxocFJQOdGVm6TSWgd80MDAwMCBkb2NzAGCdA8vh0+Wy5CK5UFmYDQYeP8RBMTAwNjQ0IGdvLm1vZABPDoxbnRYG6JlNCuIP1z0PeZs+/jEwMDY0NCBnby5zdW0AZ3MlM+y8/cM/NAB8gT8UZogBVVA0MDAwMCBpbnRlcm5hbABYl2fE/sRNW69wbO4rQ1vEOcppMzQwMDAwIHBhY2thZ2luZwDMb9lt0ifuPwpujcG7MMdr8++wHDQwMDAwIHByb2plY3RzAAd3k+4sP5kr0IemWmHY/Y+m2Xl/NDAwMDAgcHJvdG9jb2wAP9oXPaI/PzKTMc4/JNyG/3M7pG0xMDA2NDQgcHlwcm9qZWN0LnRvbWwAj3pUfQmO8r+wSxo/aqqnEihyBBU0MDAwMCBzY3JpcHRzAFkfAhS7n0SKyFnsJJxc7KXWWNCgNDAwMDAgc3JjALngAAc7uC8uZ43Cqu/JHjjFhxgQNDAwMDAgdGVzdGRhdGEAHyQ+QAZ+OcH+RNG8oX6PaOYQNtI0MDAwMCB0ZXN0cwBBhCk6XrdfiIrbM4w57wIQpO9InDEwMDY0NCB1di5sb2NrAAj6bu9+m7f9n7Giwh0FicLkJIkV"
    },
    "609d03cbe1d3e5b2e422b95059980d061e3fc441": {
      "kind": "tree",
      "base64": "MTAwNjQ0IGFjdG9yLWxpZmVjeWNsZS5tZACd8g5ePwgoRErDIeXIV2V/RpTE5DEwMDY0NCBjaS11c2FnZS5tZAC6BjXEo1y48urTXW0BkP2LMO40pDEwMDY0NCBjb2RleC1zd2FwLm1kABvdGN6rL9ce31J7PWqvs32+7+cUMTAwNjQ0IGNvbnNvbGUtYWNjZXB0ZWQtZm9sbG93dXBzLTIwMjYwOTA3LXYxLm1kAAtkQrmBToZgSeqrAcSjsKr/sBDpMTAwNjQ0IGNvbnNvbGUtYWN0aW9uLWJvdW5kYXJ5LTIwMjYwOTA3Lm1kAOY6p8+tu38QetyprHUxDw9rOSE4MTAwNjQ0IGNvbnNvbGUtcmV2aWV3LWNvcnJlY3Rpb25zLTIwMjYwOTA3LXYxLm1kAHPKpSb+vLJThoZ/+u6859O9EI0NNDAwMDAgZGVjaXNpb25zAPfkrkp6znsRDlIykL55pJmORqloNDAwMDAgZXZpZGVuY2UAA4lMuoC9Pe4My8yAWi6tf6Du7FI0MDAwMCBleGFtcGxlcwB1AzsWfmzYugr+aM4aKBSlQZu0VzEwMDY0NCBnZXR0aW5nLXN0YXJ0ZWQubWQAOp5sA6Ivjiz6K6XYenxT5E9LO/UxMDA2NDQgZ2l0aHViLWFwcC1kZWxpdmVyeS5tZAAmErYz1uOJoCW/34eYzOevWZqGajEwMDY0NCBnb3Zlcm5hbmNlLWNsaS5tZAAYgaiLnxeOSZ0VetHkLiMESW3JhzEwMDY0NCBtZWV0aW5nLWRvY3VtZW50LWNoYW5nZS5tZAC2xR3EheBVQvssYkHLfTAtS2MpqTEwMDY0NCBtZWV0aW5nLXRvLWRlcGFydG1lbnQtcnVudGltZS5tZACxgZOilvpDjBCuS3WrzBjIe+sOXjEwMDY0NCBtZW50YWwtbW9kZWwubWQAHGt/K6JmRQm6srn1vXQ9DcH3EMk0MDAwMCBub24tZ29hbHMAoutAyUiYNXhThH+BtH1kJZtEGEUxMDA2NDQgb3BlcmF0b3ItY29uc29sZS1mZWFzaWJpbGl0eS5tZADj2d0VvH8jAXONGvtWTajpnNdw9zEwMDY0NCBvcGVyYXRvci1jb25zb2xlLWxhdW5jaC0yMDI2MDkwNy5tZACmeS/liV+viWylzr/oAUTVrN5dFjEwMDY0NCBvcGVyYXRvci1jb25zb2xlLXJldmlldy0yMDI2MDkwNy5tZAA8D9FfTlfaNPCl1ms+xIlCnMCDUzEwMDY0NCByZWxlYXNpbmcubWQA2xsFISZwy5a60ECu/iDZXGiuBe00MDAwMCByZXZpZXdlci1ldmlkZW5jZQACQ8oaYI/hgs4q9dnXLVTdz0rnXTQwMDAwIHJ1bGluZ3MAWaxHdjKG37lyQoDY29a6mbItwlsxMDA2NDQgc2VhdC1wcm9maWxlLXZlcmlmaWNhdGlvbi5tZABeywJ6IuvDuwuSxCIQtPRDntfeyTEwMDY0NCBzZWF0cy5tZADq4K1uxiK79CEKAV1+2nhuu5yquzEwMDY0NCB0ZXJtaW5hbC1hY3RpdmF0aW9uLWpvdXJuYWwubWQA2AIVn9lX3cmaKCtw1S34S678rB8xMDA2NDQgdGVybWluYWwtYWRvcHRpb24ubWQArXFeY0fTdzhbP6Q6XjizNkCio7AxMDA2NDQgdGVybWluYWwtcGVuZGluZy1jYW5jZWxsYXRpb24tMjAyNjA5MDcubWQAhNV6d9TWCgH/6MR84KclYGRR2XAxMDA2NDQgdGVybWluYWwtcmVzdG9yYXRpb24tZGVzaWduLTIwMjYwOTA3Lm1kACJuswsaThEGDc5uNhIjsBTYGXv5MTAwNjQ0IHRlcm1pbmFsLXJlc3RvcmF0aW9uLXRyYW5zaXRpb25zLTIwMjYwOTA3Lm1kABIql7EEiGY/MCWQucgc23/RdR5ANDAwMDAgdGhyZWF0LW1vZGVscwB/rZjZtKDCR7cuP2r2laJRQ4jJxjEwMDY0NCB0dXRvcmlhbC5tZAAog1fi1AQrWXSHQkGNrZsrxrGYVg=="
    },
    "589767c4fec44d5baf706cee2b435bc439ca6933": {
      "kind": "tree",
      "base64": "NDAwMDAgYXV0b25vbXkADCIukQjWgvz+ybKwpTtAqtotz4I0MDAwMCBidWlsZGlkZW50aXR5AIKgBsZhTWHlSjOFRM+0xTQ7NTdqNDAwMDAgY2FwYWJpbGl0aWVzAKhxsKmO2EGRplmvTtfIRsopbGANNDAwMDAgY2l1c2FnZQAGM/eticZ2+fKI/2schoKd30yuVzQwMDAwIGNvbnNvbGV2aWV3AJ9GnyKNsfUS6zwY7qsicaziO51iNDAwMDAgY29udGV4dGxlZGdlcgAGMRjrSZehi2y83JWNuO5zdl5jtjQwMDAwIGRlbGl2ZXJ5ACTHMVtPBR2rdlotxCQ3Ktqef6aNNDAwMDAgZG9tYWluAKgLEzvNa7YR+1P+92ylQoblEGp/NDAwMDAgZ292ZXJuYW5jZQBpzPIVoCZmy2/+relVqVP3FKZN7jQwMDAwIGxpZmVjeWNsZQB0LQSLz6/NtLVlqyY+GiiSv1s/NjQwMDAwIG1lZXRpbmdzADpm1DhF1RvtyvC4CHoWVQAPrff3NDAwMDAgbWVtb3J5AIOtAFJL7ZK5SY8FPtIeQFMPMrNMNDAwMDAgbWlncmF0ZQA4UND38sCdYp/GTP7kU82XcOMAfDQwMDAwIG9yZ2FuaXphdGlvbgBS6Jyr3HKU1RFmQhnGWp9LGGaeFTQwMDAwIHByb2Nlc3NpZGVudGl0eQDjm+3Az18eYQirXK307LKdhB3oHjQwMDAwIHByb3ZpZGVycwC1k8oVHklwNdBgjX0537C2S2/p/jQwMDAwIHJlY29uY2lsZQAF5B99tCPhvAJfu9Rg01Om+lfAyzQwMDAwIHNlYXRwcm9maWxlAOPhJQBrkJsOfQPqS3M2pKAmA34fNDAwMDAgc2VydmljZQBGJwwuz8t8RjRrLYjwCU0DTHRzezQwMDAwIHN0b3JlABeGlmqN/1BrOlYlew3gsGdtLpNtNDAwMDAgdGVybWluYWwA2tyd5RuR3kbjXRfjqvam6vXPcoY0MDAwMCB0ZXJtaW5hbGFjdGl2YXRpb24AY89gvz5DiWXeakEcuNTt0OksiKM="
    }
  },
  "cancellation_paths": [
    ".release/terminal-pending-cancellation.md",
    "cmd/zeo/terminal.go",
    "cmd/zeo/terminal_console.go",
    "docs/terminal-pending-cancellation-20260907.md",
    "internal/service/terminal.go",
    "internal/service/terminal_cancel_test.go",
    "internal/service/terminal_live_test.go",
    "internal/terminalactivation/cancel.go",
    "internal/terminalactivation/cancel_test.go",
    "internal/terminalactivation/store.go"
  ],
  "pr93_receipt": {
    "headRefOid": "edc73d0c5da1651568e31a65ba452debcee836cb",
    "mergeCommit": {
      "oid": "185e37fdc4c1b74bd9e8d889497fe791470d42c1"
    },
    "mergedAt": "2026-09-08T01:56:36Z",
    "reviews": [
      {
        "id": "PRR_kwDOTyiKvc8AAAABMii6PA",
        "author": {
          "login": "rodriveracom"
        },
        "authorAssociation": "OWNER",
        "body": "",
        "submittedAt": "2026-09-08T01:56:30Z",
        "includesCreatedEdit": false,
        "reactionGroups": [],
        "state": "APPROVED",
        "commit": {
          "oid": "edc73d0c5da1651568e31a65ba452debcee836cb"
        }
      }
    ],
    "state": "MERGED",
    "statusCheckRollup": [
      {
        "__typename": "CheckRun",
        "completedAt": "2026-09-08T01:22:59Z",
        "conclusion": "SUCCESS",
        "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34176413090/job/101906597751",
        "name": "python",
        "startedAt": "2026-09-08T01:22:16Z",
        "status": "COMPLETED",
        "workflowName": "CI"
      },
      {
        "__typename": "CheckRun",
        "completedAt": "2026-09-08T01:22:39Z",
        "conclusion": "SUCCESS",
        "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34176413167/job/101906597487",
        "name": "zeo",
        "startedAt": "2026-09-08T01:22:26Z",
        "status": "COMPLETED",
        "workflowName": "zeo"
      },
      {
        "__typename": "CheckRun",
        "completedAt": "2026-09-08T01:22:14Z",
        "conclusion": "SKIPPED",
        "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34176413167/job/101906598428",
        "name": "zeo-deep-governance",
        "startedAt": "2026-09-08T01:22:14Z",
        "status": "COMPLETED",
        "workflowName": "zeo"
      },
      {
        "__typename": "CheckRun",
        "completedAt": "2026-09-08T01:25:27Z",
        "conclusion": "SUCCESS",
        "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34176413090/job/101906597844",
        "name": "go",
        "startedAt": "2026-09-08T01:22:16Z",
        "status": "COMPLETED",
        "workflowName": "CI"
      },
      {
        "__typename": "CheckRun",
        "completedAt": "2026-09-08T01:23:02Z",
        "conclusion": "SUCCESS",
        "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34176413090/job/101906597639",
        "name": "macos-unit1",
        "startedAt": "2026-09-08T01:22:19Z",
        "status": "COMPLETED",
        "workflowName": "CI"
      }
    ],
    "url": "https://github.com/rodriveracom/zero-employee/pull/93"
  }
}
```
<!-- ZEO602-INLINE-EVIDENCE-END-V1 -->


# Elder closeout 1

Source: https://github.com/rodriveracom/org-zeroemployeeorg/issues/602#issuecomment-5578271871
Created: 2026-09-08T02:38:34Z

**PR92 acceptance stands, and my documentation finding is closed.** No new pending-cancellation review round is needed.

I verified the attachment’s **787,970 bytes and supplied SHA-256**, and inspected both PR93 corrections:

* The documentation now accurately distinguishes injected error returns from process interruption and syscall failures.
* The launchd fixture explicitly sets and verifies `0755`, making the intended unsafe-directory test independent of the shell’s umask without changing runtime validation.

The supplied logs record the original failure, successful launchd runs under both masks and the successful full gate. I did not independently rerun them.

PR93’s separate GitHub approval remains outstanding according to your update. **Full restoration remains open** on post-activation recovery, crash/acknowledgement handling, real provider/authentication evidence and controlled cutover/rollback. Earlier acceptance and historical canaries retain their stated scope.



# Elder closeout 2

Source: https://github.com/rodriveracom/org-zeroemployeeorg/issues/602#issuecomment-5578275000
Created: 2026-09-08T02:38:56Z

# Issue 602 — PR 92 acceptance receipt and PR 93 corrections (closeout note)

**Created:** 2026-09-08 · **Status:** `CLOSEOUT` · **Scope:** the acceptance packet for PR 92 and the two PR 93 corrections. No fresh acceptance round was requested and none is given; this note records what I checked and what the packet does and does not carry.

## What I checked

- Packet SHA-256 matches the stated `87ef7c61…063e4`. The retained historical packet re-hashes 112/112; the 14 "current complete replacement and additional files" re-hash 14/14. The 121-file current manifest is a companion file not in this packet, so that figure is not checkable from here.
- The ten-file cancellation unit retained in this packet is byte-identical to the `94ee8896` packet I reviewed. That confirms the packet's retention, not the `5fcba6cf` tree; the claim that the unit is unchanged at `5fcba6cf` rests on the packet's manifest statement and on the fact that none of the ten files appears in the "changes since the reviewed head" diff.
- PR 92 merge receipt: head `5fcba6cf`, merge `39284d88`, OWNER approval on that head, python/go/macos-unit1/zeo SUCCESS, deep-governance SKIPPED. That resolves the `REVIEW_REQUIRED` constraint I noted.
- **Correction 1 (documentation).** `docs/terminal-pending-cancellation-20260907.md` now says the fault tests inject error returns at hooks after successful storage operations and do not interrupt the process or force syscalls to fail. That matches what the tests do (`hit(step)` hooks in `store.go`) and matches my own evidence line; the previous "process-interruption tests" wording was the overclaim.
- **Correction 2 (launchd fixture).** `TestInstallRefusesUnsafeExistingBindingRoot/unsafe_mode` created the fixture with `os.Mkdir(path, 0o755)`; under `umask 077` the kernel filters that to `0700`, so the "unsafe" directory was safe and the validator correctly admitted it (`launchd_test.go:171: unsafe binding root admitted`). The fix creates `0700`, `Chmod`s to `0755` (chmod is not umask-filtered), and asserts the observed mode before `Install`. `launchd.go` is not in the diff; the `0700` check at `launchd.go:198` is unchanged. Logs: first full gate red at exactly that subtest, launchd suite green under both `077` and `022`, full gate rerun GREEN (1156 / 1 skip, no `(cached)`).
- The O_EXCL qualification of the second reviewer's wording is accurate and consistent with what I wrote (exclusive temp create, then exclusive hard link).

## Attribution caveat

The packet's own evidence stops at commit `1f6589eb` (doc correction) plus the launchd fixture change; the PR 93 head `edc73d0c` and its CI result appear only in the accompanying message, not in the packet. Nothing in the packet contradicts that claim; it is simply not carried by the packet's bytes.

## Standing

Pending reservation revocation is accepted on my side with the notes already filed (N-F same-UID reach, N-G ACTIVATED-without-child). Open, as the packet states: post-activation recovery/retirement, crash/acknowledgement matrix, real provider/transport authentication, cutover/rollback with old readers refusing CANCELLED, and the unresolved Claude-login fact. Nothing here claims Master or Sparring restored.Closeout note is above and saved to the project as `claude/ZEO-issue-602-pr93-closeout-2026-09-08.md`. No fresh acceptance round was asked for and I am not giving one; this just records what the packet carries.

Both corrections check out. The documentation now says exactly what the fault tests do — injected error returns at hooks after successful storage operations, nothing interrupted, no syscall forced to fail — which matches the `hit(step)` hooks in the store and my own evidence line. The launchd fixture defect is real and the fix is right: `os.Mkdir(path, 0o755)` is umask-filtered, so under `077` the "unsafe" fixture was actually `0700` and the validator correctly admitted it; creating `0700` then `Chmod` to `0755` (not umask-filtered) with an explicit mode assertion before `Install` makes the test discriminating again. `launchd.go` is untouched. The logs show the first gate red at exactly that subtest, the launchd suite green under both masks, and the full gate green on rerun.

Packet integrity: SHA matches, the retained historical packet re-hashes 112/112, the 14 current-replacement files re-hash 14/14, and the ten-file cancellation unit in the retained packet is byte-identical to what I reviewed. That confirms retention, not the `5fcba6cf` tree itself; the "unchanged at the final head" claim rests on the manifest statement and on none of the ten files appearing in the post-review diff. The PR 92 merge receipt (OWNER approval on `5fcba6cf`, four checks green, deep-governance skipped) resolves the `REVIEW_REQUIRED` constraint I had noted.

One attribution caveat: the packet's bytes stop at the `1f6589eb` doc correction plus the fixture change. The PR 93 head `edc73d0c` and its CI result appear only in your message, not in the packet. Nothing contradicts it; it just isn't carried by the file.

Standing from my side is unchanged: pending revocation accepted with N-F and N-G on record for the next unit; post-activation recovery, the crash/ack matrix, real provider/transport auth, cutover with old readers refusing CANCELLED, and the Claude-login fact remain open.

## Offline verifier from the private org instrument home

```python
#!/usr/bin/env python3
# PROVES: The flat packet carries 121 source bytes bound to the stated Git commit trees and PR93 receipt.
# PAID-FAILURE: Issue602 comment5578275000 found the source manifest and final-head receipt outside the flat file.
# proven-at: rodriveracom/zero-employee@185e37fdc4c1b74bd9e8d889497fe791470d42c1
import base64
import hashlib
import json
from pathlib import Path
import sys


def require(ok, message):
    if not ok:
        raise ValueError(message)


def object_id(kind, data):
    return hashlib.sha1(kind.encode() + b' ' + str(len(data)).encode() + b'\0' + data).hexdigest()


def verify(packet):
    start = b'\n<!-- ZEO602-INLINE-EVIDENCE-V1 -->\n```json\n'
    end = b'\n```\n<!-- ZEO602-INLINE-EVIDENCE-END-V1 -->'
    require(packet.count(start) == 1 and packet.count(end) == 1, 'unique inline evidence required')
    evidence = json.loads(packet.split(start, 1)[1].split(end, 1)[0])
    region = evidence['source_region']
    old = packet[region['offset']:region['offset'] + region['bytes']]
    require(hashlib.sha256(old).hexdigest() == region['sha256'], 'retained packet mismatch')
    objects = {}
    for oid, obj in evidence['git_objects'].items():
        data = base64.b64decode(obj['base64'], validate=True)
        require(object_id(obj['kind'], data) == oid, 'Git object hash mismatch')
        objects[oid] = (obj['kind'], data)

    def tree_for(commit):
        kind, data = objects[commit]
        require(kind == 'commit' and data.startswith(b'tree '), 'commit object required')
        return data.splitlines()[0][5:].decode()

    def path_blob(commit, path):
        oid = tree_for(commit)
        for segment in path.split('/'):
            kind, data = objects[oid]
            require(kind == 'tree', 'directory tree required')
            entries = {}
            while data:
                header, data = data.split(b'\0', 1)
                mode, name = header.split(b' ', 1)
                require(len(data) >= 20, 'truncated tree')
                entries[name.decode()] = data[:20].hex()
                data = data[20:]
            require(segment in entries, 'source missing from tree')
            oid = entries[segment]
        return oid

    sources = evidence['sources']
    require(len(sources) == 121 and len({s['path'] for s in sources}) == 121, '121 unique sources required')
    require(tree_for(evidence['head']) == tree_for(evidence['merged']), 'PR93 merge changed tree')
    for source in sources:
        a, b = source['content_start_byte'], source['content_end_byte']
        require(0 <= a <= b <= len(old), 'source range invalid')
        data = old[a:b]
        require(hashlib.sha256(data).hexdigest() == source['sha256'], 'source digest mismatch')
        require(object_id('blob', data) == path_blob(evidence['head'], source['path']), 'source not bound to Git tree')
    for source in evidence['cancellation_paths']:
        require(path_blob(evidence['reviewed'], source) == path_blob(evidence['pr92_head'], source), 'PR92 cancellation source changed')
    receipt = evidence['pr93_receipt']
    require(receipt['state'] == 'MERGED' and receipt['headRefOid'] == evidence['head'] and receipt['mergeCommit']['oid'] == evidence['merged'], 'PR93 receipt mismatch')
    passed = {x['name'] for x in receipt['statusCheckRollup'] if x['status'] == 'COMPLETED' and x['conclusion'] == 'SUCCESS'}
    require({'go', 'python', 'macos-unit1', 'zeo'} <= passed, 'required CI evidence absent')
    require(any(r['state'] == 'APPROVED' and r['commit']['oid'] == evidence['head'] for r in receipt['reviews']), 'exact-head approval absent')
    return evidence


if __name__ == '__main__':
    try:
        result = verify(Path(sys.argv[1]).read_bytes())
    except (ValueError, KeyError, IndexError) as exc:
        raise SystemExit(f'FAIL: {exc}')
    print(f"PASS: 121 sources bound to {result['head']}; identical merged tree; PR92 cancellation equality; PR93 merge and checks embedded")

```
