**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `CLOSEOUT`

# Publisher-quality merge closeout

## Outcome

The Sovereign Agent implementation/manuscript and profrod-site publication
surface candidates recorded by the preceding handover chain are merged. Their
exact accepted heads are ancestors of the respective remote trunks, and the
book is live at `https://profrod.ai/book`.

The org continuity PR carrying this closeout remains PR #507 until reviewed and
merged. Chat shorthand that “all is merged” is therefore true for the two work
repositories but not yet for the durable org record.

## Terminal merge ledger

| Repository | PR | Accepted head | Merge commit | Merged at |
| --- | --- | --- | --- | --- |
| `profrodai/sovereign-agent` | #84 | `decff5e6150e01d001bcb28b4d20819e57b8e30a` | `0840084e76038a67a286cf6ca84e0d73a848d8e7` | 2026-09-05 18:00:53Z |
| `rodriveracom/profrod-site` | #48 | `8476a89872ce38f4dc186d13038fef8d64e6c9d8` | `82b793a66dcab2c7637efed029665f241b00657d` | 2026-09-05 18:13:03Z |

Both PRs report `APPROVED`; their required checks passed. Git ancestry proves
the exact Sovereign Agent candidate is on `origin/main` and the final book
candidate `84bd5a1eb3a0499edd3d1b12dfbbe0332be276e2` is an ancestor of the site
PR's accepted head.

The site head moved by merging current `main` before acceptance. Its additional
commits were already-merged profrod-site PR #45, which stabilizes the book
determinism test timeout, and PR #47, which removes deprecated frontend
diagnostics. The merge delta did not rewrite the book candidate. This is why
the accepted site head is `8476a898...`, not the candidate head in the Rev 2
correction.

## Live publication evidence

The current profrod-site trunk retains:

- source pin `decff5e6150e01d001bcb28b4d20819e57b8e30a` in derived Chapter 0;
- score summary: average 96, minimum 93, maximum 99;
- the complete Chapter 0 description ending `and a fact about the world.`; and
- the book social-card path.

Live HTTP checks returned 200 for:

- `https://profrod.ai/book`;
- `https://profrod.ai/book/ch00-first-shift`;
- `https://profrod.ai/book/ch09-each-product-has-its-own-threshold`; and
- `https://profrod.ai/social/book.webp`.

The live Chapter 0 HTML carries the complete derived description in its meta
tag and `https://profrod.ai/social/book.webp` as its Open Graph image. This
closes the deployment and metadata data-flow checks.

No automated or text-only check closes the perceptual verdict. The Operator
should still judge desktop and mobile typography, artwork crops, diagram
legibility, and sticky navigation by eye. The former branch-preview hold is no
longer a deployment blocker because production is live, but it remains a human
visual checkpoint until actually inspected.

## Version and release state

Sovereign Agent trunk still declares version 1.3.0 and the file/inventory
changes sit under `Unreleased` in `CHANGELOG.md`. PyPI 1.3.0 remains the current
published package unless a separate release packet proves otherwise.

The next legitimate release decision is whether to publish these backward-
compatible correctness changes as 1.4.0. This closeout does not authorize a
tag, GitHub release, PyPI upload, or resources pin update.

## Continuity state

The detailed technical audit, two exact-head corrections, Vercel preview
receipt, and this terminal merge receipt form one append-only chain. Returning
Master and Sparring seats start here, descend to the detailed audit for the
reasoning, and do not replay the merged PRs.

Remaining bounded actions are:

1. review and merge org PR #507 so this continuity chain reaches org main;
2. perform the Operator-eyes live visual check; and
3. decide separately whether to charter the 1.4.0 release packet.
