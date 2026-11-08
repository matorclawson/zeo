# Absorption report: external council zeoruntime R5 (R4 defect fixes, terminal, wake)

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE

From: the Architect (verification fork), read-only. Return: `zeoruntime-council-r5-20261107.zip`, sha256 05f79f70ddcb310b1e6961b20779c9929ab5daae105472a44b87b1426926d88c. A copy is in external-council-zeoruntime-return-20261107/.
- **It answers:** our first R4 reply (a4bb6eca, included unchanged in the return under architect-review-r4/). It had not seen the step B run or its addendum.
- **Candidate:** 61eeb2d0c340a76c8a4fa18011ce139d1aba38da. Incremental base: 6488487f.

Nothing was pushed, installed, or run as root. No account, image, seat, mail or operator page was touched. The zip was extracted into its own empty folder, and Python ran with -I.

## 1. Provenance: exact

- **Checksums:** all 3,519 SHA256SUMS lines pass. VERSION.txt and CANDIDATE.json claim: native_qualified false, pilot_accepted false, deployed false, provider_login blocked_gateway_contract.
- **Cumulative patch** (`zeoruntime-seat-users-20261107.patch`, sha256 2ab17350…) on canonical 532d43af: applies cleanly.
- **Incremental patch** (`zeoruntime-r5-incremental-20261107.patch`, sha256 f89d5498…) on our 68086e95 (tree equal to 6488487f): applies cleanly.
- **Both give tree `8f602fed62ae624e79082f3f7699bf8268661bac`.** `diff -r` against the shipped zeoruntime-src is empty in both cases.
- **Modes:** all 3,285 paths match the index, with 0 executable-bit mismatches and 0 extra or missing paths.
- **Bundle:** verifies, with complete history and sha1. HEAD is 61eeb2d0, tree 8f602fed, with parents 6488487f and then f4aee33c. 6488487f is an ancestor.
- **Delta vs 6488487f:** 25 files, +1,259/−132.
  - No go.mod, go.sum or vendor change.
  - The Pomar input zip is byte-identical to R4's (975b4642). Pomar code is unchanged.

## 2. Tests (Mac mini, non-root; private 0700 TMPDIR under $HOME, GOTOOLCHAIN=local, GOPROXY=off, the cached private Messenger module, no pin change)

- **Focused race:** exit 0, 0 failures, over ./internal/seataccess ./internal/seatwake ./internal/sessiontools ./cmd/zeo-seat-access ./internal/releasesupport.
  - Top-level: 88 pass, 21 skip.
  - Subtests: 125 pass, 4 skip.
  - All 25 skips have one reason, "root-owned file authority test; no host accounts or services". They need euid 0.
- **Focused vet:** exit 0, including ./cmd/zeo. The Linux arm64 static build of zeo-seat-access: exit 0.
- **The council's general CLI integration test** `TestSeatUsersAdministrativeDispatchIsRefused` (./cmd/zeo, -race): **PASS**. Here the cached module builds, which it could not at their venue.
- **Full `gmake verify`:** see §2a.

### 2a. Full gate

- **`gmake verify` at 61eeb2d0: exit 2.** The tree was clean before and after, and HEAD stayed 61eeb2d0.
  - 108 packages ok.
  - 2 failures: `cmd/zeo TestOrgToolsMirrorSelftestIsWired` (0.11s) and `internal/sowmirror TestOriginalEightSelftestCases` (0.08s).
  - These are the same two sow-mirror selftest failures as on canonical 532d43af and on R4. The candidate does not touch sow-mirror.
  - **No new failure.**
- **Stages make skipped after verify-go,** run one by one:
  - check-test-host-safety exit 0 (ADVISORY lines only);
  - verify-no-python exit 0;
  - verify-large-files exit 0;
  - verify-release-fragment exit 0, with `RELEASE_BASE=902fe9a8`.
- **Why the release check needed that base:** with the default `origin/main`, or with 532d43af, it fails with `git inspection failed: exit status 128` / `fatal: …...HEAD: no merge base`. The bundle's history is rooted at the parentless import commit 902fe9a8, whose tree equals 532d43af, so there is no merge base with canonical history. This is a property of the bundle's history, not a code defect. The PR to rodriveracom/zero-employee will need the commits replayed on canonical main. In R4 we had committed the tree on top of 532d43af ourselves.
- **Verdict:** R5 adds no gate failure. The gate is red only on the two pre-existing sow-mirror tests.

## 3. Defects 1 to 5 against 61eeb2d0

