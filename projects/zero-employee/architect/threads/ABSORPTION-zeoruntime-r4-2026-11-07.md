# Absorption report: external council zeoruntime R4 (Pomar adapter, native mutation qualification)

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE

From: the Architect (verification fork), read-only. Return: `zeoruntime-council-r4-20261107.zip`, sha256 b311ecce213c2d198efe30ecb9fe34eec5bf7f3f00606960c4b15f7cf6b97483. Cover message stored verbatim in EXTERNAL-COUNCIL-RETURN-zeoruntime-r4-2026-11-07.md; zip copy in external-council-zeoruntime-return-20261107/.

Nothing was pushed, installed, or run as root. No account, image, seat, mail or operator page was touched. The only commit is in a scratch clone (below).

## 1. Provenance

- **Checksums:** all 3,472 SHA256SUMS lines pass.
- **CANDIDATE.json** claims nothing beyond source: native_qualified false, pilot_accepted false, deployed false.
- **Rebuild:** canonical rodriveracom/zero-employee `532d43af01252fa9640147c6edf7cd8fa2d43f9e` plus the cumulative patch (base 902fe9a, whose tree equals 532d43af).
  - `diff -r` against the shipped source is empty, with 0 mode differences.
  - Scratch commit `68086e9545f211cfdf127f3279cc2ea3e4ed049f` has tree `4d77cbaee99ac88e3a443e030b144c6eb0946472`, the same tree as the bundle's candidate `6488487f`.
  - The incremental r4 patch is on base f4aee33c. The bundle has heads 6488487f, f4aee33c and 5d0bb99a.
- **Delta vs 532d43af:** 58 files, +8,151/−4.
  - Changed: internal/seataccess (new), cmd/zeo-seat-access (new), docs/seat-access (new), internal/releasesupport (2 files), cmd/zeo/migrated.go (adds `zeo seat users`), and the legacy hooks in internal/sessiontools/launch.go and internal/seatwake/run.go.
  - **No go.mod, go.sum or vendor change.** No new dependency.
  - No new network hosts. Pomar is reached only over its local Unix socket through the pseudo-host `http://pomar`.
- **Pomar input:** context/pomar-main-input.zip sha256 975b4642ce417f7240edbf4a02f6719b2ffa5b6eea8c55297f36b1b6bff880cf matches the stated hash. Pomar code is unchanged.

## 2. Tests (this Mac mini, macOS 26.6.2, non-root; TMPDIR on a private 0700 folder under $HOME, GOTOOLCHAIN=local, GOPROXY=off)

- **Focused race:** exit 0, 0 failures. `go test -json -race -count=1 ./internal/seataccess ./internal/seatwake ./internal/sessiontools ./cmd/zeo-seat-access ./internal/releasesupport`
  - Top-level tests: 81 pass, 19 skip.
  - Subtests: 125 pass, 4 skip.
  - **All 23 skips have one reason:** "root-owned file authority test; no host accounts or services", from secureTemp, which needs euid 0. They include TestPomarNativeUnixSocket and TestPomarExistingRoutesBootGuestAndFence/{complete,lost_boot_response}. These run only in step B's root fixture pass.
  - The council's figure of 102/239 came from its Linux venue. The difference is the linux-only guest files.
- **Focused vet:** exit 0.
- **Full `gmake verify` on the candidate: exit 2.** 108 packages ok, 2 failed, both in sow-mirror code the candidate does not touch:
  - `cmd/zeo TestOrgToolsMirrorSelftestIsWired` (SELFTEST FAILED case8: missing marker guessed).
  - `internal/sowmirror TestOriginalEightSelftestCases`.
  - Unlike the council's venue, this Mac has the private Messenger module, so verify ran past it.
- **Council's preserved required-mode runs:** native-landlock-required exit 1 (ABI=0, function not implemented) and native-socket-required exit 1. Both are environment refusals on its Linux host. Neither is evidence either way.

### 2a. Full-gate comparison

