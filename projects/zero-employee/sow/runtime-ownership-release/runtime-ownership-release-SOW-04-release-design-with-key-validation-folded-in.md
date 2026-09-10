---
sow: runtime-ownership-release
rev: d
n: 4
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 902037eb
resume_cost: 0
created: '2026-09-11'
updated: '2026-09-11'
supersedes: c
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "Master ZEO Runtime four rulings 2026-09-11 correlation corr_runtime-recovery-20260910: adopt the Cutover pattern not internal/authorization's current code, no TTL ratified, the unvalidated ownership key is now in this stream's scope, and reclaim authority is named not minted; deliver the design with validation folded in and the five failing tests specified for isolated CI"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: f7d33209
last_head_work_repo: 5c83e9f8215e3d629a2d8d77d76036e59969a409
open_questions:
  - id: q1-third-implementation-or-shared-contract
    status: RESOLVED
    text: "RESOLVED by Master ruling 1 of 2026-09-11. Adopt the PATTERN from organization.Cutover, superseding append under flock with an epoch fence, readback proof and explicit refusal codes. Do NOT build on internal/authorization's current implementation, which root has demonstrated carries three live defects: transfer accepts no expected generation, assignment restriction is lost through transfer, and validateDelegation permits widening. Coordinate the CONTRACT with runtime-bridge-supervisor so there is one and not two; take a code dependency only after those three close. Master owns that sequencing. Section 3 of this SOW records how this design closes all three rather than inheriting them."
  - id: q2-reclaim-authority-seat
    status: RESOLVED
    text: "RESOLVED by Master ruling 4 of 2026-09-11. Reclaim is an authority act and belongs behind the same grant path this correlation is repairing, never a new self-authorizing capability inside internal/organization. Design the mechanism, name the authority it requires, mint nothing. Section 6 does exactly that, expressed as a consumed interface with no implementation in this package."
  - id: q3-ownership-key-is-unvalidated-path-input
    status: OPEN
    text: "MOVED INTO SCOPE by Master ruling 3 of 2026-09-11, on the reasoning that any ownership-key design must validate the key anyway so fixing it separately would be the artificial split. The exploit path is stated in full in section 2 of this SOW so it survives even if this design is deferred. Remains OPEN as work, not as a question: it is designed here and unimplemented pending ruling 1's contract coordination."
  - id: q4-occupancy-has-no-transition-mechanism
    status: OPEN
    text: "Unchanged from SOW-01 and not touched. ENDED is unreachable for any attempt not born ENDED, so the natural release trigger does not exist as a reachable transition and this design deliberately does not depend on it. Still needs a ruling and probably its own stream."
  - id: q6-cutover-receipt-booleans-are-literals-consumed-as-evidence
    status: OPEN
    text: "Master directed this stay reported and not fixed; it has a contract owner. Master is carrying the governing line forward for this whole class: never from the write's own reported success. Recorded here so the pointer is not lost."
  - id: q8-record-ids-are-the-same-traversal-class-and-are-NOT-in-scope
    status: OPEN
    text: "NEW, found while designing the key validator, REPORTED AND NOT FIXED because Master ruled the ownership KEY into scope specifically and widening to the whole class without a ruling is the unilateral scope creep the doctrine bans. writeWork builds its path as filepath.Join(dir, id+'.json') at work.go:179 where id is a caller-supplied record id, and every id validator checks only non-emptiness: PacketID and OwnershipKey at work.go:76, SessionID at work.go:116, AttemptID PacketID SessionID Seat at work.go:82, EventID at work.go:140, checkpoint id at work.go:162. A record id containing path separators therefore escapes the work directory exactly as the ownership key escapes the root. It is STRICTLY WEAKER than the ownership-key vector because writeWork appends a .json suffix and writes canonical JSON rather than caller-chosen bytes, and because O_EXCL still prevents overwriting. The segment validator specified in section 2 of this SOW is directly reusable for record ids at the single choke point of writeWork; that is a two-line change for whoever gets the ruling. I did not make it."
