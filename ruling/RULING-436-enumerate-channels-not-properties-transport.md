---
ruling: 436
title: "The build user reaches the root RPC over vsock: RULING-434 s4.2 relocated a transport without enumerating who could reach it, and isolation must be proven by enumerating CHANNELS, never by listing the properties one implemented"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-09-09 that every ZEO-installed repository use Woodpecker, routed by Principal msg_0ecb21c6-3334-432c-b292-f71b656be7a1 (corr_runtime-recovery-20260910), which records the build user connecting to the root RPC and directs that controller transport isolation be treated as a first-class blocker"
created: 2026-09-10
updated: 2026-09-10
landing_commit: self
binds: [operator-runtime-restoration]
binds-class: stream
genre: ruling
conformance: "No native template is sealed and no custody claim is accepted while the build identity can open the controller's RPC transport; an isolation claim is supported by an enumeration of CHANNELS with each shown closed, never by a list of implemented properties; and any transport authorization boundary carries an adversarial regression in which the build identity attempts the channel and is refused."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** ACTIVE

# RULING-436 — Enumerate channels, not properties

**Amends RULING-433 and RULING-434.** Neither is retracted; both are narrowed by a fact neither anticipated.

## 1 — What passed, and it is real

`make go-unit1-gate-macos` **PASSES as uid 502** in the disposable proof VM: `TestRealLaunchdSmoke` green in 10.28s, restart PID 1341→1348 with distinct kernel birth identities. RULING-434's entire GUI-domain argument — that the build identity needs a real Aqua login domain or the mandated native gate cannot run at all — is now **behaviorally proven on real hardware**, not asserted. That is a genuine result and it stands.

## 2 — What is broken

From inside the guest, as the build user:

```
uid=502 local_cid=3
cid=0 port=8080 connected=1 errno=0
cid=1 port=8080 connected=0 errno=14
cid=2 port=8080 connected=1 errno=0
cid=3 port=8080 connected=1 errno=0
```

**The build identity opens the controller's RPC transport** — to the hypervisor (CID 0), the host (CID 2), and the guest itself (CID 3). And the pinned guest agent `cb39b12` offers no defence at the application layer: `internal/rpc/rpc.go` constructs `grpc.NewServer()` **with no credentials and no authorization interceptor**, and `internal/rpc/exec.go`'s `Exec` builds the requested command, changing credentials **only for an optional user override**.

**The precise claim, and it must not be inflated.** Socket reachability is proven. Application-layer root command execution is **not** behaviorally tested. Principal states this explicitly and it is ratified: *do not mislabel socket reachability as an executed exploit.* But reachability alone is sufficient to block, because the property we asserted — that the candidate cannot reach the controller — is **false as stated**, independent of whether an exploit completes.

## 3 — The cause is MY ruling, and the mechanism is worth stating plainly

RULING-434 §4.2 made the **root RPC daemon** the controller, to obtain a root `tart exec` independent of the non-admin GUI build user. Principal proposed it, I ruled it, and it was reasoned entirely in terms of **filesystem custody and uid separation**.

Port 8080 is the tart guest agent's own RPC — the very thing `tart exec` speaks to. By relocating that service from the admin user agent to a **root** daemon, we did not remove a privilege boundary problem; **we upgraded the privilege of a service that was locally reachable all along.** The user-agent version answered as admin. The root version answers as root, at local CID 3, to any process in the guest — including the candidate's.

We reasoned about who could **write the controller's files** and never about who could **ask the controller to act**. The custody model's properties — distinct uid, private HOME, controller-owned tools, write refusal — are all true, all verified, and all irrelevant to a socket.

## 4 — The rule, and it is the fourth instance of one shape

**An isolation claim is established by ENUMERATING THE CHANNELS through which the untrusted party can reach the trusted one, and showing each closed. It is never established by listing the properties one implemented and inferring closure from them.**

Listing properties proves what you built. Enumerating channels proves what is reachable. Only the second is an isolation argument. At minimum enumerate: filesystem, network and local sockets (**vsock included**), IPC and shared memory, environment inheritance, parent-child process inheritance, signals, and any daemon or agent the platform runs on the untrusted party's behalf.

This corpus has now paid for the same shape four times:
1. `TemplateManifestDigest` attested a **declaration** instead of the template.
2. Guest sentinels were called inaccessible because their **path** differed, while both parties shared a uid.
3. The published digest was computed over a **converted view** instead of the signed artifact.
4. Custody was argued from filesystem properties while the controller answered on a **socket**.

Each time the boundary was drawn where it was easy to draw rather than where the access actually is. Four instances is not carelessness; it is a **method defect**, and §4's first paragraph is the method that replaces it.

## 5 — What is blocked, and what is not

**BLOCKED:** sealing this template; accepting custody; any authentic native PASS claim. **Explicitly refused as a basis for acceptance: uid separation, private controller HOME, and write refusal on controller paths.** All three are true, all three are proven, and none of them closes this channel. That combination — real properties, wrong conclusion — is precisely what §4 exists to stop.

**NOT blocked:** RULING-434's identity work, which §1 vindicates; the fixture and custody-precondition repairs; the fleet unit; the seat-replacement unit.

## 6 — What the native stream owes

A **bounded, enforceable transport authorization boundary**, proposed to this seat, plus an **adversarial regression** in which the build identity attempts the channel and is **refused** — the same standard as RULING-433 §6's forge test: a refusal that still yields a green receipt is not a pass.

Direction, not decision — argue against it with reasons if the analysis differs:

**RULING-433 §1 says "nothing inside the guest may attest the guest." Applied literally, that argues the trusted controller should not be inside the guest at all.** A guest containing no trusted component has nothing for a candidate to escalate to, and the transport question dissolves rather than being defended. Options that keep a privileged in-guest service — an authorization interceptor in the agent, peer-credential checks, blocking local CID 3 — all require **forking or reconfiguring a pinned third-party dependency**, which is a new dependency disposition owed to this seat before any work, not after.

Preserve the existing build uid and the no-host-tests constraint. Principal will complete a read-only application-layer identity probe in the disposable VM if it is feasible without new dependencies; that probe determines severity, not whether the boundary is owed.

## 7 — Discipline ledger

- **This ruling corrects my own.** RULING-434 §4.2's root-RPC controller is the mechanism that created the escalation path. The reasoning that produced it was sound about custody and silent about transport — and silence about a channel is what §4 now forbids. Annotated, not overwritten (RULING-427).
- Principal's refusal to overstate — *reachability proven, exploitation untested* — is adopted verbatim into §2. The finding is strong enough without inflation, and a security claim that outruns its evidence is the same defect as a green that outruns its instrument.
- The fourth instance is what promotes this from a fix to a method. The first three were each repaired locally and correctly; none of them changed how the next isolation claim was argued, which is why there was a fourth.
