# Private continuation recovery publication — source slice

sow: zeoapp-SOW-33

Builds on b01fa2e07d3ce5e524cc3f362410936327a90035, agreed recovery schema
0b411270 and catalogue source agreement98be2c08 (carried throughbc82).
The pure budgetbc82 and later codec fixture refinements remain separately
reviewable prerequisites. This slice is a source candidate, not native acceptance.

## Resulting storage behaviour

`OperatorNewsletterRecoveryFiles` adds one synchronous exclusive transaction for
private recovery DATA. The dedicated root directory's nonblocking flock covers
root/issue identity checks, complete bounded catalogue restoration, worst-case
capacity check, preparation callback (where the new input ID may be allocated),
fresh re-accounting, exact write and final directory sync. No reusable lease or
reservation token escapes the operation. Cooperating App processes must use this
same root lock; busy refuses before the callback. The lock is deliberately
root-wide, so separate issues serialize rather than competing against an
incomplete per-issue lock-file namespace. A same-user noncooperating writer is
not excluded by advisory flock; this is not a security boundary against that user.
The directory-lock and directory-sync behaviour on the admitted APFS venue is
not yet executed. Unsupported primitives hold; no platform compatibility receipt
is claimed. [Apple's flock reference](https://developer.apple.com/library/archive/documentation/System/Conceptual/ManPages_iPhoneOS/man2/flock.2.html)
describes advisory cooperation, not protection from nonparticipating writers.
[Apple's fsync reference](https://developer.apple.com/library/archive/documentation/System/Conceptual/ManPages_iPhoneOS/man2/fsync.2.html)
distinguishes host flushing from the stronger device-flush request.

A prepared attempt returns its frozen original even if publication is uncertain.
The caller must retain that value, present the fixed hold and reconcile the SAME
original; never allocate a replacement merely because the file result is unknown.
`keepPrepared` reconciles/persists those frozen bytes without allocating an ID.
`keepObservation` preserves a canonical observation, including malformed bounded
evidence. An exact already-retained observation at its count cap reuses its file
without consuming another slot. Changed same-name bytes never overwrite history.
A complete catalogue is required even for exact reconciliation: this is conservative
while any corrupt, unknown or hidden leftover entry remains.

The storage API does not verify current body-store history. Its future editor
caller must validate the saved body/history binding during preparation; the
codec's saved reference is not proof that the body exists. Nothing here grants
freshness or makes a stored batch eligible for export/retry.

The write sequence is a private0600 temporary regular file, F_FULLFSYNC of that
file, `renameatx_np(RENAME_EXCL)`, then F_FULLFSYNC of its containing directory.
The existing recovery-only helper falls back to fsync only for ENOTSUP, EINVAL
or ENOTTY, retries EINTR and refuses other failures. V1 publication/sync behaviour
is unchanged. Root/issue directories are0700 and no-follow descriptor opens,
owner/mode/link checks and path identity revalidation surround publication.
Exact reconciliation re-reads and syncs the existing file plus containing directory.
The recovery-only listing counts examined UTF-8 names in an array before any Set
normalization, opens an independent directory description and holds at its bound.
The v1 listing helper is unchanged. Container growth is checked before making a new root/issue entry, so creation
does not itself reach the conservative4096-name bound. No limit is increased.

A failure before rename preserves its unique hidden temporary for accounting and
explicit later inspection/removal; no automatic cleanup or historical deletion.
A failure after rename is uncertain durability, not reported success; the final
exact bytes remain available for reconciliation. Case aliases, replaced paths,
unsafe modes, symlinks, incomplete accounting and bounds hold. Atomic no-overwrite
is not a general CAS against arbitrary same-user changes after final validation.

Diagnostics emitted by this storage boundary are fixed enum codes only, never
producer errors, parser excerpts, raw subject/body/HTML/evidence or short-field
hashes. The attempt's description/debugDescription is also code-only. Test hooks
are compiled only with `ZEO_NEWSLETTER_RECOVERY_TESTING` and can inject a failure
or path change; they cannot skip a production syscall or supply a success result.

## Authored native checks — NOT RUN

`newsletter-recovery-files-test` is additive to `make verify` and retains the
existing ENG-UK-0006/zeobuild/toolchain guards. It authors real private-fixture
filesystem checks for:

- exact prepared bytes, stage ordering and0600/single-link publication;
- idempotent reconciliation and same-name/different-byte preservation;
- actual persistence diagnostics on success, malformed-catalogue restoration and
  arbitrary preparation error, with separate body/subject/HTML/index/envelope
  and producer-reason sentinels;
- failure before file sync, after file sync and after rename, including retained
  temporary accounting, frozen-original return and no replacement-ID callback;
- a second descriptor's held root lock refusing before ID allocation;
-64-observation reuse,65th refusal,32-preparation refusal before callback;
- existing unsafe permissions and symlink issue refusal without repair;
- an independently created final at the rename boundary, and a replaced root;
- body history and v1 namespace preservation.

These are authored tests, not results. The rename-boundary conflict check is a
meaningful negative control for replacing RENAME_EXCL with an overwriting rename;
no such control, compilation, mutation or filesystem fixture has been executed.
The boundary hooks do not simulate kernel F_FULLFSYNC errno behaviour or power
loss. Actual sync-error/fallback execution and crash/restart qualification remain
native follow-ups. Existing v1 compatibility and full native suites also remain.

## Limits and next acceptance

No UI, shared export, owner exchange, approval/permit, receiver or production
writer is wired. There is no deletion action, external recovery-copy destination
or new-ID workflow in the editor yet. `newsroom-current-retry-v1` remains unavailable;
no current readback or outbound retry is inferred from private persistence.
Native admission remains START_REFUSED for the preserved original a7/executor271cf;
this source does not submit, replay, substitute an actor or claim allocation.

Run source-static checks and route the exact committed diff for independent
C4/C5 review. Require an adopted native route before compiling/executing any
candidate, then qualify the full gate, recovery failures and actual editor
receiving before describing this as usable delivery.

## Council P2 follow-up to70db — source only

Council review `msg-zeocouncil-zc-zeoapp114-70dbabfc-publication-amend`
rated the publication slice AMEND with two P2s/no P1 and the budgetbc82 AGREE.
This follow-up preserves changedPath, unsafePath, nameCollision and unavailable
as their own diagnostic codes. Container bounds have a distinct containerBound
code: route to the receiving owner for growth/indexing repair, never tell the
operator to delete issue history to fix a parent/root container bound. Safe
unknown/corrupt/temporary entries still hold retention until explicit removal;
unsafe custody with unknown byte coverage holds unsafePath instead.

Authored native regressions now assert exact diagnostic mappings and changed-temp
code; pre-ID wrong-issue rejection with no original; issue/final case collisions;
new4096-root-entry prevention before callback; re-accounting after make inserts a
stray or32nd preparation (original retained); and the exact retentionHold after
failed temporary publication, distinguishing it from a leaked busy lock.
All these test sources remain NOT_RUN, including the kernel/lock/error cases.

**Rollout condition:** no production caller may use this writer before an explicit
safe deletion route ships and is qualified, or Council separately agrees a rule
for cleaning this lane's own temporaries. Current production callers: none.
An incomplete temporary currently blocks even reconciliation of the frozen
original, so source agreement must not be represented as a usable recovery UI.
