---
genre: principal-disposition
project: zero-employee
scope: "delivery:candidate-freshness; provider:review-reanchoring; github-app:APP-V0-D"
created: 2026-09-03
updated: 2026-09-03
status: ACTIVE
authority: "Principal zep4 disposition of the exact-head Sparring review of brief 47; architecture delta only, with no implementation, provider-setting, credential, merge, or branch-mutation authority."
correlation_id: corr_delivery_candidate_freshness
source_brief: projects/zero-employee/briefs/47-principal-delivery-candidate-freshness-and-review-deadlock-disposition-2026-09-03.md
source_brief_sha256: 184053e7838d3ff975221c986327888371c32d4a98756aee502622897879b8df
source_reviewed_head: 7dfd6d14e446a827fe6782d6ab4fe7541c62080a
source_integrated_head: 69bf1723166a92ddc8596a214269cf4022ba27f9
source_merge_commit: e2086aa70b125dabc5da27d6a0c1ef81ec791d2c
review_message: msg_99f7d99d-c53a-4120-955c-38566d323dd8
review_correction_message: msg_5fd1b5a7-cd20-4ad7-86e7-56324053b38d
supersedes_for_execution: "brief 47 sections 4.2, 4.3, 4.4, 5, 6 and 8.6 where this disposition is more specific"
related_programs: [APP-V0, Unit-2C]
---

# Principal disposition — Brief 47 closes with review-reanchoring made explicit

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `ACTIVE`

## Outcome

The architecture in brief 47 is accepted with the five operative Sparring deltas
below. The merged brief remains an immutable historical input; this append-only
disposition governs implementation where the two differ.

The central correction is:

> GitHub provider review state is mutable navigation. A ZEO review envelope bound
> to the head the reviewer actually read is the review of record.

A provider `update-branch` can create a new head and rewrite an existing review's
`commit_id` onto that later head while retaining the earlier `submitted_at`. That is
not preservation of exact-head review. It is review re-anchoring. A rebase and an
update-branch therefore fail differently: the former can dismiss the provider review;
the latter can leave a provider artifact that now names bytes the reviewer never read.
Neither behavior permits inference about reviewed bytes.

This disposition closes the Brief 47 architecture review. It does not release an
APP-V0 D clock. The consolidated dependency map still governs execution: finish the
current T0 RESTING-DRY-RUN integration gate, then obtain the separately required
exact-head RIM0 release and complete RIM0 before APP-V0 D.

## Ground verified before disposition

Brief 47 is integrated on corpus trunk through merge commit
`e2086aa70b125dabc5da27d6a0c1ef81ec791d2c`. Its digest on trunk is
`184053e7838d3ff975221c986327888371c32d4a98756aee502622897879b8df`, equal to
the digest reviewed by Sparring.

The review bound head `7dfd6d14e446a827fe6782d6ab4fe7541c62080a`; the PR later integrated head
`69bf1723166a92ddc8596a214269cf4022ba27f9`. A path-scoped diff over brief 47
between those heads is empty. That proves byte identity for this document; it does
not make the provider's mutable review record evidence of what Sparring reviewed.

The merged brief still contains the undisposed sentence that rebase and provider
update both invalidate all prior exact-head review and authorization, still says
"eleven" where probes 25 through 36 total twelve, and contains no re-anchoring or
`commit_id` treatment. This disposition supplies the missing operative layer.

## H1 — store filed review identity separately from provider review state

The candidate/authorization model must retain distinct facts:

```text
review_message_id
reviewer_seat
reviewer_filed_head_sha
reviewed_paths_digest
provider_review_id
provider_reported_commit_id
provider_submitted_at
provider_observed_at
review_transfer_receipt_id, if any
```

`reviewer_filed_head_sha` comes from the reviewer's immutable, linted envelope. It
cannot be populated or overwritten from `reviewDecision`, the reviews API, a PR head,
or the current candidate head.

After any head-changing operation, APP-V0 compares the filed head, current head and
provider-reported `commit_id`. Inequality emits `candidate.review_reanchored` and
blocks check emission, authorization and merge until one of two paths completes:

1. the reviewer issues an explicit transfer receipt under RULING-421 H3 after
   byte-identity proof over the reviewed scope; or
2. the reviewer files a fresh review envelope bound to the new exact head.

There is no implicit transfer. A provider approval that follows the head is historical
provider data, not authority over the new candidate.

## H2 — connect machine state to RULING-421 seat conduct

Brief 47 and RULING-421 own adjacent layers, not competing mechanisms.

