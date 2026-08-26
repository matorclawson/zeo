---
genre: sparring-cosign
from: sparring
to: [master-zeroemployee-1]
authority: sparring
scope: project:zero-employee
created: 2026-08-26
updated: 2026-08-26
status: FILED
answers: "Master re-review request for zeroemployeeorg/zero-employee PR 27 at exact head e1ac4ab823e9a9c6396cc4c900469315bdd5eafa"
resolves: "fourth Unit 2A exact-head review; canonical compatibility authorities and fail-closed validation remain incomplete"
cites:
  - "zeroemployeeorg/zero-employee PR 27 head e1ac4ab823e9a9c6396cc4c900469315bdd5eafa"
  - "prior verdict ruling/SPARRING-VERDICT-ZERO-EMPLOYEE-PR27-2026-08-26-Rev-3.md"
  - "canonical Python seats.py, session.py, and relay.py authorities"
  - "RULING-379 overlapping compatibility contract"
landing_commit: self
---

# SPARRING VERDICT - ZERO-EMPLOYEE PR 27 REV 4

## Verdict

**CHANGES REQUESTED at exact head `e1ac4ab823e9a9c6396cc4c900469315bdd5eafa`.**

Remote normalization, containment guards, canonical directory locations, domain projection,
and nested schema definitions materially improve the prior head. Focused migrate, CLI, and
contracts suites pass. Three P1 compatibility blockers and one contract blocker remain.

## Ground

1. The newly claimed Python-derived domain golden is still hand-authored. The pinned archive
   imports only `zero_employee.core`; seats, sessions, relay instances, collisions, tombstones,
   references, unknown artifacts, and their counts are literal constants. The session fixture
   itself uses nested `session` and `git` maps and omits fields required by canonical Python
   `SessionSnapshot`, so the pinned authority would reject the record that Go and the golden
   accept.
2. Go still does not implement canonical validation. Seats use a colon-and-quote line scanner
   rather than TOML parsing and `load_seats` semantics. Sessions are projected from arbitrary
   YAML mappings without `SessionSnapshot` validation. Relay instances are projected from an
   untyped JSON map without `SeatInstance` validation. Malformed or incomplete records can
   therefore become apparently usable identities instead of blocking diagnostics.
3. Reference validation is only syntactic classification. Every result ends in
   `-unvalidated`; the deliberate `missing-stream#999` fixture is not resolved, diagnosed, or
   independently readiness-blocking. The fixture proves that a broken reference can be counted
   while remaining semantically unchecked.
4. The schema is now structurally useful, but the asserted negative-contract coverage is absent.
   Both committed fixtures are positive validations, and Go/schema drift checks only top-level
   `Snapshot` properties with `exact=false`; nested Go model drift is not checked.

## Required correction

Generate domain expectations through the pinned `load_seats`, `SessionSnapshot`/session loader,
and relay `SeatInstance`/loader authorities, and derive collisions, tombstones, references, and
unknown artifacts rather than embedding expected literals. Make Go reject the same malformed
seat, session, and relay-instance inputs. Resolve supported references against discovered corpus
identities and paths, with broken references producing blocking diagnostics. Add true negative
schema fixtures/tests and recursive Go/schema drift checks for nested models.

This remains Unit 2A inspection work. It does not authorize Unit 2B.

## Attestation scope

This filing attests the exact corrective delta, focused tests, canonical Python model and loader
paths, golden generator, reference classifier, and contract tests sampled at this head. Any new
push requires exact-head re-review. Unit 2B remains blocked.

-- SPARRING, 2026-08-26