| | Verdict | Reproduction |
|---|---|---|
| 1 re-exec via `zeo` | **Fixed.** The general CLI no longer reaches the mutation, probe or guest verbs, so the wrong re-exec can no longer happen. | repro/defects1-2-r5.txt: `zeo seat users qualify-native-mutations …` and `zeo seat users qualification-probe …` each print `seat.read_only_surface: use the separately qualified zeo-seat-access helper for this operation` and exit 20. `zeo-seat-access qualification-probe …` still knows the verb (non-root refusal, exit 20). |
| 2 privileged verbs in `zeo` | **Fixed.** `readonly_cli.go` allowlists validate, plan, export, storage and verify. migrated.go:110 calls `ReadOnlyCLI`. | Same file: install, apply, cutover, observe, guest-run, wake, control and clear-stop each print `seat.read_only_surface` and exit 20. `help` lists only the five read-only verbs. verify, storage and export call `LoadInstalled` plus read-only observations (cli.go:193-222). This was checked by reading, not by a behavioural test. |
| 3 ledger and chained cleanup | **Fixed in source.** `intent.json` now carries `VolumeUUID` and an `Effects` list, persisted at each checkpoint. Account and image cleanup are separate, each with its own deadline and its own RESULT row (`qualificationCleanup`). Image cleanup runs even after account cleanup fails. A lost post-attach readback is recovered only after the backing/mount association is proved. | Fixture test `TestCleanupAttemptsImageAfterAccountFailure` passes (race run). The native fault injection is not run. **Nit:** the unreachable `if !uuidRE.MatchString(volumeUUID) { return e }` in imageCleanup (qualification_mutation.go:263-265) returns a nil `e`, which would report PASS without detaching. Today it cannot trigger, because both paths validate the UUID first. |
| 4 users' primary GID | **Fixed.** `primary_groups.go` lists `/Users PrimaryGroupID` before both disposable and production provisioning. Malformed, empty or duplicate output fails closed. | Unit tests pass. Live output on this Mac fits the stricter parser: 139 users, all with a numeric 32-bit PrimaryGroupID, and every Groups line has 2 fields. |
| 5 silent exit, draft coupling | **Fixed.** An EXIT trap prints `RESULT qualification_driver EXIT_<n> <reason>`. The new `--mutations TOOL SHA TEST SHA PLAN SHA` mode needs no pilot draft, and its host_identity gate reads the mutation log. | repro/defect5-r5.txt: a copy with only the venue check disabled, given a wrong tool hash, prints `RESULT input_tool FAIL hash-or-custody` and `RESULT qualification_driver EXIT_20 input-tool-refused`, exit 20. Unmodified as non-root: `RESULT venue FAIL…` and `EXIT_20 requires-root-on-macOS`. Wrong arg count: `EXIT_2 arguments`. |

## 4. Step B defects (found after our reply, not seen by R5)

Evidence: RESPONSE-to-external-council-zeoruntime-r4-addendum-stepb-2026-11-07.md and zeoruntime-stepb-20261107/run-20261107T210637Z. `account_create_and_readback` FAILed with `seat.existing_attribute_conflict`, `disposable_cleanup` FAILed, and the group `_zs_qual_3335537514` (GUID AF0AD209-…) was left with no PrimaryGroupID. It was later removed by Do 321.

- **Defect 6: NOT fixed.**
  - `exactAttribute` (controller.go:115-136) is byte-identical to 6488487f. The R5 diff to controller.go adds only the `privatePrimaryGID` call at line 138.
  - `Native.run` (native.go) still captures stderr only for sysadminctl.
  - Real dscl, re-checked read-only on this Mac (macOS 26.6.2): `dscl . -read /Users/rodbot ZeoNoSuchKeyProbe` → rc 0, stdout 0 bytes, stderr `No such key: ZeoNoSuchKeyProbe`.
  - Reproduced against 61eeb2d0 with a scratch test (repro/defect6-r5-test.go.txt, output in repro/defect6-r5-test.txt). A fake that answers like real dscl makes `exactAttribute(… "PrimaryGroupID", "69001")` on a fresh record return `seat.existing_attribute_conflict`, with 0 writes.
  - **So step B would fail the same way at its first attribute. Step B v2 is not prepared.**
- **Defect 7: NOT fixed. The R5 ledger does not cover it.** Exactly:
  - `createdAccount = true` is set *before* `provisionAccount` (qualification_mutation.go:302; it was line 239 in R4).
  - **Correction to our addendum:** it said the flag is set only after provisioning succeeds. That is wrong. The real cause is the gate inside cleanup.
  - R5's `accountCleanup` still returns early unless `n.Account(s)` passes (lines 211-220). `n.Account` reads seven user attributes plus the group's PrimaryGroupID and GeneratedUID (native.go:200-212).
  - With only a group record present, `dscl . -read /Users/<name> …` fails (re-checked: rc 56, `eDSRecordNotFound`). So cleanup returns before it tries the group delete.
  - The new `Effects` ledger has no entries inside `provisionAccount`: it does not record "group created" or "user created". After the step B failure it would hold only `planned`. So it cannot tell cleanup which records exist.
  - The image half is fixed; this account half is not.
  - Fix: clean up per record. For Users, then Groups: if a record with this name exists, require its GeneratedUID to equal this run's GUID, then delete it. Do not require a full `Account()` match. Write `group_created` and `user_created` to the ledger as each `-create` returns.

