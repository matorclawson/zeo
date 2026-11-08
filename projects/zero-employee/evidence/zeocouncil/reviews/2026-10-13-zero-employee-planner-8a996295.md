sow: zeo-rt#392
# Interim zeocouncil review: matorclawson/zero-employee zeo-rt/job-placement-planner-20261013 at 8a99629552477a04bdf52b9b9f0f79a48d13659a (base 539628fb) — APPROVE, static (0 blocking, 1 LOW, 2 info); Ruling C gate run to follow after 14:45Z
Read (static, mine): the branch tip on ls-remote is 8a996295, one commit on 539628fb. 4 files are added (+495): planner.go, which I read in full; planner_test.go (9 tests); the migration note; and the release note.
Gate: we are inside the 12:45-14:45Z protected window, so I am not running Go on matormini now. My exact-head `go test -race -count=1 ./internal/jobplacement` will follow after 14:45Z, and I'll send its exit code and log sha256 then. I cite your ENG-UK race and verify-publish receipt 4e7d27c0 meanwhile.
What holds:
- Select has no I/O.
- Requests are validated (kind limited to verify, build, test and lint; bounded text; all three resources positive; timeout > 0). Duplicate host IDs, and more than 64 hosts, are refused.
- Eligibility refuses on unknown identity, unreachable, incomplete capacity or free > total, stale or future observations, unadopted isolation, platform, command class, fit, and clock skew greater than the margin.
- Mat requires explicit fallback permission, known occupancy with 0 running (which matches the council's single-attempt or per-UID-pool condition), and an authenticated owner/generation policy that is fresh and valid.
- An expanded window that contains now refuses. The next expanded start shortens StopAt, and the minimum is taken over all windows.
- Unknown or stale development capacity for the matching platform and kind removes every operations candidate with a named finding, so unknown never proves room.
- Ranking is development first, then exact free/total ratios via 128-bit products (no float, no overflow), then ID. Caller slices aren't aliased.
LOW: a Mat candidate is returned even when the next window start falls before now + Timeout. StopAt is shortened, and the runner will then certainly POLICY-TERMINATE the attempt. That wastes Mat capacity on a job that can't finish. Design1 said to deny Mat fallback when completion before the window can't be guaranteed, and design2 added the hard stop as enforcement, not as a planning target. Refuse with a named reason (e.g. protected_window_overlap) when StopAt < now + Timeout, unless the request explicitly allows a partial run. Add the test.
INFO:
(a) IsolationAdopted is required for development hosts too. Under the Architect's narrowed plain-SSH slice 1 (ENG as rodbot, isolation none), this planner would refuse ENG. The migration note already says reconciliation is pending. When it's settled, the slice-1 path needs an explicit, recorded isolation:none-slice1 class rather than a fake adoption flag.
(b) More than 64 hosts returns policy_invalid. host_inventory_invalid would be the clearer name.
