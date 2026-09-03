---
genre: principal-recon
project: zero-employee
scope: "delivery:candidate-freshness; provider:review-invalidation; github-app:APP-V0-D"
created: 2026-09-03
updated: 2026-09-03
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 disposition under Operator direction; architecture and acceptance deltas only, with no implementation, provider-settings, merge, or deletion lease."
correlation_id: corr_delivery_candidate_freshness
org_provider_main: ded5fc7f65fcc1183795219b96a9368c3f0be24a
work_provider_main: c0732cea5ade754fe7abc07e604cedd185503c1d
external_evidence:
  - "rodriveracom/org-rasahq PR #9 head 8056e4e2b979f020811a7ea95420880efbee176b"
  - "rodriveracom/org-rasahq PR #10 merge ad1dd71383d7d2eb30829da57aea74cc9037c9ec"
  - "rodriveracom/org-rasahq PR #11 head 7752cd58c8fdba85022a4ddf5435a18b76f1be75"
related_programs: [APP-V0, Unit-2C, APP-V1]
---

# Principal disposition — fresh delivery candidates, not approval retry loops

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

The Rasa Community Resources finding is accepted as a real delivery failure class
and becomes a mandatory APP-V0 Section D fixture. The protective rules remain
enabled. ZEO must make a stale candidate structurally unable to reach review,
authorization, check emission, or merge.

The governing rule is:

> Review is requested for a candidate generation, not for a floating pull
> request. A candidate is eligible only when its exact delivered head is based
> on the freshly observed protected-target head. Any movement or review
> dismissal invalidates that generation. ZEO regenerates; it never retries an
> approval against unchanged bytes and unchanged base facts.

This is an amendment to the existing APP-V0 delivery path, not a second PR
doctor or rival controller. Section B already refuses base drift after prepare;
Section C already binds App-owned checks to the exact head and authorization
digest; Section D already requires an exact-head merge and reconciliation. The
missing mechanism is **candidate normalization before independent review**, plus
provider-policy drift and dismissal-event admission in the same state machine.

No App or actor is authorized by this brief to rewrite a branch, alter a
ruleset, approve a PR, merge a PR, or weaken review requirements.

## 1. Hard-byte finding reproduced

At the incident boundary, org-rasahq PR #9 had four different load-bearing
facts:

| Fact | Exact value |
| --- | --- |
| PR head | `8056e4e2b979f020811a7ea95420880efbee176b` |
| PR-reported `baseRefOid` | `64ea831fa00724ec8b3fc00790a9824124ae2e8b` |
| then-current protected `main` | `7e22895c02a10d9af705af66e9082a0c0a601b97` |
| actual Git merge-base of head and then-current main | `b26c2e4a31411291b2d4ee606a4da61abe532a7a` |

GitHub's timeline records three automatic dismissal events:

| Approval | Submitted | Dismissed | Delay | Provider reason |
| --- | --- | --- | ---: | --- |
| `5097057345` | 02:10:19Z | 02:10:22Z | 3s | `The merge-base changed after approval.` |
| `5097104301` | 02:18:56Z | 02:18:57Z | 1s | same |
| `5097137662` | 02:24:21Z | 02:24:24Z | 3s | same |

The second approval was genuinely submitted by `matorclawson`; absence of an
approval was not the failure. The target branch's last movement before the loop
was PR #8's merge at 02:09:58Z. Re-approval against the same PR head did not
change any fact capable of making the candidate fresh.

The replacement PR #10 was created after rebasing onto the then-current target.
At its eligibility boundary, PR base, live target, and merge-base were aligned at
`7e22895c02a10d9af705af66e9082a0c0a601b97`. Its approval was not dismissed,
and it merged at 02:29:57Z as
`ad1dd71383d7d2eb30829da57aea74cc9037c9ec`. PR #9 was then closed as
superseded. This controlled comparison supports the freshness cure.

The exact provider ruleset currently records:

```text
dismiss_stale_reviews_on_push = true
require_last_push_approval = true
require_extra_approval_for_unattributed_changes = true
required_approving_review_count = 0
allowed_merge_methods = [merge]
bypass_actors = []
```

The ruleset's `updated_at` is 02:20:06Z, inside the incident, and the captured
finding records that the approval count was previously one. The bytes prove the
setting changed; they do not prove who changed it or why. The later dismissal
at 02:24:24Z proves reducing the count did not cure the observed loop.

The Rasa finding itself is durable at org-rasahq PR #11, head
`7752cd58c8fdba85022a4ddf5435a18b76f1be75`. It is not yet integrated and must
not be described as fleet-visible law.

## 2. Epistemic correction to the finding

The finding correctly limits its attestation, and this disposition preserves
that limit. The bytes establish divergence, repeated dismissals, and an aligned
replacement that did not dismiss. They do **not** expose GitHub's internal
evaluation algorithm or prove that the static divergence alone caused every
dismissal.

