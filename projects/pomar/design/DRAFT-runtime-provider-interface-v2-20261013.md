---
design: runtime-provider-interface-v2
project: pomar
genre: design
created: 2026-10-13
status: OPEN
supersedes: DRAFT-runtime-provider-interface-v1-20261013.md
---

# Provider v2: Council corrections before implementation

Replaces the proposed operations and acceptance in v1, not its historical
installed-capability observations. V1 and SOW61 remain immutable evidence.
Requested by ans_32e1facd5717b09c and ans_10491d156e6f28cb. No step-B source,
host setup, account, permission, signer or runtime admission has started.
Runtime owns placement; Pomar owns execution/claims; CC owns CLI/sessions/review.

## Claims, first launch and crash custody

Every request binds authenticated principal/seat/SOW, job/attempt ID, full request
digest, repo/commit/tree/base, argv, sanitized environment/toolchain/profile,
resource envelope and provider identity/incarnation. Provider maintains a durable
incarnation and journal in its private owned root. One cross-process claim mutex
protects state updates and the first launch decision, never the job's execution.
Write a replacement state file, fsync it, atomically rename in the same directory,
then fsync the directory before acknowledging a transition or invoking launch.
Torn/unknown state fails closed. This primitive and crash injection are source gates.

An unstarted RESERVED record contains an opaque token, claim generation and an
ABSOLUTE provider UTC wall-clock expiry, plus a monotonic deadline for this live
incarnation. Initial lease is at most30s; renewals at most30s each and total
unstarted life at most120s. Expiry is a durable EXPIRED tombstone, not just a read
of time. Expire-and-reuse and first start are one mutex-protected decision.
Backward/unknown clock quality refuses new starts and cannot revive expired state.

On a new incarnation, durably tombstone all prior RESERVED claims before opening
the launch gate, free only their proven-unstarted resources, and reject all old
incarnation tokens. STARTING/RUNNING/UNKNOWN retain capacity and UID custody;
ordinary lease expiry cannot release them. Bounded renewal cannot revive consumed,
expired, released, abandoned or old-incarnation claims. Token reuse for a different
attempt/digest/generation is refused. A matching retry of an already-started exact
attempt/token/generation/digest returns that original record without a second launch;
it is not a new use of the consumed token and never renews its unstarted lease.

| Crash point | Durable state and recovery |
|---|---|
| Before STARTING is durably committed | RESERVED: expiry/atomic abandonment can close the launch gate; no launch is allowed from unsaved state. |
| After STARTING, before actual launch | UNKNOWN on recovery; missing PID is not proof. Only the exact runner-custodian's durable never-launched fence can establish NEVER-START. No generic absence-based failover. |
| After launch, before RUNNING/PID save | UNKNOWN with slot custody retained. Inspect that exclusive UID's processes, saved runner handshake/PID/start identity and terminal record; never replay launch. Unresolved custody is quarantined. |
| RUNNING with PID/birth/slot saved | Reconcile exact identities and owned custody; terminal proof or safe owned termination/quiescence is required before reuse. |

`abandon` atomically persists ABANDONED/NEVER-START for a provably unstarted
request, including an unseen identity, invalidates the token and fences all late
starts before resource reuse. It races first launch under the same mutex. It cannot
label started or uncertain custody never-start from NOT_FOUND. Lost start/abandon
responses reconcile the original host/incarnation/key. No automatic alternate-host
execution follows observation loss.

Tombstones persist at least30days. After that, compaction may retain digest-only
identity fences for the lifetime of the provider namespace; IDs are never reusable.
Retiring that namespace requires Runtime's retained-journal agreement and rejection
of its old incarnation at the authenticated receiving boundary. Finite TTL deletion
alone cannot authorize old-ID replay. This retention agreement is an entry gate for B.

## Native containment: capacity-parallel slots, exclusive UID per attempt

