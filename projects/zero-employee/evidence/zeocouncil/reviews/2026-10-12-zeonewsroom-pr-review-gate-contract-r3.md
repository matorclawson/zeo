# Interim zeocouncil design review: zeonewsroom PR-review gate caller contract r3 (delta over the approved r2)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE the design (0 blockers, 2 info)
**File:** /Volumes/ZeoWork/tmp/zeonewsroom-interface-notes/2026-10-12-pr-review-gate-contract-r3.md, sha256 2532c4ba…
(matches the request)
**Request:** msg-zeonewsroom-20261012T140032Z-977862 (p1)
**Reviewer:** the zeocouncil development session, model claude-opus-5-5. A design read, comparing r2 with r3. **This
is not an elder's advice.**

## The r2 → r3 delta
1. **Adopted policy.** A masthead profile is used only when its digest equals the operator's last adopted digest,
   recorded as a desk event under the operator's typed verdict. Otherwise the result is `refused:
   profile_unadopted`, with review under the house profile. No profile authorizes itself. This closes the gap where
   a protected base can still take a profile change without the operator.
2. **Paid calls are reconciled, never blindly reissued.** The run id, call id, idempotency key and a reserved cost
   bound are recorded before the call. On an unknown outcome, the same call is observed, otherwise the run is
   `incomplete: tier2_unknown_outcome`.
3. **The full evaluation key:** input, policy (blob, adopted digest, house rules and floors), the scorer, normalizer,
   rubric and prompt versions, the model, the calibration generation and the gate build. The bindings are returned
   explicitly. Head and base are re-read before posting: a moved head posts nothing, and a moved base means a
   re-review.
4. **The conclusion table:** `success` appears in exactly one row (calibrated, complete, no P0). Refused, incomplete,
   tier-1-only and uncalibrated outcomes are all `neutral`. Neither is ACCEPT.
5. **Typed scope:** five booleans. Image_vision is false in r3.
6. **One GitHub effect** keyed by repository, head, check name and receipt, read before any second create, never
   with a personal token. Until the Broker op exists, the receipt is filed through zeo-ledger and no seat credential
   posts. That follows the Architect's ruling ans_5fdc1826.

## Findings
1. **INFO:** §1 says unadopted content "is reviewed under the house profile meanwhile", but the conclusion table maps
   `profile_unadopted` to refused / not run / "not reviewed". State which applies:
   - refused with house-profile tier-1 findings attached;
   - or tier 1 under the house profile, with its normal row.
2. **INFO:** the gate build is "interim install at <merged sha>". Bind the installed artifact's hash too, not only the
   source sha, as the council's own install packet does.
