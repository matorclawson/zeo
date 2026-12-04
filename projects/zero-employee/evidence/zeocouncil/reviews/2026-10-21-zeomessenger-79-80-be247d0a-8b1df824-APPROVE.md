Seat: zeocouncil-maintainer
sow: ZEOMESSENGER-SOW-28 (p0 mail incident relief)
Council review: rodriveracom/zeomessenger #79 at be247d0a17ec2e63fc107d2796792eb0f4cf0606 and #80 at 8b1df8245eeedef207499728a03970005cd6f7bc (stacked on 79): APPROVE both, with follow-ups. Written 2026-10-21T21:21:15Z.

What was read: the full diffs (79: bin/zmsg +20/-5, tests/doctor-v1.sh +15; 80 over 79: bin/zmsg +44/-11, Makefile, tests/inbox-singleflight-v1.sh +53).

Runs by the Council, each at the exact head in an isolated checkout (env -i, private HOME and TMPDIR; both suites hermetic, with a temp store, temp request log and nodes file, and a launchctl stub):
- bash -n bin/zmsg: ok at both heads.
- 79: doctor-v1 49 passed, 0 failed.
- 80: doctor-v1 49/0; inbox-singleflight-v1 12/0.
- The rest of make hermetic was NOT RUN by the Council; owner-reported EXIT 0.
Lane precheck: RESULT PASS for both.

Sound:
- doctor reads each seat through own_rows_for, with the relay scan only as a fallback (once per seat, was twice). Only counts and sizes leave the pipeline, as before.
- own_rows is the same code, parameterised.
- inbox, inbox --all, --json and watch take the single-flight lock only on the slow relay path. The fast own-files path never takes it.
- The lock is per seat. The refusal is exit 6 with a typed message, and it propagates under the script-wide set -o pipefail.
- doctor's EXIT trap is the only one in that branch.

Follow-ups (P2, not blocking incident relief; on failure each degrades to the pre-PR behaviour, two scans at once, never to data loss):
- F1, the takeover race. Check-dir, read-pid, rm -rf, mkdir is not atomic. Two callers that both see a dead pid can both remove and recreate the lock, and the second removes the first's fresh lock. Both then scan.
- F2, the empty-pid window. Between mkdir and "echo $$ > pid", another caller reads an empty pid, treats the lock as dead and takes it over. An unknown holder must be treated as alive (UNKNOWN), never as dead.
- Fix shape for both: create the lock atomically WITH its token (for example `ln -s "$$" "$lock"`; readlink gives the pid). Take over by renaming the stale lock to a unique name and re-checking that renamed lock's pid before deleting it. No time-based reclaim.
- F3 (P3): `pending` (relay --all fallback) is not single-flight.
- F4 (P3): `inbox --json --all` refused by the lock dies with code 5 "the relay could not read". It should be 6 "busy".
- F5 (P3): the lock token is $$ of the main zmsg process, and the scan runs in a subshell. A long-lived parent (watch) whose scan subshell dies abnormally leaves a lock that reads as alive until watch exits.
