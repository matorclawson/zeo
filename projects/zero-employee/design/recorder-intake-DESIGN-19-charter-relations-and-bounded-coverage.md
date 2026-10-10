---
design: recorder-intake
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-10'
updated: '2026-10-10'
status: DECIDED
decided_into: "recorder-intake/v1, the contract rodriveracom/zeorecorder implements; ZEO-RT's renderer reads fixtures/topology-input-v2.json"
supersedes: recorder-intake-DESIGN-18-structured-charters-and-coverage.md
requested_by: "ZEO-RT (ans_7407a0a8d4df888b, ZEO-RT-SOW-142): three integration gaps in DESIGN-18: governed-by targets a ruling, which S2 did not allow; coverage arrays are unbounded; coverage did not include relation targets, conflicts or cycles, and could count authorship or the operator as seats"
owner_seat: zeo-ledger
---

QUESTION: how do charter relations name a ruling, how does coverage stay bounded, and when may coverage say complete?

DECISION: a relation's target is either a charter subject or a ruling document ID, each validated by its own pattern; coverage reports totals, carries at most 200 entries per list on the last page and pages the rest on its own route; and complete requires every relation target to resolve, with no conflicts and no part-of cycles, while seat requirements come only from registered seats, never from imported authorship or the operator.

APPROACHES:
- name: "A, keep DESIGN-18 and let renderers cope"
  evidence: "ZEO-RT found that a strict reader rejects DESIGN-18's own positive fixture (of: ruling), that a large org's coverage could overflow the 1 MiB page, and that complete=true could still leave dangling targets. A contract its own fixture breaks is wrong."
- name: "B, additive corrections, bounded and explicit"
  evidence: "Chosen. Nothing in DESIGN-18 is withdrawn; each gap gets a rule and a fixture."

NOT DECIDING HERE: how a renderer draws an incomplete topology, beyond never drawing it as complete.

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `DECIDED`, in force as part of `recorder-intake/v1` · **Supersedes:** DESIGN-18, which it incorporates in full

# DESIGN-19: charter relations, bounded coverage, and what complete means

**This is DESIGN-18 with three corrections, all additive.**

## T1. A relation's target

**`of` is a `charter_of` value (`org`, `project`, `stream`, `seat`), or `ruling`.**

| `of` | `id` must match | Allowed for |
|---|---|---|
| a `charter_of` value | a charter subject: lowercase letters, digits and `-`, at most 64 bytes | `part-of`, `seated-in`, `runs`, as DESIGN-18 S2's table |
| `ruling` | a ruling document ID, `<PREFIX>-RULING-<6 digits>` | `governed-by` only |

**Any other pairing is refused:** `charter-relation: <rel>`. DESIGN-18's fixture, whose `governed-by` targets
`EX-RULING-000001`, is valid under this rule.

## T2. Coverage is bounded

**The last page's `coverage` carries totals,** and at most 200 entries in each list:

| Field | Meaning |
|---|---|
| `missing_total`, `superseded_only_total`, `unresolved_total`, `conflicts_total`, `cycles_total` | the full counts |
| `missing`, `superseded_only`, `unresolved_relations`, `conflicts`, `cycles` | at most 200 entries each, in subject order |
| `truncated` | `true` when any list holds fewer entries than its total |

**When `truncated` is `true`,** the rest are paged at `GET /v1/views/topology-coverage?org=<org>&list=<name>`:
- under DESIGN-12's page contract;
- bound to the same `as_of_commit` and `grants_generation` as the walk.

**Nothing is dropped silently.** A truncated coverage is never complete, and its counts are always exact.

**The last page stays under the measured 1 MiB.** The Recorder ends the item page early, as DESIGN-12 C2 does, so that
`coverage` fits.

## T3. What complete means

**`complete` is `true` only when all of these are empty:**
- `missing`;
- `superseded_only`;
- `unresolved_relations`: each relation whose target has no adopted charter, or names no adopted ruling;
- `conflicts`: two adopted charters for one `charter_of` and `subject` (the Recorder refuses these at submit, so a
  conflict means a defect, reported rather than hidden);
- `cycles`: a loop of `part-of` relations.

**Seats are required only from registered seats:**
- a `seat` charter is required for each author that is a registered seat in the grants file, on a revision whose
  `author_assurance` is not `imported`;
- imported and historical author strings create no requirement;
- authorship never establishes a seat;
- **the operator is not a seat,** and never needs a seat charter to complete coverage.

**A renderer that finds its own validation failure** (a target it can't place, a cycle it detects) **draws the topology
as incomplete,** whatever `complete` says.

## Fixtures, added

- `fixtures/topology-input-v2.json`, superseding v1 for the renderer: the same fictional org with the T2 and T3 fields,
  one unresolved relation and `truncated` false;
- a `governed-by` to a ruling ID accepted, and to a lowercase subject refused;
- coverage with 201 missing subjects, truncated, with the rest on the coverage route;
- an imported author and the operator creating no seat requirement.

## Unchanged

All of DESIGN-18 and the designs it incorporates.
