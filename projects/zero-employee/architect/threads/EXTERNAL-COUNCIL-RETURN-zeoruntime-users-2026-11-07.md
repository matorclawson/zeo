# External council return: zeoruntime users and permissions, 7 Nov 2026 (stored verbatim)

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE

Received from the operator in the Architect terminal, about 18:10Z 7 Nov, with the archive ~/Downloads/zeo-council-zeoruntime-users-20261107-v2.zip (copy and sha256 in external-council-zeoruntime-return-20261107/). Operator's words: "We need urgently to integrate and adopt it and start using it". The text below is the council's cover message as pasted, unchanged.

---

Architect,

Review and absorb the attached . This is the external council's cumulative return covering all work since the operator instructed:

> "here is the latest version of the zeoruntime, I want that you understand it and then let's go ahead and implement our user and permission system, also take the opportunity to understand the implementation and carry out any improvements that you consider relevant"

The scope includes the first user/account implementation and the subsequent separation hardening. Hold the council accountable against the concrete claims below. Do not interpret this return as completion of the whole separation programme.

**1. Establish provenance and completeness**

The relevant revisions are:

- Supplied canonical Runtime revision: `532d43af01252fa9640147c6edf7cd8fa2d43f9e`.
- Local source-only import: `902fe9a807cf885fe0f2531db74fddcd0a7b2899`.
- First returned account-layer candidate: `ca398a7339e6c3ece08daa29c61280c5d36233ce`.
- Final cumulative candidate: `5d0bb99ae24c9144caffd316ff4d4c2e76351089`.

The cumulative source delta is 40 changed files, with 5,466 insertions and 5 deletions against the imported baseline.

The archive contains:

- `zeoruntime-src/`: complete final tracked source.
- `zeoruntime-seat-users-20261107.patch`: cumulative delta from the imported baseline.
- `zeoruntime-enforced-admission-incremental-20261107.patch`: second tranche from the first returned candidate.
- `zeoruntime-enforced-admission.bundle`: complete local Git history, including intermediate code subsequently replaced.
- `IMPLEMENTATION-RETURN.md`: current return and explicit unfinished work.
- `IMPLEMENTATION-RETURN-prior-ca398a7.md`: historical first return.
- `CANDIDATE.json`: current implementation and qualification status.
- `verification/`: checks, mutation results, patch reproduction and preserved earlier failures.
- Original `BRIEF.md`, `VERSION.txt`, `context/` and `zeorescue/`.
- `SHA256SUMS`.

`VERSION.txt` identifies the supplied input; `CANDIDATE.json` identifies this return. Historical reports must not override the final source or current report.

**2. Account and permission system implemented**

The council added `internal/seataccess`, exposed through both `zeo seat users` and the standalone `zeo-seat-access` executable.

The implementation provides:

- A root-controlled registry binding seat, host UUID, account, UID/GID, generated user/group identities, provider, instance, generation, allocation, lifecycle state and scratch expiry.
- Strict bounded JSON decoding and exact-hash reviewed drafts.
- Protected authority ancestors, ACL checks, refusal of symlinked or hard-linked authority files, atomic writes, durable journals and mutation locks.
- Registry compare-and-swap updates; retained seats cannot simply disappear from inventory.
- Dedicated account/group provisioning that refuses conflicting or uncertain existing identities.
- Disabled passwords, disabled SecureToken verification, private primary groups, no supplementary groups and a non-login shell.
- Private writable leaves for home, state, scratch, cache, artifacts and repository checkout, with provisioner-owned parents.
- Independent clones rather than shared writable linked-worktree stores. Git commondir and object-alternate arrangements are refused.
- Read-only export verification that checks descendants, rather than trusting only the parent directory's permissions.

The code does not recursively repair ownership across existing drives or silently adopt conflicting accounts.

**3. Storage and allocation implemented**

The council added bounded APFS sparse-image allocation and inspection:

- Decimal 8/16/32/64/128 GB tiers.
- Explicit sector counts for image sizing.
- Ownership-enabled attachment and verification of case-sensitive APFS, source identity, mount identity, volume UUID, backing-file association and capacity.
- Durable allocation receipts and backing device/inode checks.
- Refusal when receipts are missing, corrupt, inconsistent or describe unresolved operations.
- Conservative capacity admission covering outstanding tier ceilings plus 20 GB headroom, accounting for already allocated blocks.
- Held-seat growth with durable intent, process-absence checks, revocation checks and generation advancement.
- Storage snapshots and sizing/recommendation helpers.

