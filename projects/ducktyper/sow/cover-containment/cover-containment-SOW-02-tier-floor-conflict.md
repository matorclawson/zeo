---
sow: cover-containment
n: 2
rev: b
schema_rev: 17
project: ducktyper
genre: sow
status: RULING-REQUESTED
lifecycle: ESCALATION
created: '2026-09-01'
updated: '2026-09-01'
supersedes: 1
requested_by: "cover-containment#1 (this seat's own charter, whose ground this filing verified before dispatching any stream against it)"
incarnation: 9b04e443
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-dtm3-cover-charter
work_repo: zeroemployeeorg/ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: master/dtm3/cover-containment-charter-20260901
last_head_sow_repo: b855109f02fd487d129cfa6d56454d4f0c593508
last_head_work_repo: 3234da3ec9f6e0b6d9b74fbdec55ecf763677ace
last_host: matormini-01.local
issue_first: true
restaufwand: 8
done_when: "Principal answers q1 and q2 below. Until then the containment packet is NOT dispatched; the charter itself is unaffected and may land."
open_questions:
  - id: q1-tier-mapping
    question: "comicCover/ has NO dek concept - grep for 'dek' across packages/covers/src/comicCover/ returns ZERO hits. The Principal's modification 3 sets floors for title / dek / metadata, but the live designs paint title / kicker / footer / footer-secondary / pillar / series / issue. Which live tier is the 'dek' whose 16 CSS px floor binds, and do the remaining ornamental tiers take the 12 CSS px metadata floor or an explicit exemption? A stream told to fit 'each text tier' against a three-name vocabulary that does not exist in the code must INVENT the mapping, and inventing a mapping is producing a value instead of reading one."
    owner: principal
    status: OPEN
  - id: q2-mod3-mod8-collision
    question: "Modification 3 says a design whose text cannot fit at its floor IS ILLEGAL. Modification 8 says the clean five must remain clean. Measured against the live constants, ALL NINE non-title tiers across ALL THREE designs are below the 12 CSS px metadata floor - including EnsembleStage, the only design that survived the operator review and the design three of the clean five depend on. Applied literally, modification 3 makes every current cover illegal and modification 8 becomes unsatisfiable. Which yields?"
    owner: principal
    status: OPEN
ledger:
  - claim: charter-byte-claims-independently-reverified-at-ducktyper-trunk
    state: FINDING
    commit: self
    gate: "CLAUDE.md sec3 charter-cause-is-an-instrument - a charter's stated CAUSE is a hypothesis until falsified against live bytes by the seat that will dispatch against it"
    check: "All four causes in the Principal decision CONFIRMED by this seat at ducktyper origin/main 3234da3e, not inherited from Sparring's table: (1) git show origin/main:packages/covers/src/comicCover/render.ts | sed -n 35,50p -> aspectForFormat returns \"1x1\" | \"4x5\" | \"9x16\", no 16x9 in the return type; grep for youtube or 16x9 in that file -> ZERO hits. (2) HeroSpotlight.tsx:58,64,70 -> titleFont base*0.125 / 0.12 / 0.13, canvas-proportional only. (3) TypographicDrama.tsx:21,23 -> titleFontSize height*0.13, footerFontSize height*0.02. (4) git grep -E 'coverFrame|assertCover|titleFit|textFitProbe' origin/main -- packages/covers/src/comicCover/ -> ZERO hits."
  - claim: nine-sub-floor-tiers-not-one-and-the-smallest-is-unnamed
    state: FINDING
    commit: self
    gate: "the Principal's own arithmetic method, reproduced: canvas px at 1080 divided by 3 for a 360-CSS-px viewport, which is how ~7.2 CSS px was derived for the 22 px footer"
    check: "Every fontSize term enumerated by git show at origin/main across all three design files. HeroSpotlight base=Math.min(width,height)=1080 at 1x1: pillarFont 23.8px -> 7.9 CSS px, seriesFont 19.4px -> 6.5, issue*0.14 19.7px -> 6.6. TypographicDrama at height 1080: kicker 19px -> 6.3, footer 22px -> 7.3, footer*0.82 18px -> 6.0 (line 193, the SMALLEST painted text in the cover system and named nowhere in the decision). EnsembleStage at height 1080: kicker 21px -> 7.0, pillar 18px -> 6.1. NINE tiers, ALL below the 12 CSS px metadata floor. Every title tier passes; EnsembleStage's title clears 24 by 3 CSS px."
  - claim: sizing-basis-is-inconsistent-across-designs-and-inflates-9x16-titles
    state: FINDING
    commit: self
    gate: "second-instance exposure - the defect is invisible at 1x1 and only appears when a second aspect is computed"
    check: "HeroSpotlight.tsx:56 sizes from base = Math.min(width,height); TypographicDrama.tsx:21 and EnsembleStage.tsx:44 size from height alone. At 9x16 (1080x1920) TypographicDrama's title computes 1920*0.13 = 250 canvas px -> ~83 CSS px at a 360 viewport, versus 46.8 at 1x1 - the same design, nearly double the type, from the basis alone. This is an independent bleed cause on top of the missing length term, and it corroborates modification 2's one-descriptor requirement from a direction the decision did not cite."
  - claim: containment-packet-not-dispatched-pending-ruling
    state: FINDING
    commit: self
    gate: "CLAUDE.md sec7 ESCALATE - a stream deciding on its own to resolve an ambiguous contract is the autonomy this org does not grant"
    check: "No stream spawned against the eight modifications as of this filing. The only child dispatched this session is d5-guard-census-tripwire, which is instrument-space, guard-scoped, and touches none of this."
