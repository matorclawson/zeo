---
ruling: "090"
title: "Brand sites ship NOW as their own repos consuming rendered artifacts; the descriptor/template tenancy system is RE-SCOPED as a future ducktyper ENGINE PRODUCT feature (cloud version, third-party universes), decoupled from every brand-site launch - profrod.ai and sovereignagents are separate repos per RULING-062 s3, reskinned from apps/web, and neither waits on Directive 4's Phase 1-4 stack"
authority: operator
scope: org
status: ACTIVE
supersedes:
requested_by: ducktyper/ruling/Sparring-to-Master-Directive-4-Engine-Brand-Repo-Split.md
created: 2026-07-24
updated: 2026-07-24
landing_commit: self
cosign: "none required - the re-scoping of a moat-adjacent direction is the operator's alone (Directive 4 s8, RULING-062 precedent: only the operator ratifies what the engine product IS). Master drafted; the operator ratified in session 2026-07-24. Sparring receives it as landed law. It MODIFIES the SEQUENCING of Directive 4 / RULING-053 (cited, not reversed - see s3)."
binds: [all-streams, master, sparring]
genre: ruling
---
# RULING-090 - BRAND SITES SHIP AS REPOS NOW; TENANCY IS AN ENGINE PRODUCT, NOT A LAUNCH BLOCKER

*Operator-decided 2026-07-24, in session: the focus is publishing content and giving it a good home
(the website); we cannot spend days/weeks building a tenancy system before we can publish; and we do
not have hundreds of brands - we have profrod and sovereignagents, maybe a few more. The tenancy
system is for ducktyper as a PRODUCT (a cloud version, others building their own universes), not a
prerequisite for our own sites.*

## 1 - WHAT IS RULED
1. **Brand sites ship as their OWN repos, now, reskinned from apps/web, consuming rendered artifacts
   (mp4/png/webp) as FILES - never engine code.** profrod.ai is a NEW repo (honoring RULING-062 s3's
   hard three-entity separation: ducktyper / sovereignagents / profrodai, never conflated in a repo);
   apps/web is reskinned INTO it (copy, color tokens, Mator->ProfRod). sovereignagents likewise is/
   becomes its own brand-site repo. Neither is a "tenant" in the Directive-4 descriptor sense.
2. **The descriptor + template + CONTRACT tenancy system (Directive 4 Rings 2-3, Phases 2-4) is
   RE-SCOPED as a future ducktyper ENGINE-PRODUCT feature** - the machinery for a cloud version and
   for third parties building their own universes. It is NOT scaffolding any of our own brand sites
   need, and NO brand-site launch waits on it. It is a ducktyper product-roadmap item, opened when
   selling/opening the engine is the actual goal, priced then on real demand.
3. **profrod.ai's launch does NOT wait on Directive 4's Phase 0-4 stack** (dep-lint landing, the
   53-leak burndown, descriptor v1, the template repo). Those are engine-product concerns. The site
   consumes rendered artifacts; it does not need the engine split to be complete to exist.

## 2 - WHY (the operator's reasoning, recorded so it is not re-litigated)
The one law is sustainable content cadence - publish daily for a year. The website is where that
content lives; standing it up is ON the critical path. Building a multi-tenant descriptor/template/
validator system to serve TWO brands (profrod, sovereignagents) - maybe a few more, not hundreds -
is over-engineering the separation: weeks of engine work that publishing does not need. YAGNI ruled
against the architecture, deliberately: the tenancy system is real and good, but its customer is
FUTURE-ducktyper-as-product, not present-us-launching-a-site. Separating those two concerns is what
unblocks the launch without abandoning the engine vision.

## 3 - WHAT THIS DOES NOT REVERSE (Directive 4 + RULING-053 preserved where they still serve)
- **THE ONE RULE stands** (RULING-053 s2): engine packages import no brand; brands import the engine.
  This is good hygiene regardless of tenancy - a brand-site repo consuming artifacts still must not
  drag engine code. DEP-LINT stays chartered; the dependency direction stays enforced.
- **RULING-062 stands in full** - the three-entity hard separation is HONORED by profrod.ai being its
  own repo (s1 above), not weakened. The moat re-statement is untouched.
- **Directive 4's engine/brand DISCIPLINE stands** (engine holds no brand code); only its TENANCY
  PRODUCTIZATION (the descriptor as a tenant API, the template repo, Phases 2-4) is re-scoped to the
  engine-product roadmap. Phase 0 (fence) and Phase 1 (invert-in-place leak burndown) remain good
  engine hygiene and MAY proceed at the engine's own cadence - they just no longer gate any launch.
- **arch-sep's CLOSEOUT stands.** This does not reopen it; it re-scopes the future EXTRACTION/CONTRACT
  streams RULING-053 chartered - they become engine-product streams, opened on product demand, not
  launch-gated.

## 4 - WHAT THIS CLEARS TO EXECUTE
A new stream (proposed: `profrod-site` or `brand-site-reskin`) is chartered to: create the profrod.ai
repo, reskin apps/web into it (the website's @sa/brand surface is already engine-free - 4 imports:
Starburst/Boomerang/AtomicOrbital/brandGlobals, verified DT-BRAND-CARVE-RECON-74/75, none engine-
coupled), swap copy + color tokens + Mator->ProfRod, wire it to consume rendered artifacts, and
deploy. It carries the RULING-062 s3 boundary line (its own repo, no sovereignagents conflation) and
the RULING-053 s2 line (consumes artifacts, imports no engine).

## 5 - RESERVED / OPEN
- The FROM-WHERE of the reskin: brand-new empty repo with apps/web copied in, vs. a seeded repo - a
  build-mechanics choice for the executing stream + Master, not this ruling.
- Whether sovereignagents' own site becomes a repo in the same motion or later - operator/Master
  sequencing.
- The tenancy system's actual product timing - a future ducktyper-product decision, explicitly NOT
  scheduled here.

*One line for the fleet: we ship the sites we have as their own repos now and keep publishing; the
tenancy system is a product ducktyper grows into when someone wants to buy or fork the engine - not a
wall between us and our own website.*
