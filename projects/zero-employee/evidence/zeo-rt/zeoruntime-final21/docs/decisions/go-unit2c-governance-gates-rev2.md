# Go Unit 2C — operational governance gates, revision 2

Date: 2026-08-30
Scope: Unit 2C operational-governance compatibility policy
Predecessor: `docs/decisions/go-unit2c-governance-gates.md`

This append-only revision retains the prior decision and adds the review
recency contract made concrete by the F1 corrective packet.

## Purpose

Unit 2C evaluates a proposed merge through independently attributable session,
review, repository-settings, and post-merge evidence. It produces redacted,
deterministic receipts; it does not invoke a provider merge API or change a
branch.

## Merger identity compatibility policy

The merger is the session author. `BuildAuthorization` accepts a merger only
when its complete `ReviewIdentity` is exactly equal to `Session.Author`:
instance ID, role, and GitHub login must all match. A reviewer cannot become
the merger, and a different Master identity cannot reuse the session's review
evidence.

This is a Unit 2C compatibility policy for the current session model, not a
claim that GitHub's merge actor is independently observed or enforced by a
provider API. The provider-observed reviewer remains independently bound in
the review evidence; the merger identity is the local session identity that
requests authorization.

## Review recency and exact-head evidence

For a reviewer, the provider selects the latest substantive review rather than
returning an earlier requested review with a supersession flag. `APPROVED`,
`CHANGES_REQUESTED`, and `DISMISSED` are substantive; comment-only and pending
entries do not replace the current substantive decision. Selection is ordered
by provider `submitted_at`, with review ID as the equal-time tiebreaker.

The selected review's ID, decision, reviewer, reviewed head, and RFC3339
submission time are canonical evidence and therefore digest-bound. Malformed
or ambiguous substantive recency fails closed. A latest refusal reaches review
authorization as that refusal (`review.not_approved`); it cannot be laundered
by a stale approval or a later comment. The review still must name the exact
session head and the independently configured reviewer.

## Repository settings: availability versus enforcement

The GitHub provider observes three repository-level availability facts:

- `allow_merge_commit`;
- `allow_squash_merge`; and
- `allow_rebase_merge`.

All three must be present in the provider response and are normalized into
`MergeSettingsEvidence`. Their values are included in the settings digest, so
any later change is detected when prepare-merge re-observes the repository.

The enforced strategy is narrower: Unit 2C requires merge-commit availability
and a `MERGE_COMMIT` policy strategy. Squash and rebase availability are
observed and digest-bound compatibility facts, not independent authorization
requirements. Post-merge verification then requires a two-parent merge commit
whose second parent is the reviewed head; squash and rebase outcomes cannot
satisfy that exact-head proof.

Unit 2C does **not** read, configure, or claim enforcement of GitHub branch
protection rulesets. A repository can have settings that advertise an
available merge method while a branch ruleset imposes additional constraints.
Those constraints remain provider-side enforcement outside this implementation.
The local authorization says only that the observed availability facts matched
the recorded evidence and the Unit 2C exact-head contract; it does not replace
or certify the provider's ruleset evaluation.

## Evidence lifecycle

An authorization captures the normalized settings digest. Prepare-merge
re-observes the same three settings and refuses `settings_drift` when any
digest-bound value differs. Refused decisions cannot persist authority, and a
successful authorization is still insufficient without post-merge proof of the
actual merge topology.

## Non-goals

This unit does not introduce actor provisioning, Python seat launch or
retirement, provider-side ruleset administration, merge execution, or a Unit
3 runtime. Unit 3 remains blocked until Unit 2C and Unit 2D are independently
closed under their governing decisions.
