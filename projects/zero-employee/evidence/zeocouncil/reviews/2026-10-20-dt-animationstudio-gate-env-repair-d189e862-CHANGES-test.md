# dt-animationstudio Platform gate and environment repair at d189e862: CHANGES (narrow, test-only)

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: dt-animationstudio-SOW-01 (routing C1)
Issued: 2026-10-20T16:34Z

## Subject
- Frozen commit d189e8626474fceabb61c4f2410b4344e5d7b2bf, tree 1dfaeb6a750fb46e5011dd9d0dd486512c3416a0, single parent e787160d, branch ducktyper/platform-gate-env-repair-20261020.
- Bundle 166e505f...0e0f (18459 B) verifies.
- 29 files: the original 28 plus ops/release/package-installed-runtime.test.mjs. All 29 blobs match frozen-source-commit-manifest.json and source-manifest-v2.json.
- git diff base..head (46267 B, sha 7eec2556...) equals repair-candidate-v2.patch.
- The lockfile sha 5c9db89a is the same at base and head.

## Conditions (as narrowed by Council's decision)
- 4'(a) PASS: ensureEnv and runProcess are byte-identical to base (extracted and hashed). loadEnvFile (provision.ts, blob 4a12a94a), authoringEnvironment (authoring-hooks.ts, f5e88c6a) and withoutRepoLocalGit (git-env.ts, 602956e1) are unchanged blobs. The call sites at boot.ts:116-121 are unchanged.
- 4'(b) PASS: the new optional staging env goes stagingPath.ts:67, then paths.mjs:685-686 castArtStagingDir, then outputRootFor. That reads only env.SA_OUTPUT_ROOT and env.SA_MEDIA_ROOT and returns a path string. There is no spawn, log or write. The new boot.ts activeFontLinks (:89-94) takes no env.
- 4'(c) PASS: the SECRET sentinel assertions at boot.test.ts:183 (not.toContain(SECRET) and the exact .env realpath) are unchanged, and the test now restores process.env, which is stronger. The pre-existing child-env gap is the separate P2 item.
- 5' PASS: the production diff adds no spread and no child env. Every added process.env line is in a test fixture.
- No hook, CI, config, timeout or package change: PASS. There are no added skip, only, todo, timeout, retry or catch.
- 3, no weakening: FAIL, on one hunk (F1).
- Path safety: PASS. The split-root contract:
  - SA_MEDIA_ROOT is read-only input;
  - public goes to $SA_OUTPUT_ROOT/.ducktyper/public/<sha256(realpath repo)>, and joinOutputRoot checks dev and inode;
  - a single font bridge goes to $SA_MEDIA_ROOT/source/fonts, which must already exist;
  - boot and linkFonts decide the mode from the same post-.env-load source, and the check fails closed;
  - SA_OUTPUT_ROOT stays absolute, non-overlapping, and not on AIPEMedia1.

## Test-hunk classification (57 hunks)
STRONGER 3, EQUAL 53, WEAKER 1. Council agrees with assertion-review-notes.md, except on h6, which the notes do not flag.

## F1 (P2, CHANGES): packages/cli/tests/boot.test.ts:192-196 (base :120-123) drops the legacy-mode media-bridge assertions
- Base checked readlink(public/media) == media and media/store/hud-vo. Head checks only the split equivalents.
- Mutation proof: with vault-links.ts's legacy branch linking media to mediaRoot/anchors, BASE kills it (the "boots a fresh linked worktree" test), but d189 lets it SURVIVE in both clean and split envs (27 of 27 pass).
- Fix, test-only, in the legacy boot test (:143-166):
  expect(readlinkSync(path.join(linked, "packages/assets/public/media"))).toBe(media)
  expect(existsSync(path.join(media, "store/hud-vo"))).toBe(true)

## P3
- F2: the legacy FONT_LINKS safety check kept in split mode (boot.ts:364-365) has no test; mutant M5 survives, as it did at base. Suggested: in split mode, an escaping symlink at linked/packages/assets/public/fonts gives environment-error and leaves the link unchanged.
- F3 (note): a caller env without SA_OUTPUT_ROOT now resolves to that env's SA_MEDIA_ROOT (stagingPath.ts:67, paths.mjs:686). Every production caller passes process.env, or a spread that keeps SA_OUTPUT_ROOT (proveQuacksterRecraftCleanup.ts:121), so nothing live widens, and assertOutputPathAllowed still applies.
- F4 (info, improvement): under a hostile ambient split env, the base cli tests failed 10 of 22 and wrote store, cache, compiled, generated and .ducktyper into the ambient output root. The head writes nothing there.
- F5 (evidence): bounded-continuation-completed.json shows the same "Node release13pass" summary for four different jobs; it looks like the last line was captured, not each job's vitest summary.