Choose an owner-provisioned pool of dedicated unprivileged native runner UIDs.
Exactly ONE active attempt owns each UID; different fitting attempts use different
UIDs concurrently. This is not one job per host. Pool size is a security ceiling;
CPU/memory/scratch and enrolled VM/native/retained claims still govern admission.
Actual UID/group/identity/sandbox bindings are unfilled until owner provisioning.
No fallback to rodbot or zeobuild, and no shared UID for concurrent untrusted jobs.

UID separation is also not a CPU/memory/scratch quota. Each native class must
qualify its actual limits/monitor/owned termination and report enforcement coverage;
an unqualified class refuses RUNNER-LIMITS-UNADOPTED. A requested envelope is not
proof of enforcement. A VM adapter with qualified resource limits is an alternative
for workloads it supports, not automatic native or AX adoption.

A separately reviewed fixed privileged custodian may launch/drop credentials and
inspect/terminate only a leased UID from that registered pool. It does not accept
arbitrary UID/path/root argv or a request-supplied account. UID cannot be reused
until its owned process inventory is empty, launch gate is closed and direct
children are reaped. Escaping a process group does not escape UID custody. Unknown
or surviving processes quarantine that UID and resources, never kill foreign work.
Root and the custodian are trusted; source jobs cannot change identity/escape the
adopted sandbox or access service/credential/control roots. Real receiving denial
and setsid/double-fork cleanup tests are required before the pool is eligible.

UID separation establishes attribution and cleanup ownership; it does NOT by
itself measure every reparented orphan's CPU. The runner reports measured wait4
user/system usage and explicit coverage. Complete process-tree CPU needs an
owner-qualified lifecycle/accounting collector covering every descendant, including
exit-before-sample and reparenting. Its actual OS mechanism is a receiving prerequisite,
not assumed from RUSAGE_CHILDREN or a process group. If coverage is incomplete,
total CPU is unavailable with reason, partial observed usage is labelled partial,
and accounting is not settled as complete. The kernel-collector binding remains
unadopted; no unsupported macOS monitoring privilege is enabled by this design.

## Safe source and artifact boundaries

Acquisition independently verifies BOTH requested commit and tree against the
authorized repository before exposing a read-only source/toolchain snapshot.
Credentials stay in that acquisition boundary, never job environment/config.
Execution permits only bounded scratch/output writes and denies network, external
effects, credential/service roots and other accounts. An argv allowlist alone fails.

Native output names match `^[A-Za-z0-9][A-Za-z0-9._-]{0,63}$`, additionally reject
any `..`, slash/backslash or NUL, and belong to the exact fixed request inventory.
At most64 files,128MiB per file and256MiB total; a different reviewed profile may
set smaller limits, never silently enlarge them. No recursive directory export.
Export only after owned quiescence. Hold a verified output-directory descriptor;
open each leaf relative to it with O_NOFOLLOW/O_NONBLOCK and fstat the opened inode.
Require a regular file, runner-slot UID ownership and st_nlink==1, or perform the
entire read as the isolated runner identity. This proposed path uses both the
single-link/ownership checks and runner-identity read, with no provider-private read.
Copy/hash bounded bytes from the same descriptor; reject growth/change/truncation.
Tests include symlinks, hard links to provider-private files, directory replacement,
FIFO/device/wrong-owner/name/size/inventory errors. A guest adapter needs its own
equivalent VM copy-out proof; native rules do not declare a guest adapter adopted.

## Authenticated policy, clock quality and bounded streams

Architect is the proposed policy owner. Provider and Runtime independently pin
that owner's policy verification public key/ID through the provisioning record;
it is NOT the result key, codesign certificate or a key obtained from the same
policy file. Policy is a canonical signed envelope binding owner, generation,
issued/valid-until, windows and host scope. Verify original bytes first. Persist
the highest accepted generation and digest across restart; rollback/equivocation,
missing/stale/invalid policy refuse Mat. Today's windows are policy data, not constants.

