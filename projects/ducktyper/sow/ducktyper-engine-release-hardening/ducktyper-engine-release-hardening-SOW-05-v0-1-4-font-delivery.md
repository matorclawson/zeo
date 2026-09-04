---
sow: ducktyper-engine-release-hardening
n: 5
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-09-04'
updated: '2026-09-04'
genre: sow
done_when: 'RULING-424 is amended for font-pins/v1, real download and corrupted-byte
  controls pass, PR #126 receives independent exact-head review and merges, engine/v0.1.4
  attests green and publishes, and a pinned worktree generates a fresh acceptance
  slate.'
restaufwand: 5
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: operator approval and new-release directive 2026-09-04
branch: principal/dtp1/engine-v014-release-sow-20260904
depends_on:
- 'sow: ducktyper-engine-release-hardening-SOW-04-pr-116-vaultless-source-only'
- 'ruling: RULING-424'
issue_first: true
last_head_sow_repo: 82e3768fa0c06d3f087e7a06bc8601a8130a516b
last_head_work_repo: 3131663a3bdbadd90bcefd510ea16969cab43c9b
last_host: matormini-01.local
next_three_acts:
- Master lands the RULING-424 successor or amendment and publishes the exact six font
  assets under font-pins/v1 with OFL-1.1 license text.
- 'Principal proves all six real downloads against fonts.manifest plus one corrupted-byte
  refusal, updates PR #126 from DRAFT, and requests Sparring exact-head review.'
- Master merges reviewed bytes, cuts engine/v0.1.4 through make release-cut, requires
  green tag attestation and GitHub Release, then provisions a pinned worktree and
  fresh slate.
sow_worktree: /private/tmp/org-principal-engine-v014-release-sow-20260904
standdown_cause: REVIEW-BOUNDARY
standdown_ground: 'PR #126 is remote-durable and fully source-gated; real font release
  controls, governing ruling, independent review, merge, and immutable release publication
  remain outside Principal authority.'
supersedes: d
work_worktree: /private/tmp/ducktyper-principal-engine-v014-release-prep-20260904
---

# DuckTyper engine release hardening SOW-05 — v0.1.4 font delivery held

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** HELD · **Lifecycle:** HANDOVER

## Outcome

Operator approved the Booster Jet TV review renders and explicitly authorized the `font-pins/v1` delivery route plus a new immutable engine release. DuckTyper PR #126 is remote-durable at exact head `3131663a3bdbadd90bcefd510ea16969cab43c9b`. It adds the six Space Grotesk and Source Serif 4 downloads to the existing manifest-verification step and records the complete v0.1.4 release notes. A fresh `make verify` and the protected pre-push gate both exited zero.

PR #126 remains DRAFT because the public font asset release does not yet exist. No tag, GitHub Release, pinned operations worktree, or acceptance slate has been created.

## Release predicate

The release may advance only through this conjunction:

1. Master lands a successor or amendment to RULING-424 authorizing org-controlled public rehosting.
2. Master publishes the exact six OFL-1.1 font binaries as `font-pins/v1`, retaining the license text.
3. Principal downloads all six assets through the URL used by CI and independently matches every SHA-256 value to `fonts.manifest`.
4. Principal corrupts one downloaded byte and proves the same verifier refuses it with a nonzero exit.
5. Sparring reviews PR #126 at its exact full head after the controls are attached; Master merges only that reviewed head.
6. Master runs `make release-cut version=v0.1.4` from clean merged trunk, pushes the annotated tag, requires a green tag-owned attestation, and publishes the GitHub Release.
7. The immutable release is provisioned in a detached worktree, `release-current` exits zero, and a fresh slate is generated before Operator acceptance.

Any false or unreadable term holds the release. An HTTP 200 without a manifest match is transport success, not font identity.

## Evidence and corrections

The implementation commit changes exactly `.github/workflows/release.yml` and `CHANGELOG.md`: 53 insertions and one deletion. Release-note parsing accepts v0.1.4. The full gate covered hygiene, lint, typecheck, all workspace tests, Compose browser screenshots, source-only variant coverage over 77 IRs, and visual-discovery audits.

Hard-byte recon found two pre-release defects before they could ship. PR #430 names tag `font-pins/v1` while an earlier example URL used `font-pins-v1`; PR #126 uses the encoded slash form `font-pins%2Fv1`, which must still be proven against the real published asset. Existing `engine/v0.1.3` was manually tagged outside `release-cut`, so its annotation lacks the changelog-derived manifest. It remains immutable, red, and unpublished; v0.1.4 must be cut through the canonical command rather than imitating that tag.

The first local full gate was void because Sparring removed the active Principal worktree while it was running. Sparring preserved the two-file diff in org commit `b77a3c7797203facce02d14eafc4f7534ef557ef`; Principal recreated the branch from trunk, reapplied byte-identical changes, installed exact lockfile dependencies, linked the approved local environment and fonts, and reran the complete gate to exit zero. The incident and occupancy prohibition are filed on org issue #412.

## Resume pointer

Coordination is org issue #412 under `corr_ducktyper-open-stream-portfolio`. Diff review is DuckTyper PR #126. Master owns the governing ruling, asset publication, merge, release cut, attestation, GitHub Release, and pinned worktree. Sparring owns exact-head reviews. Principal owns the implementation controls and will mark #126 ready only after the real release assets pass both positive and corrupted-byte probes.

All decisions, requests, incidents, and findings are durable in this SOW or linted envelopes on issue #412. Chat contains only Operator-addressed envelopes.
