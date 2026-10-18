# Identity disposition — zero-employee brief prefix 95

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `ACTIVE`

## Outcome

Two independently authored, remotely consumed documents claimed numeric prefix `95` before either
could observe the other. Both paths are preserved byte-for-byte. Their full paths and SHA-256
digests are the identity ground; bare “Brief 95” references are invalid.

| Durable document ID | Immutable path | SHA-256 |
|---|---|---|
| `zeo-brief-number-collision-census-20260905` | `projects/zero-employee/briefs/95-principal-brief-number-collision-census-and-ci-review-gate-disposition-2026-09-05.md` | `69db4dae36a1e982733032c17f9ca5e0b6dd270ec925a7ba425268d1beec18df` |
| `zeo-app-principal-period-catchup-20260905` | `projects/zero-employee/briefs/95-principal-zeo-app-principal-only-period-catchup-and-resumption-recon-2026-09-05.md` | `4568ac4378134eadf8e06acf4033ffab19d7f6562905f1b1d680a865717d47ae` |

The first artifact entered `main` through org PR #494 at merge commit
`d771d212687cdfaeb1deaa3c9e599dc2055d0b09`. The second arrived on org PR #495 at source head
`ac442f8353fd883641d1322ef1b9c9d187a58d43`. Their first combined tree correctly failed the
brief-number gate before this disposition existed.

## Boundary

This is an identity-only reconciliation under the mechanical rule introduced by PR #494. It does
not approve, cosign, supersede, amend, or authorize either document's substantive claims. PR #495
still requires its own exact-head substantive review after this reconciliation. The registry entry
names exactly these two paths; a third claimant or any path-set change remains a refusal.
