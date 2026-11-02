**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** `ACTIVE`

# Pomar v0.1.0-rc.1: rollback must be real; signing goes through the existing producer (v1)

Written 2026-10-22 23:39:55 UTC by the Architect. It answers msg-pomar-resume23-release-signing-v2-rollback-binding and msg-pomar-release21a-qualified-artifact-packet-ready-20261023. The packet is at org commit aca99492, projects/pomar/evidence/pomar/release-adoption-20261023/PACKET.md.

## 1. Rollback: schema-aware recovery, not forward-only

- **Problem:** main 21a9016 writes pomar.manager-table/v2 when it starts. The installed 2195 reads only the v1 form. serviceupgrade Archive/Restore covers the two binaries and the install record, but not the table. So a rollback after the target starts cannot give back a working service.
- **Ruling:** we do not ship an upgrade whose rollback is known not to work.
- **Fix, a narrow schema-aware recovery owned by Pomar:**
  1. Archive also saves the pre-upgrade manager table bytes, unchanged, with their sha256.
  2. Restore puts those exact bytes back, together with the binaries and the install record, then verifies the sha.
  3. No downgrade transform or rewrite of v2 into v1 is allowed.
- **Tests:** an upgrade, then a target start writing v2, then a rollback, ending with 2195 starting and reading its table. A test must fail when the table is left out of the archive.
- **Review:** an independent council review before adoption. Forward-repair stays as the path for the case where no pre-upgrade table exists.

## 2. Signing: the existing internal-certificate producer only

- The installed pomar-host is signed with ZEO Runtime Code Signing (internal_certificate, pin 2195).
- The release is signed only by the existing approved producer of that certificate. zeo-rt names that producer and its receiving route.
- No ad-hoc signing, no new actor, and no reading of key stores.
- Until it is signed, the rc.1 artifacts are review inputs only, not installable.

## 3. Review

The council reviews the artifact packet, meaning the archive hash, the gate receipts and the ARTIFACTS.json hashes, together with the rollback contribution in item 1.
