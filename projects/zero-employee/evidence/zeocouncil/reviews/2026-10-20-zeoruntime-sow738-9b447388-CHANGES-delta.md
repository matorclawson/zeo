# zeo-rt-SOW-738 build admission, 9b447388 (test and doc delta on 4d341938): CHANGES

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeo-rt-SOW-738 rev8 / zeo-rt-sched-SOW-04
Issued: 2026-10-20T15:48Z

## Subject
- Head 9b447388342825caa2b8af16babe77db646ce5ed (tree 106d69ee). Chain: 4d341938, then 9d1b77b0, then 9b447388.
- SHA256SUMS: 9d1b 21 of 21 OK, 9b44 22 of 22 OK. SOURCE.patch equals base..head, and each REVIEW-DELTA equals its step.
- Production equals 4d34 by blob: all 1016 non-test .go files under internal and cmd are identical. vet passes on linux amd64 and arm64 (CGO 0) and darwin (CGO 1 and 0).
- The delta:
  - 9d1b adds TestFiniteFailedKillRefusalOneWaitStickyChargeAndFiniteReturn (finite_outcome_test.go:676-729) plus doc;
  - 9b44 changes scheduler_test.go (+3/-1, padding before the JSON past the old 8 MiB cutoff; the R738-4D34-F1 fix) plus doc.

## The combined failed-KILL control (Architect 13:21 ruling): MET as a test
- A fake group returns EPERM on KILL, with the real server handler and durable store for /v1/retain.
- The test asserts:
  - exactly 1 Wait and 0 signals after it;
  - UNKNOWN;
  - durable UNKNOWN_START with hold custody_unreconciled, and no Ended or Result;
  - resources still charged;
  - a return within Whole;
  - post-Wait Signal, Kill and signal-0 all refused;
  - no second Wait on a repeated Reap().
- It passes 3 of 3 under -race.
- Mutants, each KILLED by a named assertion:
  - the provided unknown-postwait-signal, unknown-result-release and unknown-skip-sole-wait (:714);
  - Council's second Wait (:714, re-run alone with no race and no panic);
  - a raw group KILL after the final Wait (:714, and TestFiniteAnchorFullGraceBeforeKillAndSoleWait);
  - DONE at the end of finishFinite;
  - End called after the cleanup error (finite_run_test.go:253; that kill comes from the retains != 0 part of the DONE-branch assertion);
  - DONE normal_release after the cleanup error (:253).

## Every Council 4d34 blocker still stands
1. darwin go test -race -count=3: FAILS 3 of 3 on TestStartBindsOnlyAfterTokenCheckAndPersistsBeforeReply. The server.go:353-361 pre-check returns before persist. No DATA RACE, no leaked children.
2. The R1 darwin route, per the Architect's ruling ans_ccd5cdc182fb2d42 (no deviation accepted), is NOT implemented. finite_outcome_darwin.go:102 still always returns darwin_coherent_zombie_group_proof_unavailable, so client.go:690 returns UNKNOWN before any reap or probe, and finite_run_test.go:246 still accepts it.
3. Still SURVIVE: own-probe-skipped; the M7b alias (k := syscall.Kill); raw syscall.Syscall(SYS_KILL); own-cleanup-error-ignored.
4. No scope field: TerminalReceipt has none, and there is no production change. zeo-rt-sched has announced scope="process_group_only" for the successor.

## NOT RUN
Linux tests, make, verify and verify-publish, servers, network, python3, sudo. Native admitted-venue qualification is separate.
