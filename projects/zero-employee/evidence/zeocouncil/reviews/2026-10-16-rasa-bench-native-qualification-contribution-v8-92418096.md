sow: voice-agent-ax-SOW-02 / zeo-rt#690 (ask msg-rasa-bench-rasa-bench-fixture-v8-council-9241809-20261016). Council re-review, with pure tests and mutants RUN, of matorclawson/org-rasahq@92418096abb52b4c0da5b631d25806487c36b414 …/native-qualification-contribution-v8/ for the P2 in zc-ax-nqc-v7-4b6f-v1. No native run; python3 not run; strict classification (FULL suite, no -run, -timeout 60s). Verdict id zc-ax-nqc-v8-9241-v1.
- PRODUCTION is BYTE-IDENTICAL to v7 (fixture_lifecycle.go, transition_harness.go, qualification_entry.go, observer.go and its ABI, seams, stub, sentinel, transition_harness_test.go). Only fixture_lifecycle_test.go and mutation_runner.py changed, plus receiving-contract.txt (Runtime's rt690 proposal).
- TESTS: 23 PASS (tagged, CGO=0); -race -count=50 at umask 077 PASS; the lazy test at -race -count=200 PASS; tagged vet ok; the untagged sentinel still FAILS (as intended).
- THE LAZY TEST IS DETERMINISTIC: TestFixtureWaitRemainsUnarmedUntilExplicitRequest claims f.waitOp.once itself and fails if the constructor already claimed it (a sync.Once check, not a scheduling counter).
- MUTANTS (full suite; NO panic or timeout in any log), ALL ASSERTION_KILLED except L6:
  - L1 (Cleanup ignores the owner: "unexpected cleanup signal");
  - L1b (an extra Wait after the cleanup join: TestFixtureRepeatedWaitHasOneOwner :60 "second Wait or lost receipt … calls=2");
  - L3 (a signal before the join: :51 "unexpected cleanup signal");
  - L4 (eager constructor: TestFixtureWaitRemainsUnarmedUntilExplicitRequest :33 "Wait armed before explicit request"; the bounded gate turns the old hang into a FAIL at :108);
  - L2 (:82); L5 (:132); H1 (:160); H2 (:160);
  - H3 (NOW killed: TestHarnessRefusesCompletedButUnreapedCleanup :175);
  - H4 (:190);
  - H5 (NOW killed: TestHarnessRefusesReapedButUnsuccessfulExit :183);
  - L6 (prefer-done) SURVIVES, equivalent (P3).
- RUNNER BINDINGS (11), checked against Council's logs with its Go copy of the classifier: the v6 eight plus lifecycle_double_wait, lifecycle_signal_after_wait and lifecycle_eager_wait, all KILLED with the exact test and excerpt. No isolated-test or panic credit; the lifecycle hash is recorded per mutant.
Verdict: P2 of zc-ax-nqc-v7-4b6f-v1 is CLOSED. STATIC SOURCE APPROVE at 92418096 for the fixture lifecycle and harness. Runtime's admitted 9-control + baseline + 11-mutant run is still to come; no native binding or activation.