- **Both failures are pre-existing.** Run alone on unpatched 532d43af, with the same TMPDIR, both fail identically (cmd/zeo 0.436s; internal/sowmirror 0.453s). The candidate has no internal/sowmirror diff.
- **Stages the failure skipped:** verify-go failed, so make never reached verify-release-fragment, check-test-host-safety, verify-no-python or verify-large-files. Run one by one on the candidate, all four exit 0. check-test-host-safety printed only ADVISORY lines, in internal/terminalactivation, which is not candidate code.
- **Not yet done:**
  - The full gmake verify on 532d43af was still running when this was filed. Its log lands in scratchpad zr4/verify-base.log.
  - A root-run gate on the admitted venue has not been done.
- **Verdict:** the candidate adds no gate failure. The gate is not green, because of the two pre-existing sow-mirror selftest failures under a $HOME TMPDIR.
- **Addendum, 2026-11-07T20:37Z:** the full base gmake verify on 532d43af (zr4/verify-base.log) also fails `cmd/zeo TestOrgToolsMirrorSelftestIsWired` (0.07s; `FAIL github.com/zeroemployeeorg/zero-employee/cmd/zeo 95.410s`), so that failure is confirmed pre-existing in the full run too. At this time the base run had 89 packages ok and had not yet reached internal/sowmirror. That package's base failure is shown by the isolated run above.
- **Addendum, 2026-11-07T20:41Z:** the full base run has finished: exit 2, 107 packages ok, and exactly the same two failures as the candidate (`cmd/zeo TestOrgToolsMirrorSelftestIsWired`, `internal/sowmirror TestOriginalEightSelftestCases` 0.06s). The candidate has 108 packages ok because it adds internal/seataccess. Both runs fail on the same two tests and nothing else.

## 3. D1 to D4 (from RESPONSE-to-external-council-zeoruntime-users-r2-2026-11-07.md)

| | Verdict | Evidence |
|---|---|---|
| **D1** macOS implicit groups | **Fixed in source.** The live group list is still to be reviewed. | `groups.go` Native.Groups allows only the private GID plus the plan's `ImplicitGroups`. It refuses any other GID (`seat.unexpected_group_membership`) and needs an exact count (`seat.implicit_group_observation_mismatch`). It then cross-checks names with dscl. `validateMigrationPolicy` refuses more than 16 groups, GID 0, GID 80, GID ≥ 60000, the names admin and wheel, and duplicates. Groups are never learned from the new account. On this Mac, the nearest existing hidden non-admin user (`_zs-zeocouncil`) has implicit everyone 12, localaccounts 61, _lpoperator 100, com.apple.sharepoint.group.1 701 and com.apple.sharepoint.group.2 702 (its primary is staff 20). Step B will confirm the list for a private-GID account. |
| **D2** distribution | **Met for the helper; one gap.** | `docs/seat-access/distribution.md` excludes `zeo-seat-access` and gives the reason. `internal/releasesupport/release.go:84,89` rejects it as primary, companion, alias name or alias target, and distribution_test.go:57,180,185 tests this. **Gap (defect 2):** cmd/zeo/migrated.go:108-115 routes `zeo seat users <verb>` into the full `seataccess.CLI`. That includes install, apply, cutover, control and qualify-native-mutations. So the same administrative verbs ship inside the general `zeo` binary, which is in release payloads. Every verb needs root, so there is no privilege escalation, but it undercuts the stated reason for excluding the helper. |
| **D3** 50 legacy seats | **Fixed. Installing alone no longer breaks them.** | `sessiontools/launch.go` and `seatwake/run.go` call `AuthorizeLegacyLaunch` (controller.go:432) → `authorizeLegacyAt(RegistryPath)` (legacy.go). The rules: no `/private/var/db/zeo-seat-access` directory → allowed; registry present → refuses only seats registered there, matched by UID, EUID, id, instance, account or LegacyTargets; directory present and non-empty without a registry → refuses all (`seat.registry_missing_with_retained_authority`, fail-closed on lost state). Live: that directory does not exist on the Mac mini, so every legacy launch and wake stays on its current route. Only the explicit `install` creates it, and then only registered seats are fenced. Proving that 50 seats are unchanged before and after is still a step E item. |
| **D4** native macOS evidence | **Still open.** | No native mutation, root fixture, Landlock or Pomar VM run exists for this head, from the council or from us. What does exist is a non-root Darwin race pass and a Darwin build of both binaries (built here). Step B supplies the first native rows. |

