---
ruling: "091"
title: "RULING-090's 'never engine code' CLARIFIED not loosened - the ban's object is the ENGINE (pipeline, IR, compiler, Remotion-bound, brand-coupled) per RULING-053 s2's DIRECTION, a package coupled to neither side is outside the ban's object, and the clarification carries its own FENCE: it opens NO ROUTE the mechanical gates close, so the only lawful paths remain publish (reserved to the operator, now carrying a cost ledger) or vendor-with-provenance (drift-gated, visibility-gated, per profrodai/RULING-009 s2 which needs nothing from this seat) - plus the six cross-lane engine items disposed and two a749cf3f staleness corrections owed to the asking seat"
authority: master
scope: org
status: AMENDED
supersedes:
requested_by: profrodai/org projects/profrod-site/sow/master/MASTER-SOW-1-cross-lane-referral-to-ducktyper.md
created: 2026-07-29
updated: 2026-07-29 (A1 appended same day)
landing_commit: self
cosign: "Sparring answered the round in full (sparring-round-answer, 2026-07-29, filed): the clarification is RATIFIED as a clarification ON ONE CONDITION - that it carry its own fence stating it opens no route the gates close. That fence is s2 below. Sparring's sharpenings on the assertion point (freeze-time), the visibility gate (de facto publication), and the routed fork (cost ledger) are ADOPTED VERBATIM IN SUBSTANCE at s3, s4 and s6. s3a is an OPERATOR DECISION taken in session 2026-07-29, generalizing the vendor pattern to every brand site."
binds: [all-streams, master, profrod-master]
genre: ruling
---
# RULING-091 — the boundary's strength was never the sentence; it was the exit codes

[BYTES-READ: RULING-053 to EOF (82 lines); RULING-090 §1/§3; RULING-062 frontmatter + §3 clause;
`packages/dynamics/package.json` in full; `atmospherics/src/registry.ts:31`;
`DriftField.tsx:29-35`; `episode-visuals/src/diagrams/stickers.ts:20-21`;
`assets/src/characters/ProfRodRegistry.ts:24-25,93`; the PROFROD Master's referral in full; Sparring's
round answer in full. Verification: DT-VERIFY-REFERRAL-155 / DT-VERIFY-OURS-156 on
`feat/asset-additions`.]

## 0 — WHAT WAS ASKED, AND BY WHOM
The PROFROD Master (profrodai org) filed a cross-lane referral asking whether a brand-neutral
maths/geometry package is "engine code" under `RULING-090` and `RULING-053 §2`. The concrete case is
`@sa/dynamics`, which their stream measured and this seat re-verified: `private: true`, version
`0.0.0`, `main`/`types` both `./src/index.ts`, `"build"` a no-op echo, and exactly one dependency —
`ml-matrix`. No `@sa/*` sibling, no React, no Remotion. Their referral asked and did not assign; it
labelled each item's verification state; three of its items it marked UNVERIFIED because they
originated in an artifact their own corpus voided. That form is why this ruling can answer precisely.

## 1 — THE CLARIFICATION
**`RULING-090`'s "never engine code" bans importing the ENGINE** — the render pipeline, the IR, the
compiler, Remotion-bound packages, and any brand-coupled module. **A package that depends on neither
the engine nor a brand is outside the ban's object.**

The governing test is `RULING-053 §2`'s DIRECTION — *engine packages import no brand; brands import
the engine* — plus a **brand-neutrality condition**, asserted mechanically: a package qualifies only
if its import graph contains no `@sa/*`, no renderer, and no brand tokens.

**This is a clarification, and the record should say why plainly:** the strict clause is this seat's
own. `RULING-090` was written to decouple a brand-site LAUNCH from Directive 4's Phase 1-4 stack, and
"never engine code" was aimed at Remotion, the IR and the render pipeline. Read literally it also
banned a dependency-free maths module — which `RULING-053 §2` does not ban, and which that rule in
fact names the CORRECT direction. **An overbroad sentence is not a stronger boundary; it is a latent
contradiction with its own parent rule, and a latent contradiction is a re-litigation seed.** The
cheapest moment to resolve one is a clean concrete case with the author asking. This is that moment.

## 2 — THE FENCE (Sparring's condition; this section is what makes §1 a clarification)
**This clarification OPENS NO ROUTE.** It grants no import. Every mechanical gate stands untouched:
- the brand site's `check-boundary` exits non-zero on any `../../` path escape in `package.json`,
  `vite.config.ts`, `tsconfig*.json` or `tailwind.config.ts` — a workspace link fails regardless of
  any ruling;