next_three_acts:
  - "Master coordinates the ownership-claim contract with runtime-bridge-supervisor per ruling 1, and confirms root's three internal/authorization defects are closed or that this design stays code-independent of that package"
  - "on that contract, implement OwnershipClaim, the four transitions and the key validator in internal/organization, source only, no execution"
  - "hand the five specified tests to isolated CI, confirming each FAILS at zero-employee 5c83e9f8 before the change lands"
ledger:
  - claim: begin-attempt-never-checks-ownership-so-claim-before-session-ordering-must-stand
    state: FINDING
    commit: zero-employee@5c83e9f8
    gate: "source read of the invariant a proposed reordering would have broken, at a trunk-current tree per SOW-02"
    check: "cd /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2 && sed -n '132,137p' internal/organization/work.go -> BeginAttempt validates only that the attempt's SessionID, PacketID and Seat match the session it was handed, then writes. It never consults the ownership claim. A session record is therefore de-facto authority to begin an attempt, and that is safe today ONLY because work.go:127 writes the claim BEFORE work.go:130 writes the session. Reordering to fix the wedge would have silently created a path where an inert session begins an attempt."
  - claim: ownership-key-traversal-is-arbitrary-file-creation-with-caller-chosen-content
    state: FINDING
    commit: zero-employee@5c83e9f8
    gate: "source read establishing the full path from caller-supplied field to filesystem write, at a trunk-current tree per SOW-02"
    check: "cd /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2 && sed -n '75,79p;116,118p;123,128p' internal/organization/work.go && sed -n '405,412p;427,440p' internal/meetings/store.go -> WorkPacket.Validate checks OwnershipKey only for emptiness; OpenSession checks SessionID only for emptiness; work.go:123 joins the key into a path, work.go:124 MkdirAll's its escaping parents, work.go:127 writes SessionID plus a newline there. Both the path and the content are caller-supplied, and the meetings API accepts OwnershipKey from a request struct that likewise checks only emptiness."
---

# The release design, with key validation folded in. Four rulings cited, three inherited defects closed.

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** `HELD`

`HELD`, not `DESIGN`: the design is complete and the implementation is a *chosen* wait on Master's
contract coordination under ruling 1, not an external obstruction.

**done_when:** `internal/organization` exposes `OpenSession` re-entrant plus `CloseSession`,
`HandoverSession` and `ReclaimOwnership`, an `OwnershipKey` that refuses traversal at admission,
and the five tests in section 7 pass in isolated CI having first been demonstrated to fail at
`zero-employee@5c83e9f8`.
**restaufwand:** all implementation. This rev is design only. Nothing has been written to the work
repo, which stays frozen.

## 1. The four rulings, cited

**Ruling 1 — pattern from `Cutover`, not code from `internal/authorization`.** Adopted, and
section 3 shows the three defects root demonstrated are *closed by construction* here rather than
inherited. **Ruling 2 — no TTL, no liveness oracle.** Ratified; section 5 states the mechanism that
replaces it. **Ruling 3 — the traversal is mine.** Section 2 states the exploit in full so it
survives deferral; section 4 folds the validator into the design. **Ruling 4 — name the authority,
mint nothing.** Section 6 expresses reclaim authority as a consumed interface this package does not
implement.

I am also carrying forward Master's governing line for the attestation class, because it is the
same line this design turns on: **never from the write's own reported success.**

## 2. The exploit path, stated plainly so it cannot be lost

Three lines, all in `OpenSession`:

- `work.go:123` — `key := filepath.Join(s.Root, "ownership", packet.OwnershipKey)`
- `work.go:124` — `os.MkdirAll(filepath.Dir(key), 0700)`
- `work.go:127` — `writeExclusive(key, []byte(session.SessionID+"\n"))`

`filepath.Join` **cleans** its result, so a key of `../../x` resolves to a sibling of the runtime
root, not to a literal `..` directory. The only validation on the key is `p.OwnershipKey == ""` at
`work.go:76`. The only validation on the content is `session.SessionID == ""` at `work.go:116`.