## 4. Step B: the native mutation plan, exact inventory

Sources read in full: internal/seataccess/qualification_mutation.go (439 lines), docs/seat-access/qualify-macos.sh (68 lines), the controller.go provisionAccount path, and the cli.go dispatch.

**Preconditions it enforces:**
- macOS, euid 0.
- The plan file matches its sha256, and its path and ancestors are root-owned and not group- or world-writable.
- Schema `zeo.native-mutation-qualification/v1`.
- LocalHostName and hardware UUID equal the plan's.
- UID and GID are both in 60000–999999 and unused in `dscl . -list /Users UniqueID` and `/Groups PrimaryGroupID`. Unparseable dscl output counts as a refusal.
- No process runs as that UID.
- The implicit-group policy passes, and `/Volumes/ZeoQual-<token>` does not already exist.
- The script additionally checks the hashes of the tool, the test binary and the draft. It also needs read-only `qualify-native` to print `host_identity PASS`.

**What it creates (all names generated per run; token = random MkdirTemp suffix):**
1. Directory `/private/var/db/zeo-native-qualification-<token>/` (0700), holding `intent.json` (plan, seat identity with both GUIDs, image and mount paths).
2. Local directory-service records, one user and one group, both named `_zs_qual_<token>`, with random GUIDs. The user gets:
   - UniqueID = plan UID and PrimaryGroupID = plan GID.
   - NFSHomeDirectory `/Volumes/ZeoQual-<token>/home`. That directory is never created.
   - UserShell /usr/bin/false, IsHidden 1, Password `*`.

   No SecureToken, no admin, no login is possible.
3. The sparse image `.../disposable.sparseimage`: 256 MiB, case-sensitive APFS, volume name ZeoQual-<token>.
   - Attached `-nobrowse -owners on` at `/Volumes/ZeoQual-<token>`.
   - Inside: `own` (owned by the plan UID), `peer` (0700 root), `code` (0755 root), and an `own/escape` symlink to peer.
   - Probe files are created and removed by the unprivileged child.
4. From the script: `/private/var/db/zeo-seat-r2.XXXXXXXX/` holding native.log, native-mutations.log, root-fixtures.log and the root fixture temp directories. This is TMPDIR and ZEO_TEST_AUTHORITY_PARENT for the root test binary.

**What it changes temporarily, then reverts and verifies:**
- Appends `_zs_qual_absent_<token>` to GroupMembership of its own group only.
- Sets an ACL `user:_zs_qual_<token> allow add_file` on its own `code` directory only.
- Runs `diskutil disableOwnership` and then `enableOwnership` on its own mount only.
- Detaches, resizes the image to 512 MiB, and reattaches. It checks that the UUID is preserved and that capacity is in (256, 512] MiB.

**What it removes, on success or failure:**
- Its user and group records. It first requires no process for the UID and an exact attribute readback, then deletes only a record whose name starts `_zs_qual_` and whose GeneratedUID equals this run's GUID.
- It detaches its own image, but only if `hdiutil info` shows exactly one mount at that path backed by this image path and the volume UUID matches.

**What it never does:**
- Recursive delete, forced detach, or killing processes.
- `dscacheutil` or other directory-service cache changes, launchctl, or defaults writes. The grep is clean except for the hold/retire path, which this command does not call.
- Writing the seat registry or the `/private/var/db/zeo-seat-access` state root. So the legacy fence (D3) stays open throughout.

**What it leaves behind:**
- The evidence directory with intent.json and the sparse image (up to 512 MiB logical, sparse on disk).
- The zeo-seat-r2 log directory.
- The `/Volumes/ZeoQual-<token>` mount point goes away on detach.

