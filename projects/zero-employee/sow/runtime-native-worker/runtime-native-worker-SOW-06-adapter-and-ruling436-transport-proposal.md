---
sow: runtime-native-worker
n: 6
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: ESCALATION
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-native-worker-SOW-05-mount-fixture-and-custody-preconditions.md
restaufwand: 12
done_when: "Master files a ruling or directive on the s3 transport-boundary proposal (accept, amend, or reject) - grep ruling/ for a RULING citing this SOW, or a coordinator message accepting/redirecting the proposal, is the stopping predicate"
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 directive: build the publication adapter (authorized, unblocked), and RULING-436 (org@7bcc3221), which requires a proposed transport authorization boundary with full channel enumeration before any guest-transport code is written"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 012067d2ad25ed9256b2899af9df2032658881c6
last_head_work_repo: 0efec35a2af41c4088d2301a8c8bb0b269c468d8
issue_first: true
ledger:
  - claim: publication-adapter-built-and-authorized-view-versus-provenance-enforced
    state: SHIPPED
    commit: 7450a46
    check: "internal/nativeci/delivery_adapter.go declares `var (_ delivery.CIReceiptReader = DeliveryAdapter{}; _ delivery.CIDiscoverySource = DeliveryAdapter{})` - a compile-time proof, not an asserted intent: go build -buildvcs=false ./internal/nativeci/... succeeds, which is only possible if DeliveryAdapter satisfies BOTH interfaces' exact current method sets, including the atomic ReceiptWithDigest(id) (localci.Receipt, string, error) shape the fleet stream landed mid-session. go vet and gofmt both clean"
    gate: "go build -buildvcs=false + go vet (both non-executing, compile-time interface satisfaction is itself the proof); go test was NOT run, per the standing hold"
  - claim: digest-provenance-never-derived-from-the-view-structural-proof
    state: FINDING
    commit: 7450a46
    check: "DeliveryAdapter.ReceiptWithDigest calls a.Store.ReceiptWithDigest(id) - nativeci's OWN atomic method (receipt_digest.go) - and passes its second return value straight through, UNTOUCHED, as this method's own second return value; toLocalCIReceiptView is never called on the code path that produces the digest, only on the code path that produces the publication-metadata view (the first return value). Code-reading proof, not a runtime test: nativeci.Store.ReceiptWithDigest computes '\"sha256:\" + Digest(r)' from the SAME r its own s.Receipt(id) call returns, and s.Receipt(id) itself calls r.Verify(pub, p) internally (store.go) before returning - so r is the cryptographically-verified, on-disk signed artifact, not a copy. An EMPIRICAL reproduction (independently re-hash a real signed receipt.json and confirm it matches the published value) needs either a real completed native run or Principal's isolated worker capable of go test - named honestly as NOT done this round, since neither exists yet"
    gate: "code reading (grep + manual trace of the exact call chain); no empirical reproduction was possible without a real signed artifact or go test"
  - claim: native-owned-publication-record-pair-second-implementation-not-shared-code
    state: SHIPPED
    commit: 7450a46
    check: "internal/nativeci/publication_record.go: NativeCIKnownPublication/RecordNativeCIPublication construct a bare Store{Root:root} directly (never through the adapter or an interface), read/write under 'native-ci/published/...' (never 'local-ci/published/...'), and key on THIS store's own Digest(receipt)/ReceiptDigest - never a value obtained via toLocalCIReceiptView. NativeCIHold/NativeCIHeld/NativeCIRetryPublication mirror delivery's CIHold/CIHeld/CIRetryPublication under 'native-ci/held/...' by the same reasoning, extended beyond what Master named because the identical argument (a bare-root helper keyed by id, under a directory convention) applies to held-state bookkeeping as much as to published-state bookkeeping. internal/delivery/local_ci.go was not touched to build any of this"
    gate: "go build -buildvcs=false ./internal/nativeci/... clean; code reading confirms zero references to internal/delivery's own concrete CIKnownPublication/RecordCIPublication/CIHold family"
  - claim: ruling436-channel-enumeration-proposed-no-guest-transport-code-written
    state: RULING-REQUESTED
    commit: none
    check: "none — this is a design proposal (lifecycle ESCALATION), not a landed change. See body s2 for the full enumeration. No file under internal/nativeci implementing a transport authorization boundary, agent redeployment, or barrier/sentinel removal was written this round; the existing (RULING-433/434-era) guestPrivilegeGuard/guestCustodyPreconditions/barrier code is UNCHANGED and left in place pending Master's ruling on this proposal, per RULING-436's own 'proposed to me before you build it' instruction"
