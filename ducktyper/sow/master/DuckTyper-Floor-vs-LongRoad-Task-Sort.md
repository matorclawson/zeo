# DuckTyper — The Differentiation Floor and the Long Road
### A task-level sort: what is essential to ship differentiated content vs. what can be added
*Working draft — June 2026 · Master Claude with Rod Rivera · corrects the over-broad gating in SOW Rev 32 · feeds the next doctrine/SOW rev*

---

## 0. The law that sorts everything

**We compile for consistency; we must never look compiled.** Determinism buys exactly one thing — a character who is reliably themselves across five hundred episodes. It does not buy bespoke-feel, and done cheaply it works *against* it: **sameness is the smell of determinism done thin.** The cure for the machine-tell is never less determinism; it is depth and authored variety on the decision side of the freeze.

This matters because of the flywheel, not in spite of it. Episodes → audience → credibility → sponsors and commissioned series → pricing power. **That flywheel only spins on differentiated content.** Slop doesn't build credibility, it spends it; sponsors don't attach to it; D16's "brand power equals pricing power" presumes a brand worth the power. So the differentiation floor is **not** a quality nicety sitting below revenue in the preemption order — it is the *precondition* for the revenue. That is the airtight reason it cannot be ranked "last": it isn't "engine work" in the sense D8 means. It is the thing that makes the shippable thing worth shipping.

Rev 32 took "engine work is last" and stretched it across *all* engine work, including the work that is the product itself. This document draws the line Rev 32 erased.

---

## 1. The three buckets, and the test

| Bucket | What it is | Where it ranks |
|:---|:---|:---|
| **Differentiation floor** *(must-have)* | Work that removes the machine-tell — that a real viewer feels in the next comic. The reason the content is not slop. | **With comic production**, not below it. You cannot bank six *good* comics if the engine can't draw a non-generic diagram. |
| **Cadence floor** *(must-have minimum)* | The *minimum* automation to sustain the daily-ish rhythm without burning the operator. Viewer-invisible, but cadence-critical. | **Essential when it's the binding constraint** (manual production can't keep cadence); deferrable while a human can still hand-crank an episode. Only ever the minimum. |
| **The long road** *(added)* | Capability, generality, the living cast, real-time, a second universe. Viewer-invisible and cadence-neutral. | **Buffer-gated** (the Rev 32 §0.5 rule): last in the preemption order; architect toward it, pace it behind the buffer. |

**The test, applied per cut (not per track):**
1. **Does a real viewer feel the difference in the next comic?** Yes → differentiation floor. No → go to 2.
2. **Is manual production unable to keep cadence without it?** Yes → cadence floor (minimum slice only). No → the long road.

**Two guardrails on the test, so "differentiation" can't rationalize infinite polish:**
- **Bounded by the 80% rule (D4).** You raise the *floor* so *all* comics clear the slop bar. You do **not** polish one comic from 80 to 99 while the next never ships. "A viewer feels it" means a tell a real viewer would perceive — not the engineer's private itch.
- **"With production" is conditional on blocking production.** Floor work that is *required to clear the invisible-compiler bar* ranks with production. Floor work *beyond the bar* is the gold-plating D4 warns against. The bar is the line.

---

## 2. The task sort (by current track)

### 2.1 — Differentiation floor — MUST-HAVE (ranks with production)