**What cleanup does on failure:**
- It is chained, so the first refusal stops the later steps. The run then emits `disposable_cleanup FAIL` and returns `seat.qualification_cleanup_requires_reconciliation`.
- Possible residue: the `_zs_qual_<token>` user and group, an attached ZeoQual image, or both. These need reconciliation by hand, by GUID from intent.json.

**Root fixture pass (TEST_BINARY as root):**
- By grep, every seataccess test uses an injected fake command port (`Native{Command: …}`). No test constructs a real `Native{}`, and none references RegistryPath or the live `/private/var/db/zeo-seat-access`. secureTemp works under the zeo-seat-r2 directory.
- This is presence-level evidence (PRESENT_BEHAVIOR_UNVERIFIED), not a behavioural proof.

**Risk to existing accounts, images and seats, and to rodbot and rodadmin:** none found.
- Generated names use `_zs_qual_` with underscores. Existing seat users use `_zs-` with hyphens (`_zs-zeomerger` 452, `_zs-zeocouncil` 453, `_zs-zeorecorder` 454). rodbot is 501, rodadmin 502.
- No user or group on this Mac has an ID ≥ 60000, and no user has a primary GID ≥ 60000.
- Deletion requires both the `_zs_qual_` prefix and an exact GUID match, so it cannot reach rodbot, rodadmin or any seat.
- Image operations are refused for any path outside `/private/var/db/zeo-native-qualification-*` and `/Volumes/ZeoQual-*`.

**Verdict: SAFE for the operator to run, under these conditions:**
1. **Run the `zeo-seat-access` binary, never `zeo seat users`.** Via `zeo` the probe children re-exec `zeo qualification-probe`, which reproducibly fails with `zeo: unknown command "qualification-probe"`, exit 1 (defect 1). It fails closed, but the run is wasted.
2. **Plan values (proposed, for review):**

   ```json
   {
     "schema": "zeo.native-mutation-qualification/v1",
     "host": "Mac-mini",
     "host_uuid": "D472ECF5-C8EC-50C9-B503-678EBC5DD8DE",
     "uid": 65010,
     "gid": 65010,
     "implicit_groups": [
       {"name": "everyone", "gid": 12},
       {"name": "localaccounts", "gid": 61},
       {"name": "_lpoperator", "gid": 100},
       {"name": "com.apple.sharepoint.group.1", "gid": 701},
       {"name": "com.apple.sharepoint.group.2", "gid": 702}
     ]
   }
   ```

   The field names match `SystemGroup` (groups.go:12-15: `name`, `gid`). The group list is inferred from `_zs-zeocouncil`. If a private-GID account differs, the run fails closed at the membership check and cleans up by GUID.
3. **Stage these in a root-owned, non-writable directory** (for example a new `/private/var/db/zeo-qual-r4-inputs/`, root 0755), with their sha256: both Darwin binaries built from scratch commit 68086e95, the `seataccess` test binary (`go test -c`), the plan, and a pilot draft for `--draft/--seat`.
   - The script needs a draft that passes `Registry.Validate()` with host Mac-mini, so the host_identity line prints (defect 5).
   - Alternatively, run `zeo-seat-access qualify-native-mutations` directly, then the root fixture binary separately.
4. **Operator present with sudo.** Capture the RESULT lines, the three logs, the image UUID, the cleanup row and intent.json.
5. **If any cleanup FAILs, hold.** Reconcile by GUID. Never re-run with the same IDs.

## 5. Pomar adapter, boot and guest

Checked against Pomar's own source in pomar-main-input.zip.

- **Routes match Pomar's internal/agentenv/host.go:**
  - `GET /v1/environments/{id}` (state).
  - `POST /v1/environments/{id}/{action}` with action start or stop, and body `operation_id` and `expected_incarnation` (host.go:885-899).
  - `GET /v1/environments/{id}/operations/{operation}?session_id=&expected_incarnation=` (host.go:857). The adapter calls it with the same parameters (pomar_adapter.go:192).
  - The agent proxy `/v1/environments/{id}/agent/{path...}` → guest `/v1/<path>` over the control socket (host.go:997-1020). The adapter calls `/agent/seat-boundary-v1` (pomar_adapter.go:371), and the guest serves `POST /v1/seat-boundary-v1` (pomar_guest_linux.go:245) on `/run/pomar/agent.sock`, which is Pomar's guest socket.
