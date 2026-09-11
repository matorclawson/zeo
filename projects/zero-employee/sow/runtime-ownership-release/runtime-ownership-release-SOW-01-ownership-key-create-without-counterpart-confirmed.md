---
sow: runtime-ownership-release
rev: a
n: 1
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 902037eb
resume_cost: 0
created: '2026-09-11'
updated: '2026-09-11'
status: FINDING
lifecycle: RECON
issue_first: true
requested_by: "Master ZEO Runtime, master-zeoruntime-repo1-d5, correlation corr_runtime-recovery-20260910: falsify the ZEO Application peer finding that the organization ownership key has a create path and no release path, then design the counterpart only if it confirms"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: dc37ce7c
last_head_work_repo: 5c83e9f8215e3d629a2d8d77d76036e59969a409
open_questions:
  - id: q1-third-implementation-or-shared-contract
    status: OPEN
    text: "SHARED-CONTRACT FORK, not mine to rule. This repo now holds THREE ownership mechanisms for three different assets. internal/organization has the seat binding, with a full lifecycle: Bind plus Cutover with a Supersedes plus LeaseEpoch fence, a readback exclusivity proof, and five distinct refusal codes (organization.go:204-263). internal/authorization has the attempt slot, landed by runtime-bridge-supervisor SOW-35, with an append-only OwnershipRecord chain, a STORE-MINTED ExecutorGeneration, a non-reusable ClaimantRuntimeID owner token, TransferOwnership, and appendAndVerify (controller.go:198-401, types.go:338-384). internal/organization ALSO has the packet ownership key, which has none of it. Giving the ownership key a fourth bespoke chain would be the cross-stream silo CLAUDE.md section 6 names. The fork: (a) an OwnershipCutover inside internal/organization modeled on its own Cutover, (b) the ownership key becomes a consumer of internal/authorization's chain, or (c) the chain machinery is lifted into a package both consume. The SEMANTICS in this SOW's design section are identical under all three; only the home differs. Master and the runtime-bridge-supervisor seat own this jointly."
  - id: q2-reclaim-authority-seat
    status: OPEN
    text: "Who may record a reclaim of a key held by a dead seat. The declared seat roster is operator, principal, master, sparring (internal/service/operator.go:48). My lean is that reclaim requires ValidateEffect against a seat with supervisory authority, i.e. not a peer stream seat taking a peer's key, and that it carries a mandatory authorization_id and evidence ref exactly as AdmitPacket already requires an AuthorizationID. Naming which seat is a governance decision, not an engineering one."
  - id: q3-ownership-key-is-unvalidated-path-input
    status: OPEN
    text: "SECURITY, found in passing, exists TODAY independent of my change, reported not fixed per the circle-of-control rule. work.go:123 does filepath.Join(s.Root, ownership, packet.OwnershipKey) and work.go:76 validates OwnershipKey only as non-empty. The key is caller-supplied across the meetings API as ReleaseActionRequest.OwnershipKey (internal/meetings/store.go:407,429,439). A key containing ..%2F..%2F escapes the runtime root, and work.go:124 os.MkdirAll(filepath.Dir(key)) actively creates the escaping parent directories. internal/migrate already has the containment guard for exactly this shape, ensureContainedDir (apply.go:1310). This wants its own ruling and possibly its own stream; it is not a release-path defect and I did not touch it."
  - id: q4-occupancy-has-no-transition-mechanism
    status: OPEN
    text: "ADJACENT DEFECT, recorded not fixed, and it fences the obvious release trigger. Attempt.Validate admits ACTIVE, PAUSED, BLOCKED and ENDED (work.go:85). BeginAttempt writes the attempt through writeWork, which freezes it byte-identically and quarantines any differing rewrite (work.go:132-137, 170-193). RecordOccupancy refuses any event whose State does not equal attempt.Occupancy (work.go:141). The CLI loads the attempt from disk (cmd/zeo/organization.go:132). Therefore an attempt begun ACTIVE can only ever record ACTIVE, ENDED is unreachable for any attempt not born ENDED, and OccupancyClock.Resumed and UnchargedSeconds are dead under every reachable production path even though the type's own comments call stop and resume the whole point (work.go:449-462, 505-518). This matters to MY scope directly: release on ENDED is the natural hook and it does not currently exist as a reachable transition, so the design below deliberately does not depend on it."
