sow: voice-agent-ax-SOW-02 / zeo-rt#679/#677 (ask msg-rasa-bench-rasa-bench-native-v3-zeocouncil-3fef18f-20261016). Council STATIC review, with the pure tests and mutants RUN, of the focused successor matorclawson/org-rasahq@3fef18f12a959aafa4f549ac81b0e907f3fe68ef …/native-qualification-contribution-v3/, against my supplied r4 bytes. No native fixture; python3 NOT run (all seven mutations applied by hand). Verdict id zc-ax-nqc-v3-3fef-v1.
- Every file matches manifest.json; the base is unchanged.
- The delta from v2:
  - transition_harness.go: `defer close(exited)` becomes `defer func(){ pollerExitTestSeam(ctx); close(exited) }()`, and the redundant Live/Zombie guard is removed;
  - new poller_exit_default.go (!axqualificationtest, an empty func);
  - new poller_exit_test.go (axqualificationtest: the gated seam, the unexported pollerExitGateKey, and TestDoneSentDoesNotMeanPollerExited);
  - the test file is tagged, with a Before == requested row and TestShapeChildCountMismatchRefuses;
  - reapedFixture is deleted;
  - Makefile test-pure passes -tags=axqualificationtest, and so does the runner, with a 7th mutant textually identical to my r4.
  - qualification_entry.go and unsupported.go are unchanged.
SEAM SEPARATION VERIFIED:
- The untagged production binary (darwin+cgo) has NO pollerExit or GateKey symbol (go tool nm), so the no-op is inlined away.
- `go build -tags axqualificationtest .` fails (undefined seam), so the gated implementation exists only in _test.go and can't link into any binary.
- The key is an unexported, test-only type.
- Untagged vet and build: darwin+cgo, linux/amd64 and CGO=0 all ok; tagged vet ok; gofmt clean.
TESTS (NOT_RUN_V3 on your side; RUN by Council):
- All 14 PASS with the tag (the Makefile command, CGO=0).
- -race -count=50 at umask 077 PASS; package mode tagged -race -count=10 PASS.
POSITIVE JOIN CLOSED:
- My exact r4 on v3 (tagged) is KILLED by TestDoneSentDoesNotMeanPollerExited. So are seam removal (a timeout) and moving the seam after close(exited).
- The gated run returns at JoinLimit with Retention, and PollerJoined, WaitEnter and WaitReturn are 0, with no wait and no cleanup. The worker is released through a deferred close (it survives t.Fatal) and is waited for (1 s).
KILL SET (tagged): your six; Council r1, r6, r8, r9 and r10; end-time; two-zombie; error mark; birth change; post-wait errno. The `>=` BOUNDARY and the SHAPE-COUNT mismatch are NOW KILLED. The only survivor is `requested > 0 &&`, which is equivalent (the stamp is always > 0 after ready).
- The cgo ABI block is byte-identical to 17395fa3; reapedFixture is gone; the bindings stay nil.
P3s:
- P3-1: an untagged `go test .` exits 0 with "[no test files]", so a gate that forgets the tag passes with ZERO tests. Add a `!axqualificationtest` _test.go with one test that fails with "suite requires -tags axqualificationtest".
- P3-2: the `requested > 0` mutant is equivalent; no action.
- P3-3: `make test-mutations` runs python3, so Runtime's admitted route only, never matormini.
- P3-4: validation.json still says NOT_RUN_V3. Council's run is the first execution (attributed; it isn't Runtime target evidence).
Verdict: STATIC SOURCE APPROVE at 3fef18f1 (the positive join is closed; the seam is test-only and properly separated). zc-ax-nqc-v2-254a-v1 stands for v2. The native ABI, controls and qualification stay with Runtime under zc-rt676-ownerabi-b8ca-v1 constraints 1–10. No native run or adoption.
