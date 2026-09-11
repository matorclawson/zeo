---
sow: runtime-native-worker
n: 7
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: ESCALATION
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-native-worker-SOW-06-adapter-and-ruling436-transport-proposal.md
restaufwand: 13
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 directive: enumerate the second service (blocking), bring the revised custody precondition set, state the gRPC typed-response distinction explicitly, and relay Principal's two empirical preconditions"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: ac7cc4720bcac3ef5aed27e6b44ff1c0a9483805
last_head_work_repo: 0efec35a2af41c4088d2301a8c8bb0b269c468d8
issue_first: true
done_when: "Master rules on the s2 revised precondition set (accept/amend/reject) AND Principal answers the two s3 empirical preconditions (non-root AF_VSOCK bind; per-clone lifecycle) - grep ruling/ for a citing RULING, or a coordinator message relaying Principal's answer, is the stopping predicate"
ledger:
  - claim: second-service-enumerated-and-closed-by-upstream-source-not-inference
    state: FINDING
    commit: none
    check: "Fetched https://raw.githubusercontent.com/cirruslabs/tart-guest-agent/main/internal/command/root.go and internal/diskresizer/diskresizer.go directly (public upstream source, the SAME pinned cb39b12-family binary this org already runs - not a different or hypothetical version). Verbatim dispatch: 'if runDaemon { resizeDisk = true }' and, separately, 'if runAgent { runVdagent = true; runRPC = true }' - --run-daemon (org.cirruslabs.tart-guest-daemon) is IDENTICAL to --resize-disk and NEVER sets runRPC, runVdagent, or opens any listener; diskresizer.go's own Resize() imports no net/rpc/grpc/vsock package at all and only shells out to `diskutil list/repairDisk/apfs resizeContainer`. The vsock listener on port 8080 (matching Principal's own live probe exactly) is created ONLY inside the `if runRPC` branch, reachable only via --run-agent or a standalone --run-rpc. This channel is CLOSED, not merely improved: there is no listener for a candidate process to reach, under any flag combination the upstream source supports"
    gate: "none — upstream source citation is the check; two independent instruments agree exactly on the vsock port number (this seat's source read: 8080; Principal's live guest probe: 8080)"
  - claim: revised-custody-precondition-set-designed-not-yet-landed
    state: DRAFT
    commit: none
    check: "none — a proposed shell fragment and exit-code table, presented in this SOW's body s2, deliberately NOT committed to internal/nativeci/runner.go this round. Landing it now would check for a topology (build-user-owned RPC LaunchAgent, retired root RPC LaunchDaemon) that does not exist in production yet, ahead of Principal's own s3 empirical confirmation and the actual redeployment - exactly the sequencing error RULING-433/434 already paid for once (a ruling and a persisted fact treated as identical). The CURRENTLY COMMITTED guestCustodyPreconditions (exit 88/87/86/85, matching the CURRENT still-in-effect topology) is unchanged and correct for what is actually deployed today"
  - claim: grpc-typed-response-vs-transport-error-distinction-stated
    state: FINDING
    commit: none
    check: "none — a design statement, body s4, binding on the eventual executeTart rewrite: a completed gRPC Exec RPC returns a typed response carrying the candidate's real exit code (terminal - PASSED or FAILED); a dropped connection, timeout, or transport-layer failure returns a distinguishable transport error (UNKNOWN, exactly as runner.go's existing outer-shell-exit-status refusal already treats indistinguishable failures today). This preserves runner.go:119's own property under the new design rather than regressing to the shape it was written to reject - stated explicitly per Master's instruction, not left implicit"
---

# SOW-07 — The second service is closed by upstream source; revised preconditions designed, not landed; two empirical questions relayed to Principal

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** RULING-REQUESTED (lifecycle: ESCALATION)

**Supersedes** SOW-06 in this same chain (append-only). Binds `operator-runtime-restoration`. No transport code was written this round - the BLOCKING condition is resolved by evidence, not by code, and the revised preconditions are a reviewable draft, not a commit.

