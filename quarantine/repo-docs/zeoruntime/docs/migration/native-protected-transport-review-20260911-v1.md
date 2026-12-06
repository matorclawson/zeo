**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING — two source blockers; native custody remains unqualified

# Independent protected native transport review

Reviewed source:
`281a7937245e2e1e35c6e30ad0fdbe5e8659d701`, against RULING-436,
runtime-native-worker SOW16 and this source's
`internal/nativecontroller/README.md`. The review owns only this document.
No candidate execution, build, test, dependency installation, signing, credential
access, guest operation or push was performed. Root's concurrent isolated tests
and later repairs are not claimed as outcomes of this source review.

The new chain is connected: native plan admission → sealed template → protected
SSH endpoint → root runner → dropped-credential worker → UID cleanup → framed
outcome → host receipt. Missing frames and transport failures stay UNKNOWN,
and the legacy guest-agent route is refused. Two paths can nevertheless produce
an unjustified terminal success and need correction before acceptance.

## F1 — P1: an expired runner can select the zero-exit completion branch

`internal/nativecontroller/runner.go:85–107` launches a waiter, then selects
between the wait channel and `ctx.Done()`. Its completion branch immediately
returns `timedOut=false`. If both are ready, selection does not establish that
completion preceded cancellation/deadline expiry. There is no `ctx.Err()` check
on that branch. `runCandidate`, lines167–181, consequently turns a nil wait
result into PASS even if the policy context was already expired.

This is a source-level falsifier of the documented contract that timeout remains
UNKNOWN even when the process exits zero. It does not assert an observed native
exploit. The outer host budget adds180 seconds and the controller command budget
adds30 seconds, so those broader limits do not reliably mask expiry of the
runner's shorter policy context.

The existing `TestBoundedWaitTimeoutNeverBecomesPassEvenIfTermHandlerExitsZero`
starts with a canceled context but an empty wait channel. It exercises the
cancellation branch; it does not present both ready outcomes.

Required correction: arbitrate an already expired/canceled context conservatively
at completion, retain bounded SIGTERM/SIGKILL for a still-running child, and
prove the simultaneous-ready zero-exit case cannot become PASS. A private
arbitration helper with a prefilled completion channel permits a deterministic
test without scheduling luck or a real process. Keep normal on-time completion
as a separate positive control. This finding is falsified only by a guard that
applies on the completion branch or equivalent proved ordering, not by another
ordinary timeout test. The implementation owner has acknowledged the finding;
any repair requires its own exact-source validation.

## F2 — P1: process-census failure can be called completed cleanup

`internal/nativecontroller/protocol.go:179–190` preserves the old UID barrier
exactly. Its `pgrep` loop breaks on every nonzero status, and subsequent `if
pgrep` conditions treat every nonzero result as absence. A missing/failing census
command therefore follows the same path as a successful empty census. With
errors in those checks, the shell can exit0 without having established absence
of build-UID processes. `pkill` failures are likewise deliberately ignored.

The new consumer in `controller.go:280–297` sets `CleanupComplete` exclusively
from `cleanupErr == nil`. With a valid zero-exit runner frame and a barrier shell
exit0, it publishes PASS. Thus an observation error can attest a property that
was not observed. The issue is not that a particular allowed signal must always
succeed; it is that the final no-process proof must distinguish absence from
failed observation.

This is inherited barrier behavior, newly relevant to the connected consumer.
SOW16 explicitly requires unchanged barrier reuse. The reviewer does not
self-authorize replacing it with process-group cleanup or silently editing its
semantics. Principal must record a bounded fail-closed correction or approve an
additional trusted census boundary. Simply checking that the command exists,
or checking a census once before running the unchanged barrier, does not handle
a later observation failure.

The current controller test injects an error for the entire cleanup command and
correctly gets UNKNOWN. It does not exercise an error hidden by the shell's own
control flow. Required proof: test the actual census-result interpretation with
non-absence errors, unavailable tools and positive/empty observations using
inert injected commands; no real UID cleanup on the host. In the accepted
disposable guest, retain the actual detached-descendant test. The finding is
falsified by an authoritative successful final census required before terminal
outcome publication, not by a synthetic `CleanupComplete=true` frame.

## Connected behavior supported by source