ledger:
  - claim: peer-citations-verified-and-hold
    state: FINDING
    commit: zero-employee@5c83e9f8
    gate: "source enumeration at a pinned work-repo sha; no gate run -- behavioral execution forbidden on this host by Master standing instruction 2026-09-11, routed to isolated CI"
    check: "cd /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2 && sed -n '123p;127p;128p' internal/organization/work.go && sed -n '506,514p' internal/organization/organization.go  -> line 123 joins root, ownership, OwnershipKey; 127 calls writeExclusive; 128 refuses organization.ownership_unavailable; 506-514 is os.OpenFile with O_WRONLY, O_CREATE and O_EXCL at 0o600. Every peer line number is exact."
  - claim: no-release-path-exists-exhaustive-not-keyword
    state: FINDING
    commit: zero-employee@5c83e9f8
    gate: "source enumeration at a pinned work-repo sha; no gate run -- behavioral execution forbidden on this host by Master standing instruction 2026-09-11, routed to isolated CI"
    check: "cd /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2 && grep -rn '\"ownership\"' --include='*.go' . -> EXACTLY ONE hit, work.go:123; and grep -n 'os.Remove|os.Rename|RemoveAll|Truncate' internal/organization/*.go -> only SQLite temp-projection cleanup at organization.go:407,430 and work.go:358,442, never the ownership path. This is an enumeration of every construction of the path, not a keyword search, so it cannot be defeated by an unguessed name."
  - claim: ownership-key-is-resource-scoped-so-consumption-is-permanent
    state: FINDING
    commit: zero-employee@5c83e9f8
    gate: "source enumeration at a pinned work-repo sha; no gate run -- behavioral execution forbidden on this host by Master standing instruction 2026-09-11, routed to isolated CI"
    check: "cd /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2 && grep -n 'Root: runtimeRoot' internal/meetings/store.go && grep -n 'socketPath' internal/service/api.go && grep -rn 'OwnershipKey:' --include='*_test.go' internal/meetings internal/service && sed -n '30,35p' src/zero_employee/dispatch.py -> the Store root is the daemon runtime root that also holds service/zeo.sock, so it is stable across days; the key values in the repo's own callers are resource names such as rasa/outreach, and the sibling implementation defines the key as repository|branch or repository|stream. Stable root times resource-scoped key times exclusive create times no unlink equals permanent consumption."
  - claim: open-session-is-non-reentrant-and-non-atomic-additional-to-peer
    state: FINDING
    commit: zero-employee@5c83e9f8
    gate: "source enumeration at a pinned work-repo sha; no gate run -- behavioral execution forbidden on this host by Master standing instruction 2026-09-11, routed to isolated CI"
    check: "cd /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2 && sed -n '109,131p' internal/organization/work.go && sed -n '170,193p' internal/organization/work.go -> every other record in the package goes through writeWork, which returns AUTHORIZED on byte-identical content; the ownership claim alone calls writeExclusive directly at 127, so the SAME session re-opening is refused, and the claim at 127 lands BEFORE the session record at 130, so an interruption between them wedges the key with no session record to name its holder."
  - claim: behavioral-proof-not-run-here-by-standing-instruction
    state: FINDING
    commit: zero-employee@5c83e9f8
    check: "none -- Master's standing instruction of 2026-09-11 forbids all behavioral execution on this host under the managed ZEO_RELAY_ROOT, after a live Principal authority record was found naming the test fixture identity p-second. Nothing was executed by this seat: every act in this session was ls, find, grep, sed or cat. The five failing tests specified in this SOW are routable to isolated CI and are not asserted here."
next_three_acts:
  - "Master rules q1, the home of the ownership chain, since it is a shared contract with runtime-bridge-supervisor"
  - "on that ruling, implement the claim chain and the three refusal codes in the ruled home, source only"
  - "hand Master the commit and the five test names for isolated CI, starting with the legacy-shape test that fails today"
---

# Ownership key: the create has no counterpart. CONFIRMED, with three corrections and two additional defects.

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** `FINDING`

## 1. The falsification, stated as the protocol requires

