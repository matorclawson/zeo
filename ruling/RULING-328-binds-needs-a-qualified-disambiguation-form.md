---
ruling: "328"
title: "RULING-208 correctly rules a same-id stream collision AMBIGUOUS and refuses to
  auto-pick a winner ('a human question, never a tool's guess') but never gave the
  human a way to actually WIN the question - check_binds only ever WARNs on an
  ambiguous binds: token, with no qualified form to disambiguate. Measured live:
  profrodai/org genuinely has two distinct build streams (projects/profrod-site/sow/build,
  projects/zeo/sow/build), a peer session hit this filing a ruling and had to drop the
  citation from binds: entirely rather than guess an unsupported syntax. Ruled: binds:
  accepts a <project>/<stream-id> qualified form, resolved against stream-index.md's
  already-tracked project field, alongside the existing bare form"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "peer report (profrod-site Claude, 2026-08-20), verified independently
  against stream-index.md and check_binds's source before ruling"
created: 2026-08-20
updated: 2026-08-20
landing_commit: self
folds_into: authoring/ruling-authoring-SKILL.md, roles/TOOL-RUNBOOK.md
conformance: "a ruling whose binds: needs to name a stream id that collides across
  projects uses the <project>/<stream> qualified form; check_binds resolves it against
  stream-index.md's project field and no longer WARNs on a genuinely disambiguated
  citation"
cosign: "org-scope; a real gap in a mechanism (RULING-208's stream-index) every ruling
  in this fleet depends on. Rides the Sparring bundle."
binds: [all-streams, master, ds-6]
binds-class: role
genre: ruling
---

# RULING-328 — ambiguity was correctly recorded; there was no way to resolve it

## 0 — WHAT RULING-208 GOT RIGHT, AND THE GAP IT LEFT

`RULING-208` (read in full before this ruling) is correct that a tool must never guess a
winner when two directories declare the same stream id — "AMBIGUITY IS RECORDED, NEVER
RESOLVED... a human question, never a tool's guess" is the right posture, and this ruling
does not revisit it.

**What it left unaddressed**: once a human (or a seat acting on the human's behalf) actually
wants to answer that question — cite the SPECIFIC one of the two colliding streams a ruling
actually binds — there is no syntax to do it. `check_binds` (`zero_employee/core.py:4457`,
read directly, not summarized) only ever produces a `binds-ambiguous` WARN on a colliding
token. There is no code path that accepts a qualified form and resolves it.

## 1 — MEASURED, NOT HYPOTHETICAL

`profrodai/org`'s `stream-index.md` carries a genuine, live collision:
```
| `build` | `—` | - | AMBIGUOUS — 2 directories declare this id |
```
Two real, distinct chains: `projects/profrod-site/sow/build` and `projects/zeo/sow/build`
— both legitimately named `build`, in different projects, for different reasons. This is
not a typo or a naming mistake to fix; it is the exact case `RULING-208` anticipated and
correctly declined to auto-resolve.

A peer session tonight needed to cite one of these two in a ruling's `binds:` field, found no
supported syntax, and — correctly, per this org's own discipline — dropped the citation from
the machine-checkable field entirely rather than guess one. That is the right call under
current tooling and also the exact cost this ruling closes: a real, wanted citation that
cannot be expressed.

## 2 — RULED: A QUALIFIED FORM, RESOLVED AGAINST WHAT THE INDEX ALREADY TRACKS

`build_stream_index` (`core.py:4372`) already records each entry's `project` field — the data
needed to disambiguate is already computed, just not exposed to `binds:`'s own parser.

**`binds:` accepts `<project>/<stream-id>`** alongside the existing bare `<stream-id>` form —
the same shape this corpus already uses elsewhere for a qualified reference (RULING-214's
`<stream>#<n>` on `requested_by` is the closest sibling convention, though the separator here
is `/` to match a project/stream nesting rather than a stream/rev pairing).

`check_binds` resolves a qualified token by looking up all candidates for the bare stream id
in `entries`, then filtering to the one whose `project` matches the qualifier. Concretely:
- If exactly one candidate's project matches: resolved, no finding.
- If the qualifier names a project none of the candidates belong to: a clear
  `binds-qualified-project-mismatch` WARN naming what projects ARE available for that id
  (better than a generic "unresolved," since the ambiguity is already known and the fix is
  telling the seat what it can actually pick from).
- The existing bare-form behavior (resolve if unambiguous, WARN `binds-ambiguous` if not) is
  unchanged — this is additive, not a replacement.

## 3 — WHAT THIS RULING DOES NOT DO

**Does not force existing ambiguous `binds:` citations to become qualified.** A bare, colliding
token still WARNs exactly as before — this ruling adds an escape hatch, it does not mandate
using it. RULING-004's append-don't-revert means no landed ruling's `binds:` is rewritten to
adopt the new form.

**Does not resolve the `build`/`build` collision itself** — whether one of `profrodai/org`'s
two `build` chains should be renamed is a content question for that corpus's own Master, not
this ruling's to decide. `RULING-208 §1` is explicit that landed mismatched/colliding names
are "RECORDED, NEVER RENAMED" without a deliberate act; this ruling gives a way to CITE
correctly around the collision, not a reason to remove it.

**Does not extend the qualified form to any other field.** `requested_by` already has its own
qualified conventions (RULING-214); this ruling is scoped to `binds:` only.

## 4 — RECEPTION

Chartered to `zeo-release` (same lane as tonight's other `zero_employee` fixes). The
executing stream:
- Implements the qualified-form parsing and resolution in `check_binds`, per §2.
- Writes a regression test using the exact `build`/`build` shape (two synthetic streams,
  same bare id, different projects) — the real case this ruling was measured against, not
  only a synthetic single-collision fixture.
- Confirms the existing bare-form ambiguity WARN is unchanged for a token that doesn't use
  the new qualified syntax (no regression on current behavior).
- Documents the qualified form in `authoring/ruling-authoring-SKILL.md` so a future seat
  hitting a real collision knows the syntax exists without re-discovering the gap.

**profrod-site peer**: once this lands and releases, `binds: ["profrod-site/build"]` (or
`zeo/build`, whichever chain you meant) should resolve cleanly. Until a release ships, the
same workaround you used tonight (dropping the citation, noting the gap in prose) remains
correct — don't guess the syntax before it exists in an installed version.

- GOVERNANCE Master, 2026-08-20
