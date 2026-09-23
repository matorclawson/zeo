R-31b follow-up for ZEO-RT-SOW-13: macOS volume access must survive self-deploy.

**Problem (SOW-09, SOW-13).** macOS privacy protection (TCC) records a Removable Volumes grant by the binary's **path** and its **signing requirement**.
- **Pinned to one build:** the runtime's binaries are ad-hoc signed, so each grant is pinned to one build's cdhash. Merged self-deploy (#146) installs every commit at a new versioned path and rewrites `ProgramArguments[0]`.
- **Result:** every deploy of a job that touches an external volume, like the DuckTyper server on `/Volumes/ZeoWork`, would block in `open()` on a prompt only the operator can answer. That happened twice on 09-23.

**The operator's proof** (run `20260923T181556Z`, SOW-13):
- Two different builds were signed with the new stable identity "ZEO Runtime Code Signing" and identifier `org.zeroemployee.zeo`.
- TCC stored the requirement `identifier "org.zeroemployee.zeo" and certificate root = H"093e02c5…"`, not a cdhash.
- Build B then replaced A **at the same path** and read ZeoWork with no new prompt.
- A **different path** got a new prompt.
- So both parts are needed: a stable identity **and** a fixed path.

**What changes**
- **Fixed slot per job.** Each deploy job names `slot`, one fixed binary path.
  - The job's plist runs the slot. A deploy boots the job out, atomically replaces the slot's bytes, and boots it back in from its **unchanged** plist.
  - The engine refuses a job whose plist doesn't run its slot, and never rewrites plists anymore.
  - Every version is still archived at its versioned path. The previous bytes are kept per deploy, and rollback puts them back.
  - Health, rollback, the two-failure stop, freeze and notifications are unchanged in behavior.
- **Pinned signing.** The deploy config's `signing` pins the keychain identity, the identifier and the designated requirement; validation accepts only an identifier plus certificate-root requirement, never a cdhash.
  - The engine checks the archived binary with `codesign -v -R=<requirement>` before touching any job. An unsigned build is refused with `selfdeploy.signature_invalid`.
- **Signing in deploy watch.**
  - After extraction, the signed build log still proves the unsigned binary. The builder then signs a copy with `codesign --sign <identity> --identifier <id>`, verifies it, and records the unsigned and signed sha256 in the build's `signing.json`.
  - The proven unsigned build is kept per commit.
- **Locked keychain.** If codesign reports that user interaction isn't allowed, the pass is `deferred`: recorded as `deploy.deferred`, never counted as a failure, and the next pass signs the same proven build without building again.
  - No gui-domain job runs before login, so self-deploy never signs before login (SOW-13).

**Tests**
- `TestDeploySwitchesSlotsInOrderAndRecords`: slot bytes switched in order, plists byte-identical, previous bytes kept, the signature checked once on the archive.
- `TestDeployRefusesUnsignedBinary`, and `TestDeployRefusesJobNotOnItsSlot`.
- Rollback to the previous **bytes**, the two-failure stop, a failed bootstrap, and a rollback that doesn't restore health (which notifies).
- `TestConfigValidate`: slot missing, shared or unclean; signing missing; a cdhash pin; an identifier mismatch.
- `TestWatcherDefersWhenSigningIsDeferred`: three locked passes, zero failures, then deployed.
- `TestHostBuilderSignsAndReusesTheProvenBuild`: no rebuild after a deferral; tampered unsigned bytes refused.
- A mutation that skips the rollback swap fails three tests.
- On the host, `internal/selfdeploy`, `internal/localci`, `internal/delivery` and `cmd/zeo` pass in full, and `go vet ./...` is clean.

**Not in this PR.** Re-pin 2 is still the operator's last manual act:
- it moves the four CI jobs to signed slots and adds the supervisor and deploy-watch jobs;
- it installs the org policy with `self_deploy: true` under a new ID, because installed policies are immutable;
- the operator answers one Removable Volumes prompt per slot that touches ZeoWork: the DuckTyper server's, and the supervisor's, since it reads that server's heartbeat.

Qualification: isolated zeoci run PASSED on this exact head `d772a924`, 2026-09-23T18:25:06Z to 18:32:55Z. Request `f7e03f3eb34d5465b4b15f2b7988d7d8fd2f77766bab5f51358b41ebbc957920`, plan `ci-review-d772a924-v1` (digest `bef26a69…`), base `f8606b9d` (main after #146), log digest `8562129a…`, retired receipt `sha256:6cbf85348d7a1f64bafa5978b4fd7e9b7e9c54ca20d871ceff78631be0c7af60`. The run covered `internal/selfdeploy` ×5 under race, race tests of ten packages, darwin/arm64 cross-compiles, and `make verify GREEN`. It was pushed through `zeo publish` bound to that receipt.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
