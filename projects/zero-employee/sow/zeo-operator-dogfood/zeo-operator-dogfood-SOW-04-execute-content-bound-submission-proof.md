---
sow: zeo-operator-dogfood
n: 4
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator PR 579 comments 5561412273 and 5561414016
next_three_acts:
- provision the zero-employee product worktree from the live protected base
- implement immutable proposal identity and content-aware stale refusal tests
- implement voice and text consequence confirmation before GitHub submission
standdown_cause: DOD-MET
standdown_ground: PR 579 implementation clarifications are fully bound in this executable
  handover
supersedes: 3
---

# SOW-04: Execute the content-bound submission proof

**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HANDOVER`

This is the executable handover authorized by the Operator in PR #579 comments
`5561218492` and `5561414016`. No further design round is required. It supersedes
dogfood SOW-03 and carries the review corrections into implementation.

## Authorization validity follows reviewed content

The preview records the base revision and a baseline digest for every target path. A
moving default branch does not by itself invalidate approval.

- If the base revision moves while every target-path baseline digest and the proposed-
  content digest remain unchanged, the runtime may reconcile onto the new base and
  continue under the existing approval.
- If a target path changed, the proposed content changed, or reconciliation would
  produce different reviewed bytes, the runtime withdraws the action and requires a
  fresh preview and approval.
- Unrelated trunk motion remains receipt evidence, not a reason to interrupt the
  Operator.

The approval therefore binds the immutable proposal and reviewed bytes. The base SHA is
recorded for reconciliation and attribution; it is not the sole stale-state predicate.

## Voice parity includes consequence confirmation

A spoken **Submit for review** never executes on recognition alone. Zeo reads back:

> This opens a pull request in zero-employee for review. Nothing is merged or published
> until you approve that separately.

Zeo then asks for explicit confirmation. Only that confirmation authorizes the effect.
A misheard “submit” leaves the proposal unchanged. The matching text path presents the
same consequence before its final confirmation and exercises identical authority.

## One immutable proposal, two distinct continuations

An idempotent retry continues the same immutable approved proposal, logical effect, and
submission identity. It reconciles remote state and cannot create a second branch,
commit, or pull request.

A requested revision is different: **Request changes**, **Change this**, or **Not quite**
supersedes the current proposal. Revised content receives a new proposal identity,
content and preview digests, effect/idempotency identity, and fresh authorization. An old
submission identity is never reused for different bytes.

The renderer owns no GitHub-specific component. It renders one semantic request-revision
action with context-appropriate ordinary labels:

- software fixture: **Request changes**;
- print-shop fixture: **Change this** or **Not quite**.

The David fixture must pass without repository, pull-request, branch, or software
language.

## Attestation is measured without inflating interruption rate

Packet completion contains at most one Operator attestation prompt covering terminal
escapes, manual relay, external coordination, and interruptions Zeo could not observe.
It is classified as **information-only**. It is recorded as an attestation event and
reported separately, but excluded from the unsolicited-interruption denominator. The
report must expose both its occurrence and that exclusion; it may not disappear from
the evidence merely because it is excluded from the rate.

## Execution slice

Implement in this order:

1. generic immutable proposed-change identity plus target-baseline and proposed-content
   digests;
2. content-aware stale/reconcile predicate with changed-target refusal tests;
3. runtime-initiated browser authentication and Keychain-backed execution profile;
4. voice and text consequence confirmation with misrecognition refusal;
5. persisted, reconciling, idempotent GitHub submission;
6. superseding revision identity and portable request-revision labels;
7. privacy-safe receipt and the single information-only attestation prompt;
8. real meeting-derived `app/README.md` submission.

The next review must include a complete spoken run, matching text run, changed-target
withdrawal, unrelated-base-motion continuation, interrupted-submission recovery, and a
verified single-PR receipt.

Automated instruments gate implementation. Human review of the exact SOW and product
bytes at the reviewed head remains the acceptance verdict.

## Resume pointer

Provision or resume the `zero-employee` product worktree from its live protected base.
Open the implementation progress record there, begin with proposal identity and the
content-aware stale predicate, and preserve the dogfood SOW-03 acceptance fixtures not
superseded here.

All decisions and ruling requests from this handover are filed in the SOW chain: yes.
