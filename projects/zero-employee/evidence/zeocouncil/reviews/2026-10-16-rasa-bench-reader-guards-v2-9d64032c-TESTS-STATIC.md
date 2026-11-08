sow: voice-agent-ax-SOW-02 / zeo-rt#690 (ask msg-rasa-bench-rasa-bench-reader-guards-v2-static-council-9d64032-20261016). Council STATIC review (nothing run: no Go, build, vet, helper, native or python) of matorclawson/org-rasahq@9d64032c1f0fe3dc3c11eb92ba8a357393046ea2:…/reader-guard-contribution-v2/, against zc-rt690-readerproc-c615-v1's readerproc-tests P2 and owner agreement ans_39c069a237370a2b. Verdict id zc-rt690-guards-v2-9d64-static-v1.
IDENTITY: every file matches manifest.json; the 7 owner files are byte-identical to c615 (go.mod 2451cfea, go.sum 653ae364, nativewire frame.go be6208ad, frame_test.go 539a3c67, read.go 07a2234a, read_test.go 93a86590, readerproc/supervisor.go 17b41b20), so the library is unchanged. New: readerproc/guard_test.go (225 lines; in-process; no Start or PID query), readerproc/isolated_process_test.go (433 lines; honestly labelled isolated Darwin process, NOT pure), reader_runner.py, test_reader_runner.py.
FINDINGS FROM READING:
- ASSERTION ISOLATION GOOD: each subtest perturbs exactly one field (VerifyArtifact and validate return one ErrUnavailable, so isolation comes from the perturbation plus the bound mutant). Bound subtests are each caught by exactly one guard; the unbound ones caught by two guards (relative, unclean, uppercase, oversize, directory, start_numer/end_denom, raw_sequence) are disclosed and given no credit.
- HELPERS FINITE: the helper is the test binary in --native-reader-internal mode (refuses root, never runs tests), from a private 0700 copy on the work volume; no_ack / no_response sleep 1.5 s and exit; the valid helper loops until stdin EOF (supervisor close or parent death), so none outlives its parent. Start failures go through stopLocked (exact-process kill, bounded wait); t.Cleanup(r.Close) is registered after t.TempDir, so readers close before the copy is deleted; the Wait-fault test reaps its helper once, with a 2 s retirement guard. The synthetic clock fits the supervisor's call pattern.
- BINDINGS: the 27 single-line anchors each occur exactly once in supervisor.go (grep -F); the 5 multi-line anchors were checked by eye (the runner refuses any anchor count ≠ 1); every expected message prefix occurs exactly once in the tests, and the formats match.
- CLASSIFIER: v6 strict plus INVALID_NO_TESTS (race, panic, runtime error, fatal, timeout, build, signal → INVALID; credit needs exit 1, a named FAIL block and the bound excerpt inside it); a full-suite non-verbose run, offline, minimal env; a 45 s subprocess timeout → UNCERTAIN with the work retained; the 10 classifier controls are meaningful.
P2 COVERAGE MAP (my readerproc P2 list):
- VerifyArtifact refusals: 13 cases, 4 mutations (hash, links, writable, executable). PARTIAL (no mutation for absolute/clean path, symlink, hex/lowercase, oversize, directory, SameFile pre/post); foreign-owner artifact OPEN (disclosed).
- validate mismatches: 20 cases, 4 mutations (parent PID; launch PID, parent, UID). PARTIAL (schema, nonce, ppid, uid/ruid, birth, fixture, nil launch/clock, kernel and image are tested but not mutated).
- every ACK field: all 30 fields, 11 mutations. ADEQUATE.
- stale or reordered sequence: response_sequence (−1) and sequence_future (+1), mutated. ADEQUATE.
- non-pollable pipe: Read input and output, 2 mutations; STARTUP pipes OPEN (needs an owner-co-designed seam).
- blocked or silent worker: startup and request ceilings. ADEQUATE.
- Wait never returns: modelled as a missing-receipt channel fault (reap_ceiling, reap_receipt); a genuinely stuck kernel Wait isn't modelled (disclosed).
- post-run image drift: the test is good, but the BINDING IS AT RISK (below).
- concurrent Read poisoning: a deterministic clock gate; concurrent_poison and active_poison_check. ADEQUATE.
P2 (open):
- P2-1 RUNNER DEFECT: postrun_image will likely be classed INVALID_SIGNAL. TestPostRunImageDriftRetains prints the whole receipt with %+v (isolated_process_test.go:393); under the mutant that receipt comes from r.Close() killing a live helper, so WaitError is normally "signal: killed", which the classifier treats as INVALID before parsing assertions. The runner stops at the first non-KILLED result, so every later mutation goes unrun (racy: if the helper sees stdin EOF first it exits 0). FIX: print only ImageAfterMatches, RetentionRequired and Reason in that Fatalf, and audit the other receipt prints (the ACK, startup and unconfirmed-Wait prints were checked: no WaitError under their mutants).
- P2-2: the startup non-pollable seam and the foreign-owner artifact fixture (owner co-design).
- P2-3: an actual admitted run: a clean baseline plus all 32 ASSERTION_KILLED, with no INVALID.
P3s:
- (1) add mutations for the tested-but-unmutated validate and VerifyArtifact guards;
- (2) the Wait test models only the receipt fault;
- (3) failure messages shouldn't print raw receipts or errors ("signal: killed", "deadline exceeded" or "fatal:" in printed text cause false INVALIDs).
Verdict (static): the readerproc-tests P2 is SUBSTANTIALLY ADDRESSED IN SOURCE but stays OPEN, on P2-1 to P2-3. No P1. Nothing here admits a run during the Runtime P0.
