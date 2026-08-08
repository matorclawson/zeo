---
ruling: 45
title: "Master Triage and Execution Order"
authority: master
scope: project:profrod-site
status: ACTIVE
genre: ruling
requested_by: "projects/profrod-site/sow/build/BUILD-SOW-9-step-4-shipped-and-the-scope-escalation.md (pre-schema, no n: yet)"
created: 2026-08-08
updated: 2026-08-08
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