This is not a physical APFS capacity reservation against unrelated writers. Automatic disposal, destructive shrink, recursive cleanup and UID recycling were not implemented. Retirement preserves data and capacity reservations.

**4. Launch behavior changed materially**

The original Runtime launcher decorated provider/GitHub identity without establishing an OS-user boundary. The old wake start path could accept a caller-supplied shell command.

The council fenced those paths:

- Production `internal/sessiontools/launch.go` refuses the legacy launch route before provisioning/relay effects.
- `internal/seatwake/run.go` refuses arbitrary-command starts.
- The first implementation introduced private-UID launchd/tmux execution.
- The second implementation removed that execution path. In the final candidate, legacy `run` always refuses.
- Every actor start, including a pilot, now requires the enforced Pomar boundary path.

This is a deliberate compatibility break. Already-running shared-account actors are not stopped by changing source. Do not globally replace the installed Runtime before its callers and receiving integrations have been migrated.

**5. Enforced admission and crash recovery implemented**

The new enforcement model binds the configured adapter, service identity, guest actor identity, environment, scope, incarnation, cgroup key, guest executable, read/write roots and resource limits.

Runtime validates:

- Host, seat, generation, policy digest, operation, nonce and scope identity.
- Observation freshness and bounded lease evidence.
- Exact resource limits and mount-policy digest.
- Nine required actual-identity boundary probe results.
- Complete revocation evidence before accepting a fenced scope.

The configured executable is digest-pinned and root-protected. Runtime invokes it with a fixed argument and drops to a distinct service UID/GID. It does not execute adapter code as root or as the actor.

Durable execution handling includes:

- An execution seal created at initial installation and marked spent before dispatch.
- Prepare/probe checks before start intent.
- Stable operation identity.
- An uncertain start retained as `dispatching`.
- Reconciliation that inspects the original operation instead of resubmitting start.
- Content-addressed observation history, preserving evidence across a crash between history persistence and current-state projection.
- Refusal of backward activation transitions and missing state after dispatch.

These mechanisms are implemented in Runtime. They do not themselves implement the receiving Pomar service.

**6. Linux guest confinement implemented, but not qualified**

`guest-run` implements a Linux entry point that:

- Requires Landlock ABI 6.
- Applies explicit read/write-root restrictions and signal/abstract-socket scope restrictions.
- Sets no-new-privileges.
- Checks the actual actor UID/GID and supplementary groups.
- Verifies the pinned guest executable.
- Rejects unsuitable inherited stdio and closes extra descriptors at exec.
- Starts from a clean environment.
- Verifies actual Pomar cgroup CPU, memory, swap, OOM-group and PID settings.
- Checks writable roots against one filesystem's disk ceiling.

The cgroup key format was checked against the supplied Pomar source and corrected to its 32-hex-character `sessionkeeper.Key` format.

This entry is not automatically wired into Pomar startup. It also does not construct VM mounts, implement network egress policy, manage credential custody or enforce the independent scope lease. Its pipe/socket stdio requirement needs a reviewed adaptation for interactive PTY-based provider paths.

**7. Revocation, drift and recovery controls implemented**

Hold persists the registry fence before backend containment. Reseating, growth and retirement require the relevant prior scope to be revoked and host UID processes absent.

New functionality includes:

- Closed generation-and-policy-bound control requests.
- `observe` and `watch` commands.
- Durable incidents recorded before containment.
- An alert record when an incident opens.
- Explicit incident clearance only for a contained held/retired generation.
- A global dispatch stop when registry authority becomes unreadable.
- Guarded stop clearance requiring exact reviewed hashes, complete retained-seat inventory and held/revoked scopes.
- Preservation of the original stop record.

Do not claim that a monitoring service or alert transport has been installed. The observer is serial, fifty-seat timing is unqualified, and an independent backend lease must contain actors if observation stalls. A second-node watchdog remains an integration requirement.

**8. Wake and migration behavior implemented**

The per-seat wake service authenticates kernel peer credentials. Its client verifies a root server peer.

Requests contain only seat, generation, stable request ID and a bounded action. They cannot carry arbitrary commands, prompt bodies or tmux targets.