---

# SOW-06 — Publication adapter shipped; RULING-436 transport boundary proposed, no guest code written

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** RULING-REQUESTED (lifecycle: ESCALATION)

**Supersedes** SOW-05 in this same chain (append-only). Binds `operator-runtime-restoration`.

## 0 — Two independent threads this rev, deliberately not conflated

**Thread A (UNBLOCKED, built, reported below in §1):** the CI publication adapter,
authorized after Master's own verification of the fleet stream's
digest-provenance seam fix.

**Thread B (BLOCKED, proposed only, §2-§4):** RULING-436's transport
authorization boundary. Native custody is BLOCKED; no template is sealed; no
guest-transport code was written this round. Everything in §2-§4 is a
PROPOSAL awaiting Master's ruling, not a landed change.

## 1 — Thread A: the publication adapter

`internal/nativeci/delivery_adapter.go` implements `delivery.CIReceiptReader`
and `delivery.CIDiscoverySource` against `nativeci.Store`, proven by a
compile-time assertion (`var _ delivery.CIReceiptReader = DeliveryAdapter{}`)
rather than merely claimed - `go build` cannot succeed unless the method sets
match exactly, including the atomic `ReceiptWithDigest` shape the fleet
stream landed mid-session (a stronger design than the two-separate-methods
shape I built against initially; I read the live, current bytes before
finishing, not the shape from an earlier read, and rebuilt against what was
actually there).

**View versus provenance, enforced structurally, not only documented:**
`ReceiptWithDigest` calls `a.Store.ReceiptWithDigest(id)` - nativeci's own
atomic, single-read method - and passes the digest through untouched. The
publication-metadata VIEW (`toLocalCIReceiptView`/`toLocalCIPlanView`/
`toLocalCIRequestView`) is used for everything else PublishCIReceipt reads
(head SHA, conclusion, repository, check name, timestamps) and is NEVER
consulted on the path that produces the digest. `Signature` is left nil in
the view rather than copying nativeci's own ed25519 bytes into a struct
verified under a different key, which would be actively misleading.

**One named, honest gap:** `CIDiscoverySource.Prepare`'s own signature
carries no base-ref parameter (`internal/localci.Request` has no `BaseRef`
field at all - the fleet's own `discoverCI` never threads a base branch name
through `Prepare` today). `nativeci.Request.BaseRef` is REQUIRED (R4). The
adapter's `Prepare` uses a configured `DefaultBaseRef` (empty means "main")
since it cannot obtain a real ref name from the interface call alone - correct
for a single-base-branch repository, wrong for a profrod-site-shaped
discovery flow through this adapter. Named in the adapter's own doc comment
and here; not invented silently. Not currently live: `runNativeCI` does not
call `DiscoverCI` today (native requests are admitted only via explicit
`zeo ci-native prepare --base-ref`), so this is a theoretical gap, not an
active one.

**Native's own publication-record pair** (`NativeCIKnownPublication`/
`RecordNativeCIPublication`, plus `NativeCIHold`/`NativeCIHeld`/
`NativeCIRetryPublication` by the identical reasoning, not explicitly named
by Master but following the same argument): a SECOND IMPLEMENTATION of an
EQUIVALENT contract, stated plainly per instruction, not shared code and not
a generalization of the fleet's own concrete pair - own directory convention
(`native-ci/published`/`native-ci/held`, never `local-ci/...`), own digest
source (`Digest`/`ReceiptDigest` on `nativeci.Receipt`, never a converted
view).