**Therefore an actor who can admit a packet and open a session can create a directory tree at any
path the daemon user can write, and then create a file there, mode 0600, with a caller-chosen
name and caller-chosen contents.** The content is `SessionID`, which is an arbitrary non-empty
string. Both halves of the write are attacker-controlled.

The key reaches this line from two callers: `zeo organization admit-packet`, which JSON-decodes a
`WorkPacket` from stdin (`cmd/zeo/organization.go:86`), and the meetings API, where
`ReleaseActionRequest.OwnershipKey` (`internal/meetings/store.go:407`) is checked only for
emptiness (`:429`) before becoming the packet's key (`:439`).

**Bounding it honestly, because overstating a security finding is its own failure.** This is not
unauthenticated. `AdmitPacket` and `OpenSession` both call `ValidateEffect`, which requires a live
binding for the seat, a matching capsule id, and a matching observed GitHub numeric subject; the
meetings path additionally requires a confirmed `ActionDecision` carrying a binding receipt. And
`O_EXCL` means an existing file **cannot be overwritten**. So this is a privilege escalation from
*a bound seat* to *arbitrary file creation as the daemon user*, not a remote hole.

That bound does not make it small. The constraint is only that the target must not already exist,
and the interesting targets on this host do not: a `~/Library/LaunchAgents/` plist, a shell rc file
that happens to be absent, a git hook in a repository that has none. On a host where this runtime
installs launchd services, arbitrary file creation as the daemon user is a path to code execution
on the operator's next login.

**And the validator is load-bearing for correctness, not only for security** — which is why ruling
3's reasoning that the split would be artificial is right. See section 4.

## 3. Closing the three defects rather than inheriting them

Master's warning is specific, so the response is specific. Root demonstrated three live defects in
`internal/authorization`. Each is closed here by construction, and none of the three requires that
package's code:

**Transfer accepts no expected generation.** Every transition in this design takes an
`expectedEpoch` from the caller and refuses `organization.ownership_fence_lost` unless the
projected head's epoch equals it, checked **under the same lock as the append**. The successor
epoch is `head.Epoch + 1`, **minted by the store**, never a parameter. A caller cannot express a
lower or repeated epoch through the API at all.

**Assignment restriction lost through transfer.** The restriction is never carried in the claim
record, so it cannot be dropped by copying one. Every transition re-derives it from the packet and
re-checks it against the live binding: `ValidateEffect(project, packet.OwnerSeat, capsule,
subject, "")`, exactly as `OpenSession` does today at `work.go:113`. A successor that is not the
packet's owner seat, with a live unrevoked unexpired binding and a matching subject, cannot take
the key regardless of what any prior record says.

**`validateDelegation` permits widening.** There is no delegation here to widen. Authority is not
inherited from the predecessor's claim; it is re-established from the live binding journal at every
single transition. A claim record is evidence of *what happened*, never a grant of *what may
happen next*.

## 4. Validation: refuse, never normalize

**The key is validated as an identifier, not sanitized as a path, and this is a correctness rule
before it is a security rule.** Sanitizing — stripping `..`, cleaning separators — would silently
rewrite a caller's identifier, and for an *exclusion* primitive that is a real bug: two distinct
keys that normalize to the same string would put two seats into one lock domain without either
knowing, which is the double-ownership outcome this entire design exists to prevent. So the
validator refuses and never repairs.

`OwnershipKey` is valid when: it is non-empty and at most 200 bytes; it is a `/`-separated sequence
of one or more segments; every segment is non-empty and matches `[A-Za-z0-9._|:@+-]+`; no segment
is `.` or `..`; there is no leading or trailing `/`, no `//`, no backslash, no NUL or control
character, and no segment beginning with `~`. This admits every key shape the repo actually uses —
`rasa/outreach`, `unit2d-iii`, and the sibling implementation's `repository|branch:name` — and
refuses traversal.

It is enforced at **two** layers, and the second is not paranoia:

**Layer 1, at admission.** `WorkPacket.Validate` (`work.go:76`) refuses
`organization.ownership_key_invalid`, so a poisoned key can never be *stored*. Failing at the
earliest boundary matters because a stored packet with a poisoned key is a landmine that fires
later, at a different call site, for a different caller.

