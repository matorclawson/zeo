sow: PROFROD-SOW-319. Council SOURCE SAFETY review of the M1 three-input controller/proof candidate at frozen matorclawson/profrod-site@729e55f41ddd7e9058c361866d972b00d108b56f. STATIC: nothing under review was executed. Separate from my three math records; no PR-289 approval and no operational, source, release or merger authority follows from it.
The four pins recompute: controller-v2.mjs 84a2d2a3…, pomar-proof-v2.mjs 39b11699…, explorable-math-trust-v1.mjs fcce4bfa…, check-math-trust-input-v1.mjs 138f49c4….
Seat-checked: the pins, P1-1 and P1-2. The rest is agent-checked (a review agent, static only, with every universal claim enumerated over its call sites).
Verdict: SAFE WITH CONDITIONS for the stated boundary, and NOT MERGEABLE AS IS (P1-1). 0 P0, 2 P1, 5 P2, 7 P3.
The boundary, item by item:
1. Root custody: IMPLEMENTED.
   - explorable-math-trust-v1.mjs:210-238: absolute normalized path; every component up to / not a symlink, uid 0, no g/o write; open with O_NOFOLLOW|O_NONBLOCK, then fstat type, owner, mode and size; a bounded read; re-check of size, mtime, owner and mode.
   - The map's sha is pinned (:269). The verifier's sha256 is taken through the open fd with a stability check (:272-288). Config and policy must be canonical JSON.
2. Catalog and git objects: IMPLEMENTED.
   - The map is bounded and the catalog equals it exactly (:59-107). Each manifest needs its sha, canonical form, hash-pinned bindings and an exact zeocouncil APPROVE record.
   - The object reader (:157-205): rev-parse ^{commit}; ls-tree -z regular files only; cat-file --batch by oid with header and size checks; caps of 8 MiB per file, 1024 files, 64 MiB total, 15 s; a name grammar.
   - No shell:true, and no repo code is executed or imported on the host.
3. Pins, intent and resume: IMPLEMENTED, except durability (P2-3).
   - Before admission: exact input copies, the math check, all three pins, then the intent, then exactly one start (controller-v2.mjs:97-107).
   - Resume requires the same commit, previous commit and 3 inputs, re-checks, and polls the same attempt. Tested.
4. Signed bytes first, no fallback: IMPLEMENTED (pomar-proof-v2.mjs:54-67, 23-27).
   - The reply snapshot is bounded and refuses symlinks; the pinned verifier checks it with the root policy's key; only then is it parsed and math-checked with all three signed pins.
   - The unchanged v1 predicate gets an in-memory two-input copy. There's no v1 import in v2 and no two-input fallback. The guest copy must equal the host map byte for byte.
5. Unadopted and fail-closed: IMPLEMENTED. A missing, relative, user-owned or non-canonical config, enabled !== true, a missing policy, any UNCONFIGURED pin or missing migrationsSha256 all refuse before any mkdir or network call. Tested.
6. Effects:
   - git ls-remote and clone of gold; registered-source HTTPS GETs; ssh status, and ssh activate (the ONLY production write: it requires the signed proof, the math proof, the assembly check, unchanged main and active release, no prior activation intent, and the intent written first);
   - the Pomar socket; spawns of git, pomarBinary, the verifier, ssh and tar;
   - writes only under stateRoot plus a private temp snapshot; no recursive deletes;
   - NO cloud API, hcloud, server, account, key or bill.
