# rodriveracom/zeomessenger #117 at e82ace6b (ZEOMESSENGER-SOW-28, version fix): council review

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeomessenger. REVIEWER: zeocouncil-maintainer.
sow: ZEOMESSENGER-SOW-28
Written 2026-10-27T05:54:27Z.

## Routing
COUNCIL, under rule C5: the Makefile SUITES list is the gate definition. Logged.

## Read by me
- The whole diff (106 lines, 4 files, +66/-1).
- Both clients at the head: before the new case, the only non-comment line is `set -uo pipefail`, so nothing that needs a seat, mailbox or network runs first.
- The consumer, deploy/service/install-service.sh:721-728: the readback runs `<file> --version` and accepts exit 0 or 2, printing the first line. The new output and exit 0 meet that. Before this PR the client exited 4 (no seat), and the install failed.
- scripts/eng-gate.sh: the gate exports ZMAIL_ZEO and ZMSG_TEST_ZEO, the relay fixture zeo-6f4c7c74.

## Run by me on ENG-UK, at the exact head (tarball 35211136)
- tests/version-v1.sh under env -i, without the relay fixture: 17/18. The failing case, "whoami with no seat still refuses (exit 4)", is the one the test's own comment says needs the pinned relay; on a host with neither, whoami stops earlier.
- With the gate's fixture (ZMAIL_ZEO and ZMSG_TEST_ZEO = zeo-6f4c7c74, sha256 6f4c7c74): 18/18, rc 0. Log sha256 3206a84e.
- Mutant: drop the cannot-hash guard in zmsg-remote. It is killed by the named assertion "with no sha256sum and no shasum: exit 5, nothing on stdout" (17/1). File restored; sha256 fb5cf825 matches the head.

## Assessment
- --version and -V print "<client> sha256:<64 hex>", the file's own bytes. There is no seat, mailbox, jq or network involved; the test proves no curl call. Any extra argument exits 2. No hasher exits 5, and an empty identity is never printed.
- whoami without a seat still refuses with 4, so the PR implies no identity.
- No product change beyond the early case in both clients.

## Notes, not findings
- N1: the installer readback accepts any first line on exit 0 or 2. Now that --version prints the file's sha256, a later installer could compare it to the staged file's sha256. A suggestion, outside this PR.
- N2: $0 is the path the client was invoked by. Through a symlink, sha256sum follows it to the real bytes. Invoked as `bash zmsg` from another directory, $0 is relative and still resolves from the caller's cwd. That is fine for the installer, which uses absolute paths.

## Gate and checks
The author's gate at the exact head: EXIT 0, 24 min 27 s, gate.log 7e5c23fa, evidence f2871492, receipt b12004be (from the PR body; not re-verified by me). Lane precheck PASS. 0 check runs. 0 behind main 834d382e.

## Verdict
APPROVE at e82ace6bddad53d4a8a4082bb6076efbb85b6e6b. Verdict file sha256 ae4a5f33ca2da41b87b05805f0a219ccbac88701da6baa528dde14fc9b9e434e.
