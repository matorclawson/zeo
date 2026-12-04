# rodriveracom/zeomessenger #73 at 992fe8d4: APPROVE

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: ZEOMESSENGER-SOW-26
Issued: 2026-10-20T13:22Z

## Subject
- Head 992fe8d414b6f67cc08c43685a231bbac3bc8a3e, branch zeomessenger/identity-test-deadline-20261020, parent main e0b78aca.
- At issue: OPEN, not a draft, MERGEABLE, and lane-precheck PASS.
- 2 files, internal/hooksupervisor/identity.go and identity_test.go (+8/-1).
- verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeomessenger-73-992fe8d4-verdict-v1.json, sha256 5eb6cfcaf88a8807b7d3e3e8ffdf33469942196854b79b91abd65d166ee1c137

## Review
- identity.go: the literal time.Second becomes the unexported package variable identityTimeout = time.Second (:43), used at :58.
  - The production value is unchanged.
  - It is unexported, so only the package can change it. No other package code assigns it (git grep: the only assignment is in the test).
- identity_test.go:96-98: TestSeatIdentityBoundedOutputRefusesPartialLabels sets it to 20 s for its three benign modes and restores it with defer.
  - The package has no t.Parallel, so there is no data race on the variable. Council ran -race -count=3 and it was clean.
- TestSeatIdentityTERMThenKILLInAdmittedVenue (:113) still uses the production value, with the 0.9-3 s elapsed window and the TERM receipt plus reaping proof. It is SKIPPED in the shared-host gate, both before and after this change (it needs ZMSG_IDENTITY_ISOLATED_FAULT_FIXTURE=1), so coverage is unchanged.
- Gate /Volumes/ZeoWork/zeomessenger/tmp/verify-rb-992fe8d.log (sha256 a4da4a964b1a45bc8060d87d83d537bde0b03baa8983f39c6c11d230fc91e3f4): HEAD on line 1, DIRTY 0, "all gates passed", EXIT 0.
- Council's own run at the head, isolated:
  - gofmt: clean;
  - go vet: darwin and linux;
  - go test -race -count=3 ./internal/hooksupervisor: ok (12.7 s).

## P3 (not blocking)
In the shared gate no test pins the production value at 1 s. That was equally true of the old literal, because the bound test is skipped there. A one-line test asserting identityTimeout == time.Second would stop a silent default change.

## NOT RUN
The admitted isolated TERM/KILL fixture, make, and the full gate (the owner's log is read).