GitHub's current ruleset documentation says approving reviews can be dismissed
when a merge base introduces new changes, and defines the merge base as the last
common ancestor. It does not document the exact observed immediate-repeat state
machine. Therefore:

- the provider reason is evidence that GitHub classified the review as stale;
- the controlled comparison is sufficient to require candidate freshness;
- `baseRefOid` is recorded as provider evidence but is not treated as Git's
  merge-base;
- ZEO computes or independently verifies the actual merge-base;
- no doctrine claims undocumented GitHub internals as fact.

Primary provider references:

- https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets
- https://docs.github.com/en/rest/pulls/pulls

## 3. What APP-V0 already catches

Work main `c0732cea5ade754fe7abc07e604cedd185503c1d` already carries:

1. `DurableAuthorityInput.CurrentBaseSHA`.
2. Refusal `authority.base_changed_since_prepare` when live base, Unit 2C
   session base, and `PrepareMergeRecord.BaseSHA` differ.
3. Probe 2, which constructs a changed base after preparation and requires
   refusal.
4. `zeo/integration-authorized`, whose deterministic facts include the head,
   base, target, strategy, expiry, lease IDs, and authorization digest.
5. Section C re-fetch of both App-owned Check Runs at the exact head before
   merge.
6. Section D's specified `PUT .../merge` request with the authorized `sha` and
   merge method, followed by reconciliation and Unit 2C certification.

Those controls would refuse PR #9 **after** a correct preparation captured live
base. They do not yet guarantee the branch is current **before review**, do not
record actual merge-base or provider-policy generation, and do not consume
review-dismissal events. Asking for review first can therefore still waste the
review and tempt actors into a retry loop before Section B refuses.

## 4. Required model delta

### 4.1 One candidate-generation record

Extend the existing Unit 2C preparation/delivery model; do not mint a parallel
authorization object. The smallest admissible representation is a versioned
`DeliveryCandidateRecord` referenced by the existing authorization and
preparation records:

```text
repository
pull_request_number
target_ref
delivered_head_sha
provider_base_ref_oid
current_target_sha
merge_base_sha
changed_paths_digest
provider_policy_digest
observed_at
generation
```

`provider_base_ref_oid` is observation, never a substitute for
`merge_base_sha`. The candidate is `FRESH` only when:

```text
merge_base_sha == current_target_sha
delivered_head_sha == trusted_remote_ref_sha
changed paths remain within the lease
provider policy equals the governed expected policy
```

Otherwise it is `REFRESH_REQUIRED`, and the review request, authority receipt,
App Check Runs, and merge effect are unreachable.

### 4.2 Refresh is author work in APP-V0

APP-V0 does not gain branch-write or force-push authority. It emits a typed
`CandidateRefreshRequired` with the observed tuple. The delivering Master
refreshes the isolated session branch under its existing branch lease, runs the
full gate on the new head, and submits a new generation.

GitHub exposes `update-branch` with `expected_head_sha`, but using it requires
pull-request write authority and creates a new head. That is a separately ruled
capability, not an implicit extension of the merge App. Rebase versus
provider-update is repository policy; both invalidate all prior exact-head
review and authorization.

### 4.3 Dismissal is invalidation, not a retry invitation

A provider `review_dismissed` event for the candidate invalidates the generation
immediately. One dismissal is enough. ZEO records the event and routes refresh;
it never requests a second approval until at least the head, target, merge-base,
or explicitly reviewed provider-policy generation changes.

The filed ZEO review envelope remains accurate historical evidence at its exact
candidate digest. It does not authorize a regenerated candidate. GitHub
`reviewDecision` remains navigation, never the review of record.

### 4.4 Provider-policy drift fails closed

Preparation records a canonical digest of the provider settings that materially
affect integration, including required review count, stale-review dismissal,
last-push approval, unattributed-change approval, permitted merge methods,
required contexts, and bypass actors where readable.

Immediately before effect, APP-V0 re-observes the policy or validates an
unexpired independently obtained policy receipt. A changed or unreadable policy
refuses with a specific diagnostic. The App has no administration permission and
cannot repair, loosen, or restore settings. A settings change during a delivery
attempt is a governed incident, not an automatic accommodation.

For org-rasahq, restoring `required_approving_review_count` from zero to one is
recommended to that organization's accountable authority. This Principal does
not possess or invent cross-organization ruleset authority.

### 4.5 Repository queue and mutation-boundary recheck

The existing one-queue-per-protected-target decision stands. Every candidate is
rechecked after it reaches the queue head and again immediately before merge.
When candidate A lands, every queued candidate prepared against A's former base
becomes `REFRESH_REQUIRED`; it is not sent to the merge endpoint and no old
approval is retried.

