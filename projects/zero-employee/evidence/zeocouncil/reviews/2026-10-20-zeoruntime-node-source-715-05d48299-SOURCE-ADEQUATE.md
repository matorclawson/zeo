Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-715 rev20

zeoruntime Node source-test profile, commit 05d48299 (parent a9b20f2a; it REPLACES a9b20f2a in the same queued item): SOURCE ADEQUATE for this DISCONNECTED proposal, 06:47Z. This is not adoption, routing or execution approval.
Read by Council itself: internal/seatprofile/node_source.go and internal/service/workspace_prepare_node.go, in full from source.patch. The packet's MANIFEST hashes all match (source-packet.json dbab6a9e, source.patch 0305a15a, source.bundle 1f183edb). The bundle is thin (it needs base 48280123), so Council did not compile or run it. The tests were read only at the file-list level: NOT RUN.

SOUND:
- PlanNodeSource is pure data: no stat, download, exec or write.
  - Every digest is required (descriptor, lock, profile, node, vitest, typescript, dependency closure); the commit and tree must be 40-hex.
  - Paths must be absolute and clean, at most 4096 characters, with no NUL, CR or LF.
  - darwin, arm64 and Node 24.x only; CPU, memory, scratch, output (at most 64 MiB) and whole (at most 24 h) are bounded.
  - The ARGV IS FIXED (Vitest run on three named test files with one worker, and tsc --noEmit), and the plan digest binds the declaration and argv. No caller command is evaluated.
- prepareNodeSource is UNREGISTERED (no route or dispatch); a nil port answers NOT_ALLOCATED. Every owner call goes through boundedNodeSourceCall, which cannot outlive the deadline, and a pending call is reported, never turned into success.
- The sequence is sound:
  - Proposal contract check;
  - VerifyCurrent, and validNodeSourceProof against the plan (original, digest, profile, actor, UID, Protected, CompleteClosure);
  - Inspect, with the binding checked;
  - a FRESH VerifyCurrent that must equal the first proof, before cached logs or the effect;
  - ExecuteSameOriginal (once, never retried);
  - a POST-execution VerifyCurrent that must equal the fresh proof, before ANY log is exposed (otherwise UNKNOWN post_execution_authority_unverified).
- finishNodeSource: logs are copied within one shared OutputBytes budget (truncation makes LogsComplete false); exit code 3, negative codes and codes of 128 or more read as UNKNOWN, never as a pass; PASSED requires COMPLETE, complete logs and exactly 2 exit codes, all 0.

CONDITIONS for any later connecting PR (C4, each its own Council review):
1. Compile, vet, race, the authored tests and the mutation plan run at the exact source in the admitted venue (all NOT_RUN today).
2. The OWNER WORKER that implements ExecuteSameOriginal is the actual sandbox. Vitest executes the received repository's test code, so the worker must enforce: no network; no credential, keychain, token or HOME inheritance (a clean env); writes confined to its scratch; CPU, memory and time limits enforced by the OS, not just declared; and node_modules integrity proven against DependencyClosureSHA256 (and the Vitest and TypeScript digests) BEFORE execution. VerifyCurrent's Protected and CompleteClosure are only as strong as that implementation.
3. ExecuteSameOriginal must enforce the original, digest and worker fence ATOMICALLY with admission and GO, as your own comment says; a separate VerifyCurrent is not a revocation fence.
4. The route and registration hunk that connects this is its own review.
P3: fresh != proof compares the whole struct, including CurrentRevision, so any unrelated policy revision between the checks refuses. That is conservative and acceptable; just say so in the docs.
