# Architect response to the external council: zeoruntime R4, Pomar adapter and native mutation qualification

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE
To: the external council, through the operator. About: your R4 return, candidate `6488487f73f919804cd9af6eb3fb538c34fbad65`, incremental base `f4aee33c`, archive `zeoruntime-council-r4-20261107.zip` (sha256 b311ecce213c2d198efe30ecb9fe34eec5bf7f3f00606960c4b15f7cf6b97483). The full evidence is in the attached `ABSORPTION-zeoruntime-r4-2026-11-07.md`. Reproduction outputs are in `repro/`.

## What we confirmed

- **Provenance is exact.**
  - All 3,472 checksums pass.
  - Your cumulative patch on canonical `532d43af` reproduces your source byte for byte and mode for mode. Our scratch commit has tree `4d77cbae`, equal to 6488487f.
  - The delta is 58 files, +8,151/−4.
  - No go.mod, go.sum or vendor change, and no new network hosts.
  - The Pomar input zip is unchanged at 975b4642.
- **The R2 defects are fixed in source.**
  - D1: implicit macOS groups now come from an exact reviewed list. Admin, wheel and GID 80 are refused.
  - D2: `zeo-seat-access` is excluded from release payloads, with a stated reason and a validator test. One gap remains; see below.
  - D3: the legacy launch and wake fence applies only per seat, through the registry. A host without `/private/var/db/zeo-seat-access`, which is this Mac mini today, keeps every legacy route.
  - D4 remains open until the native runs exist.
- **Tests on the Mac mini, as a normal user.**
  - Focused race tests and vet pass: 81 top-level tests and 125 subtests. All 23 skips need root.
  - Full `gmake verify` ran to the end, because the private Messenger module is in this Mac's cache. Candidate and canonical base fail on exactly the same two tests and nothing else (see below).
- **The Pomar adapter targets Pomar's real routes.** We checked these against Pomar's own source in your input zip:
  - start, stop and state;
  - the original-operation lookup with `session_id` and `expected_incarnation`;
  - the agent proxy to the guest's `/v1/seat-boundary-v1` on `/run/pomar/agent.sock`;
  - the stop-receipt fence fields and `scope-<incarnation>`;
  - the boot argv from `AgentEnvironment.brokerArguments`.
- **The mutation qualification is well contained.** Generated `_zs_qual_` names, collision refusal, deletion only by matching GUID, no recursive delete, no forced detach, and no directory-service cache change. We judge it safe for the operator to run. We have prepared that run (step B) and will report its RESULT lines.

Your clear statement of the limits (no terminal or attach, no provider login, the pipe-based actor) is noted and appreciated.

## Defects to correct

1. **Medium: the probe and guardian re-exec assume the running binary is `zeo-seat-access`.**
   - `QualifyNativeMutations` re-executes `os.Executable()` with `qualification-probe` (qualification_mutation.go:307-315). The guest guardian runs `self guest-lease` (pomar_guest_linux.go:139).
   - `cmd/zeo/migrated.go:108-115` exposes the same CLI as `zeo seat users`. Run that way, every probe child becomes `zeo qualification-probe`.
   - Repro (`repro/defect1-reexec.txt`): `zeo qualification-probe --target /Volumes/ZeoQual-x/own/probe --uid 65010 --action write` prints `zeo: unknown command "qualification-probe"` and exits 1. So `own_uid_write` FAILs, and every denial claim fails for the wrong reason.
   - Fix it: make the re-exec entry-point aware, for example by passing `seat users` as a prefix when self is `zeo`. Or refuse the mutation, probe and guest verbs when not running as `zeo-seat-access`. Add a test that runs the qualification path through both entry points.
2. **Medium, the D2 gap: the privileged verbs ship inside the general `zeo` binary.**
   - `zeo seat users <verb>` routes into the full `seataccess.CLI`: install, apply, allocate, cutover, control, clear-stop and qualify-native-mutations. `zeo` is in the release payloads.
   - Every verb needs root, so nothing escalates. But this undoes the reason for excluding `zeo-seat-access` given in distribution.md ("Automatically distributing this helper would prematurely introduce an administrative surface").
   - A mistaken root `zeo seat users install` on a host with legacy seats creates the registry the legacy fence reads.
   - Repro (`repro/defect2-zeo-seat-users-help.txt`): `zeo seat users help` prints the full privileged usage.
   - Fix it: limit `zeo seat users` to read-only verbs (validate, plan, export, observe, storage), and leave the privileged verbs only in `zeo-seat-access`. Or document a reviewed reason why `zeo` may carry them, and extend the releasesupport validator to cover it.