---

# SOW-02 — The tier vocabulary does not exist in the code, and modifications 3 and 8 collide

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** RULING-REQUESTED ·
**Supersedes:** SOW-01 (which stays authoritative on the charter itself — this
revision adds a verified finding and one routed question; it retracts nothing)

## 0 — Why this exists

SOW-01 carried the Principal's four implementation causes forward. Doctrine says
a charter's stated PROBLEM is real but its stated CAUSE is a HYPOTHESIS, and the
seat that will dispatch against it grounds the diagnosis. So before dispatching
anything, this seat re-verified all four causes at ducktyper trunk `3234da3e`.

**All four are TRUE.** Sparring's ratification was accurate and is not disturbed.

**But the enumeration that confirmed them surfaced a fifth fact the decision does
not name, and it changes the packet's shape.** That is this filing.

## 1 — The measured table (every painted text tier, all three designs)

At 1080×1080 (`linkedin-carousel`), CSS px at a 360-CSS-px-wide viewport =
canvas px ÷ 3 — the Principal's own method, which produced "~7.2 CSS px" for the
22 px footer.

| Design | Tier | Source | canvas px | **CSS px @360** | vs floor |
| --- | --- | --- | --- | --- | --- |
| HeroSpotlight | title | `base*0.125` (`base = min(w,h)`) | 135 | **45.0** | ✅ ≥24 |
| HeroSpotlight | pillar | `base*0.022` | 23.8 | **7.9** | ❌ <12 |
| HeroSpotlight | series | `base*0.018` | 19.4 | **6.5** | ❌ <12 |
| HeroSpotlight | issue label | `issue*0.14` | 19.7 | **6.6** | ❌ <12 |
| TypographicDrama | title | `height*0.13` | 140 | **46.7** | ✅ |
| TypographicDrama | kicker | `height*0.018` | 19 | **6.3** | ❌ |
| TypographicDrama | footer | `height*0.02` | 22 | **7.3** | ❌ ← the one the decision names |
| TypographicDrama | footer-secondary | `footer*0.82` (line 193) | 18 | **6.0** | ❌ ← **smallest in the system, unnamed** |
| EnsembleStage | title | `height*0.075` | 81 | **27.0** | ✅ by 3 |
| EnsembleStage | kicker | `height*0.019` | 21 | **7.0** | ❌ |
| EnsembleStage | pillar | `height*0.017` | 18 | **6.1** | ❌ |

**Nine sub-floor tiers across three designs, not one.** Every title clears its
floor; **every non-title tier in every design fails it.** The decision named
`footerFontSize` — true, and the third-smallest of nine.

## 2 — The two findings the table forces

### Finding A — the tier vocabulary does not exist in the code

`git grep dek` across `packages/covers/src/comicCover/` returns **zero hits.**
There is no dek. Modification 3's product constants are stated for
**title / dek / metadata**; the designs paint **title / kicker / footer /
footer-secondary / pillar / series / issue**. The mapping between the two
vocabularies is not written down anywhere.

This matters more than it looks. The Operator's rejection of
`001--linkedin-carousel--typographic-drama` was *"subtitle too small."* There is
no subtitle in that design — there is a kicker at 6.3 CSS px and a footer at 7.3.
**Which one the Operator was looking at is not recorded**, and a stream that fixes
the footer while the Operator meant the kicker will ship a cover that gets
rejected a second time for the same reason. A stream handed a three-name floor
spec against a seven-name implementation will invent the mapping. Inventing a
mapping is producing a value instead of reading one — this corpus's own named
failure, and the exact class of the error dtm2 recorded against itself last
session.