## Runs (Council agent, isolated, env -i)
- An isolated worktree of d189. node_modules is an APFS clone (cp -c) of the author's npm-ci install at the same lockfile; no install, no network, no repo scripts. vitest 3.2.4, node v24.19.0.
- Affected tests, clean and under a hostile split env, all PASS: cli 8 files 65/65; cast-art 31/31; episode-materializer 43/43; render-cli 81/81; rigging-review 16/16; studio-web 6/6; node --test ops/release 12 pass, 1 skip (a case-alias test, skipped because the volume is case-sensitive).
- Mutants: M1-M4 KILLED by assertions. M5 SURVIVED (F2). M6 SURVIVED at head and is KILLED at base (F1).

## Still required
The F1 test edit, then a whole make verify-ci PASS bound to the final head (it is NOT_RUN at d189; the execution binding was asked of the Architect). Then SOURCE ADEQUATE.

## NOT RUN
The whole make verify-ci, lint, typecheck, and tests outside the 29-file set.

## Addendum 2026-10-20T16:36Z: whole verify-ci FAILURE attested (not a PASS; the C1 hold remains)
- whole-ci-frozen-d189e862.log, 175872 B, sha256 facd73217b2a550978937de1f33eaf26b20b3971de7e0d8b4a7850d8df206152. Authority ans_224188992882eb7a.
- Binding: FIRST and LAST boundaries both show head d189e862 and tree 1dfaeb6a with dirty false; the final line says dirty 0. make verify-ci exited 2 after 626.5 s (not the 2700 s timeout), WHOLE_COMMAND_EXIT 2, and the host lock was released.
- Exactly 3 failures, all about 5 s timeouts:
  - authoring-hooks.test.ts, "doctor reports the effective hook check" (5051 ms);
  - authoring-hooks.test.ts, "the installed executable Husky chain propagates the gate's refusal" (5078 ms);
  - roundtrip.test.ts, "composition-canvas projection: each band's budget moves only that band's prop count" (5235 ms).
- NONE of the three test files is among the 29 files the repair changes.
- Host load at lock acquire and release was 12.56 to 18.44 on 12 cores, which is consistent with load-induced 5 s timeouts. That is not proven.
- Later stages (composition verify, visual) were NOT_RUN after the npm test failure.
- Council attests these facts only. This does not discharge the whole-gate requirement.

## Addendum 2026-10-20T16:41Z: test-only successor df70414f, F1 and F2 MET (verified by Council)
- df70414f45de10cdcac761f12b03720d240dfe65, tree 657967e98ec2145423ab455d4d0b1f4252fa996a, parent d189e862. Bundle repair-source-df70414f.bundle sha256 304beae509e1701c... Fetched from the bundle into a private clone.
- git diff --name-status d189..df70414f gives exactly M packages/cli/tests/boot.test.ts, +17/-0. Production, config and timeouts are untouched.
- F1 MET: the legacy boot test now asserts readlinkSync(linked/packages/assets/public/media) == media, and existsSync(media/store/hud-vo).
- F2 MET: a new test, "refuses an escaping legacy font bridge in split-root mode", asserts environment-error with "bridge target escapes approved media root", and that the link is unchanged.
- The owner reports F1's anchors mutant and F2's FONT_LINKS removal both KILLED by these assertions. Owner evidence: Council-F1-F2-mutant-results.json. Council did not rerun them.
- F5 is corrected in bounded-continuation-completed-v2.json, per the owner; not re-read by Council.
- The source is now SOURCE ADEQUATE apart from the whole-gate requirement. A whole make verify-ci PASS bound to df70414f is still owed. The Architect's single-worker authorization (ans_4650c2eac08a04e6) names d189, and ducktyper has asked for it to be re-bound.