- **Fence fields** match Pomar's `Fence` struct: incarnation, scope_id, network_revoked, adapter_access_revoked, workspace_write_revoked, termination_confirmed, state. The expected scope `"scope-"+incarnation` and the state "confirmed" match host.go:735,757 and state.go:266.
- **Boot argv** (pomar_boot.go) matches `AgentEnvironment.brokerArguments` (AgentEnvironment.swift:254-266).
  - It accepts actor seat or codex-seat, requires an empty `-controller-capabilities`, and ignores the profile's codex/claude paths in favour of the registry pin.
  - The guest binary arrives through Pomar's `guestBinary` copy-in to `/pomar/agent-guest` (AgentEnvironment.swift:343). That is why step C must use its own owner/profile and not repoint a shared one.
- **Lost acknowledgements:** start and stop reuse one durable operation ID (`pomarIntent`, exclusive). After an unknown response, the adapter reads the original operation and never resubmits under a new ID.
- **Guest:**
  - Reads only `/etc/zeo-seat-access/registry.json` with exactly one seat, and pins the program hash.
  - Requires Landlock (`landlockABI`) and puts the cgroup limits in place: cpu.max, memory.max, memory.swap.max=0, memory.oom.group, pids.max.
  - Spawns into the cgroup with CgroupFD, reads back `/proc/<pid>/exe`, and runs a root guardian whose death writes cgroup.kill.
  - Constraint for step C: the actor's GID is forced to equal its UID (pomar_guest_linux.go:203,485).
- **Stated limits, confirmed:**
  - Pomar does have an interactive terminal (`/agent/terminal` via internal/seatterm, cmd/pomar/attach.go:60) and provider login (`/agent/login`, ownerclient/client.go:86). The adapter implements neither.
  - The actor route is a pipe with a one-newline notify.
  - So an interactive dt-proofreader TUI is not established. This is council work, not an installation task.
  - The fence proves the VM scope lost broker access, not that a remote token was revoked.
  - No 50-seat capacity claim is made.

## 6. Defects, with reproductions

1. **Medium: the probe and guardian re-exec assume the running binary is zeo-seat-access.**
   - Where: qualification_mutation.go:307-315 runs `os.Executable() qualification-probe …`; the guardian at pomar_guest_linux.go:139 runs `self guest-lease`. cmd/zeo/migrated.go:108-115 exposes the same CLI as `zeo seat users`.
   - Repro: `zeo qualification-probe --target /Volumes/ZeoQual-x/own/probe --uid 65010 --action write` → `zeo: unknown command "qualification-probe"`, exit 1. Under `zeo seat users qualify-native-mutations`, own_uid_write FAILs.
   - Fix: re-exec with `seat users` prefixed when self is zeo, or refuse these verbs in `zeo`.
2. **Medium (D2): the privileged verbs ship in the general `zeo` binary.**
   - Where: cmd/zeo/migrated.go:108-115 routes `zeo seat users` into the full seataccess.CLI (install, apply, cutover, control, qualify-native-mutations).
   - Repro: `zeo seat users help` prints the full privileged usage.
   - Fix: limit `zeo seat users` to read-only verbs (validate, plan, export, observe), or say in distribution.md why it is acceptable.
3. **Low: the volume UUID never reaches the intent ledger, and cleanup is chained.**
   - Where: intent.json is written (line 188) before attach, so it never holds the volume UUID. Cleanup is chained (lines 201-218): a failed account deletion skips image detach.
   - Repro: an attach that fails after hdiutil mounts, but before `diskutil info` returns, leaves an attached image the code refuses to detach (empty UUID). Reconciliation then has to re-derive the UUID.
   - Fix: append the UUID to the ledger after attach, and attempt the image cleanup independently.
4. **Low: the GID check skips users' primary groups.**
   - Where: nativeUnused (lines 50-73) and provisionAccount check the GID only against `/Groups PrimaryGroupID`, not against users' `PrimaryGroupID`.
   - Repro: a user with PrimaryGroupID 65010 and no group record would silently join the new private group.
   - Live: no such user exists on this Mac now.