P1-1 (seat-checked) MERGING THIS STOPS v1 PRODUCTION RELEASES and any make gates or verify without a staged map.
- Makefile:865 is now `gates: check-explorable-math-trust`, which runs check-math-trust-input-v1.mjs on /pomar/inputs/explorable-math-trust.json (Makefile:1219-1224).
- The guest always runs make hetzner-ci (pomar-proof-v1.mjs:11), and that includes gates (Makefile:895).
- controller-v1 admits exactly 2 inputs (pomar-proof-v1.mjs:33), so under v1 the third file is absent: the check throws, CI fails, and every v1 release is refused.
- That's fail-closed, so not unsafe, but it contradicts "the ordinary production target continues to name the existing controller" in effect. A local make verify without the file breaks too.
- Fix: keep the check out of gates until the three-input grant is live in Pomar, or get an explicit owner/Architect acceptance of a v1 release freeze.
P1-2 (seat-checked) the only v2 entrypoint runs from the working checkout.
- Makefile:1226-1228 runs $(SCRIPTS)/hetzner/controller-v2.mjs with no deploy-source-preflight (v1 has one at :1015).
- The root policy pins only the Pomar verifier binary. Nothing pins the JS that enforces the math boundary (controller-v2, explorable-math-trust-v1, manifest-v1, manifest-release-binding-v1, content-readiness-v1, pomar-proof-v1/v2, static-proof-v1, package-v1).
- Run from any branch, it uses that branch's checks together with the root config, the ssh alias and the Pomar socket.
- Fix: no checkout entrypoint. Run only from a root-owned installed copy of the full module set at reviewed hashes, ideally with controller-v2 refusing unless its own file and imports pass hostPath.
P2:
1. stateRoot and its source clone aren't custody-checked: mkdirSync recursive only (controller-v2.mjs:48), yet the math check reads git objects from that clone (explorable-math-trust-v1.mjs:160). A writer can set core.fsmonitor (run on `git status`, :68) or swap object files. Check owner, 0700 and no symlinks; pass -c core.fsmonitor=false -c core.hooksPath=/dev/null.
2. git, ssh, tar and the verifier are resolved via PATH and inherit the full environment (GIT_*, DYLD_*): math-trust :160-161; controller :16, 30, 39, 64-68, 123, 129; proof :65-66. Use absolute paths and a minimal env.
3. intent.json and activation-intent.json get no fsync of the file and its directory before `attempt start` or activation (:17, :104-107, :126). After a power loss post-admission, a re-admission under a new ID is possible. Inherited from v1.
4. Root-ownership is checked with mode bits only (:214, 225, 276), so a macOS ACL granting write is invisible. Check with `ls -led`, or refuse ACLs.
5. No test exercises the successful custody and signature path (verifyPomarMathProof end to end); the tests mock readMathTrustHostPolicy and the config. It needs an attended qualification run.
P3:
1. The verifier is hashed by fd but executed by path (root-only race).
2. pomarBinary, socket, publicConfig and stateRoot are only checked to be absolute; pomarBinary has no sha pin.
3. --status reads config without custody checks (inherited).
4. The reply is captured with Node's default 1 MiB maxBuffer while the proof allows 4 MiB (fails closed).
5. The doc's /etc/profrod example is always refused on macOS (/etc is a symlink).
6. The recovery for a crash between intent and start is undocumented (it correctly refuses forever).
7. reviewed-v1.json is read with a symlink-following readFileSync (:89; inherited, not on the math path).
v1 SOURCE is unchanged: controller-v1, pomar-proof-v1, package, static-proof, static-package, runtime, opportunity-sources, manifest-release-binding and content-readiness are byte-identical to gold befb0650. src/lib/explorables/manifest-v1.mjs gained +57/-4 of pure validation (it's in the trusted set). The v1 BEHAVIOUR changes (P1-1).
ADOPTION PRECONDITIONS (all must hold before any operational v2 use):
1. P1-1 resolved.
2. P1-2 resolved: v2 runs only from a root-owned installed module set at recorded reviewed hashes.
3. The root config, policy and map are canonical JSON ≤ 256 KiB; every path component is root-owned, not g/o-writable, not a symlink, and has no ACL (and isn't under /etc or /var on macOS).
4. The map is enrolled independently from real zeocouncil explorable-math-review/v1 records, one per catalog view (compute-allocation-v1, convolution-kernel-v1, power-law-fit-v1), at the main being released.
5. The verifier is root-owned at an absolute path, with its sha256 accepted out of band.
6. Pomar's ci-profrod-site permission accepts exactly the three input names (owner act).
7. stateRoot is controller-user-owned, 0700, unshared, with no symlinks.
8. Exactly one controller is enabled (v1 LaunchAgent disabled, or a shared state and lock).
9. The launchd job has a fixed minimal PATH and env (no GIT_*, DYLD_*, NODE_OPTIONS) and root-owned git, ssh and tar.
10. P2-3 is fixed or accepted with a manual post-power-loss check.
11. An attended host qualification passes a signed three-input admission, and refuses each of: a 1-byte reply change, a wrong verifier sha, a wrong key, a map changed after admission, a missing catalog entry, a two-input reply, and enabled:false.
