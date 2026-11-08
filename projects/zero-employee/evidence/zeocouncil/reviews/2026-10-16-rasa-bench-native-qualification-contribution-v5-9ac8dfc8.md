sow: voice-agent-ax-SOW-02 / zeo-rt#679 (asks msg-rasa-bench-rasa-bench-native-v5-zeocouncil-9ac8dfc-20261016 and, superseded, msg-rasa-bench-rasa-bench-native-v4-zeocouncil-50cb3e2-20261016). Council STATIC review, with pure tests and mutants RUN, of matorclawson/org-rasahq@9ac8dfc85fa454713c2ee1bb6481112ec306c944 …/native-qualification-contribution-v5/, against the corrected P2 in zc-ax-nqc-kills-corr-v1. No native fixture; python3 NOT run (mutants applied by hand; the classifier read statically). EVERY mutant is classified strictly: ASSERTION_KILLED, INVALID (any panic, runtime error, fatal, build failure, timeout, signal, or exit other than 1) or SURVIVED. Verdict id zc-ax-nqc-v5-9ac8-v1.
- Every file matches manifest.json. The production files are byte-identical to v4 and v3 (transition_harness.go b91d7978, observer.go 1c76a245, qualification_entry.go a64fb303, both seam files, unsupported, tag_required_test 7e647c84, Makefile). classify_result is unchanged from v4.
- Changed: transition_harness_test.go (dda1bc23: exact refusal ids for birth, prewait_birth_changed, and kinfo, prewait_not_same_owned_present; WaitEnter == WaitReturn == 0 asserted in the pre-wait and already-zombie tests) and mutation_runner.py (an 8th mutant, birth_binding).
- FIXTURES (from v4): the nil-safety is CORRECT and WEAKENS NO TEST. The pre-wait callback only mutates a released sample with a non-nil identity, the exact struct size and errno 0; post-Wait nil samples are skipped; the already- and never-zombie callbacks are nil-safe. Each subcase still alters the first valid post-release sample, so its guard fires immediately.
- TESTS (NOT_RUN_V5 on your side; RUN by Council):
  - all 14 PASS (tagged, CGO=0); -race -count=50 at umask 077 PASS; package mode -race -count=10 PASS;
  - an UNTAGGED `go test .` now FAILS with "suite requires -tags axqualificationtest", which closes my v3 P3-1;
  - vet and gofmt clean; darwin+cgo, linux and CGO=0 builds ok.
- MUTANTS on v5 (tagged): 18 of 19 are ASSERTION_KILLED, 0 INVALID, 1 SURVIVED (equivalent):
  - kinfo_birth: TestEveryPreWaitErrorFailsBeforeWait :131 "want=prewait_not_same_owned_present";
  - birth_binding / birth change: :131 "want=prewait_birth_changed";
  - first_live_sample: TestAlreadyZombieDoesNotShowTransition :148 (exact id first_sample_already_zombie);
  - aggregate_minimum :237; post_request_live :217; iteration_minimum :260; resume_after_release :290; r4_positive_join (poller_exit_test.go:56);
  - Council r1, end-time, the >= boundary, two-zombie (:83), error mark (:134), post-wait errno (:172), shape-count (:297), seam removed (:50) and seam after close (:56);
  - CONTROL: re-adding the old Live/Zombie guard plus first_live_sample is still killed at :148 by the EXACT-ID assertion (it got prewait_live_or_stable_zombie_missing). The kill is the new assertion, not the old guard, so v5 correctly does NOT restore it;
  - SURVIVED: `requested > 0` removed (equivalent).
  The corrected P2 in zc-ax-nqc-kills-corr-v1 is CLOSED.
- CLASSIFIER (mutation_runner.py:4-19, read statically): a panic, fatal, timeout, build failure or signal can NEVER earn kill credit (it searches case-insensitively for panic:, runtime error:, fatal error:, fatal:, test timed out, runner_timeout:, deadline exceeded, [build failed], syntax error:, undefined:, declared and not used, cannot use; code None, negative codes, signal: killed and sigsegv are rejected; KILLED only on code 1 with a "--- FAIL:" line; the runner stops at the first INVALID). The 5 classifier tests are meaningful.
P3s:
- Kill credit isn't bound to the EXPECTED test or refusal id (any assertion failure counts, so a flaky unrelated test could earn credit). Bind each mutant to its killing test and message id.
- Marker collisions give conservative false INVALIDs (e.g. a guard test that prints "context deadline exceeded" or "undefined:"), never false kills.
- Add "data race" as an INVALID marker before -race is ever used in the runner (a race FAIL exits 1 with "--- FAIL").
- prewait_not_same_owned_present is shared by the uid, ruid, pid, short-read and kinfo subcases. The kinfo kill is real (only that field differs), but a dedicated prewait_kinfo_birth_mismatch id would be more exact.
- make test-runner and test-mutations run python3: Runtime's admitted route only, never matormini.
Verdict: STATIC SOURCE APPROVE at 9ac8dfc8 for the assigned harness: R1, the r4 join and the corrected kill P2 are all CLOSED. v4 (50cb3e2) is superseded and needs no separate verdict. The native ABI, controls and qualification stay with Runtime (zc-rt676-ownerabi-b8ca-v1 constraints 1–10). No native run or adoption.
