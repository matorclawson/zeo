---
sow: ducktyper-engine-release-hardening
n: 6
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
done_when: 'PR #126 merges at an exact reviewed head, the narrowly scoped private-asset read credential exists, engine/v0.1.4 attests green and publishes, and a copy-materialized pinned worktree generates a fresh acceptance slate.'
restaufwand: 3
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: 'operator confirmation that asset PRs merged and PR #126 remains open, 2026-09-05'
branch: principal/dtp1/engine-v014-asset-ci-sow-20260905
depends_on:
  - 'sow: ducktyper-engine-release-hardening-SOW-05-v0-1-4-font-delivery'
  - 'sow: single-asset-store-SOW-07-asset-lock-integration-shipped'
issue_first: true
last_head_sow_repo: e7495d7db72ec5c937aeab6e70bfbca5dbb2e0d3
last_head_work_repo: c9dec05d5fe353d393a5a7758706ccf3d6dd8225
last_host: matormini-01.local
next_three_acts:
  - 'Operator reviews PR #126 at exact head c9dec05d5fe353d393a5a7758706ccf3d6dd8225 and merges only after its remote check is green.'
  - 'Operator provisions DUCKTYPER_ASSETS_READ_TOKEN as a fine-grained Actions secret with read-only Contents access to rodriveracom/ducktyper-assets.'
  - 'Principal cuts v0.1.4 from clean merged trunk, requires a green tag-owned attestation and GitHub Release, then provisions a copy-mode operations worktree and renders the fresh slate.'
sow_worktree: /private/tmp/org-dtp1-engine-v014-asset-ci-sow-20260905
work_worktree: /private/tmp/ducktyper-principal-engine-v014-release-prep-20260904
standdown_cause: GATE-CLOSED
standdown_ground: 'PR #126 is remote-durable and source-gated, but its changed exact head is unreviewed and DuckTyper has no Actions credential capable of reading the private asset repository.'
supersedes: 5
---

# DuckTyper engine release hardening SOW-06 — v0.1.4 private asset CI held

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** HELD · **Lifecycle:** HANDOVER

## Outcome

The two asset-system PRs named by the Operator are merged: DuckTyper PR #127
landed at `eecd8478ce2a962f15a7ab9fe72bc509718028bc`, and org PR #460 landed at
`e7495d7db72ec5c937aeab6e70bfbca5dbb2e0d3`. DuckTyper PR #126 has been
reconciled forward without conflict and is ready for review at exact head
`c9dec05d5fe353d393a5a7758706ccf3d6dd8225`.

The reconciled packet preserves its original font delivery and changelog work,
adds the landed external asset lock, and closes the newly exposed release seam.
Release CI now reads the dedicated repository, tag and commit from
`ducktyper-assets.lock.json`; authenticates to the private sibling repository;
checks out that exact commit and annotated tag; invokes the existing copy-mode
byte-verifying materializer; runs `asset-doctor`; and only then invokes
`release-current`. A declaration cannot buy legality: the materializer still
checks tag-object identity, commit identity, manifest digest, asset size and
asset digest before writing its receipt.

## Why the old ordering became invalid

PR #126 originally ran `release-current` before any external asset existed in
the runner. That was valid at its old base because the engine tree carried no
asset lock. PR #127 deliberately changed the release predicate: any engine tag
whose tree contains `ducktyper-assets.lock.json` must carry a verified copy-mode
asset receipt. Rebasing the old workflow without changing its ordering would
therefore guarantee a red v0.1.4 tag.

The asset repository is `PRIVATE`, and an unauthenticated download of the
`assets/v0.1.1` archive returns HTTP 404. DuckTyper currently has zero Actions
secrets. Its default `GITHUB_TOKEN` is scoped to DuckTyper and is not evidence
of authority to read another private repository. The remaining credential is
therefore a real checkpoint, not optional hardening.

## Hard-byte evidence

- `ducktyper-assets` Release `assets/v0.1.1` contains the 38,993-byte
  `ducktyper-assets-v0.1.1.tar.gz` with SHA-256
  `965f1c0dd9fa4cee4189673b629c2804c3874ff41535c0e82e2f55abaa831eb8`.
- Its annotated tag object is
  `611f61ccccb86e7b59964e06273c36d768abc662`, peeling to commit
  `b72d40dc0e5891032252a16bcc7accb231b6c5f4`.
- The CI-shaped private clone, exact tagged-commit checkout, copy materialize,
  and `asset-doctor` path exited zero locally. The asset-lock suite passed 4/4.
- `make verify-ci` exited zero after the reconciliation, including strict lint,
  all workspace typechecks and tests, browser screenshot composition, 77-IR
  source-only variant coverage, and visualization discovery.
- The protected pre-push gate independently exited zero, and `git ls-remote`
  resolves the PR branch to the exact head named above.

## Release predicate and ownership during the pause

`V014_RELEASE = PR126_REVIEWED_AND_MERGED AND PRIVATE_ASSET_READ_AUTHORITY AND TAG_AT_MERGED_TRUNK AND TAG_ATTESTATION_GREEN AND GITHUB_RELEASE_PUBLISHED AND PORTABLE_WORKTREE_VERIFIED AND FRESH_SLATE_GREEN`

At this filing the first two terms are false and every later term is therefore
held. No `engine/v0.1.4` tag exists. No release has been cut or published.

Master and Sparring are paused by Operator direction. Their earlier ownership
lines in SOW-05 do not authorize fabricated review or idle waiting. Principal
owns implementation, release execution and evidence end to end during the
pause; Operator remains the real exact-head reviewer, credential holder and
perceptual verdict. When Master and Sparring return, this successor plus PR
#126 is their complete catch-up boundary.

## Exact continuation

1. Operator reviews and merges PR #126 at its then-current exact head.
2. Operator creates a fine-grained token scoped only to
   `rodriveracom/ducktyper-assets` with read-only repository Contents access,
   then stores it as DuckTyper Actions secret
   `DUCKTYPER_ASSETS_READ_TOKEN`. The plaintext never enters a filing or chat.
3. Principal fast-forwards a clean main worktree, runs
   `dt release-cut --version=v0.1.4`, pushes the annotated tag, and watches the
   tag-owned workflow to terminal green. Any red is classified from retained
   evidence; no tolerance or identity predicate is weakened.
4. Principal publishes the GitHub Release, provisions the immutable production
   worktree with `--assets-source=/Users/rodbot/code/rodriveracom/ducktyper-assets`,
   proves `release-current`, installs/provisions it, and renders the fresh
   acceptance slate for Operator eyes.

Coordination remains org issue #412. No rotation is authorized.
