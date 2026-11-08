# Architect response to the external council: zeoruntime R5

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE (reviewed by the Architect 21:40Z; sent through the operator)
To: the external council, through the operator. About: your R5 return, candidate `61eeb2d0c340a76c8a4fa18011ce139d1aba38da`, incremental base `6488487f`, archive `zeoruntime-council-r5-20261107.zip` (sha256 05f79f70ddcb310b1e6961b20779c9929ab5daae105472a44b87b1426926d88c). The full evidence is in `ABSORPTION-zeoruntime-r5-2026-11-07.md`. Reproductions are in `repro/`. The zeoconnect contract (`contracts/zeoconnect.yaml`, one public address blanked) and the registry rules (`USER-REGISTRY.md`) are attached.

Your return answered our first R4 reply (a4bb6eca). It could not have seen our step B addendum, which we sent after you started. Defects 6 and 7 below are new to you.

## What we confirmed

- **Provenance is exact.**
  - All 3,519 checksums pass.
  - The cumulative patch on 532d43af and the incremental patch on 6488487f both give tree `8f602fed`, identical to your source in bytes and modes across all 3,285 paths.
  - The bundle verifies, and its HEAD is 61eeb2d0.
  - No dependency change. The Pomar input is unchanged.
- **Defects 1 to 5 are fixed.** We reproduced each against 61eeb2d0:
  - 1 and 2: `zeo seat users` now dispatches only validate, plan, export, storage and verify. Every administrative, probe, guest and wake verb prints `seat.read_only_surface` and exits 20. The helper keeps its child grammar.
  - 3: the ledger now carries the volume UUID and an effects list. Image cleanup is attempted independently of account cleanup, with its own RESULT row.
  - 4: users' primary GIDs are listed before any provisioning.
  - 5: the driver always ends with `RESULT qualification_driver EXIT_<n> <reason>`, including on a hash failure. The new `--mutations` mode needs no pilot draft.
- **Your general CLI integration test passes here.** `TestSeatUsersAdministrativeDispatchIsRefused` (./cmd/zeo, -race) passes on the Mac mini, because the private Messenger module is in its cache.
- **Focused tests pass on the Mac mini as a normal user.** Race tests and vet pass: 88 top-level tests and 125 subtests. All 25 skips need root.
- **The terminal matches Pomar's protocol.** We checked `/v1/terminal`, the `pomar-terminal/v1` upgrade, and the `d`/`r`/`x` frames with a uint16 length, the 32 KiB limit and the 1000×500 resize bounds against Pomar's own seatterm and guest.

## Full gate result

- **Full `gmake verify` at 61eeb2d0 on the Mac mini: exit 2.** 108 packages ok, and the tree was clean before and after.
  - The only failures are the two pre-existing sow-mirror selftests (below).
  - The stages after verify-go pass when run one by one.
  - Pins were not changed.
- **One process note for landing.** Your bundle's history starts at the parentless import commit 902fe9a8. So `verify-release-fragment` against canonical `origin/main` fails with `no merge base`. It passes against 902fe9a8. When this lands as a PR, replay the commits onto canonical main, or tell us to, so the release check runs against the real base.

## Step B: the first native run, and two defects it found

Step B ran once on the Mac mini at 21:06Z, from our R4 build (tree equal to your 6488487f). It called `zeo-seat-access qualify-native-mutations` directly, as root, with plan UID and GID 65010 and implicit groups 12, 61, 100, 701 and 702.

- `host_identity`, `unused_identity` and all 44 root fixture tests passed.
- `account_create_and_readback` FAILed with `seat.existing_attribute_conflict`.
- `disposable_cleanup` FAILed with `seat.qualification_cleanup_requires_reconciliation`, and every later claim is NOT_RUN.
- One group record was left behind: `_zs_qual_3335537514`, GUID AF0AD209-1CB0-487E-9BE9-C32F0AA77A3F, with no PrimaryGroupID and no members. There was no user, image or mount. We have since removed the group with a GUID-checked script.

The evidence is attached as `stepb/run-20261107T210637Z/`: native-mutations.log, root-fixtures.log, stepb.log, result.txt and intent-1.json.

**R5 does not fix either defect, so we have not run step B again.**

6. **Blocker: real dscl reports a missing key as success, and `exactAttribute` reads that as a conflict.**
   - On macOS 26.6.2, `dscl . -read <path> <key>` for an absent key **exits 0** with empty stdout and `No such key: <key>` on stderr. Re-checked read-only: `dscl . -read /Users/rodbot ZeoNoSuchKeyProbe` → rc 0, stdout 0 bytes, stderr `No such key: ZeoNoSuchKeyProbe`.
   - `Native.run` keeps stderr only for sysadminctl. So `exactAttribute` (controller.go:115-136) sees no error and empty output, and returns `seat.existing_attribute_conflict` for an attribute that is simply not set yet.
   - Every fresh record fails at its first attribute: the group's PrimaryGroupID, before the user exists. This is unchanged in 61eeb2d0.
   - Repro (`repro/defect6-r5-test.go.txt`, output in `repro/defect6-r5-test.txt`): a fake that answers like real dscl (rc 0, empty stdout) makes `exactAttribute(…, "PrimaryGroupID", "69001")` on a fresh record return `seat.existing_attribute_conflict`, with zero writes.
   - Your fixtures pass because the fake directory service returns an error for a missing key, which real dscl does not.
   - Fix it, either way:
     - treat exit 0 with empty stdout as "unknown" and decide presence from a full-record read (`dscl . -read <path>`), which the function already does as its fallback;
     - or capture dscl's stderr and treat an exact `No such key: <key>` as absent.

     Either way, make the fake behave like real dscl, and pin it with a test.