| Work | Why it's floor (the tell it removes) | Note |
|:---|:---|:---|
| **On-model character fidelity** | A character who drifts off-model frame to frame is the baseline slop-tell. This is what determinism buys — table-stakes differentiation. | Already the spine of the engine; protect it. |
| **DG + T11/T12/T13 — in-universe explanatory visuals** | "Matplotlib in a frame" is the **loudest** tell in *educational* content, where the diagram is the payload. A chart that belongs to the world is the single biggest differentiator. | **Flagship.** The SOW already caught this exact failure. |
| **SP — natural notation narration** | TTS saying "dollar sign Q" instead of "the value Q" instantly reads as unattended machine output. | In build. |
| **BR — organic bubble/tail geometry** | A stuck-on CSS triangle vs. a tail that's part of the body contour is hand-made vs. stamped. | In build. |
| **WP — scene depth & variety** | A bare void, or the same three rooms, reads cheap and repetitive. Worlds with ceilings, props, furniture read authored. | In build (GROW). |
| **Atmospherics / living backgrounds** | A static backdrop reads dead; a world that breathes reads alive. | Mechanism shipped; legibility in build. |
| **Asset depth & variety** | The "same six stickers" is the *sameness smell* — the most common determinism-done-thin tell. | Near-term: **pre-author + operator-bless** a deep library by hand. The *automated* on-demand loop is long-road (§2.3, AG). |
| **Voice / delivery quality** | Robotic, flat delivery is a tell regardless of script quality. | Gated on the narrator audition (human-blocked; never fabricate voiceIds). |
| **Character-canon discipline** (bibles, voice/relationship consistency) | A character contradicting established canon is a slow tell that erodes the parasocial bond. | **Cheap floor:** maintain the bibles as canon contracts. The *automated* memory-consuming agent is long-road (§2.3, CA). |

### 2.2 — Cadence floor — MUST-HAVE MINIMUM (essential when it's the binding constraint)

| Work | Why it's cadence-floor | The minimum (don't over-build) |
|:---|:---|:---|
| **Reliable brief → moments → IR → render path** (narrative-author hardening; the thin slice of T15) | Daily-ish cadence dies if each episode takes hours of hand-assembly. | A path a human can drive in minutes, with the brief arriving by hand. **Not** the full agentic writers' room — that's §2.3. |
| **render-diagnostics — the eye-protector** | The operator's eye is the scarce serial resource; if the cheap pass doesn't predict the render, the eye is spent bug-hunting instead of shipping. | Wire the existing instrument (Pipeline C is built, not wired). |
| **Fail-closed gates** (the SP G-stage, the compiler purity boundary) | Daily-ish, lightly-reviewed output needs gates that catch leaks like a type-checker, or a tell ships unattended. | Already mostly built; keep them closed-by-construction. |

### 2.3 — The long road — ADDED (buffer-gated; architect toward, pace behind the buffer)

| Work | What it is | Why it waits |
|:---|:---|:---|
| **Loopy Louie (full)** | The living cast / 24-7 sovereign-agents production company (§3). | Months-to-years. The grandest, least-urgent thing on the board. |
| **AG — on-demand generate-and-freeze loop** | Director-agent requests an asset → genAI → bless → fingerprint → freeze. | The asset *depth* it serves is floor (achieved manually near-term); the *automated loop* is long-road. |
| **CA — automated memory-consuming character agent** | The cast reading their own arcs to make decisions. | The canon *discipline* is floor; the *autonomous consumer* is part of the living cast. |
| **UD-2 — descriptor extraction** | Lift the universe vocabulary into an injected descriptor (second-universe readiness). | No second universe yet; pure cost until there is. Hold UD-1 discipline at the margin meanwhile. |
| **MH + SPLIT** | Declare real deps; extract DuckTyper to its own monorepo. | Viewer-invisible; the split's payoff is a second universe (also long-road). MH can drip incrementally. |
| **RT — real-time / teaching tamagotchi** | The same IR driving a live Pixi/WebGPU companion. | A different *product*; architect toward (keep render-remotion lean), build later. |
| **A second universe** | A new descriptor (kids-math, pulp). | Far-off fantasy used to stress-test the architecture, not near-term work. |

### 2.4 — Enabling plumbing (viewer-invisible, but cheap and unblocks floor)
MS-09 (purity), OV (overlay IR), T14 (compile-integration), T16 (lint) are frame by the viewer test, but some are cheap and *unblock* floor work (e.g. purity protects determinism, which serves on-model fidelity). **Do opportunistically; never let them balloon into a sprint.**

