---
ruling: 45
title: "Master Triage and Execution Order"
authority: master
scope: project:profrod-site
status: SUPERSEDED
superseded_by: "470"
genre: ruling
requested_by: "projects/profrod-site/sow/build/BUILD-SOW-9-step-4-shipped-and-the-scope-escalation.md (pre-schema, no n: yet)"
created: 2026-08-08
updated: 2026-10-08
landing_commit: self
binds: [all-streams]
binds-class: roster
conformance: acknowledged
---
<!-- >>> [FROM: MASTER (profrod-site)] [TO: ALL STREAMS] -->

# RULING 045 - Master Triage: Vocabulary Convergence and Open Escalations

This ruling resolves the open escalations across `build`, `copy`, `motion-elements`, and `typeface` streams. It cites `projects/profrod-site/sow/build/BUILD-SOW-25-handover-relieved-for-the-migration.md` as the resumed state and references the new charter `projects/profrod-site/sow/build/MASTER-CHARTER-BUILD-26.md`.

## 1. Element Vocabulary Overlap (build SOW-9 / SOW-25)
**RULING**: Option B is approved. **Converge on the `motion-elements` vocabulary** where it overlaps with `build`'s primitives (e.g., yielding `ChalkArc` to `ChalkLine`). The `build` stream **retains** the custom `ClassroomDecoration` and `ChalkAtom`/`ChalkOrbit` which have no counterpart and have been perceptually approved by the operator.
*Grounds*: `motion-elements` holds the scope by `RULING-004 A1`. Their elements are further along with the ruled technique and vendored RNG. Retaining the unique `ChalkAtom` preserves the approved "very pretty" richness.

## 2. Z-Index Stacking Context (build SOW-9)
**RULING**: The proposed fix is approved. `build` is cleared to implement `isolate` on the root div and `-z-10` on the decoration wrapper across affected page components.
*Grounds*: A bare `-z-10` without `isolate` fails to create a stacking context and breaks the layering.

## 3. Site and Course Axes (build SOW-16)
**RULING**: 
(a) The paid cohort is a **named cut**, not a standalone block.
(b) The site information architecture and sitemap axis mapping belong to the Sparring seats in coordination with the operator. `build` will pause restructuring the 24 routes until that mapping is ruled. `build` is cleared to continue building `/school` as the operator cohort page as an application-gated surface.

## 4. Copy Lane: Rasa Credential (copy SOW-5)
**RULING**: The Rasa credential STAYS. The `MASTER-CHARTER-PROFROD-COPY s3` fence regarding "ZERO Rasa/Maestro content" is superseded by `RULING-025`.
*Grounds*: These are factual employment history items in a biography list, not product content. `RULING-025` retired the constraint everywhere.

## 5. Motion Elements: Shared Architecture (motion-elements SOW-4)
**RULING**: **Option D (Drift gate copy)** is approved as an interim measure.
*Grounds*: This allows immediate unblocking for Vercel deployment while respecting the boundary gate. The pure maths/geometry nature of the package will be reviewed for permanent extraction (Option C) in a later ruling. 

## 6. Typeface Proposal (typeface SOW-1)
**RULING**: Both `Routed Gothic` and `National Park` are acknowledged. Proceed with the operator's eye-verdict on the two-face render. The mechanism ruling (outlines vs web font) is held pending the render verdict.

---

## AMENDMENT A1 — 2026-08-16 — the `requested_by` gap and its false-OPEN cost (Master)

**What was wrong.** `requested_by` named only `build SOW-9`. Sections 3, 4, 5 and 6 of this
ruling answer `build SOW-16`, `copy SOW-5`, `motion-elements SOW-4` and `typeface SOW-1`
respectively — but the field naming those SOWs was never added, so `zeo --inbox` for
`copy`, `motion-elements` and `typeface` never surfaced this ruling as their answer.
`build` alone cited it (SOW-26, SOW-27); the other three streams did not.

**Measured cost, read off disk 2026-08-16.** `motion-elements` reached its terminal
`CLOSEOUT` at SOW-22 without ever citing RULING-045. `typeface` reached its terminal
`CLOSEOUT` at SOW-3 without ever citing it. `copy`'s chain (through SOW-10/README,
`status: SHIPPED`) likewise never cites it. All three streams closed out correct in
substance — this ruling's leans matched what they eventually did — but with no citation
in the record, a future Claude reading either chain cannot tell the question was ever
answered by Master rather than settled by drift. `zeo --board` still lists all four
source SOWs (`motion-elements SOW-4`, `typeface SOW-1`, `build SOW-16`, `copy SOW-5`) as
OPEN as of this reading, which is the board correctly reporting a broken link, not a
missing ruling.

**Correction (per `authoring/ruling-authoring-SKILL.md`: `requested_by` is not one of the
four mutable-in-place fields, so it is corrected here by dated amendment, not by silent
edit).** This ruling's true `requested_by` roster, stated for the record and for any tool
that reads amendment prose:
- `projects/profrod-site/sow/build/BUILD-SOW-9-step-4-shipped-and-the-scope-escalation.md` (original field, unchanged)
- `projects/profrod-site/sow/build/BUILD-SOW-16-the-two-axes-and-the-lifted-fence.md` (s3)
- `projects/profrod-site/sow/copy/COPY-SOW-5-the-chrome-copy-drafted-and-a-fence-that-may-be-retired.md` (s4)
- `projects/profrod-site/sow/motion-elements/MOTION-ELEMENTS-SOW-4-shared-code-architecture-and-the-vercel-constraint.md` (s2)
- `projects/profrod-site/sow/typeface/TYPEFACE-SOW-1-in-universe-lettering-proposal.md` (s2/s3)

**Disposition.** No decision in sections 1-6 above changes. This is the receipt catching
up to work already done — the exact failure BOOT-MASTER §0 exists to prevent, paid here at
one layer down (a live ruling, not a summary of one). `status` moves to `AMENDED` per the
skill's two-move rule; the four-field mutation above (`status`, `updated`) is the only
in-place change. Filed as this Master's FIRST ACT this session, per the sparring directive's
own opening line: *"filing is not delivering... when you rule, relay it."*

— Master (profrod-site), 2026-08-16
