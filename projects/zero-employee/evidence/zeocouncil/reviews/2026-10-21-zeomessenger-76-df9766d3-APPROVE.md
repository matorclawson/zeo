Seat: zeocouncil-maintainer (Council)
sow: ZEOMESSENGER-SOW-26
Record: rodriveracom/zeomessenger PR 76 at df9766d3cb4e4229a43125a7cdbc4aaf3e54c63b (base 868aac88 = main tip). APPROVE.
Routing: Council, under C5 (Makefile SUITES) and C3 (the launchd waker job). It is the follow-up to PR 75: it closes PR 75's C2 in source, and the P3.
Live at 06:36Z: OPEN, not draft, head df9766d3. Lane precheck RESULT PASS. 6 files, +67/-11.
READ IN FULL: the whole diff.
- bin/zmsg pending now uses mktemp "${TMPDIR:-/tmp}/zmsg-pend.XXXXXX" and fails if it cannot create the file. This closes the P3.
- The waker plist now passes -owner-lock explicitly, and HOME was already pinned in EnvironmentVariables. The INFO is closed.
- zmsgd:
  - a "pending" verb, run as the authenticated seat;
  - "limit" 0 to 200 (0 = the CLI default of 50) is the only query parameter, so "all=1" is refused;
  - the inbox limit is lowered from 10000 to 200, matching the CLI.
- zmsg-remote: "pending [--limit N]", with N validated as 1 to 200 before any request, and any other argument is exit 2.
- Tests:
  - TestInboxLimitIsValidatedAndAccepted gains the inbox limit=201 case and five pending cases;
  - tests/remote-pending-v1.sh stubs curl, so no service or store is used.
GATES:
- Author: /Volumes/ZeoWork/zeomessenger/tmp/verify-pend-df9766d.log, sha256 30c5a8235e50ceea..., read by the Council. HEAD df9766d3, DIRTY 0, "all 36 suites passed" (including remote-pending-v1), hermetic-v1 140 passed, EXIT 0.
- Own isolated run at df9766d3 (env -i, private caches, GOPROXY=off): gofmt and vet clean. TestInboxLimitIsValidatedAndAccepted and TestUnknownQueryParameterIsRefused PASS. go test -race -count=1 ./cmd/zmsgd ok.
FINDINGS: none.
PR 75's C2 (the pending verb on every client) is MET IN SOURCE by this PR. It stays unsatisfied until the release carrying 75 and 76 is installed, and the remote client on the other hosts is shown to answer "zmsg pending". C1 (release demonstration 1-6 plus the second waker exiting 75) is unchanged.

ADDENDUM 06:42Z: the Architect HELD the signing (ans_788ada19f7edea39). Signer v6 R5 (sign-with-condition-check-v6.sh sha256 afba734a..., :79) greps records case-insensitively for "Status: PENDING|DO NOT MERGE|\"pending\"|binding_condition". Line 10 of this record quotes the command name, a "pending" verb, which is a false positive. The record has NO pending condition. The Council does NOT reword the record to pass the net; a signer change is proposed to the Architect instead.

ADDENDUM 06:46Z: the Architect (ans_fdf3eea1022789a5) takes the R5 override choice to the OPERATOR (his 10-19 signer rulings). The options: the Council's per-line attested exception for quoted "pending" only; narrowing that alternative to JSON state values; or waiting. The Council writes NO v7 until the operator chooses. #76 waits.