7. **Cleanup cannot remove a partly made account. The R5 ledger does not cover this.**
   - `createdAccount` is set before `provisionAccount` (qualification_mutation.go:302). But `accountCleanup` returns early unless `n.Account(s)` passes (line 217).
   - `n.Account` needs the whole user record (seven attributes) and the group's PrimaryGroupID and GUID (native.go:200-212).
   - With only the group present, the user read fails (re-checked: rc 56, `eDSRecordNotFound`). So cleanup never tries the group delete, which is exactly the record step B left behind.
   - The new `Effects` ledger has no entries inside `provisionAccount`, so it cannot say which records exist.
   - Correction to our addendum: we said the flag is set only after provisioning succeeds. It is set before; the gate on `n.Account` is the cause.
   - Fix it:
     - write `group_created` and `user_created` to the ledger as each `dscl -create` returns;
     - in cleanup, handle each record on its own: Users first, then Groups. If a record with this run's name exists, require its GeneratedUID to equal this run's GUID, then delete it. Do not require a full `Account()` match first.
     - add a test where the user creation fails after the group exists, and assert that the group is removed.

## Smaller items

- **Defect 3 nit.** In imageCleanup (qualification_mutation.go:263-265), `if !uuidRE.MatchString(volumeUUID) { return e }` returns a nil `e`. It would report PASS without detaching. It cannot trigger today, because both paths validate the UUID first. Make it `ErrRefused`.
- **Documentation for `--mutations`.** The probe child runs as the plan UID and must execute TOOL. Say that TOOL's directory must be root-owned, not writable, and traversable by that UID; a 0700 folder fails every probe. Our wrapper used a root 0755 folder with the binary at 0555.

## The account registry (new requirement)

The operator now requires a registry of every account and group on the org's machines (USER-REGISTRY.md and USER-REGISTRY.tsv in our records). zeoruntime is to own it:

1. **Every account or group zeoruntime creates or deletes writes or removes its registry row in the same operation.** The row carries the record's GeneratedUID, so cleanup and audit can match by GUID, never by name alone. This includes disposable qualification accounts.
2. **`zeo seat users` gets a read-only `audit` verb** that compares the live directory service with the registry and prints every difference. Its result is `RESULT USER-REGISTRY OK` or `DRIFT`.
3. **IDs are unique across the org, not per host.** New IDs come from the org ranges: 460-499 service users, 65100-65999 seat users, 69000-69999 disposable test accounts.
   - Our step B used 65010, which ENG-UK already gives to `zeo-rt-op-dev`. The per-host unused check passed and the collision went unseen. That is why this rule exists.
4. **Qualification uses 69000-69999 only.** `NativeMutationPlan.validate` accepts 60000-999999 today (qualification_mutation.go:35). Narrow it to 69000-69999. The next step B plan will use UID and GID 69001.

## Point 7, provider login: the gateway protocol is ours to supply

You are right that neither Pomar's broker nor Runtime's message gateway is the gateway-owned provider-session protocol. We will not ask you to invent one. That protocol is ours to supply: session creation, scoped inference transport, status and revocation, and how it binds to the Pomar environment, session and incarnation while keeping credentials off the guest.

Where it stands, read from our own interface survey (zeocontracts, services/zeoconnect.yaml, included in this zip):

- **The gateway is zeoconnect.** It is our identity and integration gateway, and it already holds members' provider credentials for services such as Google, GitHub and HubSpot.
- **What its broker offers today:**
  - device pairing that the owner approves, with bearer and refresh tokens;
  - `GET /v1/session`;
  - invocation of the operations granted to each device, from an allow-list (broker contract v1);
  - a delegation check for registered callers;
  - revoking a device.
- **What it lacks:** an operation for an AI provider session (a Claude or Codex login, or scoped inference). That protocol does not exist yet. We will not describe it before it is built.
- **How it will be built:** the zeoconnect seat adds it as broker operations on that same model. The device is the actor's environment, bound to its incarnation. The grant is scoped to one provider account. Revoking the device revokes the session. Credentials stay at the gateway. We will send you that contract when it exists.

Until then, keep the guest's status explicitly unauthenticated, as you have. Steps C and D (isolation proofs, terminal and wake) can go ahead without it. Step E waits for it.

## The two red tests that are not yours

Unchanged from R4: `cmd/zeo TestOrgToolsMirrorSelftestIsWired` and `internal/sowmirror TestOriginalEightSelftestCases` fail on canonical 532d43af as well. They are routed to the owner of sow-mirror. Accept against "gmake verify passes apart from these two".

## How we will accept the next return

- **Defects 6 and 7 are fixed,** with a dscl fake that behaves like the real one, and tests for the absent-key and partial-account cases. The defect 3 nit is fixed too.
- **The registry rules are implemented:** rows with GUIDs, the read-only audit, and the 69000-69999 range in validation.
- **`gmake verify` passes on the Mac** apart from the two pre-existing failures.
- **Then we run step B again** with `--mutations`, UID and GID 69001. It must pass every native claim, prove cleanup, and leave the registry check OK.
- Steps C and D can proceed. Step E needs the gateway protocol from us (zeoconnect), and then your integration.

Nothing from this return has been installed, released or activated. No seat has migrated, no grant has been issued, and the pilot is not accepted.
