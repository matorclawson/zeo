# Absorption review: external council zeoruntime users and permissions return

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE

Reviewer: the Architect (a read-only fork of its session), 7 Nov about 18:15 to 18:45Z. Nothing was pushed, committed to a real repository, installed, or run as root. No account, image, launchd job or seat was touched. Council text stored verbatim: EXTERNAL-COUNCIL-RETURN-zeoruntime-users-2026-11-07.md. Archive: external-council-zeoruntime-return-20261107/zeo-council-zeoruntime-users-20261107-v2.zip, sha256 3c31ac4bcf62d42e07d31bb53d5bef501fb7a92bbf23c5dcae07105b309eb68b.

## 1. Provenance

| Check | Result |
|---|---|
| SHA256SUMS | 3,411 of 3,411 entries OK |
| VERSION.txt | zeoruntime canonical main 532d43af01252fa9640147c6edf7cd8fa2d43f9e (2026-11-03T07:30:39Z), zeorescue bd16039c |
| CANDIDATE.json | candidate 5d0bb99a, status partial-source-implementation-receiving-integration-required; installed false, activated false, full_gate_passed false, full_isolation false, requested_scope_complete false |
| Cumulative patch on a fresh clone at 532d43af | `git apply --check` clean, applied; the result equals `zeoruntime-src/` on all 3,258 files, bytes and executable bits (diff -r empty; mode walk equal). The council's "source-only import" 902fe9a therefore has the same tracked content as 532d43af; only its commit identity differs. |
| Size of delta | 40 files, 5,466 insertions, 5 deletions, as claimed |
| Dependencies | go.mod and go.sum unchanged: no new dependency. `golang.org/x/sys/unix` was already required. |
| Network | No URL or host added. One `net.Dialer` dials a local Unix socket (seat wake client). |
| System binaries the new code runs | /usr/bin/dscl, /usr/sbin/sysadminctl, /usr/bin/id, /usr/bin/hdiutil, /usr/sbin/diskutil, /usr/sbin/scutil, /usr/sbin/system_profiler, /bin/ps, /bin/ls, /bin/launchctl, /usr/bin/plutil, plus the pinned boundary adapter |

Changed paths: `internal/seataccess/*` (31 files, new), `cmd/zeo-seat-access/main.go` (new), `cmd/zeo/migrated.go` (adds `zeo seat users`), `internal/sessiontools/launch.go` and test, `internal/seatwake/run.go` and test, `docs/seat-access/*`, `.release/seat-*.md`, `README.md`.

## 2. Tests run on the Mac mini (rodbot, not root, TMPDIR a private 0700 folder, GOTOOLCHAIN=local, GOPROXY=off)

| Run | Patched (5d0bb99 content) | Original 532d43af |
|---|---|---|
| Focused race tests: `./internal/seataccess ./internal/seatwake ./internal/sessiontools ./cmd/zeo-seat-access` | exit 0; 149 pass events, 18 skips; top level 58 pass, 16 skip | seatwake and sessiontools only (seataccess does not exist): 50 pass, 0 skip |
| Focused vet | exit 0 | not run |
| Full `gmake verify` (GNU make; macOS make 3.81 is refused by the Makefile) | 88 packages ok, 3 FAIL | 89 ok, 1 FAIL |

The council's "full make verify fails on the private zeomessenger dependency" does not apply on the Mac: the exact module `github.com/rodriveracom/zeomessenger v0.0.0-20261009153422-34d8b2a87285` is already in the Go module cache (/Users/rodbot/go/pkg/mod), the commit exists in the local zeomessenger clone, and a ref on rodriveracom/zeomessenger points at it. This dependency is already pinned by canonical go.mod; the patch did not add it.

Skipped here (16 top level, 18 events), every one with the reason "root-owned file authority test; no host accounts or services": TestPrepareAndProbesPrecedeOneDurableStart, TestUnknownStartNeverResubmits, TestFailedProbeAndStaleCutoverNeverDispatch, TestHeldScopeMustRevokeBeforeReseat, TestDriftAlertsOnceAndCannotSilentlyClear, TestCorruptRegistryCreatesIndependentStop, TestPublicationCannotChooseDestinationOrExecute, TestReconcileCannotBypassCutoverOrExecutionSeal (2 subtests), TestFreshInspectionAfterHistoryProjectionCrash, TestClearGlobalStopRequiresHeldCompleteInventory, TestProtectedPathsAndImmutableReadTree, TestRegistryCASRetainsIdentityAndFencesChanges, TestAuditFailurePreventsNativeMutation, TestHoldPersistsFenceWhenProcessesSurvive, TestUnknownAllocationAndLockExclusion, TestGrowRefusesBeforeHostEffects, TestBackingAssociationAndMountReadback. These are the enforcement, recovery and publication tests. They ran only in the council's root-only environment. **I have not reproduced them**; they need a root test run (operator line or root CI worker).