**Not done this round, named as restaufwand:** wiring `DeliveryAdapter` and
the publication-record pair into `runNativeCI`'s actual loop
(`internal/service/local_ci.go`, a shared file) - RULING-436 landed mid-work
and reallocated this session's remaining attention to the more urgent
transport question; an empirical digest-reproduction test (needs a real
signed receipt or `go test` access, neither available this round).

## 2 — Thread B: RULING-436, read in full, and what it means for this stream's existing code

RULING-436 finds that the build user (uid 502) can dial the pinned
`cirruslabs/tart-guest-agent`'s gRPC RPC (port 8080, the transport `tart exec`
itself speaks) at vsock CID 0 (hypervisor), CID 2 (host) and CID 3 (self/
local-loop). Because RULING-434 §4.2 moved that agent from an admin
LaunchAgent to a ROOT LaunchDaemon, and the pinned agent's own RPC server
(`internal/rpc/rpc.go`) has no credentials and no authorization interceptor,
**any process inside the guest - including the candidate, once it has any
code execution at all - can dial the same socket directly and ask the agent
to execute arbitrary commands as ROOT, with no dependency on this stream's
own controlled `tart exec` invocation, its `guestPrivilegeGuard`, its
barrier, or anything else this package built.** This is not a narrow
"can a background process corrupt a later file read" problem (§5 below
explains why that specific concern is actually solved as a side effect of
the design proposed here) - it is unrestricted root code execution on the
guest, orthogonal to every uid-separation control this stream has written.

**This stream's own existing code (`guestPrivilegeGuard`, `guestScript`'s
`launchctl asuser + su` composition, `guestProcessBarrier`,
`guestCustodyPreconditions`) is UNCHANGED this round and remains committed
at `1bdefb6`/`9876fde`.** None of it is wrong on its own terms - it correctly
does what it was designed to do - but RULING-436 establishes that its terms
were incomplete: it defended the identity that runs commands, never the
transport those commands' own agent listens on. This stream is not
"repairing" that code yet because the repair may be a different shape
entirely (§3), and RULING-436 requires the proposal before the code.

## 3 — The proposed boundary: no privileged identity reachable from inside the guest, at all

**Master's own directional hint, followed to what this stream believes is
its correct conclusion, and offered for Master to argue against if the
analysis differs:**

RULING-433 §1 ("nothing inside the guest may attest the guest") applied
literally to TRANSPORT, not only to filesystem custody, means: **if any
process inside the guest can reach a privileged service via vsock (and
RULING-436 s2 proves the build user can), then a privileged service must not
exist inside the guest at all** - not merely "must be hard to reach," since
"hard to reach" collapsed into "trivially reachable" the moment the exact
same local-loopback CID answers to the same PORT. The fix is not to build a
wall around a privileged resident; it is to have no privileged resident.

**Proposed change, in one sentence:** deploy the SAME, UNMODIFIED, pinned
`cirruslabs/tart-guest-agent` binary (`cb39b12` - zero fork, zero recompiled
flag, zero code change) as a **LaunchAgent under the build user's OWN GUI
session** (the exact `gui/502` domain RULING-434 already proved real and
working via `TestRealLaunchdSmoke`), replacing its current deployment as a
root LaunchDaemon. The agent still answers `tart exec` on the same vsock
port; it now executes every request - the host's legitimate one AND any
candidate's rogue direct dial - as build_user, because that is the ONLY
identity it ever runs as. **Reachability does not close. Escalation closes,
because there is nothing more privileged left to reach.**