### 4.6 Honest residual race

GitHub's documented merge endpoint fences the expected PR head with `sha`; it
does not expose an expected-base parameter. A target can therefore move between
the final observation and the provider merge transaction.

Section D must not overclaim atomic head-and-base fencing. It must:

1. minimize the interval through the repository queue and immediate recheck;
2. submit the exact head SHA;
3. observe the resulting merge commit;
4. require the permitted parent/ancestry/containment shape against the prepared
   base and head;
5. enter `INCIDENT`, never `CERTIFIED`, if the observed merge shape differs;
6. recover forward without rewriting protected trunk.

A future provider merge-queue packet may eliminate more of this race by testing
the actual merge group. APP-V0 must not silently introduce a second queue.

## 5. Exact diagnostic vocabulary

Generic `BLOCKED` is insufficient. At minimum the controller distinguishes:

```text
candidate.head_changed
candidate.target_advanced
candidate.merge_base_stale
candidate.policy_changed
candidate.review_dismissed
candidate.last_push_approval_missing
candidate.unattributed_change_approval_missing
candidate.required_approval_missing
candidate.checks_not_current
candidate.refresh_required
effect.head_mismatch
effect.observed_merge_shape_mismatch
```

Every diagnostic carries the candidate generation and safe identifiers. No raw
provider body, credential, or model-authored causal attribution enters receipts.

## 6. APP-V0 D acceptance deltas

Add these probes after the existing 24-probe floor. Each refusal probe includes
its known-good aligned control, and each behavioral test is first demonstrated
to fail when its decisive comparison is removed.

25. Reproduce PR #9's shape: target `7e22895c...`, head `8056e4e2...`, merge-base
    `b26c2e4a...`, provider base OID `64ea831f...`; candidate becomes
    `REFRESH_REQUIRED` before review/check/merge.
26. Reproduce PR #10's aligned shape; the candidate is eligible.
27. Advance target after candidate creation; prior review and authorization
    cannot reach check emission or merge.
28. Change head after normalization; prior candidate digest refuses.
29. Feed one `review_dismissed` event; a second approval request against the
    unchanged generation is refused.
30. Change required approvals from one to zero after preparation; policy digest
    mismatch refuses and no settings mutation occurs.
31. Leave unattributed-change extra approval unsatisfied; emit its specific
    diagnostic rather than generic blocked.
32. Satisfy ordinary approval but not last-push approval; distinguish the two.
33. Queue two candidates prepared on one base; landing the first invalidates the
    second before any merge request.
34. Return success from the merge endpoint with an observed merge whose first
    parent is not the prepared target or whose containment omits the accepted
    head; enter `INCIDENT`, not `CERTIFIED` or `CLOSED`.
35. Provider `reviewDecision` remains stale or empty while a durable exact-head
    verdict exists; internal review history remains accurate, but effect
    eligibility still enforces the repository's current provider policy.
36. No branch refresh, ruleset edit, review submission, bypass, second merge
    queue, or retrying approval is reachable through APP-V0 permissions.

The temporary-provider battery must run the exact event order from PR #9, not
only static unit fixtures. The aligned PR #10 sequence is its A/A control.

## 7. Disposition and sequence

1. **Rasa finding:** substantively accepted, with §2's epistemic boundary.
   Integration of its PR #11 remains owned by org-rasahq.
2. **APP-V0:** Section D consumes this brief as an amendment before its SOW or
   implementation clock is released. No parallel PR-doctor packet is created.
3. **Unit 2C:** candidate-generation and prepare records are evolved rather than
   duplicated; Sparring must check this boundary explicitly.
4. **Rulesets:** protections stay enabled. No urgent control weakening is an
   accepted remediation.
5. **APP-V1:** later workspace convergence consumes the final
   `DeliveryCertified` result; it never treats `MERGE_SUBMITTED` or provider
   `merged=true` alone as permission to retire local or remote resources.
6. **Operator:** no recurring approval, retry, merge, or ruleset-repair action is
   designed into the steady state.

## 8. Requested adversarial review

Sparring (zero-employee) is asked to falsify:

1. whether requiring `merge_base_sha == current_target_sha` rejects any lawful
   APP-V0 merge shape we already promised to support;
2. whether candidate generation duplicates an existing Unit 2C object rather
   than extending it;
3. whether a single dismissal should invalidate or whether any safe transient
   dismissal class exists;
4. whether policy digest can be observed with the App's accepted permission
   floor without silently expanding administration authority;
5. whether Section D's direct endpoint can make a stronger base-fencing claim
   than §4.6 permits;
6. whether the eleven new probes reproduce both the incident and its aligned
   control rather than merely checking field presence.

Until that review is disposed, this document grants no implementation clock and
no mutation authority.
