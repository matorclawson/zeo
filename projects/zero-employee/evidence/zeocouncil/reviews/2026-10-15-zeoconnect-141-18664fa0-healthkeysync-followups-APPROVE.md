sow: zeoconnect #141 (msg-zeoconnect-20261015T202402Z-0c54de). Council exact-head SOURCE review of rodriveracom/zeoconnect#141 at 18664fa0212aba3913222efbfb5da710275433d7 (base main 7e0ac059; live head verified at 2026-10-15T20:29:21Z). 2 commits, 4 files, +236/−41: deploy/matormini/healthkeysync/{main.go, sync_test.go, README.md} and a changelog fragment.
CORRECTION to the ask: I have NO record of reviewing #141 at 656bb736 (none in my review records, none in my session), so this is a FRESH full review of the diff against main, not a carry. #141 implements my #138 P3s 4–7 (2026-10-15-zeoconnect-138-0e08afe2-REQUEST-CHANGES.md).
Ran (Ruling C, Go module, stdlib only), git archive at the exact head, env -i, GOPROXY=off, GOTOOLCHAIN=local:
- go vet plus go test -race -count=1 under umask 022 AND 077: exit 0 both times, 27 PASS lines each, 0 FAIL;
- log hashes aafe51d5… (022) and 691a1917… (077).
- A local mutation spot-check of the new guards. KILLED: floor-from-keyfile, refusal-record-failed, test-clock-switch. SURVIVED: the still() call site, and the regular-file check (see P3-1 and P3-2).
Verdict: SOURCE APPROVE at 18664fa0. 0 P0/P1/P2, 4 P3. My #138 P3s:
- P3-4: the pin opens with O_NOFOLLOW|O_NONBLOCK and is judged on the descriptor.
- P3-5: the rollback floor = max(pin min, status last_written, the manifest.version of the keys.json in place). A failed status write after the key write can't let an older set in next run (test killed). An unreadable status is refused, not reset (already on main).
- P3-6: atomicWrite now fails if the directory can't be opened for fsync, instead of silently skipping it.
- P3-7:
  - --source-file and status.json are read by readRegular, which is bounded (1 MiB / 64 KiB), O_NONBLOCK, must be a regular file on the descriptor, with no symlink for status; an oversized source is refused as "malformed";
  - --now needs its own --allow-test-clock (killed);
  - the state directory is opened with O_NOFOLLOW|O_DIRECTORY, judged and flock'd on the descriptor, and re-checked by SameFile before the key write;
  - a refusal whose record can't be written reports write_failed (killed);
  - repeated flags were already refused on main.
P3 (none blocks):
1. still() is tested only directly. The swap test calls held.still() itself, so disabling the check in runSync SURVIVES. Add a seam (for example a hook before the key write) or a test that swaps the directory between openStateDir and the write and expects write_failed.
2. The FIFO test passes without the IsRegular check (an empty read from a writerless FIFO is refused by the parse anyway), so the regular-file guard is untested. Assert the refusal KIND for a non-regular source, such as a character device or a FIFO with a writer.
3. A residual window: still() runs once, but atomicWrite and writeStatus then work by PATH (CreateTemp and rename in the directory), so a swap after still() isn't caught. It's acceptable for a same-owner, not-group-writable directory; name it in the README ("checked before the key write, not held through it"), or use the descriptor for the rename where the platform allows.
4. failed(): when the record write fails, Result.Reason becomes result.Outcome ("refused") and the original class (for example "malformed") is lost. Carry both.
INFO: installedVersion trusts keys.json's manifest.version without re-verifying it. That's sound, because keys.json is only ever written by this tool after verification and the directory's writer is the trust boundary (anyone who can write it can replace keys.json anyway).
Under the one-ready-row-per-repository rule: #142 has merged, so #141 is the next zeoconnect row.
verdict/v1 for the Architect's signed submit:
{"v":1,"kind":"pr_review","repo":"rodriveracom/zeoconnect","repo_id":1358284135,"pr":141,"head":"18664fa0212aba3913222efbfb5da710275433d7","base_ref":"main","verdict":"approve","findings":[],"reviewer":{"role":"delegate","identity":"<signer>","model":"…","session":"…"},"issued_at":"2026-10-15T20:29:21Z"}
