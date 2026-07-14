# MOTION GRAMMAR — CONSOLIDATED LEXICON & GAP MAP (v1)
**Created:** 2026-07-14 · **Last-updated:** 2026-07-14 · **Status:** ACTIVE — synthesis for Master's ruling
*Inputs: three MOTION-FIELD-RESEARCH outputs (adjudicated below) + verified internal ground truth (PanelCore.tsx grep; COMIC_SCRIPTING_GUIDE.md). This document does NOT replace EDITORIAL-RECON's internal verification — internal statuses below are marked by evidence level, and everything marked VERIFY stays open until that stream reports.*

---

## 0. Source adjudication (how much to trust each research output)

- **Report 2 ("The Named, Sourced Anatomy") — PRIMARY.** Practitioner-sourced (Rauno Freiberg/Vercel, Emil Kowalski, Kurzgesagt's own process pages, Grant Sanderson/Manim), and — exemplary epistemics — it flags its own weak sources (the Fireship cuts/min and WPM figures come from an AI-generated encyclopedia and are carried as estimates, queued for frame-verification). Trust its claims; adopt its confidence discipline.
- **Report 4 (numbered references) — SECONDARY.** Well-structured, real references, some marketing-blog-grade sources mixed in. Use to corroborate Report 2; where they agree, treat as canon.
- **Report 1 — TERTIARY.** Thin and generic; at least one entry contradicts our rules (a "STOP SCROLLING" hook is the hype trope Section D bans). Use only where it corroborates.
- **Report 3 — UNVERIFIED.** Fluent but padded, with suspiciously specific uncorroborated numbers (exact Stripe keynote timestamps, "exits 20% faster than entrances" attributed to a named designer, safe-zone pixel values that CONFLICT with Report 4's). Treat every unique claim in it as unverified.
- **Convergence = the real canon.** All four independently converge on: slow push-in on static content · staggered (never simultaneous) entrances · never-linear easing · never-fully-silent audio · depth via blur/shadow/layering · hook-not-logo openings · vertical safe zones · one focal point per frame. Where four differently-flawed sources agree, build.
- **CONFLICT TO RESOLVE BEFORE ENCODING:** safe-zone pixel specs differ across reports (960×1386 vs 900×1400 vs per-edge margins). Do not encode any of them; pull current platform-official specs at implementation time and cite them in the constant's comment.

## 1. The headline finding

**The org already built a large fraction of the showcase grammar — inside comic-slides — and the gaps are (a) whether scripts USE it, (b) whether the OTHER render paths (HUDs, the F1 talking-head format) can access it, and (c) a short list of genuinely absent techniques.** The build backlog is therefore three different kinds of work, priced very differently: adoption (near-free), porting (medium), and net-new (charter-worthy).

## 2. Consolidated lexicon × internal status

Status key: **WIRED** (byte-verified this session) · **DOCUMENTED** (in COMIC_SCRIPTING_GUIDE.md — presence documented, behavior/usage unverified: presence ≠ behavior) · **VERIFY** (unknown — EDITORIAL-RECON row) · **ABSENT** (no evidence anywhere).

| # | Technique (consolidated) | Field verdict | Comic-slides | HUD cards | F1 talking-head | Action class |
|---|---|---|---|---|---|---|
| 1 | Slow push-in / pull-back / pans on static content | Canon (all 4 sources) | **WIRED** (PanelCore.tsx Ken Burns: 2% zoom, 6px drift, delayed start, text-stable L1/L2 layering) + 5 camera moves DOCUMENTED | VERIFY (likely absent) | ABSENT (no pipeline yet) | USE + PORT |
| 2 | Staggered entrances (100–200ms sibling offsets) | Canon | **DOCUMENTED** (auto 5-frame per-character offset) | VERIFY | ABSENT | USE + PORT |
| 3 | Physical easing, never linear | Canon | DOCUMENTED (elastic/spring/decay entrance physics) — VERIFY no linear anywhere | VERIFY | — | AUDIT |
| 4 | Audio bed + ducking + synced foley (never fully silent) | Canon; the #1 slideware tell | **DOCUMENTED** (BGM with auto melody-ducking; per-panel SFX; ElevenLabs-generated sfxText impacts) | VERIFY (video variants likely silent) | ABSENT | USE + PORT |
| 5 | Character life: idle breathing/sway, desynced blink, walk physics, squash-stretch shadows | Field says GUI-BOUND (hardest) | **DOCUMENTED — code-native. THE MOAT: the technique every report priced at 8–10 weeks of hand animation, we have as engine features** | n/a | Cartoon co-host will need it | PROTECT + REUSE |
| 6 | Speaker dominance / one-focal-point enforcement | Canon (as discipline) | **DOCUMENTED** (active speaker +2%, bystanders −3% and dimmed — focal discipline IN CODE) | VERIFY | needed | PORT concept |
| 7 | Karaoke / word-synced kinetic captions | Top F1 retention technique | ABSENT as captions — **BUT word-timing manifests already exist (lip-sync pipeline)**; the hard input is in-house | ABSENT | CORE need | NET-NEW (cheap: consumes existing manifest; also the LLMaLS meaning-boundary edge question — EDITORIAL-RECON row 6) |
| 8 | Depth/light: layered shadows, blur separation, vignette, single-accent glow | Canon | PARTIAL (ground shadows, biome prop layers DOCUMENTED; vignettes/glow/backdrop-blur VERIFY) | VERIFY | needed | AUDIT + small builds |
| 9 | Skeletal UI abstraction; reconstructed UI; device chrome; cursor choreography w/ click-zoom | Product-demo core (Class 1) | ABSENT | ABSENT | **CORE for F1 Maestro-demo content** | NET-NEW |
| 10 | Talking-head integration (side/center/PiP modes, rect morphs, CTA mode, uniform video grade) | The Nichol-skill pattern | ABSENT | n/a | **THE net-new architecture for F1** | NET-NEW (charter after recon) |
| 11 | Cut grammar: density rules, no static shot >3s w/o internal beat, punch-in reframes | Canon (parameters estimated) | PARTIAL (panel timing engine exists; no encoded pacing constraints) | VERIFY | needed | LINT candidates |
| 12 | Match cuts / semantic morphs between scenes | Class-1/3 signature | PARTIAL (per-character swap effects DOCUMENTED; scene-level morphs ABSENT) | ABSENT | — | LATER (CODE-WITH-EFFORT) |
| 13 | Hook discipline: payoff-first, no logo/lockup in opening; safe-zone constants | Canon | VERIFY (narrative arc exists; logo rule not stated; ratios exist, safe-zone constants VERIFY) | VERIFY | needed | EDITORIAL + constants |
| 14 | Restrained palette / dark-field + single accent variant | Class-1 signature | Brand descriptors exist (multi-brand tokens) — per-descriptor role mapping VERIFY | same | needed | EDITORIAL-RECON row 12 |

## 3. The three gap classes (priced)

**Class A — USE what exists (near-free; this week).**
The guide already prescribes the cinematic defaults (push-in on hooks/CTAs, pull-back on intros, BGM per slide type). The operator's own read: "we did implement at least some of it, but I don't think it was used." Verify with one block: grep recent protocol `.md` files for `camera:` / `bgm:` / `sfx:` usage rates vs `static`/omitted. If scripts default to static-and-silent, the fix is authoring discipline + changing engine defaults (default camera per slide type instead of `static`), not building anything.

**Class B — PORT across render paths (medium; the distribution gap).**
Camera moves, stagger, idle life, audio pipeline, speaker dominance exist in comic-slides and (pending VERIFY) nowhere else. The HUD cards are the highest-volume surface; porting #1/#2/#4/#8 there is the biggest perceptual lift per effort in the whole program. Architecture question for Master: extract the motion layer into a shared package both paths consume, vs. duplicating — that's a fork, not a Sparring call.

**Class C — NET-NEW (charter-worthy; F1-driven).**
(i) The talking-head layer (#10) — layouts, PiP morphs, real-footage handling, uniform grade; the Nichol skill is the reference implementation pattern. (ii) Word-synced captions (#7) — cheap because the timing manifest exists; plus the LLMaLS meaning-boundary question. (iii) Product-UI kit (#9) — cursor choreography, device chrome, skeletal abstraction; needed the day F1 shows Maestro on screen. (iv) Scene morphs (#12) — later.

## 4. Quick wins, re-ranked with internal truth

1. **Content audit + defaults flip (Class A).** One grep block; if confirmed, change per-slide-type camera/BGM defaults. Highest impact ÷ effort in the entire synthesis.
2. **Never-silent rule for every video render** — comics have the audio machinery; make silence a lint failure on video outputs.
3. **Port camera + stagger + idle to HUD render path.**
4. **Karaoke captions from the existing lip-sync manifest** (F1/F3 video variants).
5. **Easing audit** (`grep` for linear interpolation in render paths) — one block.
6. **Safe-zone constants from platform-official specs** + lint (resolve the report conflict first).
7. **Slides-autopsy lint pack** (§5) — encode as countable checks per §12 mechanize-then-compress.
8. **Dark-field + single-accent theme variant per brand descriptor** (F1/F3).
9. **Talking-head layer charter** (after EDITORIAL-RECON reports — it's the biggest build; don't start it on vibes).
10. **Product-UI kit charter** (gates on R2a + the Alan arrangement, since its first use is Rasa-subject content).

## 5. The must-NOT lint vocabulary (consolidated from all Slides Autopsies)

Candidates for mechanical gates, each countable from a scene spec or rendered frames: static shot >3s with no internal beat change · zero-stagger simultaneous sibling entrances · linear easing on motion · full-frame centered text card held static · logo/brand lockup in the opening window · fully silent video output · flat single-layer composition (no shadow/blur/z separation) · >1 saturated accent per frame · caption/text outside platform safe zone · more than one element mid-animation per frame (already partially enforced by speaker dominance) · emphasis scale jumps >~1.3× · infinite pulse loops on small indicators.

## 6. Doc-rot catch (flag to Master — high leverage)

**COMIC_SCRIPTING_GUIDE.md is a compiler input** ("feed this entire document into an AI context window... before writing any script") — and it carries retired vocabulary: "Sovereign Agent Architectures discipline," Quackster as "The Alchemist," and "Protocol" as the episode format name (retired on the public surfaces this week; Quackster is now the Trickster whose questions drive episodes; the show's editorial method is the five-beat question arc). Every future script inherits whatever this guide says — stale doctrine here propagates at daily cadence. Queue a guide sweep that (a) updates cast roles and vocabulary to canon, (b) folds in the adopted lexicon rules (never-silent, hook-not-logo, stagger, camera defaults), (c) maps the four-slide hook/intro/explainer/CTA arc to the five-beat method so the two structures are explicitly reconciled rather than competing.

## 7. Still owed by EDITORIAL-RECON (this synthesis does not close their charter)

Wiring verification for every DOCUMENTED row (presence ≠ behavior — does a rendered episode actually exhibit ducking, stagger, camera moves?) · the HUD-side capability map (every VERIFY cell above) · LLMaLS row 6 (timing granularity in the persisted spans) · per-descriptor token-role table (row 12) · the character-PiP fork brief for the F1 co-host. Their matrix now scores against THIS lexicon as its column set — the join is live.

## 8. Operator watchlist (deduplicated to the sharpest six)

1. **Linear launch video · first UI reveal:** measure push-in scale delta + duration; count stagger offsets. (Calibrates our defaults — ours is 2%/panel; is theirs bigger?)
2. **Fireship · first 10s of any "100 Seconds":** count visual state changes; note whether foley rides every cut; one focal point or several? (Resolves the F1 hype-tension severity + verifies the AI-sourced cadence figures.)
3. **Apple keynote · one hero reveal:** is there a silence beat before it? One reveal technique or several?
4. **Kurzgesagt · one character beat:** how much "alive" is rig motion vs score vs parallax? (Sizes what our idle system already buys us vs what it lacks.)
5. **3Blue1Brown · one Manim transform:** does every motion map to a narration point? (The zero-decorative-motion discipline our episodes should adopt.)
6. **Two current top technical TikToks · first 3s:** caption size/behavior and safe-zone obedience in the wild vs the specs.

---
*Ruling requests for Master, consolidated: (1) shared-motion-package vs per-path duplication for the Class B ports; (2) adopt the never-silent + hook-not-logo + stagger rules as doctrine now (they're cheap, convergent, and lintable); (3) sequence: Class A audit this week → EDITORIAL-RECON verification → talking-head charter; (4) the guide sweep (§6) before the next batch of scripts is authored.*
