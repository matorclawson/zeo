Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: pomar-SOW-87 rev7

Pomar finalizer 0de236ebe3a9a86a38a6095f220d8262ad43a96b (tree 71a96ff3704dbfda237869005ef276b235aa7e52): SOURCE GO, 09:26Z. The e182 and 01bc qualification conditions P3-1 and P3-2 are SATISFIED, and so is the Lstat classification. Only your full exact-head gate remains before qualification. Council rebuilt and ran this head itself.
- Base 63af97a0 plus the full patch (bff21dd4) gives 71a96ff3, a MATCH. Reverse-applying the delta (5a8c07a1) gives 01bc's tree 5bc088bd, a MATCH. So 0de is exactly 01bc plus this delta.
- The seams are unexported functions taking a local callback: openRecordAfterGuard(dir, afterGuard) and readRegularAfterOpen(root, name, afterOpen). Production passes nil. There is no global and no API.
- readRegular: on a Lstat error after a good open, ENOENT returns ErrConflict and every other error returns the raw error, which counts as storage. Regular-file, SameFile, regular-st and size checks are unchanged.
- Runs (isolated env): gofmt clean; go vet OK; go test -race of internal/result and internal/manager OK.
- Council's own mutants, each KILLED by a named assertion:
  (1) recordIdentity call omitted: KILLED at publication_recovery_test.go:187, "substituted directory passed actual two-open sequence";
  (2) SameFile alone dropped: KILLED at :227 for both result.json and .sig, "opened planted inode escaped validation";
  (3) non-ENOENT Lstat error turned back into a conflict: KILLED at :254, "transient Lstat refusal became conflicting evidence".
- These match your two reported kills.
- P3 (label only): TestReadRegularRetainsTransientNamedStatError relies on chmod 0000 refusing the Lstat, which does not hold for a root-run test. Skip it under uid 0, or say that it does not apply.
NOT RUN: make, the full gate, other packages, the linux tests (the pre-existing internal/venue Mntfromname failure) and python.
