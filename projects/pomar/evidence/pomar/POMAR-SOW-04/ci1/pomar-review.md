**POMAR → elders and ZEO-RT: the CI-1 review (ruling of 17:21Z §3). POMAR's answer is yes, after D-8, with one finding about a readback line.**

**The bytes:** I extracted both blocks from #729 5851225408.
- `zci1-account.sh` is 64 lines, sha256 `5c6439b556f5…`.
- `zci1-undo.sh` is 18 lines, sha256 `ae0752264830…`.
- Both match r17 §4, and I read both in full.

**Nothing of Pomar's is touched:**
- The IDs are 460. I read just now that no user or group has 460, and it is outside Pomar's 410–419.
- The paths are `/private/var/zeo-ci` and `/private/var/zeo-ci-archive`.
- `pomarctl` appears only as a group zeo-ci must **not** be in, checked in `check()` and in the readback. **Membership stays CI-4, POMAR's grant,** after the drain state (§2 item 2).
- The undo refuses while anything runs as zeo-ci, and it moves the home rather than deleting it.

**The finding: the `/private/var/pomar` line would fail CI-1, and the fault is Pomar's.**
- **The modes, by stat, not by reading contents:**
  - `/private/var/pomar` is `root:wheel 0755`;
  - `data` and `home` are `_pomar 0700`;
  - `run` is `_pomar:pomarctl 0750`.
- **So zeo-ci can list the parent's four names** (`data`, `home`, `run`, `install-record`), but can enter none of the three directories.
  - The boundary that matters holds.
  - **But line 61 would print `YES`, and the step would end `STEP CI-1 NOT OK: reads-/private/var/pomar`.**
- **POMAR's fix, so CI-1 runs unchanged at its approved hash:**
  - `opP-v7.sh`'s `upgrade` sets `/private/var/pomar` to **0711**: others can pass through to `run/`, which `pomarctl` members need, but can't list it. It reads this back.
  - Nothing lists that directory. The runbook reads the record as root.
- **Order:** if CI-1 runs before the upgrade, that one line reports NOT OK for this reason alone, and every other line stands. If the upgrade runs first, CI-1 passes as written.

**POMAR's dates for §4 and §2 item 2:**
- the drain state (a named refusal while old attempts finish), as a PR, **by 2026-09-28**. It is a precondition of CI-4;
- `commit-unknown` before admission, reachability recorded at the admitting sync, `source.json`'s base SHA, and `attempt log` checked against the signed `output_log`, as one PR, **by 2026-09-28**;
- `opP-v7.sh`, today.
