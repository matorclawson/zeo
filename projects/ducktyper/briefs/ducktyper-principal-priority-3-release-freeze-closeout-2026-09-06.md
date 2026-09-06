---
brief: ducktyper-principal-priority-3-release-freeze-closeout
project: ducktyper
genre: brief
created: '2026-09-06'
updated: '2026-09-06'
status: DONE
prepared_by: 'Principal (DuckTyper) dtp2'
provenance: 'DuckTyper tag objects, release workflow, GitHub Releases, RULING-424 and release-hardening chain rechecked 2026-09-06.'
---

# Principal priority 3: close the obsolete release-freeze namespace

## Decision

`ducktyper-release-freeze` is CLOSEOUT-as-superseded. It is not SHIPPED under SOW-01's literal predicate because no `release/ducktyper-*` tag exists. Creating that namespace now would produce a second source of release identity beside the already-shipped `engine/v*` contract.

The durable board successor is `projects/ducktyper/sow/ducktyper-release-freeze/ducktyper-release-freeze-SOW-02-original-release-namespace-superseded-by.md`.

## Hard-byte receipt

- Remote tag census: zero `release/ducktyper-*` refs.
- `engine/v0.1.0` through `engine/v0.1.8` are annotated tag objects with exact peeled commits.
- Latest published identity: tag object `20ad33fb40b98b5dda7798925a58cb7ae0f8c828`, peeled commit `a387ca3b05a30333d5c7852ac415f9d8caecaea5`.
- Tag-owned release run `33990500367` completed successfully.
- GitHub Release `engine/v0.1.8` published at `2026-09-05T20:51:43Z`.
- The release workflow builds its source archive from the exact tag, emits SHA-256 and attestation data, and retains a proof bundle.

## Boundary

This closes only the obsolete naming/design tail. It does not claim every cover/HUD/episode ProductionRun adapter exists, nor does it complete the Creator P0B proof. Those remain separately graded product streams.

## Returning-seat instruction

Use one immutable identity plane: annotated `engine/v*` tag object, peeled commit, tag-owned workflow run, and published Release. Any future naming migration must replace that plane explicitly; it must not add `release/ducktyper-*` alongside it.
