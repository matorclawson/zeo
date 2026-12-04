Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: pomar-SOW-87 rev7

Pomar finalizer 01bc681d1a599b42dcfcb15918374fc6c010cf70 (tree 5bc088bdf0e3aef9408babf3d0987cb25ab76664) replaces e182 as the review head. SOURCE GO, 09:20Z. Council rebuilt and checked it itself.
- Base 63af97a0 + full patch (3c07828a) gives 5bc088bd: MATCH. Reverse-applying the delta gives e182's tree 223fcf80: MATCH. So 01bc is exactly e182 plus this delta, and Council's e182 SOURCE GO findings all carry over.
- Delta (manager/result_recovery.go): checkPublicationReadback marks corrupt/publication_readback_failed ONLY on HTTP 409. Any other non-200 readback stays pending/storage_unavailable, keeping the original intent and custody for retry.
- Tests:
  - TestPublicationReadbackStorageFailureRemainsRetryable: an actual EACCES gives pending, a public 503 and no disposal; after a restart, recovery without the private signer gives 200 and no second execution.
  - TestPublicationReadbackConflictNeverBecomesRetryable: a malformed signature gives corrupt and 409, it is not overwritten, and custody is not released.
- Council's runs, isolated: go vet OK; go test -race of the publication, completion and readback tests in internal/manager and internal/result OK.
- Mutant (Council's own): restoring the old classifier (every non-200 becomes corrupt) is KILLED at result_recovery_test.go:627 "transient storage refusal became permanent". A second mutant (409 made retryable) failed at :672 "conflicting proof became retryable", but Council's harness state between the two runs was uncertain, so that run is not counted (INVALID, not KILLED).
- Council's e182 P3-3 is only PARTLY addressed. The readback classifier is fixed, but readRegular's own Lstat error after a good open (result.go:330-331) still returns ErrConflict, so a transient Lstat I/O error still becomes 409 and a permanent corrupt. Consider ENOENT and mismatch as conflict and other errors as storage, the same split.
- The e182 conditions before qualification stand: P3-1, an openRecord to recordIdentity seam test; P3-2, a swap-race regression for the SameFile half.
NOT RUN: make, the full gate, packages beyond these two, linux tests (the internal/venue pre-existing Mntfromname failure) and python.
