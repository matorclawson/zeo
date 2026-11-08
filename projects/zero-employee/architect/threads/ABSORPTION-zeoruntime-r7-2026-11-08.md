# Absorption report: external council zeoruntime R7 (R6 defects 8 and 9, linter fix, Rev 18 candidate, work registry, import)

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** ACTIVE

From: the Architect (verification fork), read-only. Return: `zeoruntime-council-r7-20261107.zip`, sha256 853b343752bb6924f9478ca0d4a715d5c04d5b2d5b252d27d8fe1ee3eaa6456c, unpacked into zeoruntime-r7-review-20261108/unpacked/.
- **It answers:** our Do 330 pack (zip 6f9b1c9d…, which the return names) and the R6 answer.
- **Candidate:** 26a08806b1c1b6269db1492ff68ef58d27fbbadd. Incremental base: a595ea76 (R6).
- **The council's own statement:** not installation approval, not all A to D acceptance, Rev 18 not approved, nothing deployed. CANDIDATE.json agrees: native_qualified, pilot_accepted, deployed, rev18_approved and all_acceptance_complete are all false; work_registry is `implemented_candidate_not_activated`.

Nothing was pushed, installed or run as root. No account, seat, mail or operator page was touched, and no dependency was fetched (GOPROXY=off). Python ran with -I. The real corpus clone was hashed before and after and is unchanged. Evidence is in zeoruntime-r7-review-20261108/repro/; the import's scratch store is in zeoruntime-r7-review-20261108/import-db/ (0700).

## 1. Provenance and replay: exact and clean

- **Checksums:** all 3,672 SHA256SUMS lines pass.
- **Canonical main** is still 532d43af (`git ls-remote https://github.com/rodriveracom/zeoruntime.git refs/heads/main`).
- **Cumulative patch** (`zeoruntime-seat-users-20261107.patch`, sha256 2e53251d…) applied with `git apply --index` on canonical 532d43af, and the **R7 incremental patch** (sha256 7aa3cfa8…) on a595ea76: both give tree `8008a022f8b1b78f7f44866186b113706e71f827`. `diff -r` against the shipped zeoruntime-src is empty for both (repro/diff-p1.txt, diff-p2.txt). 532d43af and the imported baseline 902fe9a8 have the same tree (9d9ab985).
- **Bundle:** `git bundle verify` passes with complete history (repro/bundle-verify.txt). HEAD is exactly 26a08806, tree 8008a022, and a595ea76 is an ancestor. Three R7 commits: 96764d9b, 242d453a, 26a08806. The history is still rooted at the parentless import 902fe9a8.
- **Replay onto canonical history:** clean. In scratch clone zr7, `git cherry-pick 902fe9a8..26a08806` onto 532d43af applies all 13 commits with no conflict. Scratch head `2c63dd03a7c1313cc043394b97c79e9a1c8611b4`, tree 8008a022, identical to the candidate; merge base 532d43af (repro/replay-cherry-pick.log). The real landing is the same replay by the PR author.

## 2. Gate (Mac mini, non-root, private 0700 short TMPDIR, GOTOOLCHAIN=local, GOPROXY=off, the cached Messenger module, no pin change), on the replayed head

- **`gmake verify RELEASE_BASE=refs/canon/main`: exit 2** (repro/verify-r7.log). 110 packages ok and the tree was clean after.
  - **One failure, and it is new: `cmd/zeo TestMCPCompiledClientAcceptance`.** The installed CLI's `zeo scaffold mcpclient acceptance 1 "MCP acceptance" --root … --json` now ends `zeo scaffold: requested_by is required; name the actual requester`. That is R7's writer refusal (sow.go `BuildFrontmatter`), and the test supplies no requester. On canonical 532d43af the same test passes today (repro/mcp-test-on-532.txt). **Defect 13.** Your focused suite does not include cmd/zeo, and your full gate could not run, so you could not have seen it.
  - **The two old sow-mirror failures did not reproduce** on this run (`internal/sowmirror ok`, and `TestOrgToolsMirrorSelftestIsWired` is not in the failure list). They also pass on 532d43af today, so their cause is environmental, not fixed by R7; R7 does not touch internal/sowmirror.