5. **Low: script coupling and silent exits.**
   - Where: qualify-macos.sh:45 gates disposable mutations on `qualify-native`, which runs `r.Validate()` and `r.Seat(id)` on a production-shaped pilot draft before the host check (qualification.go:20-27). Under `set -e`, a failed check_hash (lines 32-35) exits 1 with no RESULT line.
   - Repro: run the script with a wrong TOOL_SHA → exit 1, no output.
6. **Info: two pre-existing gate failures, not from the candidate.**
   - Where: cmd/zeo TestOrgToolsMirrorSelftestIsWired (case8) and internal/sowmirror TestOriginalEightSelftestCases.
   - Both fail on 532d43af as well, with TMPDIR under $HOME. Route them to the sow-mirror owner.

## 7. Next steps A to E

| Step | What | Who |
|---|---|---|
| A | Done here: source and provenance review, focused race and vet, full gate. Still open: a root-run full gate on the admitted venue. Send defects 1-5 to the council. | Architect (done); council (defects) |
| B | Approve the plan in §4, then stage the inputs in a root-owned directory with their hashes. Then the operator runs, with sudo: `zeo-seat-access qualify-native-mutations` (or the script with a valid pilot draft) and the root fixture binary. The Architect reads the RESULT lines, logs, UUID, cleanup row and intent.json. | Architect prepares; operator runs; Architect verifies |
| C | Build a separate credentialless guest image: the single-seat registry at /etc/zeo-seat-access/registry.json, a pinned Linux zeo-seat-access, its own Pomar owner/profile, and an environment that is created but not started. Actor GID = UID. | pomar seat builds; Architect reviews; operator approves |
| D | Disposable guest proofs: the nine actual-UID probes, limits, lease expiry, supervisor and guardian death, duplicate, crash and unknown results, revocation. Check that Pomar's guest kernel supports Landlock ABI 6, cgroup.kill and CLONE_INTO_CGROUP; a refusal is not a pass. | pomar seat with the council; Architect verifies |
| E | Blocked on council work: terminal/attach, provider login and the actor wake contract. Then the dt-proofreader-pilot-001 end-to-end run, the 8 acceptance tests, and a before/after inventory of the 50 legacy seats. | Council implements; operator present for cutover |

No global install, no other seat migrated, no grant, no release or acceptance claimed.

**Commits:** scratch clone only, `68086e9545f211cfdf127f3279cc2ea3e4ed049f`. None in any real repository.

## Addendum, 21:12Z: step B ran (operator, rodadmin sudo, 21:06Z)

RESULT ZEORUNTIME-STEPB FAIL. host_identity and unused_identity PASS; root fixtures 44 pass, 0 fail, 0 skip; account_create_and_readback FAIL seat.existing_attribute_conflict; disposable_cleanup FAIL; later claims NOT_RUN. Cause (defect 6): dscl -read of an unset key exits 0 with empty stdout and the message on stderr, which exactAttribute reads as a conflict. Defect 7: cleanup removes records only when createdAccount, so the group made before the user stays. Left: group _zs_qual_3335537514, GUID AF0AD209, no ID, no members; removal is Do 321 (ZEORUNTIME-STEPB-CLEANUP-2026-11-07.sh, 125d9ce1). Sent to the council in RESPONSE-to-external-council-zeoruntime-r4-addendum-stepb-2026-11-07.md, zip v2 57ddd851 (Do 323). Evidence: zeoruntime-stepb-20261107/run-20261107T210637Z.

## Addendum, 21:17Z: R5 arrived

The operator sent the first R4 reply (a4bb6eca), not v2; Do 323 withdrawn. Council R5, candidate 61eeb2d0 on base 6488487f, arrived 21:2xZ, without the step B findings. Verification and the R5 answer (with defects 6, 7 and the user registry requirement) are with the verification fork; see ABSORPTION-zeoruntime-r5-2026-11-07.md when filed.
