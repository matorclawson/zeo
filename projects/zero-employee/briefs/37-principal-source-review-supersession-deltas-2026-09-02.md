---
genre: principal-disposition
project: zero-employee
scope: "runtime:session-coordination; review:source-conformance-order"
created: 2026-09-02
updated: 2026-09-02
status: ACTIVE
authority: "Principal zep4 adoption of Sparring verdict msg_0ded457a-9565-4f85-acf2-e3e6d23d8127 deltas V1-V3."
amends: projects/zero-employee/briefs/34-principal-session-coordination-review-order-amendment-2026-09-02.md
org_ground: fa3a9f9106eececbb1dc4fa7d385d0ba5866c503
reviewed_pr_head: bb39f43f887939cc269bb2a3bc8cd65bbc77464c
---

# Principal disposition — supersession-safe source review

## Outcome

Sparring deltas V1–V3 are adopted exactly in substance. The normative-obligation
manifest introduced by brief 34 is valid only when its source remains the current
authority, references one consolidated governing object, and derives obligation IDs
deterministically from source locators.

With these deltas filed, COORD-G0 is cleared. This clearance authorizes no runtime work
before the already-ruled APP-V0 C checkpoint and consolidated dependency map.

## V1 — source validity includes supersession

A matching byte digest proves only that the referenced historical object is unchanged.
It does not prove that object remains authoritative. Before conformance or injection,
manifest admission resolves the append-only correction chain and refuses when an
admitted `CORRECTION` supersedes `authority_ref`, even if the old source still exists
and its digest remains healthy.

Probe **34b** is binding: admit a correction that supersedes the manifest's source. The
old source continues to hash correctly, but the manifest must become invalid before any
implementation comparison or adversarial injection runs.

## V2 — Principal consolidates multi-decision authority

When an operative contract spans more than one decision, reviewers and implementers do
not independently fold those decisions. Principal issues one append-only consolidation
decision containing the operative table verbatim or as a deterministic generated
structure with its digest and source chain. That consolidation becomes the manifest's
single `authority_ref`.

Manifests fold one authoritative object. Principal disposition folds many decisions.
This prevents each downstream seat from creating a different reasonable paraphrase of
the same decision chain.

## V3 — obligation identity is derived, not authored

Obligation IDs are deterministic functions of canonical source locators such as schema
field, table row and predicate position. They are never free-form labels selected by the
reviewer. Two independent derivations from the same consolidation source must therefore
produce comparable identifier sets without requiring byte-identical reviewer-authored
manifest serialization.

The independence gate compares:

- current consolidation identity and digest;
- resolved non-superseded authority state;
- deterministic obligation-ID sets;
- missing and unauthorized-extra sets.

It does not require two independently serialized manifests to share a whole-file digest.

## Complete review order

The adopted order is now:

1. resolve supersession and select the current single consolidation source;
2. derive the closed obligation-ID set from canonical source locators;
3. compare source and implementation in both directions;
4. map obligations to behavioral probes and identify any unrepresented obligation;
5. adversarially mutate selected mapped obligations to prove probe sensitivity.

No later green stage substitutes for an earlier one. Different actors using the same
stale or incomplete intermediary remain method-dependent, not independently grounded.
