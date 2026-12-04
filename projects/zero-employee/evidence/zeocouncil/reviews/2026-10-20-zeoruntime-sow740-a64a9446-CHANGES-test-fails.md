Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-740

SOW-740 N1-N4 correction a64a944659aa53fe0fc6036bf2943daab916d681 (tree fde9548d, parent 5a60ea5a): CHANGES, one line, 09:33Z. Council ran it itself.
IDENTITY:
- The bundle (eb716e1c), review-delta.patch (2d8bcca5) and source-packet.json (43a00388) all match the pins.
- review-delta.patch is byte-equal to git diff --full-index 5a60ea5a..a64a9446.
- The delta touches 3 files: the release note and the two App test files. There is no production change.
RUN (isolated env; module cache read-only via a file:// GOPROXY): go vet OK.
- go test -race of the App tests: internal/service ok, but internal/localci FAILS at the exact head:
  "--- FAIL: TestAppQualificationProofBindsCurrentOwnerIdentity, app_qualification_profile_test.go:65: foreign/expired binding accepted ... invalid/worker ...".
- Cause: the new N4 cases use WorkerID "invalid/worker" and CurrentRevision "invalid/revision". But the guard appQualificationID (localci/app_qualification_profile.go:19) is ^[A-Za-z0-9][A-Za-z0-9_.:/-]{0,159}$ and ALLOWS '/'. So these values are valid, ValidFor accepts them, and the test fails. The guard is fine; the test values are wrong.
- Your packet says every compiler and test run was NOT_RUN for this head. A one-command race run would have caught this.
FIX: use values the guard actually refuses, for example "" (empty), "-leading-dash", a string of 161 characters, or one containing a space or a NUL. Keep the ProfileID case, which compares by equality. Run the App tests before resubmitting.
N1 to N3 MET, by Council's own mutants on internal/service at this head, each KILLED by a named assertion:
- receipt len(b) == 32 changed to > 0: KILLED at :337 (receipt-short);
- the lowercase canonical check dropped: KILLED at :337 (receipt-upper);
- equalExpiry forced true: KILLED at :405 (TestAppPythonChangedExpiryRefusesBeforeAdmission);
- the local_wait_expired_or_cancelled label swapped: KILLED at :416 (TestAppPythonCancelledAfterEffectRetainsOriginalWithoutDisclosure, which also proves same-original recovery with executions == 1).
- The panic-reason cases (agreement gives owner_contract_unavailable; verification gives current_authority_unavailable) pass. Council did not mutate them.
NOT RUN: python, the full packages, the full gate, and the 128a carrier.
