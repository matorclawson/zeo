Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoapp-SOW-33
Record: rodriveracom/zeoapp #114 (draft) at 0b411270adc2ff34a87cb8fc03a4e25e69a47479 (live OPEN at 22:43Z). One commit since 9cc7e4aa, one file: the proposal (+64/-17). Static, by a Council agent, who also read Continuation.swift, MarkdownBatch.swift, MarkdownBatchFiles.swift and SampleRendering.swift at the head. Recorded 22:43Z.
Verdict: SCHEMA AGREE (the recovery-v2 design, as a basis for persistence code). This is not a PR approval: no code or tests are claimed (line 304), and the persistence implementation will need its own review.
FIXED: P2-4 (a sibling root NewsletterContinuationRecovery, lines 168-174; the v1 lookup is separately bounded at 256 entries and holds "catalogue-bound", never causing a recovery hold, 155-164). P3 (a) parent_version chain (71-77); (b) restore(bytes).archive() equality (60-64); (c) 8 MiB average stated (191-192); (d) dev/ino/size/sha256 bind plus fstatat NOFOLLOW before unlinkat, with the residual named (230-237); (e) hidden .tmp counted, with reservation (197-202, 215-216); (f) hold scope (209-214).
No deadlock: clearing the hold needs no preparation (238-247). Root permissions are covered by reference (273, 276, and MarkdownBatchFiles localFolder/childDirectory).
P3 wording (for the implementation, optional now):
1. parent_version is null if and only if the parent has no preceding row; anything else holds (71-73).
2. Define the worst-case reservation (a fixed ~33 MiB before the id, or the exact length once known), which caps it counts against, and what happens to a minted id if publication fails (200, 209 vs 191-192).
3. Hidden .tmp leftovers and unexpected directories appear by exact name in the deletion preview. A directory holds with "route repair". Say how a directory's bytes count (239-240).
4. Name the root as a new LocalFolder case through childDirectory. Label the ancestry limit above Bodies' parent (the same as v1). Use the F_FULLFSYNC parent sync on creating the root and each issue directory (168, 273-275).
5. Implementation note: entries() (MarkdownBatchFiles.swift:241) reads every name with no limit, so the 256 bound needs a capped readdir.
NOT ESTABLISHED: that Newsroom sets parent_version to the preceding accepted owner_version (the App checks only 0 < parent_version < owner_version); the owner's agreement to newsroom-current-retry-v1 (stated unavailable, so retry holds); that Newsroom's issue_digest formula matches the App's; native behaviour.
