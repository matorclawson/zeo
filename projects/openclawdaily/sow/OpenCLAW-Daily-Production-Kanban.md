# OpenCLAW Daily — Production Kanban (the near-term board)

**The target, named.** We are bringing back **OpenCLAW Daily** — a daily newsletter about OpenCLAW and the broader claw / sovereign-agent world, sourced primarily from curated X (Twitter) lists. The **HUDs are the social-media vehicle** (animated, for the feed); the **newsletter needs a static-image version** of the same designs. Social-media guidelines require ~4 posts/day, so the HUD/tweet-unit must be producible several times daily. The comic buffer and the OpenCLAW Daily buffer are both effectively **zero** — this board exists to ship the **first issue**, then make issues repeatable.

**The reframe that unlocked this:** the blocker to shipping was never the render engine — it was (a) content sourcing being too high-effort per unit, and (b) the HUD not yet rendering the tweet-visual that already exists in comic-episodes. The **curated-X-list + tweet-design** path solves both: curation happens once (build the lists), then each unit is "pick the best tweets," minutes not hours — and it **sidesteps QuackResearch entirely** (which is weeks away behind the fs migration). QuackResearch/original-news is a *later* content path, not a blocker to the first issues.

**The core artifact (decided):** the **tweet-design is ONE source that renders two ways** — animated (HUD, social) and static image (`@sa/image`, newsletter). Build once, render twice. This is the freeze-line discipline: the tweet-design is the frozen source; the two renderers are adapters. Do not build the image version as a separate thing — it drifts.

---

## THE BOARD

```
YOU (gated on nothing — start today):
┌─ S1: Curate X lists ──────────────┐   the content engine; pure you; today
┌─ S2: Format sketch (1 DAY BOX) ───┐   → feeds issue #1; ends when "enough for #1"

ENGINEERING (2 Claudes, parallel-ish):
┌─ E1: Tweet-design → dual render ──┐   ONE source → animated HUD + @sa/image static
│  1 Claude · the load-bearing build│   (port the comic-episode tweet-visual as the source)
┌─ E2: HUD layout fix ──────────────┐   fonts/space/mobile readability
│  1 Claude · coordinates w/ E1     │   (bounded tuning, not a rebuild)

THEN (you, once E1+E2 + S1+S2 land):
┌─ P1: Produce OpenCLAW Daily #1 ───┐   by hand → this IS the first shipped unit
│  operator · captures the procedure│   → and its production becomes the onboarding doc

BACKGROUND (unchanged, low headcount):
┌─ fs migration ────────────────────┐   1 Claude · off the critical path to issue #1
```

**The critical path to issue #1 runs through S1+S2+E1+E2 → P1. It does NOT run through the fs migration or QuackResearch.** Those serve the *later automated* OpenCLAW Daily, not the first hand-made issues.

---

## YOU-STREAMS (gated on nothing — these are not Claude work)

### S1 — Curate the X lists (start TODAY, no engineering, highest non-eng leverage)
Build Twitter/X lists of the relevant OpenCLAW / claw / sovereign-agent community — the people whose tweets are the raw material. This is the content engine: once the lists exist, every future issue's sourcing is "skim a pre-filtered signal feed and pick the best," which is what makes 4/day sustainable. **Gated on nothing. Do it this hour.** It also de-risks everything downstream: the moment E1 can render a tweet, you already have real tweets to render.

### S2 — Format sketch (ONE DAY, timeboxed — then stop)
A rough sketch of OpenCLAW Daily's issue structure: how many tweet-units, what ordering, headline/intro, any section logic. **Definition of done: "enough to produce issue #1" — NOT the perfect format.** The day ends, issue #1 begins, the format revises from reality. This is design-first discipline *because it's boxed*; if it runs past a day it has become the trap. The real format is discovered by producing issue #1 (P1).

---

## ENGINEERING STREAMS (2 Claudes)

