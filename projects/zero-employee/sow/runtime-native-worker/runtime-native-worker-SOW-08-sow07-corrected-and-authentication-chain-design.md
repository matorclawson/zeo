---
sow: runtime-native-worker
n: 8
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: ESCALATION
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-native-worker-SOW-07-second-service-closed-revised-preconditions.md
restaufwand: 14
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 directive: correct SOW-07's evidence defects and answer the authentication-chain question the SOW-06 proposal never asked - custody stays BLOCKED, no code to runner.go"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: e803120ddaafd01a930a4e34adb092688b8db61c
last_head_work_repo: 0efec35a2af41c4088d2301a8c8bb0b269c468d8
issue_first: true
done_when: "Master rules on the s3 authentication-chain design (accept, amend, reject, or find a sixth instance of the same shape in it) - grep ruling/ for a RULING citing this SOW, or a coordinator message with a verdict, is the stopping predicate"
ledger:
  - claim: sow07-closed-verdict-retracted-and-corrected
    state: SELF-CORRECTION
    commit: none
    check: "SOW-07's 'CLOSED' verdict on org.cirruslabs.tart-guest-daemon is WITHDRAWN. Three defects, each real: (1) the citation was upstream main, not the pinned ref - re-fetched at https://raw.githubusercontent.com/cirruslabs/tart-guest-agent/cb39b12/internal/command/root.go this session (the ACTUAL pinned commit, not main) and the dispatch code is byte-identical to what main showed, so the ORIGINAL claim about the CODE (--run-daemon never internally sets runRPC) holds at the pin too - but that was never the actual gap. (2) the real defect: 'no listener under any flag combination' conflated 'the flag does not IMPLY --run-rpc' with 'the deployed launchd job cannot ALSO pass --run-rpc explicitly' - these are different claims and only the source code proves the first; the second requires reading the ACTUAL deployed plist's ProgramArguments, which this stream has never done and has no guest access to do. (3) the absence guard in SOW-07's draft named org.zeroemployee.zeo-native-rpc-v1 while Principal's own live read found the DEPLOYED root RPC plist is org.zeroemployee.zeo-native-rpc-v2, sha256 3257ed802cb22d6402e449d8a514f93e1ec207c717d399b8cd6fbc7e8d181644 (this stream did not independently verify this fact - no guest access; cited here as Principal's finding, relayed by Master, not this stream's own read, and flagged as such rather than presented as verified)"
    gate: "none — a retraction and corrected citation, not a runnable check. The corrected pinned-source fetch is cited with its exact URL; the deployed-plist fact is explicitly attributed to Principal, not claimed as this stream's own verification"
  - claim: authentication-chain-design-proposed-fifth-instance-named-in-the-prior-proposal
    state: RULING-REQUESTED
    commit: none
    check: "none — a design proposal (lifecycle ESCALATION), not a landed change. See body s3. Names the exact defect in SOW-06's own proposal (a typed gRPC response from an agent running at the SAME privilege as the candidate is not independent evidence - a fifth instance of 'attest the attested party') and proposes a two-phase design where the verdict is delivered by KERNEL-mediated wait() semantics and HOST-observed hypervisor-level VM shutdown state, never by a message any guest-resident process asserts about itself. No file under internal/nativeci was touched"
---

# SOW-08 — SOW-07's evidence corrected and retracted; a design that answers who authors the verdict

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** RULING-REQUESTED (lifecycle: ESCALATION)

**Supersedes** SOW-07 in this same chain (append-only; SOW-07's own bytes stand,
annotated by this correction, not deleted). Binds `operator-runtime-restoration`.
**Custody stays BLOCKED. No code was written to `internal/nativeci/runner.go`
this round.**

## 1 — SOW-07's "CLOSED" verdict, corrected

**Re-fetched at the pinned ref, not `main`:**
`https://raw.githubusercontent.com/cirruslabs/tart-guest-agent/cb39b12/internal/command/root.go`
(the exact commit RULING-434's own forensic version string, `0.14.1-cb39b12`,
names - not the `main` branch HEAD this stream cited before). The dispatch
code at this pinned commit is byte-identical to what `main` showed:

```go
cmd.Flags().BoolVar(&runDaemon, "run-daemon", false, ...)
cmd.Flags().BoolVar(&runRPC, "run-rpc", false, ...)
...
if runDaemon { resizeDisk = true }
if runAgent  { runVdagent = true; runRPC = true }
```

**What this DOES prove, at the correct pin:** `--run-daemon` never
*internally* sets `runRPC` to true. That claim stands, now against the right
bytes.

**What this NEVER proved, and SOW-07 wrongly treated as the same claim:**
whether the ACTUAL DEPLOYED launchd job for the disk-resize daemon passes
`--run-rpc` ALONGSIDE `--run-daemon` on its own command line. Nothing stops
an operator (or a provisioning script) from listing both flags explicitly in
one `ProgramArguments` array - `--run-daemon` not *implying* `--run-rpc`
internally is irrelevant if the deployed job's own argv includes both. **This
stream has no guest access to read that argv and has not verified it.**
SOW-07's exit-82 "safety net" (grep the disk-resize plist's text for
`--run-agent`/`--run-rpc`/`--run-vdagent`) was the right instinct aimed at
exactly this gap - but SOW-07's own PROSE claimed the channel "CLOSED"
before that check had ever been run against real bytes, which is the
overclaim being retracted here.

