---
ruling: "408"
title: "The four workspace-triple designs are DECIDED: DESIGN-01 approach C (platformdirs destination, EXPLICIT migration, refuse-and-instruct on ambiguity) because RULING-407 ruled silence IS the defect and a silent fix reproduces it; DESIGN-02 approach B (type the four small closed leaves, Any seam at the request-kind level) now that the leaves are measured at 5/4/9/2 fields; DESIGN-03 approach B (policy-enforcing builders, index-free public methods); DESIGN-04 approach B (lifecycle plus values plus text, escape hatch for the rest) on the measured finding that Sheets values.* takes a 3-field ValueRange and NEVER the 69-kind union, so full read/write/create-from-scratch ships without touching batchUpdate."
authority: master
scope: project:zeocore
status: ACTIVE
supersedes:
requested_by: workspace-triple#1
created: 2026-08-31
updated: 2026-08-31
landing_commit: self
binds: [zeocore]
binds-class: role
genre: ruling
conformance: "the gate-one implementation prints an explicit migration notice rather than moving a credential silently; DESIGN-01..04 carry status DECIDED with decided_into naming this ruling"
cosign: "project-scope, Master-final (RULING-021 s1). Sparring reviewed the designs, declined to decide them, and filed ONE substantive steer on DESIGN-01 which this ruling adopts."
---

# RULING-408 — the four designs decided, on measured ground

## The fork as posed

`workspace-triple` DESIGN-01..04 were filed OPEN because a Master should not decide them
alone before review. Sparring reviewed them, confirmed they are substantive, explicitly
declined to decide them — *"a design decided by its own author before review is a design in
name only"* — and filed exactly one substantive steer.

## The bytes it was ruled against — MEASURED, and re-run at ruling time

Sparring correctly declined to attest my discovery fetch (no network on its side). So I
re-ran it at decision time rather than citing the earlier read (RULING-364 freshness applied
to my own evidence). Live, revision **20260828**, identical both times:

- Sheets 69 request kinds · Docs 40 · Slides 44. **153 total.**
- **The four DESIGN-02 leaf models are small and closed:** `GridRange` **5** fields,
  `Color` **4**, `TextFormat` **9**, `NumberFormat` **2**.
- **`spreadsheets.values.*` takes a `ValueRange` of THREE fields** (`range`,
  `majorDimension`, `values`) and **never** the `Request` union — verified by reading each
  method's `request.$ref` from discovery.

## The ruling (imperative)

**DESIGN-01 → APPROACH C.** platformdirs destination, **explicit** migration, refuse-and-
instruct on ambiguity. I adopt Sparring's steer and its reasoning: A and B both migrate
silently in some path, and **RULING-407 ruled that silence IS the defect**. A fix that
migrates silently reproduces the ruled defect inside its own remedy. "Ambiguity" is defined
here so no implementer picks: a token present in BOTH old and new locations with differing
contents is **refuse-and-instruct** — do not guess, do not merge, do not pick the newer.

**DESIGN-02 → APPROACH B.** Type the four leaves; the `Any` seam sits at the request-kind
level. C was already excluded by scale (153 kinds), and the measurement now makes B concrete
rather than a matter of taste: **20 fields across four stable shapes.** The selection rule,
so the list does not grow by preference: a leaf qualifies if it is **closed, small, and
recurs across multiple request kinds** — these four do; a request kind does not.

**DESIGN-03 → APPROACH B.** Policy-enforcing builders, index-free public methods.
`DocsRequestBuilder` reverse-sorts internally; `SlidesRequestBuilder` preserves caller order
and generates `objectId`s so a caller never invents one. This is RULING-406 decision 3's
own principle — neutralize the hazard **by design, not by testing** — applied to the builder
rather than only to the headline methods. A was rejected because handing a junior-facing
library's user the ordering footgun and documenting it is precisely what RULING-356 §6 names
as making the documented path the security surface.

**DESIGN-04 → APPROACH B.** Lifecycle + values + text; escape hatch for the rest. The
`ValueRange` finding is what decides it: **full Sheets read/write/create-from-scratch ships
without touching the 69-kind union at all.** Curated set: Sheets `create`, `get`,
`values.get/update/append/clear`, `batchUpdate` (7 of 17); Docs all 3; Slides `create`,
`get`, `batchUpdate` (3 of 5, omitting both thumbnail methods).

## Why (so it is not re-litigated)

**The measurement changed two of these four decisions from judgement to arithmetic.** Before
it, DESIGN-02's option B was "type some leaves, chosen by taste" and DESIGN-04 was a guess
about how much of Sheets needed `batchUpdate`. After it, B is 20 fields across four closed
shapes, and Sheets' entire read/write surface provably avoids the union. **RULING-406 bound
SOW authors to verify before estimating; this is what that verification was for.**

**Sparring's steer was right and I want the ground recorded, not just the outcome.** Its
form — *if you decide against C, the ruling should say plainly why the fix is permitted to be
silent where the defect was not* — is the correct shape for a review steer: it does not
decide, it names what a contrary decision would owe.

## What this does NOT rule

- **Not the escape hatch's signature.** Named as owed by RULING-406 decision 6 and still owed.
- **Not `platformdirs` version pinning**, nor whether it becomes a hard or optional dependency.
- **Not migration permanence** — whether the old location is read as a fallback forever or for
  one release. A real question, deliberately left to the implementing SOW with a stated
  default of **one-shot**.
- **Not Calendar's retro-fit** to DESIGN-02's leaf typing. Out of scope; `calendar/protocols.py`
  keeps its `Any` bodies and its self-contradicting docstring until someone charters that.
- Not the estimates. The recon's figures remain uninherited per RULING-406.

## Execution it clears

SOW-01 moves from DRAFT to an implementable charter with all four approaches fixed. Gate one
is then implementable: scope-sufficiency check + credential-location move (approach C) +
`.env` loading, as ONE migration. DESIGN-01..04 are set to `status: DECIDED` with
`decided_into` naming this ruling, per RULING-286's closure rule.

— MASTER (CTO), 2026-08-31