### Finding B — modifications 3 and 8 collide on the live constants

- **Modification 3:** *"If the full text cannot fit at its floor, that design is
  illegal."*
- **Modification 8:** *"The other five must remain structurally and
  mobile-legibility clean."*

Applied literally to the measured table: **all three designs are illegal at every
aspect today**, because every one of them paints at least two tiers below the
12 CSS px metadata floor. That includes **EnsembleStage — the only design that
survived the Operator's review**, which Sparring's structural table called *"the
only design that survives the long title,"* and on which three of the five clean
covers depend.

So modification 8's "clean five must remain clean" is **unsatisfiable** against
modification 3's floors as written. One of them has to yield, and **which one
yields decides whether this is a containment fix or a redesign.** That is not a
call this seat may make: it is the difference between the packet the Principal
authorized and a materially larger one, and CLAUDE.md §7 bans exactly this kind
of unilateral re-scoping in either direction.

### Finding C (corroborating, no question attached) — the sizing basis is inconsistent

`HeroSpotlight` sizes from `Math.min(width, height)`. `TypographicDrama` and
`EnsembleStage` size from `height` alone. At 9×16 that gives TypographicDrama a
`1920 * 0.13 = 250` canvas px title — **~83 CSS px, nearly double its 1×1 size,
from the basis alone**, before any title-length term enters. This is an
independent bleed cause the decision does not cite, and it *strengthens*
modification 2 (one promoted descriptor consumed by both render and gate) from a
direction the decision reached by another route. No ruling needed; the executing
stream needs to know it exists so it does not "fix" the constants per-design and
leave the basis divergent.

## 3 — What this seat did NOT do

- **Did not dispatch the containment packet.** No stream exists against the eight
  modifications. It would have hit Finding B in its first hour and either invented
  a mapping or ground against a contradiction.
- **Did not amend the charter's binding text.** SOW-01's §3 still carries the
  eight modifications verbatim. A Master editing a Principal's binding
  modifications to make them consistent is the wrong seat doing the right thing.
- **Did not touch a byte of DuckTyper.** Every check above is `git show` and
  `git grep` against `origin/main`. Zero production bytes; RULING-383 untouched.
- **Did not soften the finding to keep the charter clean.** The charter is mine
  and this finding complicates it. Filing it anyway is the point.

## 4 — This seat's lean, offered so the ruling can be one round

**On q1:** the honest reading is that `comicCover`'s tiers do not decompose into
the Principal's three, and the decision's vocabulary was written against
`coverFrame`'s model, not `comicCover`'s. The promoted descriptor of
modification 2 is the natural place to FIX the vocabulary — it must name text
boxes anyway, so let it name the *tiers* canonically (`title`, `dek`, `metadata`)
and let each design DECLARE which of its painted runs is which. Then the floors
bind a real, read mapping instead of an invented one, and Finding A dissolves
into modification 2 rather than becoming a fourth axis.

**On q2:** this seat's lean is that **modification 3 yields at the metadata tier
only, and modification 8 holds.** Reasons: the Operator rejected four covers on
*title bleed, collision, and one unreadable small tier* — not on ornamental
furniture; the clean five are the regression baseline, and a charter that
invalidates its own baseline cannot grade anything; and a 12 CSS px floor applied
to a decorative series marker would make every design illegal without addressing
a single thing the Operator actually named. The narrower rule that still honours
the Operator's bar: **the floors bind every tier that carries READING content —
title and whatever the descriptor declares as `dek` — and the metadata floor
binds any tier the reader is expected to READ rather than register.** Ornamental
runs get an explicit, named exemption in the descriptor, so the exemption is
DECLARED and gate-visible rather than implicit in a constant.

**This is a lean, not a decision.** If the Principal reads the Operator's
"all that machinery should apply here too" as binding every painted glyph, then
q2 resolves the other way and the packet is a redesign — which is a legitimate
answer this seat will execute without argument. What this seat will not do is
pick between them on its own and call it containment.

## 5 — What is not blocked by this

**The charter itself (SOW-01) is unaffected and should land.** Its eight
modifications are the Principal's verbatim and this filing amends none of them;
it reports that two of them collide on live constants. PR #258 carries both
files, so the charter reaches trunk with its own first correction attached rather
than clean-and-wrong.

**The guard-census tripwire is unaffected** — instrument-space, guard-scoped,
dispatched parallel per Sparring ruling 2, and it touches nothing here.

**Only the containment packet's dispatch waits**, and only on q1 and q2.
