# zeocouncil PR #42, round 3 review at 609f68d1

**Verdict: CHANGES.** The round-2 P1 is fixed, but the fix brings in one P2 regression.

**Ancestry:** 609f68d1 is a fast-forward from a4d30dd4. It adds two commits: ee46e253 (setters come only from the first round, and a held replay answers held) and 609f68d1 (a test).

## Findings

**P2, a regression: a held head keeps a success status.** The lines are lane.go:574 (`if !wrote { return nil }`) and lane.go:373, with the claim at AGENTS.md:88-90.
- Scenario: an elder re-conditions an approved head, the held line is written, and the pending post gets a GitHub 502. The serve retries, and the new replay path answers held without posting anything. Reconcile then sees `wrote=false` and skips the post.
- Result: council/approve stays `success` on a held head, with no further repair.
- Probe M shows it: at a4d30dd4 the status ended `pending`; at 609f68d1 it ends `success`.
- zeomerger still refuses the head because of the held line. A person merging by hand, or branch protection, still sees green.
- Possible fix: journal a marker once pending is posted for a hold, and re-post only while that marker is missing. Or make the replay path call postPending.

**P3: replays answer held on a merged head.** The lines are lane.go:373 and 899-907. A re-condition on a merged head is refused as `withdrawn`, but holdOnConditions has already journaled the Conditioned row. After that, both the re-conditioning set and the original approval, when replayed, answer `held` for a merged head. At a4d30dd4 both were refused. Nothing is written in either case.

**P3, by design: setters are frozen, which can strand a condition.**
- A second voice that sets the same condition in a later round can never sign its evidence (probe N). If the first setter is gone, only a veto clears the head.
- While A's re-condition hold stands, B cannot add its own condition: it is refused as `consultation_state` (probe V). This also happens at a4d30dd4.
- A copy made in the same set still makes a co-setter (probe L, documented at AGENTS.md:76).
- Setters cannot be impersonated, because they come from signed key identities.

## What I verified
- `go vet` is clean and `go test -count=1 ./...` passes.
- `make verify` passed fmt-check, vet and test. The mutation stage did not finish: I stopped it after about 23 minutes, so it is **not verified**.
- I ported probes E, G, I and J, and added probes E2 (three rounds), E3 (a copy made through a re-condition), L, M, M2, N, T, U and V.
  - E, E2 and E3 are fixed: the copier gets `not_approver`.
  - G passes: the replay answers held.
  - I behaves as the docs say: a re-condition with mixed phases is held, and a deploy-only one is refused.
  - J passes: reconcile does no status read for a hold already in the register.
  - T passes: a replay after a veto is refused as `withdrawn`.
  - The sensitive quorum holds.
- **Not verified:** the mutation score, and how the serve's real retry and timing behave beyond the fixtures.

The probe file is `repo-probe/internal/lane/probe_r3_test.go`.