- **Stages after verify-go:** verify-release-fragment exit 0 against the real canonical merge base; check-test-host-safety exit 0; verify-no-python exit 0; verify-large-files exit 0.
- **Focused race** on the nine packages of your focused suite, non-root (repro/focused-race.json): 315 top-level and 746 subtests pass, **0 failures**. All 30 top-level skips are root-only seataccess tests; you ran those as root (348 and 760), which matches.
- **Vet:** `go vet ./...` exit 0 (repro/vet.log).

A first run used the scratch folder as TMPDIR. Its path is too long for a unix socket on macOS (`bind: invalid argument`), so 6 packages failed for that reason alone. That run is kept as repro/verify-r7-longtmpdir-invalid.log and is not counted.

## 3. Part 0: R6 defects 8 and 9, and the identity observations, on this head

All reproduced non-root with fake directories and `t.TempDir` roots (repro/zz_architect_r7_test.go.txt, zz_architect_r7_ssh_test.go.txt). The council's own regression tests for these (`TestIdentityInstallationDoesNotFenceLegacySeats`, `TestDraftAuditIsReadOnlyAndDoesNotAssumeReservationsExist`, `TestPlannedSeatCanReceiveFirstBindingWithoutLegacyFence`) call `secureTemp`, which skips unless root, so a non-root gate does not run them; ours do.

- **Defect 8: fixed.** `authorizeLegacyAt` (legacy.go) now treats exactly `org-identities.json`, `users.json`, `users.lock` and `user-effect-*.json`, as regular files, as neutral. `Install` writes `managed-authority.json` before `registry.json` (controller.go:116).
  - Neutral set only → legacy launch allowed.
  - Each of these, beside the identity files, refuses with `seat.registry_missing_with_retained_authority`: an unknown file, the managed marker, `operations.jsonl`, a `provision-*.json` journal, an atomic-write leftover `.seat-access-*`, a symlink named `users.json`, a directory named `users.json`, `user-effect-x` without `.json`, and a symlink named `user-effect-a.json`.
  - Marker plus identity state with `registry.json` gone → refuses (registry loss after a managed install stays fail-closed).
  - Step B's own state: `QualifyNativeMutations` keeps its evidence in a separate `/private/var/db/zeo-native-qualification-*` root and puts only `users.lock` and `user-effect-*` into the seat-access root, so it cannot trip the fence.
- **Defect 9: fixed.**
  - `audit` with no installed catalogue now reports `NOT_INSTALLED` with reason `catalog_not_installed` (exit 20), distinct from DRIFT. Real run on the Mac mini: repro/audit-installed-mac.json.
  - `audit --draft FILE --sha256 SHA` is read-only. With our catalogue r1 (fea9d833…), on the Mac mini with real dscl reads: `RESULT USER-REGISTRY OK`, 0 differences (repro/audit-draft-mac.json). On ENG-UK through the read-only ssh proxy: OK, 0 differences (repro/audit-draft-eng.txt). `/private/var/db/zeo-seat-access` still does not exist afterwards; the fake-directory test records no writes and no state.