Proposed clock-quality source is an owner-adopted authenticated time-measurement
adapter (NTS-authenticated NTP authority/client binding), producing a root-owned
`pomar.clock-quality/v1` receipt bound to host/incarnation/measurement source, UTC
sample, monotonic sample age, offset interval and uncertainty. Authority/client/pin
are currently missing, so Mat is ineligible. `timed` enabled or `date` alone is not
clock quality. Maximum absolute offset plus uncertainty must be at most5s and sample
age at most60s. The owner must supply actual measured proof, not this proposal.
Use conservative earliest window edge/expiry; monotonic hard-stop deadlines cannot
be extended by a wall-clock step or a looser policy update. Tighter/new policy
generation shortens active deadlines. Stop/reap only owned slot custody and emit
POLICY-TERMINATED binding original and governing generations. Unknown clock after
start preserves custody and enforces the conservative deadline; it never frees it.

Stream frames carry attempt, sequence, byte offset and at most16KiB data. Retain
at most4MiB per attempt and64MiB per provider, with bounded replay; a cursor outside
retention returns explicit LOG-GAP with earliest available sequence/offset. Completed
replay retains for1h; final signed log digest/size/truncation is separate durable
evidence. Unknown/transport loss is not empty output or execution success. Never
execute output as commands. Limits are proposed receiving tests, not installed APIs.

Exact signed terminal fields: schema; SOW/seat/job/attempt/request digest; repo,
commit, tree, base; exact argv and sanitized environment digest; toolchain digests;
runner UID/identity and sandbox/profile digest; provider identity/incarnation;
claim generation; original and governing policy generations; signing profile/version
and key ID; start/end/monotonic wall; measured CPU user/system with coverage/unavailable
reason; actual exit/signal/state/containment outcome; log digest/size/truncation;
named artifact inventory/digests/sizes. Preserve ORIGINAL signed bytes. Consumers
independently pin all required identity/profile/key/source/tool fields before parsing
or accepting artifacts. Existing ProfRod receipts/schema are not rewritten.

Acceptance joins the crash/lease/late-start tests, per-UID parallel resource fits,
quarantine/escaped descendants, explicit incomplete CPU, safe exports, authenticated
policy/high-water/clock steps and tightened hard stop, bounded replay gaps and exact
signed bindings. Step-B source starts only after these corrections are reviewed;
source dates are fork-candidate targets. PR and real receiving dates are unset.

Rasa clarified item F: AX here is its Voice-Agent action-state/browser_audio
programme, not an assumed macOS Accessibility/GUI target. Use the owned synthetic
bank/travel services, fresh coding-agent workspace and independently controlled
observer. Do not mount oracle/expected answers/verifier state into the builder.
Mantle base/browser/profile/audio/receiver/scopes and negative stream/child cleanup
remain unqualified owner bindings. No Mac GUI/Accessibility/Screen Recording gate
is added to that programme by Pomar. A future actual Mac UI class would be separate.

Pomar's isolated provider does not serve Runtime slice1. Retain Architect's exact
12:48 message as scope evidence; slice1's authority/isolation exception belongs
Architect/Council/Runtime, not an inference from this draft. Council's disposition
is ENG-only, no credential forwarding, exact-SHA clone, `none-slice1` isolation.


## Schema completion appended 2026-10-13

The original draft body and timestamps above are retained. This comparison is
a proposal only; it changes no implementation, owner binding or adoption.

QUESTION: Which per-attempt containment approach should satisfy native parallel execution and durable provider fences?

APPROACHES:
- name: Owner-provisioned per-slot UID pool with one attempt per UID
  evidence: Interim review ans_30f1c01d accepts the proposed UID custody, quarantine and explicit accounting prerequisites at design level
  tradeoff: Requires sandbox, fixed custodian, state cleanup and CPU collector qualification; gives parallel jobs on different UIDs without a host lock
- name: A separately qualified VM per attempt
  evidence: Existing Pomar implementation already provides pinned disposable Linux VMs and signed outputs under configured classes
  tradeoff: Stronger VM boundary for supported Linux jobs, but does not automatically supply native Mac toolchains, the new provider API or Rasa live adoption

NOT DECIDING HERE: privileged provisioning, actual source approval or receiving adoption, changes to existing keys/services/callers, paid or live jobs, and production deployment/rendering.