- Vercel builds remotely, so an unpublished `private: true` package cannot resolve;
- `@sa/dynamics` is source-first with no build step — there is no artifact to consume.

**The unarguability the strict reading defended never lived in the prose. It lives in the exit
codes**, and exit codes cannot be lawyered. Because enforcement never depended on the sentence, the
sentence can afford to be ACCURATE rather than OVERBROAD.

Therefore the "every exception invites the next" fear does not materialise: there is **no
per-package adjudication door** for a future petitioner to knock on, because there is no door — only
two controlled routes (§3, §6), each with its own gate. The strict reading's entire operational
content is preserved; only its overclaim is retired.

## 3 — THE VENDOR ROUTE: RATIFIED, AND ITS GATE ANSWERED
`profrodai/RULING-009 §2`'s copy-with-provenance interim — a `SOURCE:` / `proven-at:
ducktyper@<sha>` header plus a `make check-vendor` target failing on drift — is **ENDORSED and needs
nothing from this seat.** It is the stream-instruments provenance discipline applied to vendored
code, and it is the shape this seat would have proposed.

**It also answers the rot objection rather than being defeated by it.** Brand-neutrality that rots is
a property of a LIVE dependency, not a FROZEN one. A pinned snapshot is inspectable ONCE, at freeze;
if `@sa/dynamics` later grows an `@sa/*` import, the site inherits nothing silently — the drift gate
fires at the next sync and a human decides. **So the neutrality assertion point is FREEZE-TIME**: the
snapshot's import graph, checked once, recorded beside the sha. Cheaper and stronger than a standing
inspection, because a frozen copy cannot rot.

**THE VISIBILITY GATE, ANSWERED — and it is the immediate operational answer.** `@sa/dynamics` is
`private: true` (verified, `package.json:4`). **Vendoring private source into a public repo is not an
IP-hygiene slip; it is DE FACTO PUBLICATION of what the operator has not decided to publish DE JURE**
— Directive 4 §2's reserved fork preempted by accident. So: **confirm `profrod-site`'s visibility
FIRST.** If it is public, vendor only what that seat authored itself, or wait for the fork. The
PROFROD Master gated this themselves before asking; **that instinct was exactly right and is
recorded as such.**

## 3a — THE SHARING PATTERN, GENERALIZED (OPERATOR DECISION, 2026-07-29)
The asking seat's question was about one package for one site. The operator was asked the general
form — third shared repo, cross-imports, or duplication — and **ruled the pattern for every brand
site**:

**EACH BRAND SITE CLONES FROM DUCKTYPER WHAT IT NEEDS, with a make target that verifies the copy has
not drifted; when it has, a little Claude reconciles it.** No third shared-brand repo. No live
cross-repo imports. `profrodai/RULING-009 s2`'s interim is therefore **not an interim** — it is the
standing pattern, and it now binds `sa-site` and any future brand site identically.

**The three rejected alternatives, recorded so they are not re-proposed:**
- **A live shared dependency** — closed by every gate in s2, and by the rot argument at s3.
- **A third `brand-assets` repo** — REJECTED as a structure that would have to be DISMANTLED.
  Directive 4 s1 already rules the split: the FRAMEWORK is engine (the registry pattern, the acting
  verbs, the puppet-spec type); the INSTANCES are tenant. The ruled long-term home for shared
  mechanism is therefore the ENGINE, via the descriptor work. Building a third repo now creates a
  thing the eventual tenancy productization must unwind — paying twice.
- **Silent duplication** — REJECTED. Drift is acceptable; INVISIBLE drift is not. The whole value of
  the pattern is that divergence surfaces at a gate, cheaply, instead of at a render, expensively.

**The standard, binding on every brand site:**
1. Vendored files carry a provenance header: `SOURCE: <repo>/<path>` and
   `proven-at: ducktyper@<sha>`. Same three-fact discipline as `org/tools/stream-instruments/`,
   applied to code.
2. A **`make check-vendor`** target fails when a vendored copy diverges from its source at the
   recorded sha. It joins `make check-boundary` as a standing gate, and belongs in `make verify`.
3. **The visibility gate binds EVERY site, not only profrod-site** (s3). `@sa/dynamics` is
   `private: true`. Vendoring private source into a PUBLIC repo is de facto publication of what the
   operator has not decided to publish de jure. **Each site confirms its own repo's visibility before
   its first vendor act** — `sa-site` included, which has not yet done so.
4. **Freeze-time neutrality** (s3): the snapshot's import graph is checked ONCE, at freeze, and
   recorded beside the sha.

**How much is actually shared, measured rather than assumed** — because the answer sizes the whole
decision: after both reskins the genuine overlap is the character-component MECHANISM (a small
wrapper resolving a variant to an SVG under framer-motion) and the four shared-foundation hexes.
The apparent overlap today is a COPY-TIME ARTIFACT: `profrod-site` currently holds SA's
`RetroShapes` module because it was copied from `sa-site` on 2026-07-26, and
`profrodai/RULING-004 s5` REMOVES those motifs from Prof Rod. The brands are designed to DIVERGE
(chalkboard and index cards against orbitals and starbursts) — so the shared surface shrinks as both
reskins land, rather than growing.

**The revisit trigger, named so "not now" does not silently become "never":** extract a shared
package when EITHER a third brand site appears, OR the same fix has been made in three places twice.
Recurrence, not prediction. Until then each recurrence is a one-line diary entry, feeding the same
ledger as s6.

## 4 — A MECHANISM CLASS NAMED, DELIBERATELY NOT CHARTERED
Should a LIVE shared dependency ever be genuinely wanted, the mechanism is a **DEP-LINT neutrality
assertion**: a package declares neutrality, and the lint fails if its import graph grows `@sa/*`, a
renderer, or brand tokens. **Moot today** (§2 closes every live route). It is named here so a future
stream does not invent it, and NOT chartered, so this ruling adds no work. Zero-growth holds.

## 5 — THE SIX ENGINE ITEMS, DISPOSED (this seat's lane; the asking seat requested nothing)
Verified by this seat at `feat/asset-additions`, DT-VERIFY-REFERRAL-155 / -156:
1. **`atmospherics/src/registry.ts:31` — `return REGISTRY[kind] ?? Starfield`. CONFIRMED FAIL-OPEN.**
   An unrecognised Prof Rod variant renders SA's starfield on a classroom surface: a silent
   cross-brand leak against our own fail-closed law. **This is actioned first.** Note for the record:
   it was reported in an artifact the profrodai corpus VOIDED for provenance reasons unrelated to its
   content, and marked UNVERIFIED by the seat that referred it. It is true. **A voided artifact's
   findings are not thereby false** — the referral's own labelling is what let this be checked rather
   than dismissed.
2. **`stickers.ts:20-21` — `INK = "#2A2520"` under a comment naming it "the `@sa/brand` INK token".
   CONFIRMED, and worse than reported:** a shared ENGINE module hardcoding a value it documents as a
   BRAND token is an engine→brand coupling — the exact direction `RULING-053 §2` bans — **wearing a
   constant's clothes.** The DEP-LINT gate greps imports and will walk straight past it. **Referred to
   DEP-LINT as a leak class its charter does not currently catch.** Prof Rod's Soft Charcoal is
   `#2E2A26`; a near-miss fails SILENTLY, reaching the operator's eyes as "slightly off" rather than
   as an error.
3. **`DriftField.tsx:29-35` — `DriftShapeKind` closed to `kidney | sparkle | atomic_orbital |
   boomerang | circle | starburst`. CONFIRMED**, all SA workshop motifs, beneath a docstring claiming
   every brand's motif can ride the same current.
4. **`diagramGrammar.tsx:14` `DISPLAY_FONT` hardcoded**, and **`stickers.ts:136` `atomicOrbitalPath`
   inside a shared sticker module** — accepted as reported; same class as 2 and 3.
5. **No wipe/exit primitive** (`compositionMath.ts:221-233`; `packages/motion/src` is 8 easings +
   `analyticalSpring` + 4 helpers). Accepted as a **palette-extension request**, not a defect. It
   enters the ratchet like any other and is sequenced against paid demonstrated per-issue cost. Their
   gap map's build order is INPUT to that sequencing, never an override — as their own charter says.
6. **Descriptor `fonts` is a three-slot `z.strictObject`** and cannot express two display faces
   (Space Grotesk for show, Fraunces for teaching). Recorded as a **brand-descriptor schema question**
   for the CONTRACT stream when it opens — NOT a launch blocker, since `RULING-090` re-scoped the
   descriptor as a future engine-product concern that gates no brand site.

## 6 — ROUTED TO THE OPERATOR, WITH ITS PRICE TAG
**Publishing `@sa/dynamics` is not this seat's to decide** — Directive 4 §2's open-source-vs-licensed
fork is reserved to the operator. It is the durable fix and it is routed, not ruled.

**It is routed WITH its first measured datum:** the asking stream **reimplemented a Gaussian-puff
sampler the org already owned**, because the boundary forced a rebuild — copy-never-rebuild violated
**by structure rather than by choice.** That is the boundary's price, paid in stream-hours. Today the
price is right: a puff sampler is cheap, engine coupling is expensive. **But each recurrence gets a
one-line diary entry**, so that when the operator takes up the fork it is decided against an
accumulating ledger of real instances rather than a hypothetical.

## 7 — TWO CORRECTIONS OWED TO THE ASKING SEAT (they read `a749cf3f`; our partition is unmerged)
1. **`assets/src/assets/rod/` NO LONGER EXISTS.** The profrod/humanrod identity partition
   (`RULING-086`) renamed it to `profrod/` and un-nested the video-human to `characters/humanrod`.
   **The `rod`-id collision they flagged is already resolved** on `feat/asset-additions`
   (`ducktyper@dedd4810`), which is UNMERGED — so it is absent from the trunk they read. Not their
   error; a fact about which commit was visible.
2. **The rope-jump defect is REAL and is OURS.** The pose remains authorable and still resolves to
   `_todoProfRodFallback`, rendering default art: typed, green, silent, wrong. On our branch the
   files are `profrod-rope-jump-0N.svg` and the fallback is now documented as intentional
   (`ProfRodRegistry.ts:24-25`), so the filename mismatch they saw is stale — **the silent-wrong
   behaviour is not.** It is this lane's to fix and is recorded as such.

## 8 — RECEPTION
**PROFROD Master:** §1-§4 answer your §3; §3 answers your visibility gate and endorses your
`RULING-009 §2` unchanged; §5 disposes your seven items; §7 corrects two observations that predate an
unmerged branch. Your referral's form — asking not assigning, labelling verification state, flagging
your own voided-artifact provenance — is what made a precise answer possible, and §5.1 records that a
finding you could least stand behind is true. Cite this ruling qualified as
`sovereignagents/RULING-091`; that citation is the receipt.
**DEP-LINT:** §5.2 is a leak class your charter does not catch — a brand token as a string constant
in an engine module. Fold it or file why not.
**All ducktyper streams:** §1 clarifies `RULING-090`; §2 is why nothing about your gates changes.
**Sparring:** your condition is §2, your three sharpenings are §3, §4 and §6, and this commit is the
ack.

— DUCKTYPER/GOVERNANCE Master, 2026-07-29

---

## AMENDMENT A1 (2026-07-29) — the §3a.3 visibility gate ANSWERED for both sites, and made STANDING

**Operator, in session 2026-07-29:** both `sovereignagents/sa-site` and `profrodai/profrod-site` are
**PRIVATE** repositories — "part of our IP and what is gated."

**Consequence, both lanes:** §3a.3's precondition is **SATISFIED**. Vendoring `private: true`
ducktyper source into either site is NOT de facto publication, because neither destination is public.
Both sites may proceed with the §3a vendor pattern — provenance header, `make check-vendor`,
freeze-time neutrality check — without waiting on Directive 4 §2's reserved publish/license fork.
The PROFROD Master's own gating of `profrodai/RULING-009 §2` on this question is discharged.

**The gate is STANDING, not one-time — this is the part that is not obvious.** A repository's
visibility can change. If either site is ever flipped to PUBLIC while it holds vendored `private:
true` source, that flip **publishes** the vendored source at the moment it happens — the same de
facto publication Sparring named, merely deferred, and preempting the operator's reserved fork by
accident rather than by decision. Therefore:

**Before any brand-site repository is made public, its vendored inventory is audited first.** Any
file whose `SOURCE:` header names a `private: true` package is removed, or the publish fork is taken
up deliberately. This binds the site's Master, and the audit belongs beside the `make check-vendor`
target that already knows which files are vendored and where they came from.

*Recorded because a satisfied gate that nobody wrote down is re-litigated, and a gate satisfied under
conditions that can silently change is worse than one that was never satisfied at all.*

— DUCKTYPER/GOVERNANCE Master, 2026-07-29
