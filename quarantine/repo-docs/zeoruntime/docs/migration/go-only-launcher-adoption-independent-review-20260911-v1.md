**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Independent launcher adoption source review

Reviewed implementation `eb546efb7f4a4ef6eacf2d16082d9094923c5f8e` and required
follow-up `ee27ab29b8b977ab036f70dc3b2ea48205bde290`. No new blocking defect was
established inside the documented trusted-operator-UID, private pin/journal and
cooperating-installer-lock boundary after the follow-up. This is a source verdict,
not an isolated test pass, receiving-host qualification or authority to change links.
No candidate, build, tests, subprocess probe or installed launcher was executed.

## Required correction included in this verdict

The original `LoadLauncherPlan` returned `p, launcherDecode(b, &p)` in one return
statement. That expression did not explicitly sequence decoding before copying the
returned plan. The follow-up decodes first, then returns the populated value at
`internal/bootstraptools/launchers.go:103`, and strengthens the test to check actual
loaded fields rather than only an absent error. The real CLI apply/recover path uses
this loader. Do not qualify the original commit alone or omit the correction from
the isolated candidate. The author and Principal were notified during review.

## Boundary traced

| Property | Source evidence and result |
| --- | --- |
| Read-only planning | `planLaunchers` opens and examines existing directories, links, pin and manifest. It requires a fresh journal path; it creates neither lock nor journal. The supplied expected absolute old targets must match actual symlinks. |
| Reviewed input | The complete plan includes bin device/inode/owner/mode, both link identities and targets, manifest and binary hashes, revision/version and quiescence reference. The CLI requires a separate plan digest; canonical decode rejects unknown fields, extra values, alternate encoding and duplicate-field encodings. |
| Pin identity | `verifyLauncherPin` checks private owned pin directories, manifest binding, binary digest, mode0700, owned relative alias and clean Go command build identity. `VerifyGoArtifact` reads Go metadata; it does not execute the artifact. The injected inert verifier is package-private and unavailable through CLI flags. |
| Owned destination | `launcherDirectory` opens the actual bin with `O_DIRECTORY|O_NOFOLLOW`, checks owner and write permissions, and compares against the reviewed identity. `launcherLink` requires an owned symlink and exact inode/target. A regular file or same-target different inode refuses. |
| Concurrency | The shared `.zeo-launchers.lock` is opened relative to the held bin descriptor and checked for regular type, owner, mode0600 and one link. Nonblocking kernel flock excludes cooperating simultaneous adopters. Checkpoints confirm the lock entry still names the held inode. |
| Journal publication | `launcherRead` reads a held, non-followed, bounded private regular file. `launcherSave` writes a random exclusive temporary file, syncs complete bytes, publishes with exclusive `Linkat`, syncs the directory, removes only its own temporary name and syncs again. Existing conflicting final evidence refuses instead of being overwritten. |
| Mutation order | Original plan becomes durable; both replacement symlinks are staged and synced; the intent records their actual identities and becomes durable; only then does each descriptor-relative rename occur, followed by directory fsync. The completion receipt follows final identity and pin verification. |
| Recovery | A recover-only call requires an existing durable plan and exact reviewed bytes. Observations must be the recorded old or recorded new identity, and replacement order is enforced. A completed receipt requires both new identities. No rollback of aliases or runtime state occurs. |
| Consumer boundary | `runBootstrap` dispatches the actual `launchers` CLI. `runLaunchers` refuses apply/recover before reading a plan unless consumers-quiesced is acknowledged. It does not itself stop consumers, establish their quiescence or grant authority. Success output is emitted only when ApplyLaunchers returns without error. |

Line references in this review refer to the reviewed snapshots. In the original
implementation, journal publication is at `launchers.go:306`, lock/transaction setup
at `:392`, checkpoints at `:444`, staged intent at `:472`, observation validation at
`:525`, rename at `:588`, and final receipt at `:607`. The follow-up moves subsequent
line positions by three without changing those operations.

## Second invocation and interruption

A second same-plan apply follows the same validation as recovery: it loads matching
plan, receipt and intent, requires both current installed identities, performs no
replacement when already installed, and returns the same receipt. Recovery replay
is explicitly exercised by the added tests; a completed ordinary apply replay is
supported by this source path but is not a separately named test case.

Crashes before a durable plan leave preparation for a subsequent same-plan apply;
recover intentionally refuses to initiate that preparation. Once intent is durable,
forward recovery distinguishes old and new entries by inode and target, including
the mixed interval after the first rename. Orphaned temporary publication evidence
is retained and cannot be decoded as an authoritative final record.

The tests inject interruption at nine boundaries, including after the first rename
and after receipt publication, and repeat recovery. A subprocess exits immediately
after the first durable rename, skipping deferred unlock; its parent must reacquire
the kernel lock and finish the second alias. These are useful actual filesystem and
process test designs, but no results from their isolated execution were supplied to
this reviewer. Power-loss durability is supported by the fsync ordering, not proven
by a process-exit test. There is no explicit crash seam within file publication or
between initial journal creation and plan publication.

## Limits that must stay visible

- The two public names are not replaced atomically as a pair. `zeo` changes first;
  `sow-lint` can still point at the old installation until its own rename. The
  external reviewed barrier must cover the full mixed interval and remain active on
  failure until recovery and final verification. Already running MCP clients and
  services are unaffected by changing a filesystem symlink.
- Descriptor-relative rename protects against a redirected parent pathname. It is
  not an inode compare-and-swap on the destination entry. `validateObserved` precedes
  another pin verification and `Renameat`; a noncooperating same-UID process can
  replace an entry after validation, and rename can overwrite that replacement.
  Existing drift tests inject before validation and do not prove otherwise. The
  implementation document explicitly excludes this stronger adversary. The verdict
  therefore does not grant an unconditional no-wrong-file-overwrite guarantee against
  arbitrary concurrent edits; the cooperating-writer boundary must hold in operation.
- Pin content and metadata checks reopen pathnames; they do not keep the executable
  inode locked against a hostile privileged writer through future launcher execution.
  The content-addressed pin and trusted private installation boundary remain necessary.
- The journal parent is held for fsync, while initial journal creation uses its
  absolute pathname. The journal and bin descriptors are held and rechecked once
  opened. This must not be described as complete ancestor-race immunity outside the
  same documented trust boundary.
- This is adoption of the reviewed legacy pair plus replay of that same transaction.
  A fresh plan after adoption fails its absolute old-target rules because the new
  public `sow-lint` is relative. A future pin upgrade needs its own reviewed lifecycle;
  successful same-plan replay does not demonstrate arbitrary repeated upgrades.

## Disposition

Proceed to Principal-owned isolated package/CLI qualification with both commits.
Preserve the documented trust boundary and external consumer barrier in the actual
admission packet. Suggested focused coverage additions are ordinary completed apply
replay and initialization/publication crash windows; these are coverage limits, not
new source blockers found in this review. No installed consumer, signing, activation,
native custody or broad migration acceptance is asserted here.