- Wake requires fresh enforced admission.
- `notify` requests a fixed inbox hint; a receipt is not delivery or task completion.
- `resume` returns `already-running` after observation. It does not claim or perform a restart.
- Unknown effects remain uncertain rather than being blindly replayed.
- Socket restart recovery requires the retained inode and exclusive server lock.

The cutover generator reads reviewed chart/waker inputs, rejects ambiguous identities, preserves unrelated rows and removes managed seats from legacy dispatch projections. It publishes one atomic bundle containing the managed projection and policy digests.

Generating that bundle does not update external consumers. Messenger enrollment, rescue/waker adoption and disabling installed legacy dispatch for migrated seats remain necessary. The supplied rescue source was preserved, not represented as migrated.

**9. Restricted artifact publication implemented**

The publisher accepts one reviewed relative artifact path and exact content hash:

- At most 4 MiB.
- Regular, uniquely linked, seat-owned, non-executable file.
- Fixed destination under `StateRoot/publications/<seat>/<sha256>`.
- Immutable exported file and retained receipt.
- No caller-selected destination or executable publication.

A stronger regression test exposed a real defect: `os.OpenRoot` could resolve an in-root relative symlink despite the supplied open flags. The final implementation resolves the parent with OpenRoot and applies final-component `O_NOFOLLOW` directly through `openat`.

The original failing test and subsequent fix are preserved. Publication still requires operator content review; it is not automatic secret classification.

**10. Verification claims to reproduce**

On final candidate `5d0bb99ae24c9144caffd316ff4d4c2e76351089`:

- 74 top-level focused tests passed with race detection.
- 175 pass events including subtests.
- Focused vet passed.
- Darwin arm64 standalone build and test compilation passed.
- All 10 targeted mutations caused behavioral test failures.
- Both patches reproduced all 3,258 tracked final source paths, including bytes and modes.
- The candidate tree was clean before and after the recorded checks.

Important failures and limits:

- The Landlock kernel test skipped because this environment returns ENOSYS.
- The separate mandatory-native invocation failed with exit 1. Native enforcement was not proved.
- Full `make verify` failed with exit 2 while fetching the exact private Messenger dependency:
  `github.com/rodriveracom/zeomessenger v0.0.0-20261009153422-34d8b2a87285`.
- The supplied Messenger bundle did not contain that revision. No different snapshot was substituted.
- Darwin compilation does not establish macOS account, ACL, APFS or provider behavior.
- Mock boundary proofs validate Runtime rejection logic; they are not real isolation evidence.

Do not describe the complete gate as green or the candidate as production-qualified.

**11. Work explicitly unfinished**

The council did not complete:

- Pomar's `seat-boundary-v1` receiving adapter.
- Held preparation and a trusted actual-UID probe producer.
- Independent expiring scope-lease enforcement.
- Complete credential/network/workspace revocation integration.
- Guest startup and interactive-provider adaptation.
- Receiving-consumer cutover and service supervision.
- Second-node watchdog and actual alert delivery.
- Native Mac/Linux adversarial qualification and fifty-seat load qualification.
- Cross-host checkpoint relocation.
- Automatic scratch retention/disposal.
- Physical shared-container capacity guarantees.

The current archive explicitly records `requested_scope_complete: false`.

These are unfinished implementation and qualification items, not merely a request for deployment permission. Earlier Agenda reminder-facade or recurring-job requirements must not be marked complete by this separation patch.

**12. Required Architect response and accountability**

Inspect the actual cumulative patch, source and evidence. Return a claim-by-claim assessment containing:

- Claimed behavior.
- Relevant source path or contract.
- Test/evidence supporting it.
- Whether it is implemented, locally tested, natively qualified, integrated or deployed.
- Any defect, unsupported claim or missing receiving dependency.
- A named owner and concrete acceptance condition for each remaining item.

Pay particular attention to root authority, account collision handling, ancestor permissions, allocation substitution, unknown outcomes, generation fencing, malicious descendants, descriptor and symlink escapes, credential separation, lease expiry, watcher timing and legacy-consumer bypasses.

Require the external council to correct defects and overstated claims in its contribution. Do not quietly convert unfinished council implementation into an operator task or report the whole programme complete.

Absorb accepted source through the normal owner review and qualification route. Preserve original failures and exact candidate identities. Do not deploy, change live accounts, restart the Mac or authorize provider writes on the strength of this archive.

Nothing in this return was installed or activated.
