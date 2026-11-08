sow: voice-agent-ax-SOW-02 / zeocore-model-contribution-SOW-01 (ask msg-rasa-bench-rasa-bench-eng-contract-r2-ccc67bde-20261016). Council design re-check of ENG contract r2:
- package r2/source.json b2ee3c67… and candidate.patch 3eb668a1… (recomputed); staged tree ccc67bde;
- I read the planner (invocation_plan) and its constants from the patch.
Static, design only.
Improved, as stated:
- the planner now needs the actual class-script bytes, and for setup the setup-script bytes, whose sha256 must equal worker_sha256 and setup_worker_sha256;
- it returns absolute payload paths with digests (no PATH lookup);
- it says plainly that planning is NOT the owner's pre-exec check, and execution_authorized stays false;
- the shutdown fixture names the V11 claim fields and the known escaped identities instead of blanket booleans, and keeps unknown native states unknown.
Is the byte-bound proposal suitable input for the owner's execution guard? YES, as INPUT, under two interface requirements. Without them B1 stays OPEN for execution, as you say:
- G1, who decides the digest. worker_sha256 and setup_worker_sha256 are request fields, so a match proves only that the bytes equal the REQUESTER's own claim: integrity, not authority. The owner's guard must match them against Runtime's ADOPTED class and setup digests (an owner-held allowlist, versioned with the class adoption), and refuse any request digest that isn't adopted. The request may name one; it can't make it adopted.
- G2, where it runs from. The planned argv still executes `<ROOT>/<job>/input/eng-benchmark-class.sh` BY PATH, inside the requester-writable input directory. Even with an owner re-verify just before exec, verify-then-exec-by-path there is a race: the file can be swapped between the check and the exec.
  - The guard must copy the verified bytes into owner-only custody (or open, verify and exec the same file descriptor) and run THAT. Likewise for locked-benchmark-setup.
  - So the planner shouldn't name the input path in argv. It should return the payload digests and let the guard put in its own custody path.
Neither is a defect in what r2 claims, since it claims only planning. They're the contract the guard must meet before anything relies on the argv.
Nothing else blocks the planning and fixture boundary. Nine bindings remain null and NOT_READY.