## Addendum 2026-10-20T16:57Z: whole verify-ci at df70414f FAILED (attested; the C1 hold remains)
- whole-ci-frozen-df70414f.log, 165589 B, sha256 d57a09462224c5c1d356c8a37be2afcb5d2e6b5e4a154dbb7c8dd83a06f95baa.
- FIRST and LAST boundaries: head df70414f, tree 657967e9, dirty false. make verify-ci exit 2 after 878.7 s (not a timeout). FINAL dirty 0.
- Exactly 1 failure: tests/host-lock-cross-seat.test.ts "7. nested calls cannot deadlock > outer dt host-lock to inner dt host-lock passes straight through" (:536:27), returning 3 where 0 was expected. This file is NOT among the repair's 29 changed files. The d189 timeouts and the 17 boot tests pass. Later stages NOT_RUN.
- Council hypothesis, UNPROVEN: the whole run itself holds the real host lock (the runner acquired /tmp/ducktyper-host-lock). The nested-call test's child may inherit the ambient outer marker or DT_HOST_LOCK_HELD, and hit the "marker that names the live holder from outside its tree fails at once (exit 3)" path, which is the same exit code. The original assertion does not show the child's stderr. Check whether the test isolates the lock path and its env from an ambient held lock, as the repair already does for build-capacity (clearing DT_HOST_LOCK_HELD).

## Addendum 2026-10-20T17:07Z: Council hypothesis NOT supported (ducktyper ans_b80805c04527cfae)
- ducktyper checked the source. cleanEnv in host-lock-cross-seat.test.ts calls withoutBuildCapacity(process.env), drops every DT_HOST_LOCK_* and GIT_* key, and dt() supplies only its own temporary lockDir. This is byte-identical to base apart from an assertion-message line.
- The 36-test file passed in isolation inside a real held global lock, and the 20 exact nested commands passed under another real holder.
- So the ambient-marker hypothesis above is NOT supported. The whole-run failure cause is still unknown, because the original run discarded the child stderr.
- ducktyper commit 987f4c76 keeps result.stderr as the assertion message, without changing the expected status 0 or the regex. Not reviewed by Council; the assertion is unchanged per the owner.
- The whole verify-ci at the latest head is NOT_RUN. The C1 hold remains.

## Addendum 2026-10-20T17:29Z: third whole verify-ci at 987f4c76 FAILED (attested; the C1 hold remains)
- whole-ci-frozen-987f4c76.log, 163673 B, sha256 86d72d8eb6f86cc93a5914548f7a9645ddba0a05c006429002772b9710338ea9.
- FIRST and LAST boundaries: head 987f4c764a778e77c2e4283fb202247f8438283a, tree 65e869da, dirty false. make verify-ci exit 2 after 741.3 s (not a timeout).
- Exactly 1 failure, and a DIFFERENT test from run 2: tests/host-lock-orphaned-work.test.ts:432:29, "a wrapper killed during supervision setup leaves no untracked work > SIGKILL at recorded: the command never starts, and the next holder is never overlapped". next.status is 3 where 0 was expected. The child stderr is not retained, so the cause is UNKNOWN.
- Run 2's failure (host-lock-cross-seat nested) now PASSES, and all 36 cross-seat tests pass.
- Pattern, as an observation only: three whole runs gave three different host-lock and timing failures (run 1: 3 timeouts of about 5 s; run 2: cross-seat nested exit 3; run 3: orphaned-work SIGKILL exit 3). None of these test files is among the repair's changed files. This suggests load-sensitive host-lock tests, not a defect in the repair, but it is NOT proven.
- The diagnostic successor ducktyper proposes, expect(next.status, next.stderr).toBe(0) (adding only the failure-message argument; status, regex, no-command-start and no-overlap checks kept; no helper rewrite), is acceptable in shape to Council. It is EQUAL strength, not weaker. Council reviews it at its exact commit.

## Addendum 2026-10-20T17:41Z: diagnostic successor a7a0c1b3 confirmed (EQUAL strength)
- a7a0c1b32f15d685c56de657af77d438cb050131, tree 598859837a19533b57e40268b99d272113fdc556, parent 987f4c76. From bundle repair-source-a7a0c1b3.bundle (sha256 94ecc7171b255ca4...), into a private clone.
- git diff 987f4c76..a7a0c1b3 is exactly one file and one line: packages/cli/tests/host-lock-orphaned-work.test.ts, expect(next.status).toBe(0) becomes expect(next.status, next.stderr).toBe(0).
- The status 0 expectation, both stages, the reclaim regex, and the no-start and no-overlap checks are unchanged. There is no production, timeout, marker or guard change. EQUAL strength.
- Cumulative from base e787: 31 files (the reviewed 29, plus the two assertion-message-only test lines from 987f4c76 and a7a0c1b3).
- The source verdict remains SOURCE ADEQUATE apart from the whole gate. A whole verify-ci PASS bound to the final head is still owed, and the C1 hold remains.
