# Restricted execution and provider observation

The coordinator now schedules injection, result polling, late-result polling,
Codex terminal observation and context observation outside its transaction mutex.
A call retains a slot until it returns, even after its cancellation deadline.
Limits are four calls per endpoint and 256 in total. Timed-out calls do not prove
stopped execution. An unresolved dispatch after restart is held and not injected
again. Results arriving after command expiry can add injection/late evidence;
they cannot turn expiry into task completion. The synthetic noncooperative-driver
fixture verifies that another project completes and inspection returns while the
stalled call remains outstanding. Source `13d8b93` passed race-enabled focused
Claude/Codex/controller/Architect/console regression tests in the dedicated guest.

`internal/boundedtool` implements a deliberately narrower supported tool path:
Linux arm64/amd64 native executable, pinned helper and tool descriptors, and one
process with threads. The helper installs a TSYNC seccomp filter before exec. It
rejects other syscall ABIs, process-creating clone/fork/vfork, clone3 (ENOSYS),
namespaces, ptrace, cross-process memory writing, pidfd access/signalling and
io_uring setup. Runtime thread signals are restricted to its own thread group.
Tools needing subprocesses must refuse this path; native Claude Bash has not been
integrated and remains unsupported for verified stop.

This is process containment, **not** a general sandbox. Kernel documentation
explicitly distinguishes seccomp filtering from complete sandboxing:
https://docs.kernel.org/userspace-api/seccomp_filter.html . Execution must also
have an independently admitted filesystem, credential, network and resource
boundary. Acceptance composes this runner with the private unprivileged,
network-disabled, resource-limited development container. No production authority
or live provider capability is granted by these test fixtures.

The runner creates an exclusive durable execution directory before starting,
binds command/endpoint/binding/epoch/incarnation, and records resource references.
A pidfd is acquired before any wait/reap, avoiding PID reuse. Cancellation writes
intent before signalling the owned handle, allows a bounded graceful interval,
then requests SIGKILL and waits at most one second for actual exit. Unkillable
processes retain STOP_REQUESTED/stop-unverified, and their handle remains owned.
Only a successful containment handshake plus actual wait evidence records
STOP_VERIFIED. Even successful tool exit leaves external outcomes UNKNOWN.

Reopening reads evidence but never reconstructs signal authority from a PID.
Recovery checks exact fences and durable stop proof, grants no work continuation,
and cannot reuse an execution ID. This stages a supported synthetic-provider
integration without pretending legacy native model tools have acquired these
mechanical constraints. macOS requires a separately qualified containment path;
its helper returns `tool.containment_unsupported`.

## Native-provider continuation, September 17

Claude/Codex start and close now reserve an endpoint transition without holding
the driver-wide map lock across process/transport I/O. A second endpoint cannot
claim the same native conversation. Identical live starts are idempotent only for
the same organization/project/seat/runtime/worktree/provider/model/binding/run
fence. Overlap refuses immediately; it does not queue a second provider.

Codex registers process custody immediately after spawn, before initialize/resume.
Failed initialization retains that record. Both drivers mark stop intent and keep
sessions through timeout. Only observed provider exit lets close remove them.
Another seat remains accessible while one transition waits. Native custody is
observable without provider calls, and is joined to the canonical controller-run
incarnation; a successor claim makes stale custody unverified.

Coordinator startup errors and shutdown no longer unconditionally release run
claims. Known pre-spawn failure can release an unowned run; unknown outcomes
cannot. `ClaimEndpointRunForStart` refuses an unresolved predecessor claim before
any provider start. The lower-level legacy supersession primitive remains for
its existing explicit callers/tests, but the production provider-start path uses
the guarded operation. No authority record is fabricated or cleared for appearance.

Tests use the production stdio driver with synthetic app-server subprocesses,
not provider accounts. A blocked initialize does not prevent another project's
accepted receipt or organization observation. After cancellation/observed provider
exit and explicit reconciliation, exactly one replacement launches; both seats
answer new commands. Synthetic no-exit fixtures prove stop timeout retains custody
for Claude and Codex. This is not proof of native child-tool containment.

### Isolation plan recorded before the boot increment

At the native-driver increment, `Coordinator.Run` invoked serial restore before
API Listen. The boot increment below implements independent restoration and a
private-socket test. Shared supervision still retains synchronous stop paths.
This earlier plan remains as the acceptance checklist; it is not a claim that
every item is now qualified:

1. Initialize durable stores/fence and expose a read-only recovery API before any
   provider restoration; admission/effect APIs must refuse until their own scope
   is ready, without hiding unrelated readable scopes.
2. Schedule bounded, independently owned per-endpoint restoration operations;
   keep durable run/start intent and capacity slots until actual return, including
   ignored cancellation. A late startup must reconcile exact incarnation before
   installation. Do not detach untracked goroutines or retry ambiguous starts.
3. Let ready endpoints tick independently. Pending startup must not be interpreted
   as nondelivery or turn an already-dispatched command into fresh work. Preserve
   expiry, late results and external uncertainty through restart.
4. Connect a reviewed model-independent stop/reconcile adapter to predecessor-run
   custody. A new daemon ID or expired command cannot authorize releasing it.
   Process exit proves only provider exit; native tools require independent proof.
5. Inject blocked initialization, failed stop and API reconnect through a full
   isolated Coordinator boot, verifying real socket inspection and another
   project's accepted fresh responses. Then qualify actual supported provider
   versions and the admitted native macOS venue separately.

This stage requires source/test work and independent review, not permission to
restart the live runtime. No live recovery or binding migration has occurred.

## Isolated restoration increment (17 September)

Coordinator boot now opens the private API before launching restoration, with one
startup slot per recorded endpoint (maximum 256) and a 30-second cancellation
budget. Capacity refusal leaves inspection available. A startup ignoring
cancellation retains its pending slot and custody; it is not retried. A successful
provider retains the runtime lifetime context, not an expiring startup context.
Runtime API readiness is labelled separately from pending provider restorations.
Per-seat observation includes startup pending state. Lifecycle dispatch waits for
that seat; expiry remains expiry, never completion or execution termination.
The startup limit is not an OS resource limit or a bound on a blocked kernel call.

Native stop now uses the owned `os.Process` handle instead of numeric process-group
signals. This deliberately narrows the previous best-effort group signal: native
Bash children and other group members may remain alive, and their stop is unknown.
A fixture verifies provider exit while another group member remains alive. Only
the separate Linux bounded-tool runner supplies its restricted execution-stop
claim. No broker integration, descendant containment or native macOS acceptance
is implied by native provider custody or cross-compilation.

Recovery preserves canonical work packets, active attempts, checkpoints and
historical relay heartbeats. It does not create a fresh heartbeat or mark work
complete. Unfinished handover injections remain recorded through expiry; no
HANDOVER_READY receipt is fabricated. Existing automatic continuation refusal
pending mechanically verified durable commission authority remains enforced.

Remaining boundaries: store/filesystem reads before API boot are not made
cancellable; shared supervisor rotation/capacity operations can still block
supervisor progress; process shutdown is not organization-wide bounded; full
native tool containment and an admitted macOS execution venue remain outstanding.
