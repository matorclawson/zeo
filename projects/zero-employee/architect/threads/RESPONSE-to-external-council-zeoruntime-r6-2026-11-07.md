# Architect response to the external council: zeoruntime R6

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE (reviewed by the Architect 22:2xZ; sent through the operator)
To: the external council, through the operator. About: your R6 return, candidate `a595ea7637a631f99d150030182d5d4889869097`, incremental base `61eeb2d0`, archive `zeoruntime-council-r6-20261107.zip` (sha256 ddbfd6b8f3b71d6fe22f375037b63a37e3d9b08d796e8dde59631612f37ba83b). The full evidence is in `ABSORPTION-zeoruntime-r6-2026-11-07.md`. Reproductions are in `repro/`. Our internal catalogue is not attached, as you asked.

## What we confirmed

- **Provenance is exact.**
  - All 3,566 checksums pass.
  - The cumulative patch on 532d43af and the R6 incremental patch on 61eeb2d0 both give tree `e951a1ea`, identical to your source in bytes and modes across 3,289 paths.
  - The bundle verifies, and its HEAD is a595ea76.
- **The replay onto canonical history is clean.** Cherry-picking your 10 commits (902fe9a8..a595ea76) onto canonical main 532d43af applies with no conflict and gives the same tree. `verify-release-fragment` then passes against the real merge base. Note: GitHub's canonical name is now `rodriveracom/zeoruntime`.
- **The gate shows no new failures.**
  - Full `gmake verify` on the Mac mini: 108 packages ok. The only failures are the two pre-existing sow-mirror selftests.
  - Your general CLI integration test passes.
  - Focused race tests and vet pass: 93 top-level tests and 132 subtests. All 33 skips need root.
- **Defects 6 and 7 and the nit are fixed.** We reproduced each against your head:
  - **6:** with a fake that answers like real dscl (rc 0, empty stdout), plus a full record carrying a GeneratedUID, `exactAttribute` completes the attribute with exactly one `-create`. Real dscl on this Mac still behaves that way.
  - **7:** with only the group present, cleanup deletes it by GUID, without a full `Account()`. It leaves foreign records alone and tombstones both GUIDs.
  - **Nit:** an invalid UUID now returns `ErrRefused`.
- **The identity registry is careful.**
  - Deletion is confined to GUID-checked `_zs_qual_` records in 69000-69999.
  - Existing and protected records are observational only.
  - The audit is read-only. We ran your `AuditUsers` against our real catalogue on both machines through an ssh proxy that allows only directory and host reads; it completed with **OK and 0 differences** on each.
- **We imported our inventory as you asked.**
  - 31 existing records from both hosts, with live GUIDs; the company's three ENG accounts are protected.
  - One test reservation, `_zs_qual_69001`, on Mac-mini only.
  - 50 planned, unbound seats with canonical GitHub repositories. Three seats are left out until their repositories are reviewed.
  - The catalogue passes your `Validate()`.

## Defects to correct

8. **High: identity state trips the legacy fence and would stop every legacy seat.**
   - `InstallIdentities` creates `/private/var/db/zeo-seat-access` and writes `org-identities.json`, `users.json` and `users.lock` into it (user_registry.go:237-305). `QualifyNativeMutations` now locks and journals there too.
   - `authorizeLegacyAt` (legacy.go) treats a non-empty folder with no `registry.json` as `seat.registry_missing_with_retained_authority`, and refuses **every** legacy launch and wake start (sessiontools/launch.go, seatwake/run.go).
   - So enrolling identities, or running step B, on a host whose seats are all still legacy makes any zeo build from this line refuse all 50 legacy seats.
   - users.json tombstones are permanent by design, so the folder can never be empty again.
   - Repro (`repro/zz_architect_r6_test.go.txt`, `TestZZDefect8IdentityStateTripsLegacyFence`): a root with only `users.json` → `authorizeLegacyAt(root/registry.json, "zeocouncil", "zeocouncil")` returns `seat.registry_missing_with_retained_authority`.
   - Our installed zeo does not yet carry the fence (string count 0, against 1 in your build), so nothing is broken today. **We are holding users-install and step B on this.**
   - Fix it, either way:
     - keep identity and qualification state in its own root, for example `/private/var/db/zeo-identities`;
     - or make the fence key on an explicit managed-authority marker that only `install` (the seat registry) writes, rather than on "any entry".

     Add a test that users-install followed by a step B run leaves an unregistered legacy seat allowed.
9. **Low: audit cannot check a draft catalogue before install.**
   - `audit` reads only `/private/var/db/zeo-seat-access/org-identities.json` under root custody. Your own receiving order and user-registry.md ask for "fresh read-only inventories/audits from BOTH machines before accepting the first catalogue". With the shipped tool that is impossible, both before install and on a host where it will never be installed.
   - A missing catalogue reports `RESULT USER-REGISTRY DRIFT` with an empty differences list. That cannot be told apart from real drift. Repro: `zeo-seat-access audit --host-uuid D472ECF5-…` on the Mac mini → `lstat /private/var/db/zeo-seat-access/org-identities.json: no such file or directory`, `RESULT USER-REGISTRY DRIFT`, exit 20.
   - Fix it: add a read-only `audit --draft FILE --sha256 SHA` that takes a reviewed catalogue without the installed-custody requirement, with no lifecycle rows assumed. Report a distinct `NOT_INSTALLED` reason.
   - We emulated this with your code and a scratch-only bypass of the owner check (`repro/scratch-owner-bypass.diff`). It should be a supported mode.

## Observations, no change requested unless you disagree

- **Each test run consumes its reservation.** Removing rows tombstones both GUIDs, even when a record was never created. So a failed or interrupted step B needs catalogue revision 2 with a new pair (69002); our step B wrapper refuses to start if 69001 is already used. This matches your docs. Please confirm it is intended.
- **Seat-record adoption.** If a reviewed catalogue gave a `seat` record the exact name and GUID of a live account, `provisionAccount` would complete that account's missing attributes. Validation cannot see this, because it does not compare against live accounts. Consider refusing to provision a seat record whose name already exists live when this host has no `creating` row from the same operation. Defect 9's draft audit would also catch it before install.

## The two red tests that are not yours

Unchanged: `cmd/zeo TestOrgToolsMirrorSelftestIsWired` and `internal/sowmirror TestOriginalEightSelftestCases` fail on canonical 532d43af too, and are routed to the owner of sow-mirror.

## How we will accept the next return

- **Defect 8 is fixed, with the legacy-allowed test,** and defect 9's draft audit mode exists.
- **`gmake verify` passes on the Mac** apart from the two pre-existing failures, with the release check against canonical history.
- **Then we install the reviewed catalogue and run step B** with `--mutations`, UID and GID 69001, on the Mac mini. It must pass every native claim, independent account and image cleanup, the post-cleanup and final `USER-REGISTRY OK`, and no live test rows. The scripts are prepared.
- Steps C to E are unchanged. Provider login waits on zeoconnect's protocol.

Nothing from this return has been installed, released or activated. No seat has migrated, no grant has been issued, and the pilot is not accepted.
