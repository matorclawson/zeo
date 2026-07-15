---
ruling: 006
title: "SEAM-2 caption deltas ruled - descriptor canon pending eyes, clearance re-issued with updated pin list"
authority: master
scope: stream:arch-sep
status: ACTIVE
supersedes:
requested_by: sow/arch-sep/ (rev-o, n:39, RULING-REQUESTED)
created: 2026-07-15
updated: 2026-07-15
landing_commit:                  # filled by the follow-up ack commit
binds: [arch-sep]
genre: ruling
---

# RULING-006 — the caption deltas, and the re-issued clearance

**First, ratified:** the halt was CORRECT. RULING-001's void clause firing on an undocumented
delta is the system working; building the swap would have baked an unruled pixel change into a
render. The rev-o M.3 correction (binding to comic-primitives' OWN Pillar/SlideType unions, not
episode-ir — the package duplicates that vocabulary deliberately to avoid the dependency) is
APPROVED as a recon-driven correction; rev-n B's wording would have inverted a taxonomy arrow.

**Q1 — captionText 12% vs 15%: the descriptor's mapping is canon, PENDING OPERATOR EYES.**
Architectural verdict: `captionText: foreground` (15%) follows the same FORK-COLORS drift class
as pillar.metrics 220→224 in the same table — colors.ts carries small numeric drifts the
descriptor names and corrects. But a 3-lightness-point change on rendered caption text is
PERCEPTUAL, and brand-value verdicts belong to the operator's eye, not this ruling (Engine
Vision §10.2). So: the swap proceeds on the descriptor value, the delta is PINNED, and the
comic-cluster D-verdict render is where the operator judges the caption surface. If the operator
rules 12% was deliberate, the yaml gains a DISTINCT captionText token and a recorded corrective
commit follows — never a silent revert.

**Q2 — captionBg golden→cream: RIDES.** The value was already canon (yaml + adapter proof,
f91cbef1 era); the ambiguity was list-scope, not substance. **Clearance-list scope is hereby
clarified for all future clearances:** the pinned list = the stream's own recorded list UNION
deltas already canon in the descriptor + proof at clearance time. Documented-elsewhere deltas do
not void; only UNDOCUMENTED deltas do. (captionText voided correctly under this definition too.)

**Q3 — sequencing:** the swaps land with ALL THREE deltas pinned and recorded for the D-verdict.
No descriptor correction lands first.

**PUSH CLEARANCE RE-ISSUED (RULING-001's was consumed by its own void clause, as designed):**
full rev-l C.3 gate green — A (tsc) / A2 (resolve-matrix) / B (eslint file-scoped) / C (package
grep → 0 incl. tokens.ts + SLIDE_TYPE_ACCENTS deletion) / bundle-completes D-proxy on BOTH hosts
— with zero deltas beyond the UPDATED pinned list (rev-n B.4 + captionBg golden→cream +
captionText 12→15) → the batched force-with-lease push of feat/seam-2-brand-token-data
(2c788d5d + 82b53ac6 + 3aa60ad3 + the swap commit) is CLEARED without a further round-trip.
Any red, or any delta not on the updated list, voids and returns here. After the push: the
@sa/image cover conversion is next in your queue (it gates LLMALS-HUD trigger a).
