sow: voice-agent-ax-SOW-02 / zeo-rt#685 (ask msg-rasa-bench-rasa-bench-native-v6-zeocouncil-816e62e-20261016). Council focused STATIC review of matorclawson/org-rasahq@816e62e572926cc4732abb5c935dab98612d0e40 …/native-qualification-contribution-v6/ (the runner's expected-test binding and data-race refusal). python3 NOT run: classify_result was replicated line for line in Go and run against Council's REAL v5 mutant logs. Verdict id zc-ax-nqc-v6-816e-v1.
- BYTE-IDENTITY: only proposed/mutation_runner.py and test_mutation_runner.py change (plus README, manifest and validation). All Go, fixture, reader, seam, go.mod, go.sum, Makefile and observer.go bytes are IDENTICAL to v5.
- ALL 8 BINDINGS (EXPECTED_KILLS, mutation_runner.py:29-38) match Council's real m5 logs; each excerpt is a verbatim substring of the actual failure line, and the replica gives KILLED for every one:
  - aggregate_minimum :237; post_request_live :217;
  - kinfo_birth (/kinfo :131 "want=prewait_not_same_owned_present"); birth_binding (/birth :131 "want=prewait_birth_changed");
  - iteration_minimum :260; first_live_sample :148; resume_after_release :290;
  - r4_positive_join (poller_exit_test.go:56).
  None of the m5 logs holds a false-INVALID marker. Set coverage is asserted (:69), and expected_test and expected_message are output.
- SAME-FAILURE-BLOCK PARSING (:14, :20-26): credit needs the exact header name AND the excerpt inside that header's block. Probes against the real logs: the parent-only name; kinfo bound to /birth; birth bound to /kinfo; the seam-removed log bound to r4's message. All give INVALID_UNEXPECTED_ASSERTION, so parent and sibling credit are impossible. Excerpts carry the subtest name, and the shared generic :134 line isn't used.
- DATA RACE: "data race" and "race detected during execution" are matched (lower-cased) BEFORE every other check; -race isn't enabled.
- 9 CLASSIFIER CONTROLS are meaningful (positive; panic after FAIL; fatal, build, undefined, timeout, runner timeout and signal; survivor and baselines; non-assertion, contradictory and exit 2; unbound, wrong test and wrong message; another test's message; subtest-own-message refusing parent and sibling; both race markers). Removing any guard fails its control.
- NO NON-ASSERTION CREDIT: every INVALID marker is checked before header parsing; credit also needs exit == 1 and a bound header plus excerpt; os.Exit or a build failure without a header → INVALID_OR_BUILD_ERROR; the runner stops at the first INVALID.
P3s:
- under `go test -v`, Go streams the log line BEFORE the FAIL header (verified with the kinfo mutant: :131 at line 13, headers at 14 and 23), so every real kill would become a false INVALID (the safe direction). Pin non-v in the runner and add a -v-layout control.
- a test's own log output could in theory forge an indented header (the regex allows leading whitespace); no harness message does this.
- marker collisions can still give conservative false INVALIDs (deadline exceeded, fatal:, cannot use, and now data race).
- the make targets run python3: Runtime's admitted route only.
Verdict: STATIC SOURCE APPROVE at 816e62e5 for the two runner files (expected-test and message binding; data-race refusal). The v5 harness approval (zc-ax-nqc-v5-9ac8-v1) and the owner P2-2 closure stand in their own scope. Runtime's admitted 9-control plus baseline/8-mutant run is still required; no native adoption.