---

## 3. Loopy Louie is a spectrum — the north star and the long road

This is the track most likely to be mis-scheduled, because its deep end is a genuine vision and its thin end is genuinely essential — and they share a name.

- **The thin end — cadence floor (do now, minimally):** a reliable, mostly-deterministic `brief → moments → freeze` path. Even semi-manual. This ships daily content. It is §2.2, and it is small.
- **The deep end — the long road (the north star, not now):** the OpenClaw/NanoClaw/NemoClaw architecture pointed inward at the studio — a **living cast** and a **production company that is alive**: always-on, persistent, credentialed agents that propose lines, debate delivery, judge whether a paper fits a character's arc, generate and test ideas **proactively**, 24/7. This is DuckTyper *becoming* the discipline Sovereign Agents teaches — the dogfood endgame, the QuackVerse limb made real.

**The discipline this demands:** do not let the deep end's grandeur pull capacity to it. The thin slice is cadence-floor; everything past it is buffer-gated long road. When someone proposes "Loopy Louie work," the first question is *which end of the spectrum* — because one ships comics this week and the other is a months-long endeavor that, pursued now, is precisely the studio-absorbs-everything failure mode wearing a visionary's coat.

---

## 4. The boundary calls I made (push on these)

Three cuts straddle the line; here's where I put them and why — correct me:
1. **Asset library → floor (depth) + long road (the on-demand loop).** Near-term you get differentiation from a deep *hand-authored, operator-blessed* library; you don't need AG's automated generation to clear the slop bar yet. If you think the manual library can't reach the depth needed fast enough, AG's loop graduates to cadence-floor.
2. **The cast → floor (canon discipline) + long road (the autonomous agents).** Consistency (the bibles, the voice) is cheap floor; the cast *as sovereign agents* is the deep end. If a thin memory surface is needed just to stop canon-drift across many episodes, that thin slice is floor; the autonomous decision-making is not.
3. **Cadence floor in general → essential only when binding.** While you can hand-crank an episode in reasonable time, cadence automation is deferrable. The day manual assembly can't keep the Tue/Thu/Sat rhythm, the thin authoring slice jumps to must-have. It's a moving line, watched, not a fixed status.

---

## 5. The corrected governance (supersedes Rev 32's flattening)

Rev 32 said: engine work is last, buffer-gated. The correction:

- **The differentiation floor ranks WITH comic production** — it is the precondition for differentiated comics, not a thing below revenue. *Required-to-clear-the-bar* floor work is production; *beyond-the-bar* polish is gold-plating and waits.
- **The cadence floor is essential when it is the binding constraint** on the daily rhythm — minimum slice only.
- **The long road is buffer-gated** — Rev 32's §0.5 stands *for this bucket*: last in the preemption order, gated by the comic buffer, never on a commercial critical path. This is where "the studio absorbing everything" actually lives, and Loopy Louie's deep end is its largest instance.

**The preemption order, corrected:**
`SA revenue work  >  { comic production + the differentiation floor it needs + the minimum cadence automation }  >  everything else  >  long-road engine work`

**What to do now, in one line:** raise the floor until every comic clears the invisible-compiler bar, automate cadence only as far as the rhythm requires, and architect toward the living cast without letting it take a single sprint it hasn't earned through the buffer.

---

*Working draft. The law: we compile for consistency and must never look compiled — differentiation is the gate to the flywheel, not a cost below it. The sort is per-cut against the viewer test, bounded by the 80% rule. Loopy Louie's deep end — the living, always-on sovereign-agents production company — is the north star and the longest road; its thin authoring slice is the only part that's essential now. Feeds the next doctrine (v0.4) and SOW (Rev 33) revs, which should replace Rev 32's "all engine work is last" with this three-bucket rule.*