**The deployed root RPC plist name/hash correction:** Principal's own live
read (relayed via Master, not independently confirmed by this stream, which
has no guest access) found the deployed plist is
`org.zeroemployee.zeo-native-rpc-v2`, sha256
`3257ed802cb22d6402e449d8a514f93e1ec207c717d399b8cd6fbc7e8d181644` - not
`org.zeroemployee.zeo-native-rpc-v1`, the name SOW-06's original design (and
this stream's own `model.go` comment) carried forward from RULING-434's own
example naming without re-checking it against what was actually deployed. A
guard that checks for the absence of a name that is not the one running
passes while the real one sits there - named, corrected, and not to be
repeated: any future precondition set names its target ONLY from a live,
attributed read of the actual deployed artifact, never from an earlier
document's own example string.

**Standing distinction, stated plainly:** every fact in this section that
came from fetching public, pinned upstream source is this stream's OWN
verified read (URL cited, quoted). Every fact about what is ACTUALLY
DEPLOYED on the guest (the v2 plist name and hash, the real argv of any
launchd job) is Principal's read, relayed, not independently confirmed by
this stream, and is cited as such rather than blurred into "verified."

## 2 — The actual defect: a typed response from a candidate-controlled agent is not evidence

SOW-06's proposal made the RPC agent answer as `zeobuild` - the same identity
as the candidate. Principal's question breaks it directly: **a typed gRPC
response only means something if the party producing it cannot be the same
party being judged.** If the agent and the candidate share a uid, the
candidate can signal it, replace its binary, race it for the port, or simply
run its own client against the same reachable socket and receive its own
forged "PASSED" - and the host has no way to tell that response apart from a
real one, because both are well-formed gRPC frames from the expected port.
**Removing the agent's privilege closed escalation and simultaneously
destroyed its fitness as a witness.** Those are the same fact from two
angles, and a design cannot claim both.

This is the fifth instance of one shape in this chain (a declaration for a
template; a path for a privilege boundary; a converted view for a signed
artifact; filesystem properties for an open socket; and now a response
authored by the party it describes) - and it is instructive that it appeared
**inside the fix for the fourth**, which is exactly why RULING-436's own
per-component trust table is the right unit of analysis, not a channel list
alone: a channel can be closed while the thing it used to guard becomes
untrustworthy for an unrelated reason, and only naming BOTH facts for every
component catches that.

## 3 — Proposed design: the verdict is kernel-mediated and hypervisor-observed, never guest-asserted

**Core idea:** stop asking any guest-resident process to REPORT a result at
all. Use two facts that are NOT self-reports: (a) a POSIX parent's `wait()`
on its own child delivers the child's real exit status as a kernel
guarantee, not a message the child could falsify to its own parent; (b) the
HOST's own view of the VM's lifecycle (does the guest cleanly halt, stay
running, or reboot) is mediated by the hypervisor (Apple's
Virtualization.framework, via Tart), a boundary already implicitly trusted
by RULING-429's own "the VM is the isolation boundary" - and a guest process
has no path to reach across it, because it is not a channel Tart exposes to
guest software at all, unlike vsock.

**Two-phase boot:**

**Phase 1 (setup) - the CURRENT root-agent topology, deliberately unchanged,
because no untrusted code exists yet.** The pinned agent runs as root exactly
as RULING-434 configured. The host uses the existing `tart exec` vsock RPC
to: verify template identity (unchanged, `verifyTemplateContent`), stage the
candidate's source bundle and workflow, `chown` the checkout to `zeobuild`,
and write a small, root-owned, network-free SUPERVISOR (new, org-authored,
no third-party dependency - see s5's own open item on this) to a path
`zeobuild` cannot write. Phase 1's FINAL act, before any candidate byte has
ever executed: launch the supervisor as a detached, root-owned process
(confirmed alive first), THEN permanently unload the RPC agent's LaunchDaemon
(`launchctl bootout`) for the remainder of this guest's life. After this
point, **no vsock RPC listener exists for the candidate to reach at all** -
closing RULING-436's original finding by removing the channel, not merely
its privilege.

**Phase 2 (candidate execution) - no RPC, no listener, no self-report.** The
supervisor `fork()`s the candidate's actual commands, drops to `zeobuild` via
`setuid()` (a kernel-mediated, one-directional privilege drop the child
cannot itself reverse - the same principle already used, moved earlier in
the chain and now the ONLY privilege transition in the whole design), and
calls `wait()` on that one child. The supervisor exposes no network surface,
accepts no external input beyond what phase 1 pre-staged, and cannot be
signaled by `zeobuild` (cross-uid `kill()` without privilege is refused by
the kernel, not by this design) or reached over a network `zeobuild` no
longer has access to. On a kernel-delivered exit code of 0, the supervisor
issues a clean `shutdown -h now`; on nonzero, or its own bounded internal
timeout, it takes a DIFFERENT, host-distinguishable action (leaves the guest
running for the host's own external timeout to catch, or `reboot`s - the
exact choice is an open engineering question, not decided here). The HOST
observes ONLY its own `tart run` process/VM-state transition - clean halt
within budget is the ONLY thing that ever produces a terminal PASSED/FAILED
receipt; anything else (still running, rebooted, host timeout) is UNKNOWN,
preserving `runner.go`'s existing "transport ambiguity never becomes a
terminal verdict" property, now for a stronger reason (there is no
transport carrying the verdict at all).