## 1 — BLOCKING condition resolved: `org.cirruslabs.tart-guest-daemon` exposes no channel

Fetched the actual upstream source for the pinned `tart-guest-agent` family
directly - `internal/command/root.go` and `internal/diskresizer/diskresizer.go`
at `github.com/cirruslabs/tart-guest-agent` - rather than inferring from the
README or from RULING-434's own forensic naming alone.

**The dispatch, quoted from the fetched source:**
```go
if runDaemon {
    resizeDisk = true
}
if runAgent {
    runVdagent = true
    runRPC = true
}
...
if runRPC {
    group.Go(func() error {
        for {
            if err := runRPCOnce(ctx); err != nil { ... }
```

`--run-daemon` (`org.cirruslabs.tart-guest-daemon`, root) is **identical to
`--resize-disk` alone** and never sets `runRPC` or `runVdagent` under any
flag combination the upstream source supports. `diskresizer.go`'s own
`Resize()` imports no networking package at all - `bytes`, `errors`, `fmt`,
`os/exec`, `runtime`, `strings`, plus plist parsing - and only shells out to
`diskutil list -plist physical`, `diskutil repairDisk`, `diskutil apfs
resizeContainer`. **There is no listener, no socket, no RPC surface for
`--run-daemon` to expose, under any configuration.** The vsock listener on
port 8080 - the exact port Principal's own live probe found reachable at CID
0/2/3 - is created only inside the `if runRPC` branch, which only `--run-agent`
or a standalone `--run-rpc` ever sets.

**Verdict: CLOSED, not merely unverified-but-assumed-safe.** Two independent
instruments agree exactly (this seat's source read names port 8080; Principal's
live guest probe measured port 8080), which is the corroboration RULING-429's
own two-instrument discipline asks for. The disk-resize daemon may keep running
as root exactly as provisioned; it is not part of the transport problem
RULING-436 raised, and the §3 proposal's redeployment of the RPC agent under
`zeobuild` does not need to touch it.

**One safety net still worth naming, not yet built:** nothing prevents a
*future* misconfiguration where `--run-daemon` is passed ALONGSIDE
`--run-agent`/`--run-rpc` in the same launchd job (the flags are independent,
not mutually exclusive at the argument-parsing level). Proposed for the
revised precondition set below: grep the disk-resize LaunchDaemon's own
plist text for the literal strings `--run-agent`/`--run-rpc`/`--run-vdagent`
and refuse if any appear - a cheap, real, additional guard against exactly
this drift, not required by today's evidence but proportionate to add given
how this whole ruling chain started (a reasonable-looking configuration change
made without enumerating what it touched).

## 2 — Revised custody precondition set (DESIGNED, deliberately NOT landed this round)

Presented as a complete, ready-to-review shell fragment and exit-code table.
**Not committed to `internal/nativeci/runner.go`.** Landing it now would check
for a topology (a build-user-owned RPC LaunchAgent; a retired root RPC
LaunchDaemon) that is not what is actually deployed today, ahead of §3's own
empirical confirmation from Principal and the real redeployment - exactly the
sequencing error this chain has already paid for once (RULING-433 approving
an identity that RULING-434 then found didn't have a GUI domain; RULING-434's
own fix that RULING-436 then found opened a transport). The CURRENTLY
COMMITTED `guestCustodyPreconditions` (exit 88/87/86/85) stays exactly as
committed, because it correctly describes what is deployed RIGHT NOW.