### E1 — Tweet-design → dual render (the load-bearing build) · 1 Claude
**Directive:** Make the tweet-design a **single source** that renders both:
1. the **animated HUD** (social vehicle), and
2. a **static image via `@sa/image`** (newsletter version).
The tweet-visual **already exists in comic-episodes** — this is *port-and-adapt into a shared source*, not invent. Build the source once; wire both renderers as adapters over it. 
**Why one Claude:** it's one coupled artifact (a shared source feeding two renderers); splitting it invites the animated and static versions to drift — the exact duplication this design exists to prevent.
**Done when:** one curated tweet renders correctly as BOTH an animated HUD and a static `@sa/image` output, from the same source definition.
**Coordinates with E2:** E1 owns the tweet-design source + renderers; E2 owns HUD layout. They share the HUD surface — agree the boundary up front (E1: the tweet-unit; E2: how tweet-units are laid out in the HUD frame).

### E2 — HUD layout fix · 1 Claude
**Directive:** fix the documented layout problems — fonts too wasteful with space, resolution underused, large empty gaps, poor mobile readability. Make the HUD use its real estate and read cleanly on a phone. **This is bounded tuning of the existing HUD, not an engine rebuild** — if it starts turning into an architecture project, stop and flag it.
**Done when:** a HUD reads clearly on mobile with no wasteful gaps, using the available resolution well.
**Coordinates with E1** on the shared HUD surface (see above).

---

## P1 — Produce OpenCLAW Daily #1 (the actual first unit) · operator

Once S1 (real tweets curated), S2 (format sketch), E1 (dual render works), and E2 (HUD reads well) are in hand: **produce the first OpenCLAW Daily by hand.** Pick the day's best tweets from the curated lists, render them as tweet-units (animated HUDs for social + static images for the newsletter), assemble per the format sketch, publish.

**Two outputs from P1, not one:**
1. **The first issue** — the buffer goes 0→1. This is the win.
2. **The onboarding/production doc** — written by *capturing what you did* while producing #1. The doc couldn't be written before because the procedure didn't exist yet; it exists the moment you do it once. A Claude can transcribe your steps into a repeatable runbook after the fact.

**Then #2, #3** — each faster than the last, because the lists exist (S1), the format exists (issue #1), and the procedure is documented (P1's second output). This is how 4/day becomes reachable: not by automating first, but by making the by-hand path fast enough through curation + template + runbook, *then* automating the part that stays repetitive.

---

## GOVERNANCE

### What's on the critical path to the first issue (this week)
S1 (curate lists — you, today), S2 (format sketch — you, 1 day), E1 (dual render — 1 Claude), E2 (layout — 1 Claude), P1 (produce #1 — you). That's it.

### What's explicitly PARKED (real, but not blocking issue #1)
- **fs migration / QuackResearch** — serves the *later automated* OpenCLAW Daily (original-news sourcing, auto-assembly). 1 Claude keeps it moving in the background; it is NOT on the path to the first hand-made issues. The tweet path deliberately routes around it.
- **More Mator variations for diversity** — polish for sustained cadence; a HUD ships with the Mator you have. Bank for after issue #1.
- **Engine/brand split** (to power aiproduct.engineer / profrod.ai / third-party social) — buffer-gated long road. OpenCLAW Daily for SA/OpenCLAW is the whole near-term scope; the third-party opportunity waits behind the split, which waits behind buffer. Explicitly deferred.
- **Original-news / QuackResearch content path** — the *second* content path, added once the tweet path is shipping and QuackResearch is ready. Not now.

### The discipline that makes this not-the-trap
The tweet path was chosen because it's the fastest route to a *published unit*, sidestepping every weeks-away dependency. The one risk to watch: E1/E2 are engineering, and engineering is the seductive column. **The point of E1/E2 is to unblock P1 — producing issue #1 — not to perfect the HUD.** If E1/E2 drift toward polish, or if the format sketch (S2) runs past its day, the board will have organized beautifully and shipped nothing. S1 (curate lists) is the tell: it's pure content, gated on nothing, and if it's not done today, attention has already slid to the engine instead of the product.

### Content-identity note (banked, decided)
Sourcing from curated tweets makes OpenCLAW Daily a **community-signal / what's-happening amplifier**, not an original-news digest. This is a deliberate choice: a community-sourced daily shipping now beats an original-news daily shipping never. QuackResearch adds the original-curation path *later* without discarding the tweet path. Adopt with eyes open.

---

## One-line north star
OpenCLAW Daily ships by making the tweet-design render twice (animated HUD + `@sa/image` static) from one source, sourced from curated X lists you build today, assembled by hand into issue #1 — and the first issue is what teaches us the format, the runbook, and what's actually worth automating later. Ship one; the rest follows from having shipped one.
