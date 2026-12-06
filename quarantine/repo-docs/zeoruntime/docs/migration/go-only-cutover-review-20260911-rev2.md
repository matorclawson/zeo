**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Independent daemon cutover fix review

Reviewed source: `642348808eb2012b2c37d4b31208cf097a819b65`, including the
daemon changes authored as `3d9eef3`. All source references below refer to that
exact integration commit. This follows
[the first review](go-only-cutover-review-20260911-rev1.md); it does not replace
its historical record. Reviewer: delegated `orientation_migration` worker,
independent of the cutover implementation. This is a source review, not an
elders approval or native qualification. No candidate builds, tests, service
commands or interruption experiments ran on HOST. CI authorization is outside
this review and has a separate owner.

## Findings

### P1 — A second fence reuses the first accepted-work snapshot

`internal/runtimecutover/transition.go:120` loads the fixed
`accepted-work.json`, verifies its old entries and returns at line 137 whenever
any `accepted-work-preserved` event exists. Restoration events explicitly permit
`resume-candidate` at lines 271, 277 and 290. That action fences a running old
writer again, then calls the same `ensureSnapshot` at line 357. It never captures
work accepted or delivery metadata advanced during that restored writer's tenure.

Concrete falsification scenario:

1. Start with queued relay message A; apply reaches the snapshot and interrupts
   before candidate bootstrap.
2. Authorize `restore-old`, let the restored old writer deliver and acknowledge
   A, and accept new message B.
3. Authorize `resume-candidate` against the current event. Its second fence
   retains the original snapshot with A queued and B absent.
4. A faulty candidate or interrupted state migration rewinds A to its original
   queued record and loses B. The preservation check still accepts that state:
   `state.go:77` only visits captured rows, while `relay_state.go:58` checks
   terminal-state and attempt monotonicity against A's original queued record.
   A can consequently produce a second delivery effect without the cutover
   preservation gate detecting the regression.

This is an inadequate recovery guard, not a claim that the reviewed transition
itself deletes messages. The observable goal includes detecting accepted-work
loss and repeated effects through recovery. Preserve each newly fenced tenure
with a distinct immutable snapshot and journal binding, and make readiness use
the relevant latest boundary. Alternatively, make restoration terminal for this
plan and remove the advertised resume action; that is an explicit product
decision, not an implementation shortcut.

Required isolated proof: use the actual `relay.Store` and transport that counts
effects without deduplication across restore, new acceptance/acknowledgement and
resume. Both loss of B and rewind of A must fail. The existing pre-fence test at
`crash_recovery_test.go:126` independently exercises one action per fixture; it
does not exercise this sequence.

### P2 — Ancestor custody remains a check followed by a separate path lookup

`io.go:94` validates directory ownership/mode using `Lstat`. It does not retain
directory handles. `publishExclusive` subsequently resolves the absolute parent
again for `CreateTemp` at line 235, both link operands at line 261 and directory
sync at line 264. `replaceVerified` independently resolves the staged and target
names in `Rename` at line 350 after digest verification at line 347.
`ReadRegular` line 119 and lock acquisition line 363 only apply `O_NOFOLLOW` to
the final path component.

The mode restriction prevents a different unprivileged UID from exchanging an
operator-owned directory. It does not prevent another process of the operator's
UID from exchanging it during the operation. In this runtime, that includes
processes using the operator's filesystem permissions; the advisory cutover lock
is not mandatory for them.

Concrete falsification scenario: stage and verify a replacement in directory D;
exchange D for another directory after verification but before `Rename`, with
the same staged basename and different bytes. The rename overwrites the new
target with unverified bytes. The final digest check can return an error, but
that happens after the destructive mutation. For journal publication, the
existing `beforePublish` hook permits a deterministic equivalent: exchange the
parent, place a different inode under the known staging basename, then observe
that `Link` publishes that replacement inode rather than the inode just fsynced.

Retain validated directory descriptors through opens, publication, replacement,
locking and directory sync, and bind source publication to the verified inode.
Verify that the approved installation location still denotes the held directory
before any path-based external service command. The necessary concurrency model
must be explicit; holding a descriptor alone does not prevent an authorized
same-UID writer from modifying a writable inode's contents.

Required isolated proof: exchange an ancestor after validation and before each
mutation; assert no unverified bytes reach either the original destination or
the exchanged one. `TestCustodyRejectsReplaceableAncestors` at
`crash_recovery_test.go:196` changes a mode before entry and cannot falsify this
race. Finding 6 from revision 1 therefore remains open for filesystem custody.

## Disposition of the six claimed fixes

| Claim | Source-review result and remaining proof |
| --- | --- |
| Atomic journal publication | Addresses partial final files: fsynced temporary inode precedes atomic no-replace link; pending files do not match the journal glob. Crash-after-link leaves complete bytes, and retry reads the committed event. Directory-exchange finding above still applies. |
| Unique readiness receipts | Addresses failed receipt and receipt-before-event retry collisions: a fresh 128-bit nonce names each attempt; successful event records its exact receipt basename. The previous attempt remains evidence. |
| Restoration authorization | Addresses apply-only restoration: `restoreOld` checks the separately signed `restore-old` action before plist mutation or bootstrap, including Apply's failure path. |
| Pre-fence recovery | Addresses the original dead end: verified original writer can be reconciled without bootstrap, or fenced for candidate recovery. Its new restore/resume sequence exposes the snapshot finding above. |
| Replacement staging | Addresses interrupted complete staging files: `reconcile` accepts the existing file only at the expected digest, while interrupted exclusive publication leaves an ignored random pending file. Matching complete staging can be reused. |
| OS paths and custody | `launchctl` and `ps` are translated to fixed `/bin` paths in `ExecRunner`; previously absolute system tools stay absolute. Directory ownership checks improve the static precondition, but do not hold custody during mutation. |

The new tests provide source-visible scenarios for journal interruption,
readiness retry, apply-only authorization, individual pre-fence recovery actions
and staged replacement reuse. Execution results were not supplied to this
reviewer. Accepted-work integration tests still use injected process observations
and readiness. They do not establish native launchd interruption, actual binary
readiness, filesystem race resistance or receiving-machine qualification.

The reviewed changes cannot close daemon cutover acceptance while the two
findings remain open. Route fixes back for independent source review and run the
specified behavioral checks in the approved isolated venue.