**Retired explicitly, not silently repurposed:** exit 88 ("root RPC
LaunchDaemon plist must be PRESENT") is RETIRED under the proposed topology,
not reused for an inverted check under the same number - reusing 88 for the
opposite meaning is exactly the kind of silent renumbering that makes a log
line lie to whoever reads it later without also reading the code that emitted
it. Two NEW codes replace it.

| Exit | Fact | Direction |
|---|---|---|
| 84 (NEW) | The OLD root RPC LaunchDaemon plist (`/Library/LaunchDaemons/org.zeroemployee.zeo-native-rpc-v1.plist`) | must be ABSENT (inverted from retired 88) |
| 83 (NEW) | `zeobuild`'s own LaunchAgent plist for the RPC-capable agent (`$GuestBuildHome/Library/LaunchAgents/org.cirruslabs.tart-guest-agent.plist`, path pending Principal's actual provisioning convention) | must be PRESENT |
| 87 (UNCHANGED) | Legacy admin user-agent's disabled-marker | must be PRESENT |
| 86 (UNCHANGED) | Legacy admin user-agent's own plist | must be ABSENT |
| 85 (UNCHANGED) | `admin`'s passwordless-sudo grant | must be ABSENT |
| 82 (NEW, proportionate hardening from s1) | The disk-resize LaunchDaemon's own plist text | must NOT contain `--run-agent`, `--run-rpc`, or `--run-vdagent` |

All paths remain overridable via `ZEO_`-prefixed env vars for testing only,
exactly as the currently-committed version already does; production will set
none of them.

```sh
set -eu
old_root_rpc_plist="${ZEO_OLD_ROOT_RPC_PLIST:-/Library/LaunchDaemons/org.zeroemployee.zeo-native-rpc-v1.plist}"
build_agent_plist="${ZEO_BUILD_AGENT_PLIST:-$GUEST_BUILD_HOME/Library/LaunchAgents/org.cirruslabs.tart-guest-agent.plist}"
legacy_agent_disabled_marker="${ZEO_LEGACY_AGENT_DISABLED_MARKER:-/Library/LaunchAgents/org.cirruslabs.tart-guest-agent.plist.disabled-zeo-v1}"
legacy_agent_plist="${ZEO_LEGACY_AGENT_PLIST:-/Library/LaunchAgents/org.cirruslabs.tart-guest-agent.plist}"
admin_sudoers_file="${ZEO_ADMIN_SUDOERS_FILE:-/etc/sudoers.d/admin-nopasswd}"
disk_resize_plist="${ZEO_DISK_RESIZE_PLIST:-/Library/LaunchDaemons/org.cirruslabs.tart-guest-daemon.plist}"
test ! -f "$old_root_rpc_plist" || exit 84
test -f "$build_agent_plist" || exit 83
test -f "$legacy_agent_disabled_marker" || exit 87
test ! -f "$legacy_agent_plist" || exit 86
test ! -f "$admin_sudoers_file" || exit 85
if [ -f "$disk_resize_plist" ]; then
  case "$(cat "$disk_resize_plist")" in
    *--run-agent*|*--run-rpc*|*--run-vdagent*) exit 82 ;;
  esac
fi
```

Note `legacy_agent_plist` and `build_agent_plist` now name the SAME plist
FILENAME (`org.cirruslabs.tart-guest-agent.plist`) at two DIFFERENT paths -
one under `/Library/LaunchAgents` (the old, admin-scoped, must-be-absent
location) and one under `zeobuild`'s own per-user LaunchAgents directory (the
new, must-be-present location). This is deliberate and matches how per-user
vs. global LaunchAgents are actually distinguished on macOS (by directory,
not by filename), but it is exactly the kind of same-name-different-path
detail RULING-436's own method (enumerate channels, not properties) says
must be stated rather than assumed obvious - stated here.

## 3 — Two empirical preconditions relayed to Principal, named as preconditions of the design, not assumed