| Boundary | Source observation | Remaining evidence boundary |
| --- | --- | --- |
| Host admission | `nativeci/protected_transport.go` requires v2 transport, validates pinned SSH and private identity/known-hosts bytes, and requires a signed custody qualification. `custody_qualification.go` binds template, manifest, config, SSH/Tart, known-hosts, expiry and eight evidence categories to the established operator trust anchor. | Digest fields do not prove what the linked test did. Principal must examine actual retained evidence before signing. No qualification is issued by this implementation. |
| Host transport | Fixed SSH command, explicit key and known-hosts alias; no ambient config, agent, password, keyboard authentication, forwarding, proxy, shared master or local command. IP discovery explicitly selects DHCP, with no agent fallback. | Actually prove restricted guest authentication and forced command; verify pinned Tart resolver semantics and its executable in the qualified venue. Merely removing host `tart exec` calls does not close the guest's existing vsock listener. |
| Fixed guest entry | `ServeFixed` refuses arguments/non-Darwin/non-root, reads only the protected fixed config, verifies build identity/groups, root-owned jobs/home/tool paths, and serializes requests with a root-owned flock. Peer input supplies no executable/UID/environment/path. | Provisioning must install exact no-argument sudoers/forced-command policy, protected ownership and appropriate ACLs. Actual build-user attempts must fail; injected owner tests are not that proof. |
| Source and control data | Strict framed decoding, request/config/policy/source digest binding, bounded source size, exclusive attempt directory and protected recipe/workflow. Bundle parsing and checkout run after credential drop. Candidate output is sent to a capped log, not the SSH/control frame. | Qualify real Darwin descriptor inheritance and attempts to replace/rewrite worker, workflow, recipe, log and outcome as build UID. Root/provisioning principal remain trusted; unrestricted hostile root is outside the stated boundary. |
| Runner identity | `RunRecipe` validates fixed config and exact protected recipe; `runCandidate` opens and hashes worker, executes through fd3, clears supplementary groups through `syscall.Credential`, and gives the worker null stdin and only its executable descriptor. Root runner is entered through `launchctl asuser` for the build GUI namespace. | Actual real/effective UID/GID and `getgroups()` values; direct `setuid(0)` and configured sudo refusal as separate checks; real Aqua/launchd behavior and fd execution. Source credential structs do not supply these kernel observations. |
| Timeout/outcome | Runner distinguishes exited status from unavailable/signaled outcomes, caps output, and has TERM/KILL bounds. Controller waits for cleanup before publishing a strict outcome. Host checks exact frame/log bindings and only admits PASS/FAIL with cleanup confirmed. | F1 and F2 currently prevent accepting the full timeout/cleanup claim. Retain disconnect and no-frame/nonzero-exit tests through the entire host receipt consumer, not only frame parsers. |
| Recovery | `observe` compares immutable stored recipe with the exact requested identity and verifies protected outcome/log; it does not execute or recreate an interrupted job. Host derives the same VM and uses observation only; unknown or missing outcome remains unavailable. | Real SSH loss, controller/runner interruption and recovery after daemon restart, with retained VM/evidence and no replay. The CLI has its existing overall timeout; this review does not claim an unbounded public CLI solely because observation uses the caller context. |
| Historical compatibility | `Plan.Transport` uses `omitempty`; v1 shape remains readable. Receipt struct/signing format is unchanged. Public v1 execution/observation refuses the legacy route, while existing terminal receipts can still be read/replayed. Existing workflow construction delegates to the same encoded command list. | Run existing historic plan/receipt tests and byte vectors in the isolated exact-source suite. No native execution result or old byte-identity test is claimed by source inspection alone. |

## RULING-436 channel inventory remains a real-guest prerequisite

The README correctly distinguishes removal of a production caller from disabling
the old service. Custody qualification must actually enumerate and test:

- Filesystem tools, config, staging, log/outcome, home and ACL/write channels;
  ownership of a pathname alone is not an in-place-write refusal.
- TCP/SSH authentication and forwarding, local sockets and every reachable
  vsock CID/port; old RPC launch definitions must be absent/unloaded and stay
  absent after restart. Do not report root command execution unless it was
  actually observed; reachability alone suffices to refuse an asserted closure.
- IPC/shared memory, GUI/bootstrap namespaces, signal permissions and platform
  agents acting on the build identity's behalf.
- Environment, inherited process/file descriptors and guest/host shares;
  root control output must remain inaccessible to candidate writes.
- Detached descendants and respawn mechanisms, with an authoritative final
  no-build-process observation after cleanup.

The eight signed evidence-category fields can reference that complete analysis;
the field names are not a substitute for it. No source review, cross-build,
injected Go test or signed list of unexamined digests establishes the real guest
boundary. Existing forensic/unresponsive VMs remain outside this task. Native
custody and authentic native PASS stay unqualified until source blockers and
the required disposable-guest proofs are closed.
