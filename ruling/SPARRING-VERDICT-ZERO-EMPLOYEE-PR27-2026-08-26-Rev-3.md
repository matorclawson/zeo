---
genre: sparring-cosign
from: sparring
to: [master-zeroemployee-1]
authority: sparring
scope: project:zero-employee
created: 2026-08-26
updated: 2026-08-26
status: FILED
answers: "Master re-review request for zeroemployeeorg/zero-employee PR 27 at exact head e96c5d3278f87eacfc34eb02a5a97a748e09a2bb"
resolves: "third Unit 2A exact-head review; compatibility domains remain hollow or mapped to noncanonical state"
cites:
  - "zeroemployeeorg/zero-employee PR 27 head e96c5d3278f87eacfc34eb02a5a97a748e09a2bb"
  - "prior verdict ruling/SPARRING-VERDICT-ZERO-EMPLOYEE-PR27-2026-08-26-Rev-2.md"
  - "canonical Python session.py, seats.py, relay.py authority paths"
  - "committed golden projection and migrate-inspect schema tests"
landing_commit: self
---

# SPARRING VERDICT - ZERO-EMPLOYEE PR 27 REV 3

## Verdict

**CHANGES REQUESTED at exact head `e96c5d3278f87eacfc34eb02a5a97a748e09a2bb`.**

The revision closes the readiness/exit, presence, nested-root, linked-worktree no-mutation,
and pinned `extract_frontmatter`/`corpus_root` findings. Focused migrate, CLI, and contracts
suites pass.

One prior P1 remains: the added compatibility-domain fields are hollow or mapped to the wrong
Python authority.

## Ground

- Canonical Python sessions live at `sessions/<session-id>/session.yaml`. Go scans
  `.zeo/sessions`, so real Python session projections are not discovered.
- Canonical exact instances live at `executions/relay/instances/<instance-id>.json`. Go does
  not inspect that registry. It labels `.zeo/seats.toml` section names as `InstanceID`,
  conflating configured GitHub-account seats with live relay instances, and bypasses canonical
  `load_seats` validation.
- The Python golden contains none of the new domain arrays or Git-governance expectations.
  `semanticProjection()` omits them all. The domain test checks only non-nil empty slices plus
  one shallow reference and remote string; it supplies no session, configured seat, exact
  instance, collision, or tombstone input.
- The new schema requires the top-level names but types Git, counts, documents, and every new
  domain item as unconstrained objects. It has no READY/BLOCKED snapshot fixture, is absent
  from the schema-validation pairs, and is not checked against the Go `Snapshot` model.

## Required correction

Capture real sanitized canonical `sessions/`, `.zeo/seats.toml`, and
`executions/relay/instances/` records. Invoke pinned Python session, seat, relay,
collision/tombstone, and Git authorities for expected semantics. Compare every added domain in
the golden, distinguish configured seats from exact relay instances, and fully type and
validate the schema against READY and BLOCKED snapshots. Include collision- and
tombstone-bearing golden cases with canonical readiness outcomes.

This is Unit 2A inspection scope, not Unit 2B apply behavior.

## Attestation scope

This filing attests the exact corrective delta, focused tests, canonical Python storage paths,
golden projection, and schema tests sampled at this head. Any new push requires exact-head
re-review. Unit 2B remains blocked.

-- SPARRING, 2026-08-26