**Precondition A (§5 of Master's message): can a non-root process bind
`AF_VSOCK` port 8080 on this guest's macOS version at all?** The entire
proposal in SOW-06 rests on `zeobuild`'s LaunchAgent being ABLE to open the
same listener the root LaunchDaemon currently does. This stream has not
verified and cannot verify this without guest access - named as a
precondition of the design, not a detail, exactly as instructed. If the
platform requires elevated privilege to bind that specific port or socket
family, the proposal fails at its foundation and a different shape is owed
(a candidate line worth naming now rather than after: `launchd`'s own
socket-activation mechanism, where the PRIVILEGED launchd hands an
ALREADY-BOUND socket fd to an unprivileged job, is the standard macOS answer
to "an unprivileged process needs a low-numbered or otherwise-restricted
listening socket" - untested, offered only as a fallback shape if the direct
bind fails, not proposed as a decision).

**Precondition B: does the per-run clone lifecycle actually hold?** The
barrier's removal (SOW-06 §3) is sound only if each request's guest is a
FRESH clone that is fully destroyed (or at minimum, fully process-reaped) at
the end of that request's lifecycle, so a backgrounded process from run N
cannot survive to interfere with run N+1's own exec response. This stream's
own code already clones a fresh, uniquely-named VM per request
(`vmName(r)`, `internal/nativeci/runner.go`) and only ever deletes it via
`Retire`/`ForceRetire` - meaning a VM the daemon has not yet retired
(pending the 24-hour retirement window in `runNativeCI`, or an UNKNOWN
request awaiting recovery) COULD in principle still be running with a
detached candidate process alive inside it, and `Recover`
(`internal/nativeci/recovery.go`) currently re-attaches to that SAME VM by
its deterministic name to observe a delayed outcome. Under the proposed
one-call-synchronous design, `Recover`'s own re-attachment would need its
own equivalent reasoning: a SECOND `tart exec` call made during recovery is
a SEPARATE gRPC connection from the original, so it is subject to the exact
same "a candidate's rogue connection cannot inject into another connection's
response" property - but this stream states that reasoning here for Master
and Principal to check rather than asserting it silently, since recovery is
precisely the path most likely to be overlooked when a single-call design is
verified only against the *happy* path.

## 4 — The gRPC typed-response vs. transport-error distinction, stated explicitly

Per instruction: a completed `Exec` RPC returns a **typed response** carrying
the candidate's real exit code - this is what makes a terminal (PASSED/FAILED)
receipt legitimate under the proposed design. A **dropped connection, a
timeout, or any transport-layer failure** is distinguishable from that typed
response at the RPC layer, and must produce **UNKNOWN**, never a terminal
verdict - this is the exact property `internal/nativeci/runner.go`'s existing
comment already states for the CURRENT design ("a transport failure ... cannot
distinguish a remote failure from a broken connection ... only that typed
frame ... ever produces a terminal receipt") and the proposed redesign
preserves it, rather than regressing to trusting a bare shell exit status,
which was the original, already-rejected shape. **Not yet verified by this
stream:** whether the `tart` CLI itself (the subprocess this stream's Go code
actually invokes, one layer above the raw gRPC client) exposes this
distinction in ITS OWN exit code / stderr shape, or collapses both cases to
"non-zero exit." This is a THIRD empirical question for Principal, alongside
A and B above, and this stream names it rather than assuming the CLI's
existing behavior already provides the needed distinction.

## 5 — Boundary honored this round

No `go test`. No host mutation. No guest lifecycle command. No file under
`internal/delivery/**` touched. No dependency fork or reconfiguration
attempted (and per Master's own §1 ruling, redeploying the unmodified,
upstream-recommended `--run-rpc`-as-agent configuration needs none). No
change landed to `internal/nativeci/runner.go` this round - the second-service
research was entirely external reads (public upstream source), never a guest
command.

## 6 — restaufwand (superseding SOW-06 §7, delta only)

Item 3 (second-daemon enumeration) is CLOSED by s1 above. Item "empirical
vsock-bind and per-clone-lifecycle questions" is now THREE named preconditions
(s3) rather than two, with the `tart` CLI exit-code question added. Added:

19. **Land the revised precondition set (s2) atomically with the actual
    transport redeployment**, once Principal confirms preconditions A/B/C -
    never before, per this SOW's own stated sequencing reasoning.
20. **Recover's own re-attachment under the one-call design** (s3,
    Precondition B's own sub-point) needs the same scrutiny as the primary
    Run path before either is built, not after.
21. A fallback shape (launchd socket-activation, handing zeobuild's LaunchAgent
    an already-bound fd) named in s3 as a candidate answer IF Precondition A
    fails outright - not proposed as a decision, named so it is not
    rediscovered from scratch if needed.
