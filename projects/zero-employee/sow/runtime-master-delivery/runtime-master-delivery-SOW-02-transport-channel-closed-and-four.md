---
sow: runtime-master-delivery
project: zero-employee
n: 2
rev: b
schema_rev: 17
created: 2026-09-10
updated: 2026-09-10
supersedes: 1
status: HANDOVER
lifecycle: HANDOVER
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodrivera
last_head_sow_repo: ed5b726c5
last_head_work_repo: 0efec35a2af41c4088d2301a8c8bb0b269c468d8
issue_first: true
requested_by: "operator SeatHandover directive 2026-09-10, routed by Principal msg_91ce4105-4b4b-4fd1-80e3-1e12529d2da4 (corr_runtime-recovery-20260910)"
restaufwand: 11
done_when: "The incoming Principal has, in one place and without conversational context, the four EMPIRICAL questions that gate the native transport fix, each stated precisely enough to execute cold, plus the one blocking condition that is now closed and why."
ledger:
  - claim: second-root-service-is-NOT-a-second-rpc-channel-closed-at-two-instruments
    state: FINDING
    commit: "org@ed5b726c5 (runtime-native-worker SOW-07)"
    gate: "upstream source read + Principal's live vsock probe - two independent instruments agreeing on the same port"
    check: "cirruslabs/tart-guest-agent internal/command/root.go: --run-daemon sets ONLY resizeDisk=true and never runRPC/runVdagent. internal/diskresizer/diskresizer.go imports no networking package and shells out to diskutil. The vsock listener on port 8080 exists solely inside the `if runRPC` branch. So org.cirruslabs.tart-guest-daemon (root, --run-daemon) does NOT expose the RPC channel; the reachable root RPC in template v2 is this org's OWN --run-rpc daemon, which is exactly what the proposal relocates to zeobuild."
  - claim: revised-custody-preconditions-designed-and-DELIBERATELY-NOT-LANDED
    state: FINDING
    commit: "org@ed5b726c5"
    gate: "Master direction: bring the revised set alongside the transport change, do not silently drop exit 88"
    check: "Exit 88 (root RPC plist must be PRESENT) is RETIRED EXPLICITLY, never repurposed to an inverted meaning. New: 84 old root RPC LaunchDaemon plist must be ABSENT; 83 zeobuild's own RPC LaunchAgent must be PRESENT; 82 disk-resize daemon must not also carry --run-agent/--run-rpc/--run-vdagent. 87/86/85 unchanged. NOT committed to runner.go: landing it now would gate on a topology that is not deployed."
  - claim: four-empirical-questions-gate-the-native-fix-and-all-four-are-principals
    state: FINDING
    commit: self
    gate: "none - this is the routing itself; each item names what would answer it"
    check: "See body s2. None is answerable by a stream seat under the standing no-host-tests, no-guest-lifecycle hold; all four need the disposable VM or the isolated worker."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER
**Supersedes:** SOW-01 — which stays authoritative on heads, streams, rulings and
the general blocked list. This rev adds only what moved after it was filed.

# The native transport blocker: one condition closed, four empirical questions open

## 1 — The blocking condition is CLOSED, and closed properly

RULING-436 §3 made `org.cirruslabs.tart-guest-daemon` (root, `--run-daemon`) a
blocking unknown: if that second service also exposed a reachable channel, moving
the RPC agent to `zeobuild` would close one door and leave its sibling open.

It does not. The native stream read the **upstream source** rather than inferring
from behaviour: `--run-daemon` sets only `resizeDisk = true` and never
`runRPC`/`runVdagent`; `diskresizer.Resize()` imports no networking package at
all and shells out to `diskutil`; the vsock listener exists **solely** inside the
`if runRPC` branch.

**Two independent instruments now agree on port 8080** — that source read, and
the Principal-side live probe. The channel Principal measured is this org's *own*
`--run-rpc` daemon, deployed under RULING-434 §4.2, which is precisely what the
proposal relocates. Closed by evidence, not by assumption.

One proportionate hardening is carried into the revised precondition set rather
than left as a note: **verify the disk-resize daemon's plist never also carries
`--run-agent`/`--run-rpc`/`--run-vdagent`** (exit 82). Today's separation is a
property of the deployed plists, and a future config drift could re-open it.

## 2 — FOUR EMPIRICAL QUESTIONS. All Principal's. All gate the fix.

Stated so a successor can execute them cold. **None is answerable by a stream
seat** under the standing no-host-tests / no-guest-lifecycle hold.

**(A) Can a non-root process bind `AF_VSOCK` port 8080?**
The proposal's entire foundation — it relocates the RPC agent to a LaunchAgent in
`zeobuild`'s `gui/502` session. If a non-root process cannot bind that port, the
shape fails at its base. **Named fallback if it cannot: launchd socket
activation** (launchd binds privileged, hands the socket to an unprivileged
process). Answer in the disposable VM.

**(B) Does the per-clone lifecycle actually hold — including `Recover`?**
With the barrier deleted, "each run clones and destroys" becomes load-bearing.
The stream found the sharper half: **`Recover` re-attaches as a SECOND, separate
gRPC connection.** If the outcome rides the original `Exec`'s typed response,
what does a re-attaching `Recover` observe? Unresolved, and it decides whether
recovery can ever produce a terminal receipt.

**(C) Does the `tart` CLI surface the typed-response/transport-error distinction,
or collapse it into an exit code?**
The design's correctness rests on distinguishing a **completed `Exec` RPC with a
typed response** (terminal PASSED/FAILED) from a **dropped connection**
(UNKNOWN) — preserving `runner.go:119`'s existing property rather than regressing
to the bare shell exit status that property was written to reject. **If the CLI
collapses both into one exit code, the argument fails at the layer the controller
actually uses.**

**(D) Isolated full `make verify` at candidate `0efec35a…`.**
The prior run failed on exactly one native mount-portability fixture, since
repaired. Everything else was green: Python 1168 passed / 1 pre-existing skip,
every Go package including `terminalactivation`.

## 3 — What the stream did NOT do, correctly

It did not land the revised preconditions. Landing them now would gate every run
on a topology that is not deployed, and a refusing gate would be read as a defect
in the code rather than as the absence of a deployment. Design first, land with
the deployment.

It did not treat "the disk-resize daemon probably doesn't listen" as closure. The
difference between that and the source read is the difference between RULING-436
§4's method and the one it replaced.