**Layer 2, at use.** `OpenSession` asserts the resolved claim path is contained within the
ownership root before writing, refusing `organization.ownership_key_uncontained`, following the
in-repo precedent `ensureContainedDir` (`internal/migrate/apply.go:1310`). **Layer 2 is required
because layer 1 cannot protect packets that are already on disk.** Any packet admitted before this
change carries an unvalidated key, and `LoadPacket` will hand it straight to `OpenSession`. Layer 1
alone would leave every already-admitted packet exploitable. This is the same append-don't-revert
reasoning as section 6's disposition of existing claims: the design must be correct for the data
that already exists, not only for data created after it.

## 5. The mechanism

**Storage.** One immutable record per epoch, at
`<root>/ownership-claims/<key>/<epoch>.json`, each written with `writeExclusive` — **`O_EXCL` is
retained and is still the atomic arbiter** between two successors racing for the same epoch. The
head is the highest epoch present. All read-project-append sequences run inside
`withOwnershipLock`, a flock at `<root>/.ownership.lock` mirroring `withBindingLock`
(`organization.go:436-451`).

**The flock is a critical-section serializer, not the representation of ownership.** Stating it
explicitly so nobody re-derives the error ruling 2 rejects: the lock is held for the duration of
one transition and released; ownership itself lives in the durable record and outlives every
process.

**After every append, a readback.** Re-project the head; if it is not the record just written,
refuse `organization.ownership_exclusivity_unproven`. Mirrors `cutover_exclusivity_unproven`
(`organization.go:243-245`). The transition is proven from the readback, never from the write's
own reported success.

**Transitions.** Every one mints a new epoch, so records stay immutable and the head is always
`max(epoch)`:

- `OpenSession` — head absent gives epoch 1 `HELD`. Head `HELD` by **this same session** is
  **re-entrant**: no new record, fall through to the session write. Head `HELD` by another session
  refuses `ownership_held` with the holder named. Head `RELEASED` at N gives N+1 `HELD`.
- `CloseSession` — graceful, appends N+1 `RELEASED`, gated by `ValidateEffect` so a foreign seat
  cannot close your key.
- `HandoverSession` — appends N+1 `HELD` by the successor, **with no `RELEASED` epoch in
  between**. This is the primary succession operation and it is why there is never a vacuum, per
  `Cutover`'s own doctrine that a release-first operation is what creates one.
- `ReclaimOwnership` — section 6.

**The wedge fix is re-entrancy, and I rejected the reordering that looked simpler.** The obvious fix
for the non-atomic two-step is to write the session record before the claim. **That would have been
a bug**, and the ledger records the check that caught it: `BeginAttempt` (`work.go:132-137`) never
consults the ownership claim, so a session record is de-facto authority to begin an attempt, and
that is safe today *only* because the claim is written first. Reordering would have let a session
that lost the claim race still begin an attempt. So the ordering stands unchanged, and the wedge is
fixed by making the claim record self-describing and the operation re-entrant instead: after a
crash between `:127` and `:130`, the retry finds the head claim naming its own session, proceeds,
and writes the session record. The scarce resource is never consumed by a caller who cannot then
finish.

**Refusal codes**, replacing one opaque code with ten that let a caller choose a response:
`ownership_held` and `ownership_contended` and `ownership_fence_lost` are **transient**;
`ownership_unwritable` carries the wrapped I/O error and is **terminal and unrelated to
ownership**, which is what today reports a full disk as a contended lock;
`ownership_claim_unreadable` **quarantines and refuses**, never assuming stale, per
`apply.go:1359`; plus `ownership_exclusivity_unproven`, `ownership_key_invalid`,
`ownership_key_uncontained`, and `ownership_reclaim_unauthorized`. `ownership_unavailable` is not
deleted — append, do not revert — it is documented as superseded with a pointer to the split.

## 6. Reclaim: the mechanism designed, the authority named and not minted