- **Adoption of an unowned existing account: refused.** With a live `_zs_qual_69001` already present and no lifecycle row, `registeredCreate` returns `users.unowned_existing_account_refused` and issues no directory write. The control, the same state without the live account, creates normally (9 writes), so the refusal is not vacuous.
- **Planned-seat first binding:** `identitySeatSuccessor` allows exactly one change, empty GUIDs to set GUIDs, everything else equal; an inbox change is refused (council test read, and `ValidateIdentitySuccessor` is shared with the registry's `syncIdentities`).
- **Observation, no change requested:** a crash during an atomic write in that root leaves `.seat-access-*`, which fences every legacy launch until removed. That is fail-closed and acceptable; the operator runbook should say how to clear it.

**The R6 hold.** Defect 8 was the reason for the standing rule "no zeo build from this council line is installed on the Mac mini". On the code, that reason is gone. But this head's gate is red (defect 13), and we install only gated builds. So the hold stays until defect 13 is fixed and the gate is green, and the users-install and step B scripts are re-pinned to that head; see §9.

## 4. Part A: the linter fix

**What was built, read in the diff (internal/corpus, internal/authoring):**
- **One validator.** `corpus.ValidateCandidate` (context_rules.go) is called by `zeo doctor` and by the writers (`ValidateSOW` → `lintCandidate`); `--commit-check` and `zeo lint` grade through `GradeCorpus`, which `ValidateCandidate` also ends in. `lintBytes` forces `CommitMode = true` for every SOW, "identical findings for authoring, doctor and CI". `ValidateSOW` no longer runs the separate authoring schema (`validateSchema`).
- **Writer refusals.** `BuildFrontmatter` refuses an empty `requested_by` (no more `unknown`), refuses a working SOW without `done_when` (no more filler), and refuses an unconfigured `sow_repo`; `work_repo` defaults to `sow_repo`. The lint adds ERROR `requested-by-placeholder` and `acceptance-placeholder` for the old defaults.
- **Generated fields.** `generated-predecessor` (ERROR), `generated-legacy-name` (ERROR), `generated-corpus` (WARN).
- **OPEN-TAIL** is built as `zeo doctor --pause`, opt-in, not run by CI (the council asks for a doctrine ruling on that).
- **supersedes:** the project-wide `n-collision-reconciled` downgrade is removed; the collision key is project, stream, n and rev.
- **Remote-aware numbering:** `AllocateN` now runs `git fetch --all --no-tags` and scans every `refs/remotes/*` tree before allocating. Offline it refuses (`fresh SOW allocation requires successful fetch`, repro/authoring-zz-r7.txt). The council's two-clone test passes. Simultaneous offline clones still need the PR-time collision check, as the council says.

**Era grading on the real corpus.** Corpus: org main 6f118c74, the same clone the survey used, 4,792 canonical-depth SOW files. `zeo lint --json projects` with zeo 532d43af against the candidate built from 26a08806 (sha256 be8038ec…), file by file (repro/changed-verdicts-lint-532-vs-r7.tsv):

| | PASS | FAIL | SKIP |
|---|---|---|---|
| zeo 532d43af | 4,289 | 134 | 369 |
| candidate 26a08806 | 3,636 | 787 | 369 |

653 SOW files go from PASS to FAIL (and 28 other documents). None goes the other way. By the rule that changed them:

| Files | New ERROR | Cause | Our reading |
|---|---|---|---|
| 481 | `requested_by-missing`, `working-no-done-when`, `working-no-restaufwand` | commit mode is now applied to every SOW. zeo 532d43af's own `--commit-check` already fails these files (checked on samples); only the lenient whole-corpus lint passed them. | The intended consequence of "one validator": the two definitions of valid become the stricter one. **Needs the Architect's explicit acceptance** as the named fix, with this list as known debt. Not a code defect. |
| 102 (+5 with commit-mode) | `generated-predecessor` | 101 are zbs SOWs whose `predecessor` is a repo-relative path to a file that exists, in the same stream folder; 7 name a basename that is absent. | 101 false positives: **defect 10**. The 7 are real (RULING-093: a named-but-absent predecessor is a failure). |
| 61 (+1 non-SOW) | `n-collision` | exactly the 62 files that 532d43af reported as `n-collision-reconciled` WARN. | 43 files in 23 groups really share stream, n and rev while live: correct under fix 5, reported for the reconciliation list. 19 files in 8 groups are **different declared streams** sharing one folder: **defect 12**. |
| 4 | `requested-by-placeholder`, `acceptance-placeholder` | the old writer defaults. | Named by fix 3. Correct. |

`zeo --commit-check-corpus` (repro/commit-check-corpus-532.txt and -r7.txt): exit 1 both. 7 → 69 ERROR `n-collision`; ruling-collision 4 → 4; n-collision-premigration 42 → 42; n-gap 13 → 13; n-collision-reconciled 62 → 0. Every new ERROR is one of the 62 former warnings; nothing else changed.

**Doctor against lint.** On 40 random SOWs (seed 7), `zeo doctor --json FILE` with a root-relative path agreed with the candidate's lint on only 8 (repro/doctor-vs-lint-sample40.txt). The other 32 report `n-collision` against themselves: **defect 11**. With an absolute path, doctor agrees.

**Not reported by us as a change:** the old `zeo doctor` (ValidateSOW) failed 2,163 of these files, mostly `required field missing: genre` (1,527). The candidate's doctor no longer runs that schema, so doctor's verdicts move toward PASS for those files. That is the same unification and is covered by the 481-row acceptance above.

## 5. Part B: Rev 18 candidate against proposal v2

- **Base block:** `schemas/v18/base.json` requires exactly the v2 §2 fields (schema_rev, sow, n, project, genre, rev, status, lifecycle, created, updated, requested_by, sow_repo, work_repo, seat, modules). `requested_by` is structured (`^(operator|sow|ruling|seat):.+`, string or list). `supersedes` must be `rev − 1` and absent at rev 1 (rev18.go:161-162).
- **Modules:** nine JSON Schemas (lastenheft, pflichtenheft, tasks, interfaces, ledger, recon, questions, handover, ruling_request), embedded.
- **Lifecycle table:** required and allowed modules match v2 §3.10 line for line (rev18.go:129-153), including REQUEST, and DESIGN-MEMO needing `lastenheft` or `lastenheft_ref`.
- **Rule IDs:** 27 of the 29 v2 §4 IDs exist in code. The other two are built under older names: R18-GENERATED as `generated-*`, R18-TERMINAL-STATE as `OPEN-TAIL` behind `--pause`. Either rename them or amend v3.
- **Tests:** only 13 of the 27 IDs appear in any test. Untested: R18-HANDOVER-ENUM, R18-IF-BREAKING, R18-IF-HOME, R18-IF-OPERATIONS, R18-IF-REQUIRED, R18-IF-SPEC-VALID, R18-IF-STATUS-EVIDENCE, R18-LEDGER-PROVES, R18-LH-ENUMS, R18-PH-ABWEICHUNG, R18-QUESTIONS-SHAPE, R18-RECON-EVIDENCE, R18-RR-OPTIONS, R18-UNKNOWN-KEY. The council lists exhaustive per-rule fixtures as open; the brief's acceptance ("fixtures that pass and fail each rule") is not met yet.
- **Admitted unfinished, behind refusing adapters:** OpenAPI, AsyncAPI and Arazzo standards validation, interface-run receipts and semantic breaking-change diffs. An interface cannot reach `mocked` or `verified` without them. Correctly not claimed.
- **Registered SOWs:** `zeo sow set` refuses a file with `sow_id` (MutateSOW); `zeo sow revise` writes a new file with rev+1 and supersedes, and keeps the original byte for byte (council test).
- The CLAUDE.md header and the writer's default stay at 17; nothing activates Rev 18. Decide 329 is still open.

## 6. Parts C to E: the work registry

Read: internal/workregistry (1,945 lines with tests), internal/service/work_registry.go and operator_https.go.

- **Private state:** `Open` refuses a relative root, a root with any group or other permission bit, any symlink in the root's ancestry, and non-regular or non-private `work.sqlite`, `-wal`, `-shm`, `writer.lock` or `initialized`. Note: on macOS `/tmp` and `/var` are symlinks, so the deployment root must be given as `/private/...` or a volume path.
- **Single writer:** `flock(LOCK_EX|LOCK_NB)` on `writer.lock`, `work.writer_already_running` for a second one; `SetMaxOpenConns(1)` and a process mutex. `Close` unlocks once.
- **Loss and corruption:** `work.state_missing` when the database is gone but `initialized` or other entries remain; unknown `user_version` refuses; `PRAGMA quick_check` must be `ok`. WAL with `synchronous=FULL`, foreign keys on.
- **Operations:** one transaction per command. The same principal and operation ID with the same payload digest replays the stored receipt; a different payload is `work.conflict`. `Authorize` runs before the command and again just before commit.
- **CAS:** updates check `expected_revision`.
- **Events:** append-only by code, with a monotonic sequence. Nothing in SQLite stops an UPDATE or DELETE; a trigger refusing both on `events` and `operations` would make it durable rather than conventional (observation).
- **Organization scope:** every read and write filters on the principal's organization; record IDs are random 128-bit, so the unscoped `UPDATE … WHERE id=?` after a scoped read is safe.
- **Assignment and completion:** assignment is its own append-only record; a running task can be reassigned only with a `Quiescent` proof, otherwise `work.quiescence_proof_required`. Start needs the current assignment, the assigned seat as principal, dependencies done and `Admission.Execution`. Completion needs the current attempt, evidence for every acceptance ID and `Admission.Evidence`. An old assignment or attempt cannot complete.
- **Nil adapters refuse:** `Open` with nil admission → `ErrAuthority`; the HTTP handler with no resolver refuses; the daemon integration refuses when `Authenticate` or `Admission` is nil, and a nil configuration keeps it off. On a startup failure after the store opened, the store is closed (operator_https.go:35-36).
- **HTTP:** a 2 MiB body limit, 15 s deadlines, a concurrency limit, request validation against the embedded OpenAPI, `Cache-Control: no-store`.
- **Tests:** `go test -race ./internal/workregistry`: 9 of 9 pass (repro/workregistry-race.log).
- **The four flows** (createRevision, import, createAssignCompleteTask, reassign) each run against the spec-driven mock and the real in-process handler with SQLite. `zeo work-registry contract` prints the embedded OpenAPI byte for byte (sha256 5a463417…). As the council says, this is a bounded Arazzo subset, not a conformance engine.
- **Messenger:** internal/workregistry imports nothing from zeomessenger (`go list -deps`: 0). The repository as a whole still does: three files in internal/relay import `github.com/rodriveracom/zeomessenger/messagelog`, and cmd/zeo depends on it. That is why the council cannot run the full gate, and it is the hard dependency the operator has ruled out (separate direction, 8 Nov).

## 7. Part F: read-only import of the real corpus

Run with `ImportDirectory` from a scratch test (repro/import-summary.txt, the full reports in repro/import-report-run1.json and -run2.json) into a fresh private store, after `syncIdentities` with catalogue r1. Repository `rodriveracom/org-zeroemployeeorg`, commit 6f118c74.

- **Run 1:** 4,792 entries; 4,423 indexed, 369 unparseable (the survey's 364 without frontmatter plus its 5 duplicate-key files). 3,951 SOW identities, 4,423 import records, **0 tasks**.
- **Identity review:** 186 WARN `import-identity-review` (ambiguous chains, no identity assigned, nothing merged); 8 ERROR, all charter or SOW-0 files whose `n` is 0, which `importSOW` refuses by schema. They are still indexed as documents.
- **Collisions reported:** 48 groups over 116 files, by directory, n and rev.
- **Run 2:** 4,423 unchanged, 369 unparseable; **all 4,792 revision IDs and digests identical** to run 1. `source_rewritten` false both times.
- **Source unchanged:** sha256 of all 43,060 files under projects/ before and after are identical (manifest sha256 8daeb568…; repro/corpus-sha256-before.txt, -after.txt), and `git status` in the clone is empty.
- The import keys the stream by directory, like the collision check (defect 12): in the 8 multi-stream folders it makes the ambiguity the declared `sow:` ids would avoid.

## 8. Defects

10. **Medium: `generated-predecessor` rejects a repo-relative predecessor that exists.**
    - HEAD 26a08806, internal/corpus/context_rules.go `gradeGenerated`: `filepath.Base(prior) != prior` is an ERROR before the file is looked up.
    - Reproducer: `cd <org main 6f118c74> && zeo lint --json projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-100-merged-and-council.md`, whose `predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-99-after-class.md` exists.
    - Expected: PASS (RULING-093 fails only a named-but-absent predecessor). Actual: FAIL `predecessor must name another file in this stream`. 101 zbs files, all present, all in the same stream folder.
    - Fix: resolve a repo-relative path inside the same stream folder, and refuse only absent, foreign-stream or self references. Or, if basename-only is intended, say so and list the 101 as debt; do not leave it silent.
11. **Medium: `zeo doctor` with a relative path grades the file against its own copy.**
    - HEAD 26a08806, internal/authoring/cli.go `doctorCommand`: a relative path that exists from the current folder is kept relative, while `corpus.Load(root)` returns absolute paths, so `ValidateCandidate` (context_rules.go) does not replace the on-disk copy and appends the candidate a second time.
    - Reproducer: repro/zz_architect_r7_authoring_test.go.txt, `TestZZR7DoctorRelativePathSelfCollision` (absolute root, cwd root, relative file) → absolute PASS, relative FAIL `n-collision`. On the real corpus: `cd <org> && zeo doctor --json projects/zeocore/sow/kit-marketing/kit-marketing-SOW-02-kit-candidate-verified-and-pushed.md` → FAIL; the same file by absolute path → PASS.
    - Expected: the verdict does not depend on how the path is spelled. Actual: 32 of 40 sampled SOWs fail that way.
    - Your one-validator test (`TestUnifiedWriterDoctorAndCorpusFindings`) passes only absolute paths, so it misses this. `doctor --changed` passes absolute paths and is not affected.
    - Fix: canonicalise both sides (absolute, cleaned, symlinks resolved) before matching, and add the relative-path case to the one-validator test.
12. **Low to medium: the collision key uses the stream folder, not the declared stream.**
    - HEAD 26a08806, internal/corpus/relations.go `collisionFindings`: `StreamOf(d.Path)` returns the directory name. `StreamIndex` and the survey use the declared `sow:`.
    - Reproducer: `zeo --commit-check-corpus --root <org>` reports n-collision for `covers-palette-extraction-fix-SOW-2-…`, `covers-palette-f1-prime-SOW-2-…` and `covers-palette-quackster-f1-SOW-2-…` in projects/ducktyper/sow/covers-palette/, whose `sow:` values all differ.
    - Expected: no collision between different declared streams. Actual: 19 files in 8 such groups are ERROR. 532d43af hid them as `n-collision-reconciled` warnings.
    - The import (`ImportDirectory`) keys by directory the same way. Fix both to use the stream identity that `StreamIndex` resolves.
13. **Medium, blocks landing: the writer refusal breaks `zeo scaffold` and the full gate.**
    - HEAD 26a08806 replayed as 2c63dd03; `cmd/zeo TestMCPCompiledClientAcceptance` (mcp_acceptance_test.go:65).
    - Reproducer: `gmake verify RELEASE_BASE=refs/canon/main` on the replayed head, non-root, short private TMPDIR, cached Messenger module.
    - Expected: the test passes, as it does on 532d43af. Actual: `zeo scaffold: requested_by is required; name the actual requester`, exit 1.
    - Fix: give `zeo scaffold` an explicit requester (flag or caller-supplied), never a default, and set it in the test fixture; check every other writer path that reaches `BuildFrontmatter` the same way. Then run cmd/zeo in your focused suite.

## 9. What this means, and next steps

| Step | What | Who |
|---|---|---|
| A | Done: provenance, canonical replay, gate, Part 0 reproductions, real-corpus lint, collision and doctor comparisons, the registry review, the four flows, and the real-corpus import. | Architect |
| B | Send defects 10 to 13, the 481-row acceptance question and the untested Rev 18 IDs. Ask for the per-rule fixtures, and for cmd/zeo in the focused suite. | Coordinator drafts; council fixes |
| C | The Architect accepts or refuses "commit mode for every SOW" as the single definition of valid, with repro/changed-verdicts-lint-532-vs-r7.tsv as the receipt. | Architect |
| D | The R6 hold: defect 8 is fixed in code, but the hold stays until defect 13 is fixed and the gate is green. Then new users-install and step B scripts pinned to that head, and the operator's go; step B uses 69001 only if still free. | Architect, then operator |
| E | Unchanged: Rev 18 waits on Decide 329; the interface checker dependency waits on the checkpoint; provider login waits on zeoconnect; live gateway, quiescence and ledger providers are the council's. | as listed |

**Commits:** none in any real repository. Scratch only: zr7/r with worktrees `land` (replayed head 2c63dd03), `p1` and `p2` (patch applications, uncommitted) `v` (bundle head plus scratch tests and the R6 owner-bypass patch, uncommitted) and `c532` (canonical 532d43af, for the comparison runs).
