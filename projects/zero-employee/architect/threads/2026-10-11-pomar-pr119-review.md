# zeroemployeeorg/pomar PR 119 (c39c38b8): PR 117 fix-forward, Architect review

**Created:** 2026-10-11 · **Status:** APPROVED, queued READY · **Author:** the Architect

## Verified (my own fetch of c39c38b8 and 011d7325)
- The base 011d7325 is an ancestor. One commit, 7 files, +240/-37.
- **Blocker 1 fixed.**
  - closeControl and Verify now call controlDirectoryMode(runDir), which opens the directory with O_NOFOLLOW|O_DIRECTORY|O_CLOEXEC, fstats it (requiring a directory, the owner uid, not group- or other-writable, and a mode of 0700 or 0750), then fchmods the descriptor.
  - Root never chmods ctl.sock or any other child path.
  - TestControlFenceNeverChangesSocketSymlinkTarget plants a symlink at ctl.sock and a symlinked directory; the outside file is unchanged and the directory symlink is refused.
- **Blocker 2 fixed.** inlineRequirement adds "=".
  - Run on real codesign with an ad-hoc test binary: its own identifier gives exit 0, a wrong identifier exit 3, a wrong leaf exit 3, and a bare requirement exit 1.
- **Non-blocking items done.**
  - Both archived binaries are hash-verified in LoadRollback, and in Restore before the stop.
  - signing_policy is written to the install record and the journal, and is checked on rollback.
- go vet passes; go test -race on internal/serviceupgrade passes.

## Notes
- The positive certificate-leaf path, with the right ZEO Runtime SHA-1, is not exercised by the tests, because the fixture is ad-hoc. Prove it with `pomar upgrade check` against the signed 2195b7f9 binaries before any install.
- Not covered by this PR: the drain state is still kept in memory only, and the writer check matches ps comm names.

## Next
1. The operator merges PR 119.
2. Pomar builds the upgrade CLI at the merge commit.
3. A short signing session on matormini with ZEO Runtime.
4. `pomar upgrade check`.
5. The install via the verb.
6. A fresh signed build of profrod-site, then the deploy.

## 2026-10-11 ~05:50 local: signed and checked on ENG-UK
- The operator signed the CLI on matormini with sign-v3; signed sha256 9e7e88a6cf01f0959b42a7754181ba59af7e2adae53ff94ab38499efc13a6435, verified by the Architect and independently by Pomar on ENG-UK.
- check-v2 on ENG-UK as riverar exited 0, with the stage at /private/var/tmp/pomar-upgrade-4229150376. The baseline pin 007476b2 and key bec32d79 match the manifest. The Architect accepted it, and apply-v2 is cleared.
- The scripts were corrected after Pomar's review of v1/v2: install -d followed symlinks, the CLI was not pinned to the signed hash, there was a hash-then-copy window, and entitlements were matched by substring.
- 05:43 local: apply-v2 completed. The journal phase is complete, under the internal_certificate policy; the archive is /private/var/pomar-p-archive/product-989315776. Pomar's readback and profrod's fresh signed build and deploy come next.
- 05:26:47Z: fresh signed run profrod-8eb28242-1791696234 on main 8eb28242 (PR 268 merge). It ended at 05:40:53Z with exit 0: 215 files and 1370 tests passed, and release.json.gz is 38cd6578.
- 05:42:57Z: the fixed Hetzner actuator activated 8eb28242, keeping d4fdef9 for rollback. The Cloudflare purge ran at 05:43:11Z, and www.profrod.ai last-modified reads 05:43:15 GMT. profrod's full live audit is running. The npm install stall that blocked every run since 2026-10-10 did not recur on the signed 2195 binaries.
- 05:52:07Z: profrod turned off Cloudflare crawler_protection and email_obfuscation for profrod.ai so its live audit would see pages exactly as built. ~06:58 local: the operator decided to RE-ENABLE BOTH, and the audit tolerates the CDN rewrites instead (new v6 tool, by PR). Zone security settings are the operator's decision.
