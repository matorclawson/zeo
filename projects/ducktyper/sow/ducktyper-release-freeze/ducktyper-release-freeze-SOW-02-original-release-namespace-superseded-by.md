---
sow: ducktyper-release-freeze
n: 2
schema_rev: 17
project: ducktyper
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator directive 2026-09-06
supersedes: a
---

# SOW-02: Original release namespace superseded by the shipped engine release contract

## Outcome

This stream is `CLOSEOUT` as superseded architecture. It is deliberately not labeled `SHIPPED` against SOW-01's literal `release/ducktyper-*` predicate because no tag in that namespace exists. The Operator's real invariant—a named, immutable DuckTyper version rather than moving trunk—is now implemented more strongly by the annotated `engine/v*` release contract.

## Hard-byte ground

- Current remote tag census contains zero `release/ducktyper-*` refs.
- It contains annotated `engine/v0.1.0` through `engine/v0.1.8`; every listed ref is a tag object with a peeled commit.
- `engine/v0.1.8` is tag object `20ad33fb40b98b5dda7798925a58cb7ae0f8c828`, peeled commit `a387ca3b05a30333d5c7852ac415f9d8caecaea5`.
- Exact-tag workflow run `33990500367` completed successfully and the GitHub Release published at `2026-09-05T20:51:43Z`.
- `.github/workflows/release.yml` archives from the exact `RELEASE_TAG`, emits the source digest and attestation, and retains the proof bundle.
- RULING-424 §5 and the release-hardening chain use forward-only `engine/v*` tags, superseding SOW-01's proposed date-tag namespace without weakening immutability.

## Disposition

Do not create a second `release/ducktyper-*` identity plane. Future production acceptance binds to the exact annotated `engine/v*` tag object, peeled code commit, tag-owned workflow run, and published Release. Surface-specific RunSpec/RunRecord enforcement remains separate work; closing this obsolete namespace charter does not claim that product work shipped.

## Channel audit

All decisions and ruling requests for this closeout are filed in this successor and its cited ruling/release records: yes.

## Resume pointer

No work resumes in this chain. A future naming change requires a new Principal decision that explicitly migrates one identity plane to another; it must not revive this date-tag design alongside `engine/v*`.
