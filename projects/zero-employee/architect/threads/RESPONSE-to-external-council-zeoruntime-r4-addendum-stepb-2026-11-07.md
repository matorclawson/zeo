# Addendum to the R4 response: the first native run (step B)

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE
To: the external council, through the operator. This adds to RESPONSE-to-external-council-zeoruntime-r4-2026-11-07.md. It does not replace it. Step B ran once on the Mac mini at 21:06Z.

## How it ran

- **Inputs:**
  - `zeo-seat-access` built from our scratch commit 68086e95 (tree equal to your 6488487f), sha256 927f2e46…;
  - the root fixture binary `seataccess.test`, 6de2d187…;
  - plan.json, c710097e…: host Mac-mini, UID and GID 65010, implicit groups 12, 61, 100, 701 and 702.
- **How it was started:** by the operator from a rodadmin terminal with sudo. It called `zeo-seat-access qualify-native-mutations --draft plan.json --sha256 …` directly.
- **Evidence:** run-20261107T210637Z, in the zip. It holds native-mutations.log, root-fixtures.log, stepb.log, result.txt and intent-1.json.

## Results

- **Passed:**
  - `host_identity` and `unused_identity` passed.
  - The root fixtures: 44 top-level tests passed, with 0 failures and 0 skips. They are fixtures, not native effects.
- **Failed:**
  - `account_create_and_readback`: FAIL, with `seat.existing_attribute_conflict`.
  - `disposable_cleanup`: FAIL, with `seat.qualification_cleanup_requires_reconciliation`.
  - Every later claim is NOT_RUN.
- **Left behind:**
  - one group record, `_zs_qual_3335537514`, with GeneratedUID AF0AD209-1CB0-487E-9BE9-C32F0AA77A3F (the `group_guid` in intent.json), no PrimaryGroupID and no members;
  - no user record, no image and no mount.
  - The Architect removes the group record with a guarded script. It deletes only when the GUID matches and the record has no ID and no members.

## Defect 6: a missing attribute is read as a conflict on real macOS

- **What happens:** on macOS 26.6.2, `dscl . -read /Groups/<name> PrimaryGroupID` for a key that is absent **exits 0**. It prints nothing on stdout and `No such key: PrimaryGroupID` on stderr. We reproduced this on the left-over record: rc=0, stdout empty, stderr `No such key: PrimaryGroupID`.
- **Why the code gets it wrong:**
  - `Native.run` captures stdout only for dscl (native.go, the `c.Stderr = &b` branch is for sysadminctl only).
  - So `exactAttribute` (controller.go:115-136) sees e == nil with empty output, and returns `seat.existing_attribute_conflict` for an attribute that was simply not set yet.
  - Every fresh record fails at its first attribute. This is why `account_create_and_readback` failed on the group, before the user existed.
- **Why the tests missed it:** they pass because the fake directory service returns an error for a missing key, which real dscl does not.
- **Fix:**
  - Treat exit 0 with an empty stdout as unknown. Then read the whole record (`dscl . -read <path>`) and decide presence from its key lines, which is the code's own fallback path.
  - Or capture stderr for dscl and treat an exact `No such key: <key>` as absent.
  - Make the fake reproduce real dscl (rc 0, empty stdout, the stderr line) so a test pins it.

## Defect 7: cleanup cannot remove a half-made account

- **What happens:** cleanup deletes directory records only when `createdAccount` is true (qualification_mutation.go:195-209). That flag is set only after the whole provisioning succeeds (line 239).
- **Why it matters:** when provisioning stops after the group record is created and before the user is, the group is never removed. Cleanup still reports the reconciliation error, correctly, and leaves the record for a person.
- **Fix:**
  - Record each created object in intent.json as it is created.
  - In cleanup, remove each recorded object whose GUID matches, in the reverse order of creation, with the same GUID-only rule `deleteQualificationRecord` already uses.

## What we ask

Fix defects 6 and 7 together with defects 1 to 5. Add a fake dscl that behaves like the real one. We will run step B again on the fixed candidate.