**Consequence for outcome custody (the sentinel/barrier problem), which
this redesign resolves as a side effect rather than requiring a separate
fix:** with no privileged identity ever present, the "controller writes the
outcome after a barrier confirms the build user is dead" design has no
controller to do the writing. Proposed replacement: ONE atomic `tart exec`
invocation per candidate run, whose command line runs setup, the candidate's
own commands, and a final `printf` of the exit code, ALL AS build_user, with
the HOST's own Go code capturing that output SYNCHRONOUSLY from the SAME
RPC response - never a separate file, never a second read-back call. This is
sound specifically BECAUSE gRPC/vsock connections are independent per
client: a candidate's own separate, rogue connection to the agent cannot
inject into or alter the response stream of the HOST's own already-
in-flight or completed call, regardless of what identity either connection
runs as. The barrier (`guestProcessBarrier`) and the whole file-based
outcome sentinel become UNNECESSARY under this design, not merely safer -
there is no later read for a detached process to race, because there is no
later read.

**What does NOT change:** the build uid (502) stays exactly as provisioned;
RULING-434's GUI-domain proof (`make go-unit1-gate-macos` passing as uid 502)
is untouched and remains the standing evidence that domain binding works;
`sealedTemplateContent`'s HOST-SIDE, pre-clone disk hash (already the
strongest layer this design has - it reads the template's bytes directly
from the host filesystem, trusting nothing inside any guest, running or
not) becomes the PRIMARY place custody facts are proven, not a guest-side
runtime reader: Principal's sealing process would need to ensure the sealed
template's disk state itself reflects "agent deployed under build_user's
LaunchAgent, no root LaunchDaemon for it, no admin passwordless sudo," and
the existing `verifyTemplateContent` (already built, already host-side,
already committed) verifies that has not drifted, before any clone - with
`guestCustodyPreconditions`'s guest-side runtime re-check becoming
defense-in-depth confirming the seal's own claim, not the primary guarantee.

