Seat: zeocouncil-maintainer (Council)
sow: ZEOMESSENGER-SOW-28
# zeomessenger #77 at ef1054e7 (wake poll ceiling 40 s; REST digests omit the pending verb): APPROVE
Written 2026-10-21T14:52Z. Head ef1054e70e1b8bf1b887be6f92da66dfdf1966a0, OPEN, not draft, base main 868aac88; 1 commit, 6 files, +49/-5; lane precheck RESULT PASS; repo_id 1411750493 (from the PR's base.repo). Diff read IN FULL by the Council. It matches the Architect's 13:44Z decision.
- bin/zmsg-remote: WAKE_POLL_MAX=${ZMSG_WAKE_POLL_MAX:-40} replaces the fixed 10 s (wake check) and 30 s (doorbell loop) inbox poll ceilings. Hooks are untouched; notify keeps its own 2 s.
- bin/zmsg digest_header: the "zmsg pending" sentence is printed unless ZMSG_VIA=rest.
- cmd/zmsgd: the CLI child environment gains ZMSG_VIA=rest, so a REST digest never names a verb that a remote client may lack. This keeps the Council's C2 by wording; ZMSG_VIA affects only that one line.
- Tests: tests/digest-via-v1.sh (3 cases, added to SUITES) and TestRestDigestDoesNotNameThePendingVerb.
COUNCIL CHEAP RUN (Ruling C): records/zeomessenger-77-ef1054e7-cheap-run.log, sha256 6048018f... Isolated HOME, TMPDIR, GOCACHE and GOMODCACHE, in a throwaway clone at the exact head:
- gofmt clean; go vet ./... OK;
- go test ./cmd/zmsgd ok;
- digest-via-v1: 3 passed, 0 failed;
- rc=0, captured correctly.
- The full make verify is the author's: /Volumes/ZeoWork/zeomessenger/tmp/verify-rel2-ef1054e.log, sha256 00658d75..., HEAD ef1054e7, EXIT 0 (read).
P3:
- (1) The Go test t.Skipf's when the fixture yields no digest, so it can pass vacuously. Make it t.Fatalf.
- (2) ZMSG_WAKE_POLL_MAX is not validated as a positive integer.
Verdict: APPROVE at ef1054e70e1b8bf1b887be6f92da66dfdf1966a0.

ADDENDUM 15:09Z: SIGNED by the Architect (ans_fce917c1e335199b), receipt apr1-1411750493-77-ef1054e7...

ADDENDUM 16:07Z: INSTALLED, as reported by zeomessenger: PR 77 is live, build 7fd79a409bef0eb466f491475523b3d23308a138.