**Hypothesis under test (the peer's, ZEO Application SOW-05 at `3cdc9396`):** the organization
ownership key has a create path and no release path, so the first successful `OpenSession` for a
key consumes it permanently and every later successor is refused `ownership_unavailable`, a code
that reads transient while being terminal.

**Verdict: CONFIRMED.** Every peer citation holds at the exact line number given. I went looking
for the release path under names neither of us would have grepped for, and there is none.

**Direct, non-inferred evidence.** All at `zero-employee@5c83e9f8215e3d629a2d8d77d76036e59969a409`,
the seat-assigned worktree.

1. `internal/organization/work.go:123` is the **only expression in the entire repository** that
   constructs a path under an `ownership` directory. Not "the only one matching a keyword" — the
   only one at all. This is the load-bearing move, because an absence found by grepping the word
   `ownership` is an instrument, while an enumeration of every construction of the path is closer
   to ground: any release would have to name that path.
2. `work.go:127` calls `writeExclusive`; `organization.go:506-514` is
   `os.OpenFile(path, os.O_WRONLY|os.O_CREATE|os.O_EXCL, 0o600)`. Verified byte-for-byte.
3. The package's full function enumeration — 40 functions across both non-test files — contains no
   release, close, expire, sweep, reclaim, or compaction verb.
4. No `os.Remove`, `os.Rename`, `RemoveAll` or `Truncate` anywhere in the package except SQLite
   temp-projection cleanup (`organization.go:407,430`, `work.go:358,442`).

**What would have proven it wrong, and why each did not.** This is the half of the protocol that
matters; the confirmation is only worth what the falsification attempts cost.

- *A second construction of the ownership path, anywhere.* Zero, across `.go`, `.py`, `.sh`, `.md`
  and `.json`.
- *A wholesale wipe — epoch rotation, GC, a startup sweep.* The `RemoveAll` audit finds only
  `internal/migrate` staging and generation roots and `internal/meetings` staging. None is the
  runtime root's ownership directory.
- *A per-day or per-epoch `Store.Root`, which would give Tuesday a fresh namespace.* **Falsified.**
  Production constructs `organization.Store{Root: runtimeRoot}` (`internal/meetings/store.go:45`)
  — the same root that holds `service/zeo.sock` (`internal/service/api.go:52`) and
  `service/coordinator.lock` (`internal/service/fence.go:36`). It is the daemon's durable root.
- *The key being packet-scoped and single-use by design, which would make consumption correct.*
  **Falsified, and this was the most plausible escape.** `OwnershipKey` is a field distinct from
  `PacketID` (`work.go:20,27`); it is caller-supplied per packet over the meetings API
  (`internal/meetings/store.go:407,439`); the values the repo's own callers use are resource names
  (`"rasa/outreach"`); the sibling implementation defines it as `repository|branch:` or
  `repository|stream:` (`src/zero_employee/dispatch.py:30-35`); and the threat model states it as
  `repository + branch` or `repository + stream`
  (`docs/threat-models/unattended-dispatch.md:25`). The key names a **resource**, and resources
  outlive packets. That is exactly what makes the consumption permanent rather than merely final.
- *The SQLite projection superseding the file.* **Falsified.** `RebuildWorkProjection`
  (`work.go:340-442`) reads `work/` records and writes `organization-work-projection.sqlite`; it
  neither reads nor writes the ownership directory, and `OpenSession` consults only the file.
- *A test helper revealing an intended teardown.* **Falsified, and it is the tell.**
  `internal/organization/work_test.go` never releases a key, and every test starts from
  `t.TempDir()`. See section 4.

**My blind spots, named rather than discovered later.**

- I read source only. Under Master's standing instruction I executed nothing, so every claim here
  is a source claim and none is a behavioral one.
- "No release path exists" is an argument from exhaustive path construction *within this
  repository*. It cannot exclude a release performed from outside it — an operator script, a
  launchd job, a tmpfiles rule reaping the runtime root. I found no such thing and I did not audit
  the host, because auditing the live runtime root is precisely what the hold forbids.
- I did not verify whether any real ownership file exists on this host today, for the same reason.
  The disposition rule in section 5 is therefore written to be correct whether or not any exists.

## 2. Corrections to carry back to the peer

Their citations hold. Three refinements, none of which weakens the finding, and the third of which
strengthens it:

1. **Their non-test grep list is one line short.** It omits `work.go:76`, the
   `p.OwnershipKey == ""` check inside `WorkPacket.Validate`. Immaterial to the conclusion, but the
   list should be six entries, not five.
2. **The consequence is narrower than stated, in one respect.** `OpenSession` has exactly one
   caller outside the package: `cmd/zeo/organization.go:106`. The daemon and the operator API do
   **not** open sessions at all — meetings reaches only `AdmitPacket`. So "Tuesday's successor can
   never open a session" is true of the CLI path, which is the only path that consumes a key today.
3. **The consequence is broader than stated, in a respect that matters more.** The peer's case
   needs a successor on a later day. It does not. See section 3, defect A: **one interrupted
   command is enough**, with no successor and no second day.

## 3. Two additional defects, in the same lines

**A. The ownership claim is the only non-re-entrant, non-atomic record in the package.**
Every other record goes through `writeWork` (`work.go:170-193`), which reads the existing file
first, returns `AUTHORIZED` on byte-identical content, and quarantines only a genuine conflict.
The ownership claim bypasses it and calls `writeExclusive` directly, so the **same session**
re-opening is refused. Worse, the claim lands at `:127` and the session record at `:130`: an
interruption between the two leaves the key claimed with **no session record naming its holder**.
The packet is then unopenable by anyone including its own owner, and `LoadSession` cannot resolve
who holds it. The information needed to make this re-entrant is already written into the file —
`session.SessionID+"\n"` at `:127` — and is never read back by anything.

**B. `ownership_unavailable` conflates at least three conditions, because the error is discarded.**
At `:127-128` the `writeExclusive` error is thrown away and replaced with one code. It therefore
covers: held by a live seat; permanently orphaned; and any non-`EEXIST` failure — a permission
error, a read-only filesystem, `ENOSPC`, a malformed root. **A full disk is currently reported as a
contended lock.** The caller cannot choose a response because the refusal does not distinguish
retry-later from ask-for-a-reclaim from fix-your-disk.

## 4. Why the suite is green while the defect is demonstrable

Stated plainly because this program has shipped this exact failure before. `work_test.go` has a
test named `TestOccupancyRequirementsAndOwnershipRefuse` (`:49-73`) that *does* exercise the
ownership refusal — it opens a session and asserts the second is REFUSED. It passes, and it is
correct, and it proves the fence works. What no test in the package does is present a root that
**already holds a claim from a prior run**, because every test begins `s := Store{Root: t.TempDir()}`.
The fixture shape is a virgin root; the production shape is a root that has been accumulating since
the daemon was installed. The suite cannot see the defect because the suite never builds the world
in which it occurs. That is the fixture-versus-behaviour-space gap, and section 6's test 4 is
written specifically to close it.

## 5. The design

**The guard stays.** `O_EXCL` is what makes double-ownership mechanically impossible and it is not
the defect; the missing counterpart is. Nothing below removes it, and nothing below deletes or
rewrites a single existing byte.

**The design is not invented.** This repository has already solved this problem twice, and the
right move is convergence, not a third dialect:

- `organization.Cutover` (`organization.go:204-263`) replaces a seat binding via a **superseding
  append** under a flock, fenced on `SupersedesEventID` and `LeaseEpoch+1`, proven by a **readback**
  that exactly one binding is active, with five distinct refusal codes. Its own doc comment states
  the doctrine outright: *"There is no release-first operation, so no authority-vacuum state
  exists; the superseding append makes old and new authority mutually exclusive."*
- `internal/authorization` (landed by runtime-bridge-supervisor SOW-35) applies that same shape to
  the attempt slot: an append-only `OwnershipRecord` chain, a **store-minted** generation that no
  caller can move backward, a non-reusable `ClaimantRuntimeID` owner token explicitly distinguished
  from any live process or session, `TransferOwnership`, and `appendAndVerify`
  (`controller.go:198-401`, `types.go:338-384`).

The five points, resolved:

**(1) Who releases, and when.** Not the dying process — graceful shutdown is the easy case and it
is not the case that matters. Three recorded acts, none inferred: a **graceful close** by the
holder, gated by the same `ValidateEffect` capsule-and-subject check `OpenSession` already
requires, so a foreign seat cannot close your key; an **authorized reclaim** for the dead-seat case
(see 2); and, as the primary operation, a **handover** (see 3). A release path that requires the
dying process to cooperate would not solve the reported failure, so the reclaim path is the load
bearing one and it requires nothing from the predecessor at all.

**(2) Crash recovery without a live-liveness oracle. There must not be one, and here is why.**
Both available oracles are wrong for this asset, each for a different reason, and both are already
in this repo so the temptation is real. **PID** — `internal/migrate/apply.go:1355-1370` does exactly
this, `kill(pid,0)` via `processAlive`. After PID reuse a dead holder's pid may be alive as an
unrelated process and the lock is refused forever; after a reboot the recorded pid means nothing at
all, yet the check still runs, and on a fresh boot low pids are very likely live, so **a reboot
makes every stale lock look held**. **flock** — `internal/service/fence.go:41` is correct for the
coordinator, because the coordinator is a daemon that stays running. `zeo organization open-session`
**exits immediately**. A flock would evaporate the instant the CLI returned. This is the trap, and
it generalizes: **ownership here is not process-scoped.** A seat holds a key across sessions,
machines and reboots by design, so process liveness is not merely unreliable, it is the wrong
question. `internal/authorization` reached the same conclusion in its own words: `ClaimantRuntimeID`
"names WHO logically holds this attempt slot, not which live process/session is currently running."
Recovery is therefore an **authorized, recorded act**, fenced on the predecessor's identity —
which is precisely how `Cutover` recovers from a predecessor that never participates. **And no
TTL.** A wall-clock expiry would hand a key to a successor while the holder may be merely `PAUSED`,
a legitimate declared occupancy state (`work.go:85`) — reintroducing double ownership, which is
strictly worse than the bug. This package refuses to guess on principle: `OccupancyClockFor` skips
an unparseable timestamp rather than estimating, because, in its own comment, *"a clock built on an
unparseable timestamp would be a confident wrong number, which is worse than a gap."* A TTL is that
confident wrong number.

**(3) Handover versus release: not the same operation, and the distinction is already ruled.**
Release-then-acquire has a window in which nobody holds the key and any third party may take it.
`Cutover`'s comment rejects it by name. So **handover is primary**: a successor appends a record
that supersedes the predecessor's, naming it, at generation N+1, under the lock, proven by
readback — there is never an unheld instant. **Release-to-nobody is the lesser, separate
operation**, correct only when there is no successor yet, and it leaves the key explicitly
`RELEASED` at generation N so the next claimant takes N+1 rather than racing.

**(4) Distinguishability — the refusal stops lying.** `ownership_unavailable` splits, and the
discarded error is no longer discarded: `organization.ownership_held` — a live claim by another
session, **transient**, diagnostics naming holder seat, session, packet, generation and claim time,
the same way `dispatch.py` reports "held by {execution_id}"; `organization.ownership_contended` —
lost the race for the same generation, **transient**, re-read and retry; `organization.ownership_unwritable`
— a non-`EEXIST` failure with the wrapped error, **terminal and nothing to do with ownership**;
`organization.ownership_claim_unreadable` — a claim exists but does not parse, which is **refused
and quarantined, never assumed stale**, following `apply.go:1359`'s "unknown ownership format" and
this package's own `quarantine` idiom. `ownership_unavailable` is not deleted — append, do not
revert — it is documented as superseded with a pointer to the split.

**(5) Existing records, and today's stuck keys.** Zero data movement, by construction. Today's
`ownership/<key>` regular file **is** generation 1 — it is left exactly where it is, byte
untouched, forever. Its content is `<session-id>\n`, which is precisely enough to reconstruct a
generation-1 claim: `LoadSession` resolves that id to its `PacketID` and `Seat`, so a legacy
holder becomes **nameable** in a refusal that today is anonymous. Generations 2 and up live at a
sibling path so the legacy filename is never contended (keys legitimately contain `/`, as
`rasa/outreach` does). A key stuck today therefore unsticks through the same authorized reclaim as
everything else, with no migration, no backfill, and no design that only works for keys created
after the fix. Containment against `q3` is applied at the same time, since the design touches the
join.

## 6. Behavioral proof, specified for isolated CI, NOT run here

Per Master's standing instruction of 2026-09-11, nothing was executed on this host. These are
written to **fail at `zero-employee@5c83e9f8` before any change**, which is the only kind of test
worth writing here:

1. `TestOwnershipKeyIsReleasableAcrossSessions` — one root; open on key K; release; open again on
   K. **Fails today** at the second open. This is the Monday-Tuesday case.
2. `TestOpenSessionIsReentrantForTheSameSession` — call `OpenSession` twice with the identical
   session. **Fails today.** This is defect A, and it needs no successor.
3. `TestOwnershipRefusalNamesHolderAndSeparatesHeldFromUnwritable` — diagnostics carry the holder;
   an unwritable ownership dir yields a distinct code. **Fails today**, one opaque code.
4. `TestLegacyOwnershipFileIsHeldNotOrphaned` — **the anti-fixture test.** Pre-create
   `ownership/K` as a regular file containing a session id, the shape production actually has, then
   attempt a successor: refused as held, naming the holder, and succeeding after an authorized
   reclaim. This is the test whose absence lets a green suite coexist with the defect.
5. `TestOwnershipKeyCannotEscapeTheRoot` — key `../escape` refused, nothing written outside root.
   **Fails today** (`q3`).

And the fence must be **proven retained, mechanically**: `TestOrganizationNoConcurrentOwnership`
(`cmd/zeo/organization_test.go:267`) and `TestOccupancyRequirementsAndOwnershipRefuse`
(`work_test.go:49`) must pass unchanged. A design that fixes succession by weakening exclusivity
fails, and these two are how that is caught rather than argued.

## 7. What I did not do

No code changed. No test run. No live runtime state read, touched, repaired or deleted. No
`ZEO_RELAY_ROOT` altered. No hook bypassed. No push. `q3` and `q4` are real defects in the lines I
was reading and are **recorded, not fixed** — fixing an unrelated thing found in passing is scope
creep however tempting, and `q1` is a shared contract that is not mine to settle.
