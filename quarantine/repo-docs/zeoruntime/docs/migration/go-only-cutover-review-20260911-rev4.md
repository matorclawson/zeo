**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Independent review of held-directory custody and restoration epochs

Reviewed source: `7fac63dda01b5ffefbcff5a21f81945b37dc9e3e`, including
`56e12e1`, `06d3113`, and `e0a4a4a`. References below identify this exact source.
This continues [revision 2](go-only-cutover-review-20260911-rev2.md) and
[revision 3](go-only-cutover-review-20260911-rev3.md). The reviewer is the
delegated authoring-migration worker, independent of the cutover implementation.
Only source was inspected; no host build, candidate execution, service command,
or filesystem interruption experiment ran. This is not elders acceptance,
native qualification, or a claim that the newly described schedules were executed.

The restored-writer epoch defects are addressed in the source. Filesystem
custody remains incomplete: operation-local descriptors improve protection, but
transition-wide mutations can reacquire a substituted directory, and staged
bytes can change before publication. Those findings remain open at this source.

## P2 — Transition-wide directory custody still has a check/reopen boundary

`transition.go:44` retains directories through `holdDirectories`, but that helper
returns a checker and cleanup closure rather than handles consumed by the file
operations. `Journal.append` checks that retained custody at `state.go:165`, then
calls `persist` at line 172. `persist` opens the directory again from the absolute
pathname at `io.go:221`. It does not use the directory held by setup.

Concrete schedule:

1. Setup holds directory D and `Journal.append` completes its first custody check.
2. Another same-UID actor renames D and installs a different owned directory at
   the original path before `persist` opens its directory.
3. `persist` opens the replacement, validates its own newly acquired inode, and
   publishes the event there.
4. The second setup-custody check fails, after the replacement directory has
   already been mutated.

This is not the original within-operation ancestor exchange: the new descriptor
operations correctly remain relative to whichever directory they acquired. The
problem is acquiring a different directory after the transition already accepted
custody of the first. Other filesystem helpers likewise acquire independent
handles. A post-publication error reports uncertainty but cannot make the wrong
directory write disappear.

Required change/proof: carry the setup-held directory handles into journal and
transition reads, writes, replacement, and sync, preserving identity across those
calls. In an isolated test, exchange D after the global check and before the
filesystem operation starts, then assert no file is published into the replacement
directory. A wrapper around `j.checkCustody` that performs the real successful
check and then exchanges D can exercise this exact boundary deterministically.
`TestPublicationRejectsAncestorExchangeAndKeepsCleanupAnchored` only exchanges
the ancestor after an operation has already acquired its own descriptor.

The retained policy also loses the stricter private-directory invariant.
`privateDirectory` requires operator ownership and no group/other permission
bits (`io.go:247`). Later `directoryHandle.check` applies only `validDirectory`
(`anchored_io.go:151`), which allows group/other read and search permissions.
Changing the runtime or cutover directory from 0700 to 0755 therefore passes the
held checker. Retain the private policy for those specific handles and test this
permission transition. This is a demonstrated predicate gap, not a claim that
0600 snapshot contents became readable through that directory change alone.

## P2 — Held directory identity does not bind the published staged bytes

Two concrete schedules remain possible without exchanging any directory:

* `replaceVerifiedBefore` reads and verifies the staged file at `io.go:316`.
  `d.read` closes its file descriptor before returning. At `beforeReplace`
  (line 325), replace only the staged leaf with another regular file containing
  different bytes. The directory check at line 330 succeeds, and `Renameat` at
  line 333 overwrites the destination with those bytes. The digest check at
  line 343 refuses only after the destructive mutation.
* `directoryHandle.publish` writes and syncs its temporary inode, then calls
  `beforePublish` at `anchored_io.go:255`. Rewrite that same inode in place through
  its staging name. `checkFile` compares device/inode/type, not content
  (lines 192–206), so the check at line 260, `Linkat` publication at line 263,
  and final check all succeed while the published bytes differ from `data`.

Both existing hooks make these source hypotheses directly falsifiable in the
isolated venue. For replacement, require an error with the original destination
unchanged. For publication, require refusal without a final event file; also
retain the existing crash-after-publication proof for unmodified complete data.
The current ancestor-exchange tests do not exercise either same-directory case.

Retain and validate the staged inode and its expected bytes through publication
and replacement. However, another unrestricted same-UID process can still write
an owned inode or replace a pathname between any two checks. Extra reads alone
cannot establish an atomic adversarial same-UID integrity guarantee. The principal
must make the enforceable writer/trust boundary explicit; the review does not
silently exclude the same-UID concurrency named in revision 2. Native commands
that consume pathnames also retain an observation-to-use interval despite the
new runner's before/after custody checks.

## Restored custody epochs: source-level disposition

The original P1 scenario is addressed. `ensureSnapshot` at `transition.go:131`
compares the most recent bound snapshot event with the latest fence. A later
fence receives a new immutable epoch filename, and the next preservation event
binds its digest and fence sequence. `verifyRecordedSnapshots` checks every
recorded epoch. Consequently the first queued-A snapshot cannot substitute for
the later snapshot containing acknowledged A and newly accepted B. The real relay
checks reject terminal-state rewind and load each captured message by identity.

The stopped-restored-writer path is also addressed: `Recover` records a fresh
fence when restoration or reconciliation occurred after the previous fence even
if both writers are already absent (`transition.go:414`). The new snapshot then
captures that writer's accepted work before another candidate start.

Revision 3's crash-before-binding restoration dead end is addressed at
`transition.go:305`. When a prior snapshot exists but predates the latest fence,
`restoreOld` first proves both writers absent and calls `ensureSnapshot` before
restoring the old launch configuration or bootstrapping it. An already published
but unbound epoch file is loaded and verified before its event is bound. Current
epoch checks were retained rather than weakened.

`TestRestoredOldWriterCreatesFreshRelayCustodyEpoch` uses the actual relay store
and an effect-counting transport. Its cases cover preservation, a stopped restored
writer, rewind of A, and loss of B. They assert a new epoch, unchanged original
snapshot, no readiness for corrupted state, and no extra bootstrap/effect.
`TestRestoreOldCompletesCrashBeforeLaterEpochBinding` adds a manufactured second
fence and verifies fresh appended work before restoration. That test is relevant,
but it does not execute the complete running/stopped writer × pre-publication/
post-publication-before-binding interruption matrix requested in revision 3.
Those cases, including retained A/B and exact advertised recovery actions, still
need isolated behavioral evidence. No execution receipt for this source was
provided to this reviewer.

## Disposition

The held-descriptor implementation addresses the earlier single-operation
ancestor-exchange tests and keeps cleanup relative to the original directory.
Atomic no-replace publication still protects against partial final files in the
absence of concurrent staged-byte mutation. Restoration epochs have the intended
source-level behavior. The two remaining filesystem findings and the explicit
qualification gaps prevent this review from closing daemon cutover acceptance.