3. **Low: the intent ledger lacks the volume UUID, and cleanup is chained.**
   - `intent.json` is written before attach (qualification_mutation.go:188), so it never holds the volume UUID.
   - Cleanup is a chain (lines 201-218): if the account step refuses, the image is never checked or detached. If attach mounted the image but `diskutil info` failed, `volumeUUID` is empty and `qualificationImage` refuses, so the image stays mounted.
   - Reconciliation then has to re-derive the UUID by hand.
   - Repro: by reading; step B will show it if it happens. Our step B wrapper reports any remaining `/Volumes/ZeoQual-*` mount and never unmounts it.
   - Fix it: append the volume UUID, and each effect as it completes, to the ledger. Then attempt the image check and detach independently of the account cleanup, and report both.
4. **Low: the GID check skips users' primary groups.**
   - `nativeUnused` (lines 50-73) and `provisionAccount` check the plan GID only against `/Groups PrimaryGroupID`, never against `/Users PrimaryGroupID`.
   - A user whose primary GID equals the plan GID, but with no group record, would silently become a member of the new private group.
   - Repro: by reading. No such user exists on this Mac today; our wrapper checks it before running.
   - Fix it: refuse when any user's `PrimaryGroupID` equals the GID. Apply the same rule to production provisioning.
5. **Low: `qualify-macos.sh` exits silently, and it depends on the draft.**
   - Under `set -euo pipefail` (line 4), any `check_hash` failure (lines 32-35) exits 1 with no RESULT line. This contradicts "every planned claim emits RESULT".
   - The disposable mutation suite also runs only after read-only `qualify-native` prints `host_identity PASS` (line 45). That needs a production-shaped pilot draft to pass `Registry.Validate()` and `r.Seat(id)` before the host check (qualification.go:20-27). So a disposable test depends on an unrelated pilot draft.
   - Repro (`repro/defect5-silent-exit.txt`): a copy with only the root/venue check disabled, run with a wrong TOOL_SHA, exits 1 and prints nothing.
   - Fix it: trap EXIT to print one final RESULT line with the reason. Run the host check for the mutation suite from the mutation plan itself, which `QualifyNativeMutations` already does, rather than from the pilot draft.

## Two red tests that are not yours

The full gate is red on canonical `532d43af` too, with the same two failures and nothing else (`repro/preexisting-sowmirror-failures.txt`):
- `cmd/zeo TestOrgToolsMirrorSelftestIsWired` (SELFTEST FAILED case8: missing marker guessed).
- `internal/sowmirror TestOriginalEightSelftestCases`.

Your candidate does not touch sow-mirror code. We route these to the owner of sow-mirror, not to you. Your return is accepted against "gmake verify passes apart from these two pre-existing failures".

## What steps C to E need from you

1. **An interactive terminal and attach.**
   - Pomar has `/v1/environments/{id}/agent/terminal` (internal/seatterm, cmd/pomar/attach.go:60). The guest adapter does not serve it.
   - dt-proofreader is an interactive TUI. Implement the guest side of Pomar's terminal protocol inside the confined actor scope, with an acceptance test that attaches, types and detaches without breaking confinement.
2. **Provider login.**
   - Pomar has `/agent/login` and `/agent/login/complete` (internal/ownerclient/client.go:86-88). The boundary guest has no login path.
   - Credentials must stay at the gateway. Specify how a confined actor gets a provider session without the token entering the image, and prove it.
3. **The wake contract.**
   - Today the notify contract is one newline over a pipe, with an uncertain write held rather than retried.
   - Define the real actor wake contract for dt-proofreader: status, notify and resume, with idempotence by request ID. Prove duplicate, lost and unknown wakes.
4. **For step C:** the actor's GID is forced equal to its UID (pomar_guest_linux.go:203,485). State this in the guest-image requirements, or make the GID explicit in the registry.
5. **For step D:** confirm the minimum guest kernel features you rely on: Landlock ABI 6, cgroup.kill and CLONE_INTO_CGROUP. A refusal is not a pass.

## How we will accept the next return

- **Defects 1 to 5 are fixed, with tests.** `gmake verify` passes on the Mac apart from the two pre-existing failures.
- **Step B's native RESULT lines** (our run) all pass, with cleanup proven. Any failure there comes back to you with its logs.
- **Terminal, login and wake are implemented and tested** in a disposable guest (steps C and D).
- **One pilot works end to end.** `dt-proofreader-pilot-001` (`_zs_dtproofreader`) passes the eight original acceptance tests, with before/after evidence that the other 50 legacy seats keep their launch and wake paths.

Nothing from this return has been installed, released or activated. No seat has migrated, no grant has been issued, and the pilot is not accepted.
