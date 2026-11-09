Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-740
SOW-740 heads bc6b0262 (the N4 fix) and e1a67ad2760e540f94a9ac4760119b8da903d1b1 (tree aea41f88, the source-pin delta): SOURCE ADEQUATE, in the same 740 review, 10:04Z. Council rebuilt and ran them itself.
- Identity: the bundle (6c8b20f8), review-delta.patch (ced6aa82) and source-packet (a6f866b6) match their pins. review-delta.patch is byte-equal to git diff --full-index bc6b0262..e1a67ad2. The history runs a64a9446, then bc6b0262, then e1a67ad2.
- bc6b0262 fixes Council's a64a9446 CHANGES: the N4 cases now use 'invalid worker' and 'invalid revision'. The guard pattern refuses the space, so the cases are real.
- e1a67ad2 updates four paths only:
  - AppQualificationSource 128a27d5f5bb13c51694d04450ec8beeafc35654;
  - the tree 1a24c99a05b55f71c8184807b4816a8e43653367;
  - the bundle efcdfebe;
  - the test_conversation pin 47bcf078. A superseded-source case (the old ef9d, 7e3b and 0b81 pins) is refused in a test.
- Pins Council checked itself, read-only in the zeoapp repo:
  - 128a27d5 is a commit with tree 1a24c99a, a MATCH;
  - test_conversation.py at 128a has sha256 47bcf078557188f125364102145102bc5e27ef94ac621a93d659250000af3183, a MATCH;
  - test_http_journey.py at 128a has sha256 f7b96135, unchanged and a MATCH.
  - The carrier bundle efcdfebe (79605641 B) is NOT verified by Council, because it is not in the inputs.
- Runs, in an isolated env with the module cache read-only: gofmt clean; go vet OK; go test -race of the App tests in internal/localci and internal/service OK.
- Mutants:
  - WorkerID guard removed: KILLED at app_qualification_profile_test.go:65;
  - CurrentRevision guard removed: KILLED at :65.
  - Council's first attempt at these two did not apply (sed found no match), so it was not counted. The rerun applied each mutant, and the diff was confirmed.
NOT RUN: Python, the carrier, the full packages, the full gate, native. Not approved for execution or adoption.
