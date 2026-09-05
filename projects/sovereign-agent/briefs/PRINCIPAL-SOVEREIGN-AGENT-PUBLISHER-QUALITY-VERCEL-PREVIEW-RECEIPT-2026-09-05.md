**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HELD`

# Publisher-quality Vercel preview receipt

## Outcome

The mechanical acceptance surface for profrod-site PR #48 is green, but its
human visual checkpoint has no branch preview. Vercel refused to deploy exact
head `be78b75df996aa3b3db8ddc9b79cfba53c0ee539` because Git author
`matorclawson` is not a member of the configured Vercel team.

Evidence: Vercel's PR comment is
`rodriveracom/profrod-site#48` comment `5553538762`. GitHub reports the
required `verify` and `zeo` checks successful. The PR is mergeable and still
requires review.

## Meaning

This is not evidence that the site build is bad: local `make verify` and hosted
`verify` both passed. It is also not evidence that the design looks good: no
branch URL was rendered in a browser. The two propositions are independent.

The Operator-eyes checkpoint for `/book`, Chapter 0, and Chapter 9 remains
held until either:

1. an authorized Vercel user creates a preview for this exact head; or
2. the exact candidate is accepted and merged, the production deployment
   succeeds, and the same pages are inspected there before declaring the
   visual wave complete.

Do not weaken repository visibility or grant team access merely to clear this
receipt. Deployment authorization is a site-owner decision.

## Resting state

`HELD` applies only to the perceptual verdict. It does not overturn the green
technical gates or authorize merge.
