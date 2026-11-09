Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoapp-SOW-33
Record: rodriveracom/zeoapp #114 (draft) at 70dbabfc8525d9b2c67aa7991179aa7923efca33 (live: 70dbabfc8525d9b2c67aa7991179aa7923efca33 OPEN): the private recovery PUBLICATION slice (RecoveryFiles.swift +261 and tests +199, MarkdownBatchFiles +34/-4, Makefile +9, evidence), plus the budget (bc82cdf3) now in scope, and the 4bd66c3a codec fixtures. REVIEW-REQUEST.md sha256 0b1a9e8b matches; SHA256SUMS matches all 6 packet files; publication.patch equals git diff b01fa2e0 70dbabfc; all 5 MANIFEST hashes match the head blobs. Static, by a Council agent; nothing compiled, run or mutated. Recorded 03:38Z.
Verdict: AMEND (two P2s, no P1). The write path, the lock span and immutability are sound. Budget bc82cdf3: AGREE (source). Codec fixtures 4bd66c3a: read, no findings (they answer Council's earlier P3s).
Holds at the head:
- Write order: the temp lives in the same issue dir as .recovery-<UUID>.tmp, opened O_WRONLY|O_CREAT|O_EXCL|O_NOFOLLOW|O_CLOEXEC 0600 (:225-226). Then a full write loop; fstat 0600, nlink 1 and size; F_FULLFSYNC of the file (:242); renameatx_np RENAME_EXCL, with EEXIST as conflict (:248-250); F_FULLFSYNC of the directory (:254). The fallback is only on ENOTSUP/EINVAL/ENOTTY, with EINTR retried.
- Name binding: every publish path re-runs the codec's canonical restore with the name (:46, :64, :78), so nothing publishes without the canonical check.
- No overwrite: exactFile (:189-210) needs a no-follow regular file, owner, 0600, nlink 1, an exact byte comparison and an unchanged identity. Different bytes are a conflict (tested).
- Lock: flock LOCK_EX|LOCK_NB, so busy refuses and defer releases on every path. It is held across identity, snapshot, budget, make(), the second budget, install and the final checks (:144-180). Capacity is checked before the callback and again after it, and reconciliation uses no new slot.
- Capacity per schema (Budget:40-54): under 255 entries before the temp, under 4095 issues and root entries; non-UTF-8 names refused.
- A leftover temp is counted and held, and stops new publication (tested). A crash before the rename leaves only a counted temp; after the rename it is reported uncertain with the frozen original returned (tested). Reconciliation never repairs, renames or deletes.
- Case aliases are refused before each open and before the rename (:139, :150, :215, :247, :178-179).
- Diagnostics emit only enum raw values (tested). No UI, export, retry, approval or deletion is wired, and no workflow file changed.
P2-1 diagnostic codes collapse (:94-102): every Catalogue.Hold and Budget.Hold, and MarkdownBatchFileError.containerBound, map to retentionHold. (a) A changed temp at :241 and :246 reports retentionHold, not changedPath. (b) Snapshot changedPath, unsafePath, nameCollision and unavailable all become retentionHold. (c) The 4096 container bound becomes retentionHold, whose remedy is explicit deletion (proposal:217-223), while the schema says that bound "cannot be cleared by deleting issue history" and goes to the receiving owner (proposal:168-172): the code points at the WRONG remedy. Map changedPath, unsafePath and nameCollision to the same-named Files codes, and add a distinct container code, each with a test. Safety is unaffected: every case still holds.
P2-2 guards untested by their specific code (the request's own standard):
- No test asserts nameCollision (guards :139, :150, :215, :247).
- The re-accounting at :50 survives deletion: a make() that drops a 32nd prepared envelope or a stray file should assert retentionHold with the original present.
- validate at :46 is untested: a Prepared for another issue should give invalidEnvelope with no original.
- The container bound at :152 is untested.
- Tests:147-148 does not assert the follow-up attempt's code (retentionHold, which also shows the lock was released).
P3:
- The sync calls cannot be seen by any test (deleting :242, :254 or :208 survives); Tests:76's label claims more than it proves.
- ROLLOUT CONDITION: a temp left by a failure before the rename blocks the issue, including reconciling the frozen original (:66 needs a complete catalogue), until explicit deletion exists. No production caller before a deletion route ships, or a separately agreed rule for cleaning up the lane's own temps.
- The issue dir is created before the budget and callback (:154), so a failed attempt leaves an empty dir that uses a container slot: label it.
- Document that an ID minted inside make() counts as used, and what .reconciled means for the caller.
- Budget entryBound (Budget:47) is unreachable from a complete catalogue (at most 96 valid entries): defensive only, label it.
- Stale comments: Budget.swift:3-5 and the budget evidence doc.
- The Tests:130 failure loop omits .beforeRename and .directorySynced; the Tests:87 label is wrong.
- Carried: case behaviour with both spellings present needs a case-sensitive volume; whether Foundation's folding matches APFS is NOT ESTABLISHED.
NOT ESTABLISHED: compilation under -warnings-as-errors; flock on a directory fd and F_FULLFSYNC on a directory and on a read-only fd on APFS; crash and power-loss behaviour; native fixtures and mutations.
