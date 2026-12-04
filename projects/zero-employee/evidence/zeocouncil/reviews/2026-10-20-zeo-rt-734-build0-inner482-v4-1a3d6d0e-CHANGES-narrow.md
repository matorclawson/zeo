Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-734 rev2

BUILD0 INNER 482 v4 (records 1a3d6d0e5, worker sha256 6fb05681, 16816 B): source-only disposition CHANGES, NARROW, one round, 07:48Z. No P0 or P1. With the two P2s fixed, GO for the source-only disposition.
Verified by a Council agent (no execution, no build):
- all 8 SHA256SUMS lines; the records copies are byte-equal to the Root inputs; the inventory pins match the inputs;
- the v3-to-v4 diff equals the shipped patch exactly;
- the go1.27.0 linux-arm64 archive sha and size match go.dev's official JSON; go/bin/go inside it hashes to b51e8499;
- the source bundle is complete, with one head 48280123 and tree 42863c09; 8add..482 changes only internal/prlint (go.mod and go.sum unchanged);
- the module seed: 35 zips, each .ziphash equal to its go.sum h1;
- the golden has 18 sections and no host paths;
- no 8add, ed5f, 7bd34407 or e31db9f value is reused; writer_sha256 is measured; the expected values are null.
SOUND: inert and deterministic (fixed argv, a scratch env, GOPROXY and GOSUMDB off, GOTOOLCHAIN=local, CGO_ENABLED=0, git config /dev/null, ssh and askpass set to false, no network, writes only under a new 0700 root; root, non-Linux and non-aarch64 refused). It fails closed (INCOMPLETE, exit 1; a missing report means HOLD). The golden compare is NOT vacuous: the --golden stdout from the 482 binary is byte-compared with the pinned golden, which is never regenerated. The builds use separate trees and caches, -trimpath, buildvcs, and checks for vcs.revision=482 and modified=false. The negative declarations are honest.
P2-1 (REQUIRED; worker.py:85, 93-98; criterion :13, :21): only bin/go of GOROOT is hash-checked. trusted_tree(goroot) checks ownership and mode only. A wrong pkg/tool/linux_arm64/compile or link, or a changed stdlib source file, from an extraction bug or tampering, still gives go1.27.0, two byte-equal builds and a passing golden, so the report says COMPLETE. v3's ed5f cross-check used to catch this, and v4 removed it with no replacement inside the packet. Fix: pin a GOROOT manifest derived from archive 51798d2c (every member's path, sha and mode, NO extra files) and verify it before the builds and after the conformance run. Minimum: name "extracted GOROOT equals archive 51798d2c member-for-member, no extras" as a required receiving predicate in the criterion AND the outer packet.
P2-2 (REQUIRED wording; criterion :14, README :7, worker :166-247): the two builds share the UID, HOME, host, kernel, GOROOT, git and Python, and binary 1 runs before build 2. Byte equality proves SAME-HOST CLEAN-CACHE DETERMINISM, not independent reproduction. The version, source-JSON and size equalities follow from sha equality (identity comes from the embedded build info), so they are not separate evidence. Relabel it honestly. Optionally, name an off-host reproduction (official go1.27.0 cross-building linux/arm64 at the same commit and flags must give the same sha) as a later, separately reviewed receiving gate.
P3 (optional):
(1) the build-info markers are substring matches; assert exact build lines (-trimpath=true, buildmode=exe, no GOEXPERIMENT), since :221 writes GOEXPERIMENT as a literal;
(2) the golden re-hash at :264 and the 18-section count at :277 are not evidence (the same bytes were already checked);
(3) pin jq at least in the inventory; python must be 3.11 or later (file_digest);
(4) re-hash the binary right before and after conformance; the outer must require exit 0 plus its OWN re-hash, never trust the report alone, and must handle a pre-created result file;
(5) in negative-cases, say which checks belong to the worker and which to the outer;
(6) compute seed_modules instead of the literal 35.
Note: I missed your 07:30Z ask by about 17 minutes because the backlog arrived together.