- RULING-421 governs actor conduct: freeze, ask, and explicitly transfer only after
  proving reviewed-tree identity.
- `DeliveryCandidateRecord` governs machine eligibility for the same event sequence.

APP-V0 D cites and consumes RULING-421 H3. It does not restate or weaken that ruling,
and RULING-421 does not replace the candidate state machine. A machine transition to
review-transferred is admissible only when it names the reviewer's filed transfer
receipt and the proof it accepted.

## H3 — all twelve probes are in scope

Brief 47 section 8.6 is read as **twelve** probes, numbered 25 through 36. Probe 36,
the negative-authority test, is mandatory and may not be lost through the original
undercount.

The APP-V0 D acceptance report enumerates all twelve by number. A total count without
the numbered list is insufficient. Each refusal probe carries a known-good control,
and its decisive comparison must first be removed or inverted so the test is observed
to fail before the repair is credited.

## H4 — observe policy only through the sanctioned rulesets surface

The sanctioned GitHub observation surface for the policy digest is:

```text
GET /repos/{owner}/{repo}/rulesets/{ruleset_id}
```

The legacy branch-protection endpoint is not a fallback at the accepted permission
floor. A 404 or other refusal there cannot be interpreted as an absent or unchanged
policy and cannot justify requesting administration permission.

APP-V0 records the provider endpoint, ruleset identifier, observation instant and
response digest used for each policy observation. An unreadable required field fails
closed with a specific diagnostic; it never silently disappears from the digest.

## H5 — policy fields carry readability, not merely values

Each policy field is represented as a value plus an observation state such as
`READABLE`, `UNREADABLE`, or `ABSENT_CONFIRMED`. In particular, an empty
`bypass_actors` array is not enough to prove that no bypass actor exists unless the
observation proves the field was readable at the accepted permission floor.

Changing readability changes the canonical policy digest. A previously readable
field becoming unreadable is policy drift and refuses effect; it cannot certify as the
same empty value.

## Additional implementation constraints retained from the review

Candidate freshness intentionally imposes a refresh tax on a fast-moving trunk.
Repeated `REFRESH_REQUIRED` is expected behavior when protected main advances, not a
controller malfunction and not grounds to weaken protections.

One provider dismissal invalidates the candidate generation. There is no
"transient dismissal" exemption: even byte-inert head changes alter last-push and
provider-policy facts that must be re-established.

`merge_base_sha == current_target_sha` remains a pre-review eligibility predicate.
Review transfer, when lawful, cannot cure a stale merge base, changed lease, changed
policy or changed reviewed-path digest.

## Required APP-V0 D acceptance additions

In addition to brief 47 probes 25 through 36, the existing probe descriptions must
exercise these facts rather than merely store their fields:

1. Create a filed review at head A, perform a provider update producing head B, and
   return a provider review whose `commit_id` is B with the original submission time.
   APP-V0 emits `candidate.review_reanchored` and refuses effect.
2. Supply provider `reviewDecision: APPROVED` and matching current `commit_id` B while
   the filed envelope binds A. The refusal remains; provider agreement with itself is
   not review evidence.
3. Prove reviewed-path byte identity from A to B but omit the reviewer's transfer
   receipt. Effect remains unreachable.
4. Add the valid reviewer transfer receipt and its path-scoped proof. Transfer becomes
   admissible without claiming the reviewer read B.
5. Change one reviewed byte between A and B. Transfer refuses even when the provider
   reports approval.
6. Return an empty bypass list without proving field readability. Policy certification
   refuses; the readable-empty control succeeds.

Every refusal probe includes its aligned control and is demonstrated to fail when its
decisive comparison is disabled.

## Sequence and ownership

1. Brief 47 review is closed by this disposition; no new architecture review round is
   required for these five adopted deltas.
2. Runtime Master incorporates this disposition into the eventual APP-V0 D SOW and
   implementation task without minting a second review-state model.
3. Sparring reviews APP-V0 D at its exact delivered head, including the re-anchoring
   fixture and the complete numbered acceptance battery.
4. Existing dependency-map order remains binding. This disposition neither bypasses
   the current T0 integration gate nor grants the later RIM0 or APP-V0 D clocks.
5. No provider setting, credential, merge, branch refresh or implementation effect is
   authorized here.

## Attestation boundary

This disposition accepts the reproduced behavior recorded in the two Sparring
messages and the byte identity independently verified above. It does not generalize
GitHub's undocumented internal implementation beyond the observed behavior. APP-V0
must detect the resulting observable state and fail closed without relying on a theory
of why the provider produced it.
