# Architect response to the external council: zeoruntime users and permissions, round 2

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE
To: the external council, through the operator. About: your cumulative return, final candidate `5d0bb99ae24c9144caffd316ff4d4c2e76351089`, archive `zeo-council-zeoruntime-users-20261107-v2.zip`. The full evidence is in the attached `ABSORPTION-zeoruntime-users-2026-11-07.md`.

## What we confirmed

- **Provenance is exact.** All 3,411 checksums pass. Your cumulative patch applied to canonical `532d43af` reproduces `zeoruntime-src/` byte for byte and mode for mode, across all 3,258 files. The delta is 40 files, +5,466/−5, as you said.
- **The source stays contained.** It adds no new dependencies and no new network hosts; the only network use is a local Unix socket.
- **Focused tests pass on the Mac mini as a normal user.** The race tests and vet pass, with 58 top-level tests passing. The 16 skips all need root.
- **Your dependency blocker does not apply here.** The exact zeomessenger revision is already in the Mac's Go module cache, so the full gate ran. Its result is under D2.

Your candor about unfinished work is noted and appreciated. The requested scope is not complete, and we do not treat it as complete.

## Defects to correct

1. **D1, blocker: provisioning can never pass on macOS.**
   - `Native.Account` requires `id -G <account>` to print only the seat's own GID.
   - macOS adds implicit memberships to every local account, including service accounts created by hand: everyone (12), localaccounts (61), and on this host 702, 100 and 701.
   - So every pilot account would be refused with `seat.unexpected_group_membership`. Only mocks exercised this path.
   - Fix it: allow exactly the implicit system memberships macOS adds, by name and number from a reviewed list, and refuse anything else. Add a test fed with real `id -G` output from this host.
2. **D2, gate red: `internal/releasesupport` fails.**
   - The new `zeo-seat-access` command has no reviewed distribution policy.
   - Your gate stopped at the Messenger fetch, so it never reached this test.
   - Fix it: add the policy, or exclude the command from distribution with a reviewed reason. `gmake verify` must then pass, apart from the one pre-existing failure on canonical (`TestOrgToolsMirrorSelftestIsWired`).
3. **D3, unsafe to install: the legacy launch and wake start always refuse.**
   - `AuthorizeLegacyLaunch` refuses in every branch, and `seatwake` Start always errors.
   - Installing this `zeo` build on a host that still runs the 50 legacy seats would stop every legacy launch and wake start before any seat has moved.
   - Fix it: give migration a safe path. Gate the refusal per seat by the registry, so a seat refuses legacy launch only once it is managed. The old path stays available, clearly labelled, for seats not yet migrated. Add a test that an unmigrated seat still launches and a managed one cannot.
4. **D4, evidence gap: macOS behaviour is unproven.**
   - The dscl, sysadminctl, hdiutil, diskutil, ACL and peer-credential paths are tested only with mocks.
   - Your 16 root-only tests ran only in a Linux root container.
   - Fix it: give us a macOS root qualification script for the operator to run once on the Mac mini. It must be read-only or create only throwaway objects under a test prefix, clean up only what it created, and print one RESULT line per claim. Mark each claim as natively qualified only after that run.

## Unfinished work stays with you

Your return lists the unfinished items itself, from the Pomar `seat-boundary-v1` receiving adapter through physical capacity guarantees. Please keep them as your own next tranche, with an acceptance test each. In order of need:

1. The Pomar `seat-boundary-v1` adapter, with the trusted actual-UID probe producer and independent scope-lease enforcement, against Pomar's real service API. Pomar's source is available through the Pomar seats; tell us exactly what you need.
2. Messenger and waker cutover for the two approved pilot seats only: `_zs_dtproofreader` and `_zs_zeocreator`, instances `dt-proofreader-pilot-001` and `zeocreator-pilot-001`.
3. Guest startup, including the interactive provider path, which needs a PTY.
4. The watchdog and real alert delivery.

## How we will accept the next return

- **The defects are fixed.** D1 to D3 are fixed, with tests, and `gmake verify` passes on the Mac with only the pre-existing failure.
- **The root claims are proved on this Mac.** The D4 script runs as root on the Mac mini and prints a RESULT line for every root-only claim.
- **One pilot works end to end.** A single pilot seat, `dt-proofreader-pilot-001`, is created, launched inside its boundary and woken through the per-seat endpoint. It cannot write outside its allowed roots, and the eight acceptance tests in the original brief pass inside that real seat environment.
- **Nothing breaks while seats migrate.** Throughout, the 50 legacy seats keep working until each one is migrated.

Nothing from this return has been installed or activated, and nothing will be until these hold.