**Explicitly named as requiring Master's own confirmation, not assumed
exempt:** changing WHICH IDENTITY launches an unmodified, pinned binary
(root LaunchDaemon → build user's own LaunchAgent) does not alter the
dependency's code, its command-line flags, or its own authorization
behavior — only who starts it. This stream believes that is a deployment/
configuration decision, not "forking or reconfiguring a pinned third-party
dependency" in the sense RULING-436 §6 gates behind a fresh disposition
(nothing about the AGENT changes; only the launchd job definition that
starts an identical copy of it does) - but this stream states that belief
rather than acts on it, precisely because RULING-436 is explicit that this
determination is Master's to make before any work starts, not this
stream's to infer and proceed on.

## 4 — Channel enumeration, per RULING-436 s4's own named minimum

| Channel | Status under CURRENT (root-agent) design | Status under PROPOSED (unprivileged-agent) design |
|---|---|---|
| Filesystem | OPEN as an escalation path via the RPC channel below (root agent can touch anything) | CLOSED - agent has no more filesystem privilege than build_user already has |
| Network / local sockets, vsock included | **OPEN, confirmed by Principal's own probe** (CID 0/2/3, port 8080, build user reaches all three) | Reachability UNCHANGED (still dialable) but escalation CLOSED - the answering identity is build_user, so a successful dial grants nothing the candidate does not already have |
| IPC and shared memory (XPC, mach ports, POSIX/SysV shm) | **UNVERIFIED - named honestly, not assumed closed.** This stream has not enumerated whether any other privileged XPC service or shared-memory object is reachable from build_user inside the sealed image | UNCHANGED by this proposal alone - requires Principal's own enumeration (`launchctl list` as build_user; a shared-memory/mach-port audit) inside the disposable proof VM, independent of the agent-identity fix |
| Environment inheritance | **UNVERIFIED** - whether the guest agent's own process environment (or anything Tart injects into it) carries any host-side secret or credential has not been exhaustively checked by this stream, beyond RULING-429's own already-verified invariants (no `--dir` mount, no forge credential at VM creation) | Improves structurally (an unprivileged LaunchAgent's environment is build_user's own normal session environment) but still needs Principal's direct dump-and-compare to close as VERIFIED rather than merely improved |
| Parent-child process inheritance | **OPEN** - the candidate's process tree is spawned by a ROOT parent (the agent), a structurally privileged ancestor regardless of any drop performed later in a script | CLOSED - the agent itself is build_user, so no ancestor in the candidate's process tree is ever more privileged than the candidate |
| Signals | Partially mitigated by this stream's own barrier (`guestProcessBarrier`, kill-by-uid before a file read) but that barrier only ever protected a FILE-based read this proposal removes; signaling a privileged process was never separately verified closed | CLOSED under the proposed one-call synchronous design by construction (no privileged process exists to signal, and no later read exists for a detached process to race) |
| Platform daemon/agent acting on the untrusted party's behalf | **OPEN, and NAMED SEPARATELY, not folded into the RPC-agent finding above:** RULING-434's own forensic read names a SECOND service, `org.cirruslabs.tart-guest-daemon` (root, `--run-daemon` mode), distinct from the RPC agent (`--run-agent`/`--run-rpc`) this proposal addresses. Whether `--run-daemon` exposes its own reachable surface to build_user is **UNVERIFIED by this stream** and is not resolved by the agent-identity change proposed in §3 | Same UNVERIFIED status - requires Principal's own probe of this second daemon specifically, named here so it is not silently assumed covered by the RPC-agent fix |

**Honest summary:** this proposal closes the ONE channel RULING-436 proved
open (network/vsock escalation via the RPC agent) by removing the privilege
it would have granted, and as a byproduct closes two others (parent-child
inheritance, signals) that were open for the same underlying reason. It does
NOT verify IPC/shared memory, environment inheritance, or the second
`tart-guest-daemon` service - those are named OPEN/UNVERIFIED and are
Principal's own enumeration to complete, not something this stream can
close from written code alone.

## 5 — The adversarial regression this boundary would need, once ruled on

Per RULING-436 §6's own standard ("the same standard as RULING-433 §6's
forge test: a refusal that still yields a green receipt is not a pass"):
a candidate command that dials the agent's own RPC directly (bypassing this
stream's script entirely) and requests execution of a command that would
only succeed with elevated privilege (e.g., writing to a path build_user
cannot write, or reading a file only root/admin could read) must FAIL at
the RPC layer itself, under the proposed unprivileged-agent deployment -
not merely fail to affect this stream's own outcome bookkeeping. This is a
real-hardware test Principal would need to run in the disposable proof VM;
this stream cannot construct or run it without guest access, which remains
withheld under the standing boundary.

## 6 — Boundary honored, this round

No `go test`. No host runtime mutation. No guest lifecycle command. No file
under `internal/delivery/**` touched. No dependency fork or reconfiguration
attempted or started. The existing (RULING-433/434-era) guest-transport code
is unchanged, pending this proposal's disposition.

## 7 — restaufwand (superseding SOW-05 §7, delta only)

Carried from SOW-05: items 12 (live proof of `guestCustodyPreconditions`
against a real template) and 13 (this adapter, now built - CLOSED) - 13 is
now closed by this rev; 12 is reframed by §3 above (custody preconditions
may become defense-in-depth under the sealed-template-is-primary model,
pending Master's ruling). Added:

14. **Master's ruling on the §3 proposal** - including the explicit
    confirmation of whether redeploying the pinned agent under a different
    launchd identity requires its own dependency disposition.
15. **Principal's enumeration of the four UNVERIFIED channels** in §4
    (IPC/shared memory, environment inheritance, the second
    `tart-guest-daemon` service, and empirical confirmation of the
    environment-inheritance row) - none of which this stream can complete
    without guest access.
16. **The adversarial RPC-bypass regression** (§5), on real hardware, once
    the boundary is ruled on and implemented.
17. Wiring the publication adapter into `runNativeCI` (deferred this round
    to prioritize the RULING-436 proposal).
18. An empirical digest-reproduction test for the adapter's `ReceiptWithDigest`
    (needs a real signed receipt or restored `go test` access).