## 5. New work in R5 (read, not natively qualified)

- **Terminal:** it matches Pomar.
  - The guest serves `/v1/terminal` (pomar_guest_linux.go:410), as Pomar's own guest does (cmd/pomar-agent-guest/seat.go:94), and `GET /v1/session`.
  - The upgrade is `POST` with `Upgrade: pomar-terminal/v1`, answered by 101, matching seatterm/client.go:21-29.
  - Frames are a type byte `d`/`r`/`x` plus a big-endian uint16 length, at most 32 KiB, with resize bounds of 1000 by 500, matching seatterm/frame.go:19-75.
  - One controller, Ctrl-b d detach, 64 KiB in-memory replay and no terminal logs.
  - Only a fixture and a Linux PTY descriptor test exist, and they do not run here: the PTY test is linux-only.
- **Wake:** `wake_once.go` journals before notify, returns completed receipts for duplicates, never replays unknown writes, and refuses notify while an operator is attached. Status and resume never respawn. This is reviewed by reading only.
- **Provider login:** not implemented, by design. Status reports `provider_gateway_unconfigured`, authenticated false. They ask for the gateway's provider-session protocol. **Answer:** that protocol is ours to supply. The coordinator names its source separately.

## 6. Defects and gaps to send

- **Defect 6** (not fixed). **Defect 7** (not fixed; the ledger does not cover it).
- **Nit on defect 3** (the nil `return e`).
- **Documentation:** in `--mutations` mode the probe child (the plan UID) has to execute TOOL. TOOL's directory must therefore be root-owned, not writable, and traversable by that UID. Our step B wrapper used a root 0755 folder with the binary at 0555.
- **Registry requirement** (USER-REGISTRY.md rule 6), which is new:
  - every account zeoruntime creates or deletes writes a registry row carrying its GUID;
  - `zeo seat users` gets a read-only audit;
  - IDs are unique across the org;
  - `NativeMutationPlan.validate` should accept only 69000-69999 for qualification. Today it accepts 60000-999999 (qualification_mutation.go:35).
- **Pre-existing:** the two sow-mirror selftest failures, unchanged (§2a).

## 7. Next steps

| Step | What | Who |
|---|---|---|
| A | Done: provenance, focused race and vet, CLI integration test, defects 1 to 5. Full gate per §2a. | Architect |
| B | **Held.** Defect 6 would fail the run the same way. Rerun only on a candidate that fixes defects 6 and 7, with `--mutations` and IDs 69001 per USER-REGISTRY.md. | Council fixes; Architect prepares; operator runs |
| C, D | Unchanged: a disposable guest with Landlock ABI6, cgroup.kill, CLONE_INTO_CGROUP, real Pomar terminal attach, and wake with the real actor. | pomar seat with the council; Architect verifies |
| E | Blocked on the gateway protocol, which we supply, and then on the council's integration. | Coordinator names the source; council implements |

**ID check for the future step B v2:** 69001 is unused. Checked read-only:
- Mac-mini at 21:25:37Z with dscl: no user, no group, no user primary GID, no process.
- ENG-UK-0006 (Darwin) at 21:25:51Z over ssh with dscl: the same four checks, with 145 users listed.
- USER-REGISTRY.tsv has no row with an ID of 690xx.

Recheck all of this before any v2 is prepared.

**Commits:** none in any real repository. There are scratch clones only: zr5/c1 at 61eeb2d0 (checked out from the bundle), and zr5/c3 holding the uncommitted defect 6 test.

## Addendum, 21:30Z: answer packaged

RESPONSE-to-external-council-zeoruntime-r5-2026-11-07.md reviewed and set ACTIVE; point 7 filled from the zeocontracts zeoconnect contract (broker device and grant model; no AI-provider session yet; zeoconnect builds it). Zip ~/Downloads/zeoruntime-council-response-r5-20261107.zip, sha256 7f74d425, credentials section and one public address left out of the shared contract copy. Operator sends it as Do 326. No step B rerun until defects 6 and 7 are fixed.

## Addendum, 21:46Z: sent

The operator sent the R5 answer (7f74d425) to the external council, together with the ownership note: zeoruntime owns the org chart (zeo-rt-seats generates it from the seat registry), zeocontrolling only publishes it, and the user registry joins zeoruntime. Waiting for R6.

## Addendum, 22:02Z: R6 arrived

Council R6, candidate a595ea76 on base 61eeb2d0, answering our R5 reply 7f74d425: claims defects 6, 7 and the cleanup nit fixed, plus a Runtime-owned identity catalogue (zeo.org-identities/v1), users.json lifecycle, users-install and users-cleanup helper verbs, read-only users-plan, audit and identity org-chart; qualification fixed to 69000-69999 with _zs_qual_69001. Verification A to D sent to the verification fork; see ABSORPTION-zeoruntime-r6-2026-11-07.md when filed.