Per ruling 4, `internal/organization` gets **no new self-authorizing capability**. `ReclaimOwnership`
appends epoch N+1 with `ReleaseKind: RECLAIM`, a mandatory `AuthorizationID` and a mandatory
`Evidence` reference, and it refuses `organization.ownership_reclaim_unauthorized` unless an
injected resolver affirms the authorization.

**The authority it requires, named:** an authorization that (i) resolves to a grant that is
currently valid at the moment of the reclaim rather than merely having once existed, (ii) names
**this specific `OwnershipKey`** rather than conferring a general reclaim power, and (iii) is
attested by a seat other than the one being reclaimed from, so a seat cannot reclaim from itself to
escape its own fence.

**This package implements none of that.** It declares a narrow consumed interface and takes the
resolver as a dependency, so the grant path this correlation is repairing is the single place
authority is decided. That shape is not invented either: runtime-bridge-supervisor reached for the
same construction in `internal/authorization` (`ReceiptResolver`, `MandateLoader` in `resolve.go`)
for precisely this reason, and its SOW-35 recorded the citation format as still open rather than
minting one. Same discipline, same reason.

This is also the complete answer to the dying seat. **The predecessor never participates.** The
successor does not infer death, does not consult a PID, does not wait out a clock; an authorized
party records that the key is reclaimed, and the epoch fence makes the record unambiguous.

## 7. The five tests, specified for isolated CI. NOT RUN.

Each must be demonstrated to **fail at `zero-employee@5c83e9f8` before the change**, and that
demonstration is the point of specifying them now rather than after.

1. **`TestOwnershipKeyIsReleasableAcrossSessions`** — one `Store` root reused. Open session A on
   key K; `CloseSession`; open session B on K. *Fails today:* the second `OpenSession` returns
   REFUSED `ownership_unavailable`. This is the Monday-Tuesday case.
2. **`TestOpenSessionIsReentrantForTheSameSession`** — call `OpenSession` twice with the byte
   identical session. *Fails today:* the second call is REFUSED, though every other record in the
   package is byte-identity idempotent. Needs no successor and no second day.
3. **`TestOwnershipRefusalNamesHolderAndSeparatesHeldFromUnwritable`** — assert the refusal
   diagnostics contain the holding session id; then chmod the ownership root unwritable and assert
   a **distinct** code. *Fails today:* one opaque code for both, and the holder is never named.
4. **`TestLegacyOwnershipFileIsHeldNotOrphaned`** — **the anti-fixture test, and the one that
   matters most.** Pre-create `<root>/ownership/K` as a regular file containing a session id, which
   is the shape production actually has and which no existing test constructs, then attempt a
   successor: expect refusal naming the holder, then success after an authorized reclaim. Every
   test in `work_test.go` starts from a virgin `t.TempDir()`, which is exactly why a green suite
   coexists with this defect. This test builds the world in which the failure occurs.
5. **`TestOwnershipKeyCannotEscapeTheRoot`** — admit a packet with key `../escape` and assert
   `ownership_key_invalid` at admission; separately, hand `OpenSession` a packet loaded from disk
   carrying such a key and assert `ownership_key_uncontained`; assert in both cases that **no file
   or directory was created outside the root**, by snapshotting the root's parent before and after.
   *Fails today:* the packet is admitted, the directories are created, and the file is written.

**And the fence must be proven retained, mechanically, not argued.**
`TestOrganizationNoConcurrentOwnership` (`cmd/zeo/organization_test.go:267`) and
`TestOccupancyRequirementsAndOwnershipRefuse` (`work_test.go:49`) must pass **unchanged**. A design
that fixes succession by weakening exclusivity is a worse defect than the one it fixes, and these
two existing tests are how that is caught rather than asserted.

## 8. Scope and constraints

Nothing executed. No file written to the work repo, which stays frozen. `q8` records a genuine
new finding — the record ids are the same traversal class through `writeWork` — and I did **not**
fix it, because Master ruled the ownership *key* into scope specifically and the validator I
specify here would make it a two-line change at a single choke point for whoever gets that ruling.
`q4` and `q6` remain with their owners. Reclaim authority is named and not minted.