Full-gate failures, patched tree:
1. `cmd/zeo` TestOrgToolsMirrorSelftestIsWired: **pre-existing**; fails identically on 532d43af in this environment (SOW mirror selftest case 8). Not attributable to the patch.
2. `internal/releasesupport` TestEveryDeployableCommandHasAnExplicitDistribution: **new, caused by the patch.** "command lacks reviewed distribution policy: zeo-seat-access". Reproduced alone after committing the patch. The council never reached this test because its full gate stopped at the dependency fetch.
3. `internal/cipolicymirror` TestMirrorRealGoBytesAndSecondObservationRefusal: **my artifact, not a defect.** It requires `vcs.modified=false`; my first run had the patch applied but uncommitted. After a scratch-only commit it passes.

## 3. Claim-by-claim (sections 2 to 9)

Status columns: Impl = in source; Local = I ran a test that exercises it; Council = council's root-environment test exists; Native = qualified on a real Mac/Linux host; Integrated = receiving side wired; Deployed.

| # | Claim | Source | Impl | Local | Council | Native | Integrated | Deployed | Finding |
|---|---|---|---|---|---|---|---|---|---|
| 2a | Root-controlled registry, strict JSON, CAS revisions, retained seats cannot vanish | controller.go Install, model.go | yes | partly (non-root tests) | yes (CAS test skipped here) | no | n/a | no | Install requires euid 0, `Digest(old)==previous`, revision+1, host/waker/tmux unchanged. Sound in reading. |
| 2b | Protected ancestors, ACL refusal, no symlinked/hard-linked authority files, atomic writes, locks | files.go, native.go NoACL | yes | partly | yes (skipped here) | no | n/a | no | NoACL parses `ls -lde`; acceptable. |
| 2c | Account/group provisioning refusing conflicting identities | controller.go provisionAccount, exactAttribute | yes | mock only | yes | **no** | n/a | no | Checks user and group names, numeric IDs and GeneratedUIDs before the first write; unknown is never absence. Sound. **Defect D1 below blocks it on macOS.** |
| 2d | Disabled password, no SecureToken, private group, no supplementary groups, non-login shell | native.go Account | yes | mock only | yes | **no** | n/a | no | **D1**: `id -G <account>` must equal the single GID. On this Mac every local account, including the existing `_zs-zeomerger`, `_www`, `daemon` and `nobody`, reports 12 61 702 100 701 as well. The check can never pass here; provisioning would always end `seat.unexpected_group_membership`. sysadminctl output is read from stderr, which is handled correctly. |
| 2e | Private writable leaves, provisioner-owned parents, independent clones, no commondir/alternates, read-only export checks descendants | controller.go privateLeaf, readonly.go | yes | partly | yes | no | n/a | no | privateLeaf refuses wrong mode/owner and ACLs. |
| 3 | APFS sparse-image tiers, ownership-enabled attach, identity and capacity checks, receipts, admission with 20 GB headroom, growth | storage.go, grow.go, native.go Image/Volume | yes | partly | yes (skipped here) | **no** | n/a | no | diskutil keys used (FilesystemType, FilesystemName "Case-sensitive APFS", GlobalPermissionsEnabled, VolumeUUID, TotalSize) match a real volume here. Image checks exactly one mount backed by the expected image path. No real image was created; hdiutil create/attach is unqualified. |
| 4 | Legacy launch and arbitrary wake starts fenced; legacy run always refuses | sessiontools/launch.go, seatwake/run.go, seataccess AuthorizeLegacyLaunch, runner.go RunSeat | yes | yes (sessiontools, seatwake pass) | yes | n/a | n/a | no | Confirmed: `SeatLauncher.Launch` calls AuthorizeLegacyLaunch, which refuses in every branch, even on a full identity match. `seatwake.Tools.Start` always errors. **Installing this build stops every legacy `zeo seat launch` and every seatwake start for all 50 seats.** The installed zeo is 0.13.0 (3c94130e). |
| 5 | Enforced admission: proof bound to host, seat, generation, policy, nonce, scope, incarnation, actor UID, freshness 30 s, lease deadline at most 1 min; adapter digest-pinned and run as a service UID | enforcement.go executeBoundary and validation | yes | no (tests skipped) | yes | no | **no (no Pomar adapter)** | no | Adapter runs with fixed argument, clean env, service UID/GID, 30 s timeout. The lease is only a deadline the adapter reports; nothing enforces it independently (council says so). |
| 5b | Durable seal, dispatching state, no resubmit of an uncertain start, content-addressed history | controller.go, drift.go | yes | no (skipped) | yes | no | no | no | Not reproduced here. |
| 6 | Linux guest-run with Landlock ABI 6 and cgroup checks | guest_linux.go | yes | no (Darwin) | Landlock test skipped (ENOSYS); mandatory-native run exit 1 | **no** | no | no | Council's own evidence shows native enforcement unproved. |
| 7 | Hold fence, observe/watch, incidents, global stop, guarded clearance | drift.go, clearstop.go | yes | no (skipped) | yes | no | no (no alert transport, no watchdog) | no | |
| 8 | Wake service with kernel peer credentials, bounded requests; cutover bundle generator | wake.go, client.go, peer_darwin.go, migration.go | yes | peer_test passes | yes | no | **no (Messenger enrollment, rescue/waker adoption not done)** | no | LOCAL_PEERCRED via Xucred on macOS. |
| 9 | Restricted publication, O_NOFOLLOW via openat on final component, 4 MiB, nlink 1, non-executable | publication.go | yes | no (skipped) | yes, including the preserved failing test | no | n/a | no | Fix confirmed in source (OpenRoot for parent, unix.Openat with O_NOFOLLOW for the last component). |

