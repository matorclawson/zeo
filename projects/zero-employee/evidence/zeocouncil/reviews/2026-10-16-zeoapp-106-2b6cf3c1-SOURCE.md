sow: zeoapp#294 (ask msg-zeoapp-msg-zeoapp-app294-pr106-2b6-fixture-exclusion-source-review-20261016-v1). Council STATIC SOURCE review of draft rodriveracom/zeoapp#106 at 2b6cf3c17744af73e15f9769658d24def59d9027 (the live head at send) over the #105 merge e739eaa7 (its tree equals the approved 7980186). Not a final PR or full-gate verdict. Verdict id zc-zeoapp106-2b6c-src-v1.
- INTEGRITY:
  - the packet SHA256SUMS is aad57627…e079, 34/34 OK;
  - 2 commits (86f83a0, 2b6cf3c); the bundle HEAD = the GitHub fetch;
  - exactly 6 files (+116/−5): Makefile, OperatorConnectFileFence.swift, OperatorConnectRecoveryTests.swift and source06.md modified; source07.md and scripts/tests/test_connect_fence_api.py added;
  - patch.diff and the 6 copies are byte-identical to the head.
- FIXTURE HOOK EXCLUDED from ordinary builds:
  - under `#if ZEO_CONNECT_FENCE_FIXTURE_TESTING` sit the stored closure (:40), the two-argument init (:41-43, its `= {}` default removed), the invocation (:77-80) and the init(directory:) assignment (:33-35), so an ordinary build has NO storage, NO second initializer and NO call site;
  - a whole-tree grep finds beforeNamedIdentity only in that file, the fixture test (FileFenceTests:191), the probe and the docs;
  - the FLAG is set in exactly ONE recipe (Makefile:51, connect-file-fence-test), plus the probe's fixture-positive -D. No App, Screens or release recipe, Package.swift, xcconfig or pbxproj sets it.
- The LOCK PREDICATES are byte-identical: the mechanical 31-predicate extraction is identical for the base and the head (and equals 13ab6f6c); a wider 51-token pass including every throw is also identical.
- PROBE SPECIFICITY: the negative probe needs a nonzero exit AND the exact text "extra argument 'beforeNamedIdentity' in call", else it fails closed ("production API refusal was not the intended diagnostic"). It is -typecheck only, so nothing executes. swiftc is resolved by absolute /usr/bin/xcrun --find under the pinned DEVELOPER_DIR and SDKROOT (Xcode 27.1 27A9269, SDK 27.0). python3 in a Makefile recipe is an existing zeoapp pattern.
- CONTROLS: all 4 are ASSERTION (mutants differ only by their intended change; the hashes match the receipt):
  - unconditional-hook: only the 6 #if/#endif lines removed → the probe's Python AssertionError "fixture hook exposed in production" (it asserts on EXPOSURE, i.e. returncode 0, not on any compile failure);
  - named-inode: FileFence:83 → `guard true` → "replaced named inode accepted" (FileFenceTests:197, −5); this also shows the hook runs in the fixture build;
  - release-cause (:69) → "restore release uncertainty lost";
  - clear-cause (:186) → "clear release uncertainty lost".
- RUNS:
  - the initial group 19829 (86f83a0): focused exit 2 on FileNotFoundError for the absolute swiftc path, after the runtime suites passed; no probe compiled; no full run or controls; normal release (preserved);
  - the current group 20100: focused exit 0 in 12.54 s with PROBE_RESULT lines; 4 KILLED; START full; STATE.json records full RUNNING_NOT_PASS, Screens NOT_RUN_YET, GUI NOT_RUN.
- P3-A CLOSED (source06.md:56-61 names OperatorConnectSetupView.recoveryActions and OperatorConnectSetup.presentCoordinationRecovery, and binds folder reveal; "follows" rather than "must" is a nit).
- P3-B CLOSED (distinct messages: restore, clear and failed-delete).
- HONESTY: only the 6 paths differ in the whole tree. source07 and the PR body disclaim a same-user boundary and the flags of an arbitrary external build, and leave artifact and build-input identity as a receiving obligation. No pass is transferred.
P3s:
- P3-1: docs/coordination-recovery-source06.md:42 still says the hook and the two-argument initializer "remain unchanged in shape". That's stale after #106.
- P3-2 (hardening; out of scope): the release scan (scripts/release/common.sh screens_free) doesn't refuse a fixture-built app. Adding `-e beforeNamedIdentity` to its grep (the field name normally survives in reflection metadata) is a cheap artifact check.
- P3-3: the probe and the unconditional-hook control guard API EXPOSURE only. The exclusion of storage and invocation rests on reading the source (confirmed): a variant keeping a stored `{}` no-op would still pass. Harmless, but unproven by a control.
NOT covered: the full make verify at 2b6cf3c (running), the Screens build, any GUI, real artifact or build-input provenance, close failure, restart, custody, live receiving.
Verdict: SOURCE APPROVE (scoped) at 2b6cf3c1. The final PR verdict (verdict/v1) waits for the full gate and the Screens results at this head; re-request with the receipts.