## 4 — Per-component trust table, as required, every component dichotomous

| Component | Reachable by candidate | Replaceable by candidate | Signalable by candidate | Trusted for the verdict |
|---|---|---|---|---|
| Host's own `tart run` process / Virtualization.framework | No - outside the guest entirely, not a channel Tart exposes to guest software | No | No | YES - the actual root of trust; already implicitly relied on by RULING-429's own isolation-boundary claim |
| Supervisor (new, root, no network surface) | No (RPC unloaded before phase 2 begins; no other listener) | No (root-owned path, `zeobuild` has no write access) | No (kernel blocks unprivileged cross-uid signals) | Trusted-AND-unreachable - it never asserts anything itself; its only trusted property is that its OWN termination behavior (shutdown vs not) is hypervisor-observable, and its input (the child's exit code) is kernel-delivered, not self-reported |
| Candidate's process | N/A - this is the untrusted party | N/A | N/A | NO, never - untrusted-and-harmless: it can only affect `zeobuild`-owned resources, and its real exit status reaches the supervisor via the kernel, not via anything the candidate transmits |
| Pinned vsock RPC agent (root) | YES, but ONLY during phase 1, before any candidate byte exists to exploit it; unloaded before phase 2 | No, during phase 1 (nothing untrusted exists yet to attempt it) | N/A during phase 1 | Used only for staging, never for the verdict - and structurally absent by the time a verdict could be needed |

**The one place this design still depends on sequencing being correct, named
rather than hidden:** phase 1's safety rests entirely on "no untrusted code
runs before the RPC listener is unloaded." This is a TEMPORAL argument, not a
purely structural one, and this chain has already paid for a sequencing
assumption once (RULING-433 approving an identity before RULING-434 found it
lacked a GUI domain). The ordering (fork supervisor → confirm it is alive →
THEN unload the RPC listener) must be built and verified as its own
adversarial case, not assumed correct because it reads correctly.

## 5 — What is explicitly NOT decided or built here

- **The supervisor is new, org-authored, guest-resident code.** It is not a
  third-party dependency (no fresh disposition owed under RULING-429/430's
  own family), but it IS a real, security-critical component this stream
  would need to design, build and review with the same rigor as everything
  else in this corpus - not a small script tweak. Not attempted this round.
- **Whether `launchctl bootout` cleanly unloads the RPC agent from within a
  command that agent is itself currently servicing**, without a race that
  kills the detached supervisor before it is confirmed independent - an
  adversarial sequencing question, not resolved here.
- **Whether Tart's `tart run` process reliably and promptly reflects a clean
  guest halt as its own observable state transition** - an empirical
  question for Principal, not assumed.
- **The exact "distinguishable non-pass" signal** (reboot vs. host timeout
  vs. something else) - named as an open choice, not resolved.
- SOW-07's revised custody-precondition set is WITHDRAWN, not merely
  unlanded - it encoded the now-abandoned "unprivileged agent" topology and
  targeted the wrong plist name. A precondition set for THIS design would
  need to verify: the RPC agent's LaunchDaemon is fully unloaded (not merely
  "the wrong name is absent"), the supervisor's binary/path is root-owned
  and correctly permissioned, and would be designed only once this shape
  itself is ruled on.

## 6 — Boundary honored this round

No `go test`. No host mutation. No guest lifecycle command. No file under
`internal/delivery/**`. No code landed to `internal/nativeci/runner.go`. The
only external reads this round were two public, unauthenticated fetches of
pinned upstream source (cited by URL); no guest was touched, queried, or
assumed reachable by this stream.

## 7 — restaufwand (superseding SOW-07 §6, delta only)

SOW-07's items on the (now-abandoned) unprivileged-agent design are
withdrawn along with it. Carried forward and added:

22. **Master's ruling on the s3 two-phase design** - including whether a
    sixth instance of the same shape is hiding in it that this stream has
    not seen.
23. **Design and review of the supervisor itself**, once the shape is
    accepted - a real, scoped, security-critical build, not a script edit.
24. **Principal's confirmation** of: the actual deployed disk-resize
    daemon's own argv (does it also carry `--run-rpc`?); whether
    `launchctl bootout` is safe to call from within its own servicing
    connection; whether `tart run`'s host process reliably reflects a clean
    guest halt.
25. The adapter (Thread A, SOW-06) is unaffected and remains landed; its two
    named gaps (wiring into `runNativeCI`, an empirical digest-reproduction
    test) stay restaufwand, untouched by this thread.