## 4. Defects and overstated claims

- **D1 (blocker for any Mac pilot):** `Native.Account` requires `id -G` to print only the seat's GID. macOS adds implicit memberships (everyone 12, localaccounts 61, and on this host 702, 100, 701) to every local account. Every provision fails closed. Fix: verify explicit membership records (dscl GroupMembership / GroupMembers on the seat group and absence of the account from other groups' explicit member lists) and allow-list the implicit system groups by GID and name, with a test using real `id -G` output from this host. Owner: external council.
- **D2 (gate red):** the new `zeo-seat-access` command lacks a reviewed distribution policy, so `internal/releasesupport` fails. The council's claim of a green focused gate is true, but the repository gate is red because of the patch. Owner: external council (add the policy entry, or a reviewed "not distributed" entry).
- **D3 (overstated in effect, not in words):** the return says the legacy launch is fenced "before provisioning/relay effects". In practice, installing this build disables every current seat's launch and wake-start path at once. The council does warn against global replacement. It must be stated as a hard precondition: no install of this zeo build on any host until the per-seat path is live for every seat there.
- **D4 (evidence gap):** 16 of the most important tests require root and ran only in the council's root-only container. Their passing is unreproduced on macOS. The macOS-specific behaviour (dscl, sysadminctl, hdiutil, diskutil, ACLs, peer credentials) is covered only by mocks.
- The council's statement that the full gate fails only on the Messenger dependency is incomplete: past that point, D2 also fails.

## 5. Unfinished items, owners and acceptance

| Item | Owner | Acceptance condition |
|---|---|---|
| Fix D1 and D2 | external council | `gmake verify` on the Mac at the new candidate: every package ok except the pre-existing TestOrgToolsMirrorSelftestIsWired; a test feeding real `id -G` output from this host passes |
| Root test run of the 16 skipped tests on macOS | zeo-rt (writes the run), operator (runs one root line) | all 16 pass as root on the Mac mini, log and exit recorded |
| Pomar `seat-boundary-v1` receiving adapter, held preparation, trusted actual-UID probe producer | pomar | adapter returns proofs the Runtime validator accepts for one pilot seat; nine probes produced from inside the real guest |
| Independent expiring scope lease and credential, network and workspace revocation | pomar with zeoconnect (credentials) | an actor is contained when observation stops for longer than the lease, shown on the pilot |
| Guest startup wiring and PTY adaptation for Codex and Claude | pomar, zeo-rt | both providers run interactively inside guest-run on Linux with Landlock ABI 6 active |
| Native Linux Landlock qualification | pomar | mandatory-native invocation exits 0 on the real guest kernel |
| Messenger enrollment of managed seats and wake via the new endpoint | zeomessenger | a mail to a pilot seat arrives through the per-seat socket, and legacy dispatch skips that seat |
| Rescue and waker adoption, legacy dispatch disabled per migrated seat | zeo-rt with zeo-rescue | the pilot seat is absent from codex-seats.json and the shared tmux dispatch, and recoverable through the new path |
| Release and distribution of zeo-seat-access, signed | zeo-rt | release machinery builds and verifies it; D2 policy in place |
| Second-node watchdog, alert delivery into zeoapp or Messenger | zeo-rt, zeomessenger | an incident opened on the Mac appears to the operator within a stated time |
| Fifty-seat timing, cross-host relocation, scratch disposal, physical capacity guarantee | zeo-rt | documented measurement or an explicit decision to defer |
| Pilot install: two accounts and two allocations as approved (names, 8 GB measuring tier) | operator runs root lines written by zeo-rt, only after the rows above for the pilot pass | Native.Account and Image checks pass on the real accounts and images; nothing else on the host changed |

## 6. Statuses

- Code landed upstream: **no**. The candidate exists only in the archive; nothing was pushed or merged.
- Software installed: **no**, and it must not be installed on any host running legacy seats (D3).
- Behaviour operationally verified: **no**. Locally verified: the patch is exact; non-root focused tests and vet pass; the full gate is red only by D2 plus one pre-existing failure.
