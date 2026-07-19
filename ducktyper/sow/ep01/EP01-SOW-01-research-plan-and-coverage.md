---
project: ducktyper
sow: ep01
rev: a
n: 1
schema_rev: 14
created: 2026-07-20
updated: 2026-07-20
supersedes:
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/ducktyper
branch: main
last_host: TBD-captured-at-commit
last_head_sow_repo: afb6a03dbf33c9aedd411e580d34bf408d93b2d6
last_head_work_repo: 5cfe8ea4c173d5c8ff9e3b4f537199366d866caf
issue_first: true
ledger: []
---

# SOW — EP 01 · The Golden Episode "Why do we need meetings?" — Rev a (research plan + coverage checklist + arc sketch)

> **Created:** 2026-07-20 · **Last-updated:** 2026-07-20 · **Status:** DESIGN
> This is the ep01 stream's first SOW. It is a PLAN, not shipped work: the research
> plan, the feature-coverage checklist enumerated from the live schema (A1.4), and a
> STRUCTURAL arc sketch whose content is stubbed pending the operator's producer note.
> No episode content is authored yet. `ledger: []` is correct — a design memo makes no
> completion claims; shipped claims arrive in later revs bound to commits with checks.

## 0. Reception receipt + charter

This SOW cites **RULING-033** (incl. Amendment 1) as the reception receipt — the citation
IS the acknowledgement that ep01 read its charter to EOF (CLAUDE.md §5, BOOT-LITTLE-CLAUDE §5).
Charter in brief (RULING-033 A1.1–A1.5): ep01 DRAFTS the golden feature-showcase episode on
the show's founding question *"Why do we need meetings?"*; the operator authors the BRIEF only.
Two hard fences held throughout: **(a) BUDGET-BLIND** — ep01 never reads density budgets, lint
thresholds, or `ducktyper/sow/editorial-recon/`; if a block's output surfaces one, the SOW says
so and does not use it (none surfaced this session). **(b) editorial-recon gives ZERO input** —
the episode is cold-linted after it compiles (RULING-033 §1.6); that measurement is only valid
because ep01 never saw the instrument (A1.3).

## 1. Grounding (byte-read this session — recon, not memory)

The spawn packet's paths are PRE-RESTRUCTURE fossils; the live repo won, and the drift is
recorded here for Master (CLAUDE.md §0 orient-in-the-decided-state; the repo wins over a stale doc):

- **The old `sovereignagents-sows` repo is GONE.** Governance + all SOWs/rulings moved to a new
  **`org/`** repo (`org` HEAD `afb6a03`; `STATE.md` still self-titles "sovereignagents-sows" and
  is generated from `sows@ebd6559` — a naming drift to flag to Master, noted below §6).
- **ep01 is a two-repo stream, one work_repo (§15-legal):** `sow_repo: org` holds SOWs + rulings
  (`org/ducktyper/{sow,ruling,learnings}/`); `work_repo: ducktyper` holds the content that compiles
  (`ducktyper/content/…`, `ducktyper/packages/…`). The packet's `ducktyper/sow/ep01/` and
  `ducktyper/ruling/` are fossils — real homes are under `org/`.
- **Filing home:** `org/ducktyper/sow/ep01/` (existed, contained only the spawn packet — no prior
  SOW, safe to file without overwrite, §5 append-don't-revert).
- **Lane = video EPISODE**, verified against RULING-015 to EOF (R3): questions→episodes,
  viewer-paced video, full cast, evergreen flagship, verdict via operator eyes AND ears.
  Comic-slides (silent, reader-paced, Rod-out-of-frame, "receipt the incident") is a DIFFERENT
  lane; a paired carousel is a downstream artifact, OUT of ep01 scope. My path (RULING-033 §1)
  ends in a phone-speaker audio verdict — only the video lane carries audio. Lane confirmed by
  bytes, not assumed.
- **Schema:** `SCHEMA_VERSION = 8` at `packages/episode-ir/src/constants.ts:214` (a stale mid-file
  header comment reads "6"/"7"; the exported constant is the ground). Feature vocabulary lives in
  `constants.ts` (`as const` registries) + `packages/episode-ir/src/schema.ts` (Zod
  discriminatedUnions + `z.literal` moment/event kinds). The `.md` AUTHORING surface (what a writer
  types) is a separate read — research-phase step 1 below.
- **Cast + voice, verified:** four `voice.yaml` read to EOF. `rod/voice.yaml` is explicitly INERT
  (video-human; `audioSource: "video"` skips synth) — Rod-the-human is NOT in an animated episode's
  TTS cast; the on-screen professor is **profrod** (the academy wizard). Current config voiceIds are
  PRE-RECAST (`walnut`/`orion`/`astra`/`cove`); RULING-011 R1's slate (egbert/pilaster/astra/woolsey)
  is not yet landed — that is voice-cast's job via the R2 sitting (RULING-033 §3). ep01 does NOT set
  or fabricate voiceIds (CLAUDE.md §10 standing rule); the episode references characters by id and
  the binding resolves from `voice.yaml` at compile. Dependency-note, not a blocker (RULING-033 §2:
  the sitting precedes ship but does not gate drafting).

## 2. The cast is law (RULING-011 A2.1–A2.4, read to EOF incl. all three amendments)

The RPG party with clear classes and clear tradeoffs (boxes first, nuance after the fandom — A2.2):
- **Prof Rod** — the ACADEMY WIZARD. Witty, nerdy, bookish; wins through spells; physically weak.
- **Mator** — the POWERHOUSE. Strong, kind, naive, clumsy; not smart. (voiceId orion/pilaster-slate)
- **Quackster** — the STREET MAGE. Cocky, confident, funny, street-smart; magic learned on the
  streets, not the academy; balances the party. **Delivery: cocky/street STANCE delivered DEADPAN**
  (A2.3 reconciliation — astra at speedAlpha 1.15; his filed reference lines already do exactly this).
- **Narrator** — scaffolding only (R1a): earns captions, transitions, CTA; characters carry the story.

**The teaching engine (A2.4), the episode's spine:** academy wizard vs street mage — same domain,
different provenance: *"the paper says X"* vs *"yeah, that breaks in production."* This is the
argument the actual audience is already having, and it is purpose-built for a "why do we need
meetings?" topic (theory-of-meetings vs what-a-real-team-does-at-9am). The A2.5 brand-fork
(profrod.ai vs aipe nuance) is OUT of scope — it's routed to Sparring and is profrod.ai-scoped here.

## 3. FEATURE-COVERAGE CHECKLIST (enumerated from the live schema — A1.4)

Coverage-complete first, beautiful second — but a showcase nobody watches fails the assignment
(A1.4). This is the surface the golden episode is built to exercise; the arc must MOTIVATE each
use, never bolt it on. Each row: the vocabulary (from `constants.ts` / `schema.ts`), how many the
episode targets, and the coverage intent. Final per-moment mapping lands in the moments SOW (rev-c);
this rev fixes the TARGET.

**Cast & delivery**
- [ ] Four distinct voices: profrod, mator, quackster, narrator (R1a — narrator minimal).
- [ ] Registers exercised (R4 writing patterns): profrod {explainer, reveal, warm-cta, challenge};
      mator {default, confused, realising, excited}; quackster {deadpan, whisper}. Register lives in
      the WRITING (R4), not config — punctuation/clause-length carry prosody.

**Scene & background** (`SCENE_VARIANTS` 8 · `LIVING_BACKGROUND_VARIANTS` 10)
- [ ] Scenes: target ≥4 of {void, lab, office, outdoor, server-room, marketplace, factory, garden}.
      Natural fits: `office` (the meeting), `lab` (academy Rod), `marketplace` (street Quackster),
      one more for contrast.
- [ ] Living backgrounds: target ≥3 of the 10 (e.g. `diamond-wave-lattice`, `drift-field`, `starfield`).
- [ ] `inherit`/`auto` scene markers exercised at least once (SCENE_FIELD_VALUES).

**Palette** (`PALETTES` 5)
- [ ] Target ≥3 of {atomic, solar_radiance, blueprint, midcentury, lounge}, motivated by pillar/scene.

**Camera** (`CAMERA_MOVES` 6) — the R1/RULING-015 comic-cinematography craft
- [ ] All 6 targeted across the episode: {static, push-in, pull-back, pan-left, pan-right, hold}.
      Framing does the storytelling (tight zoom on a face for the deadpan beat; pull-back for the reveal).

**Character staging** (`POSITIONS` 14 · `SIZES` 3 · `ACTIONS` 3)
- [ ] Positions: exercise both legacy (far-left…far-right) and 9-zone (top/mid/bottom × l/c/r).
- [ ] Sizes {sm, md, lg}; Actions {idle, speaking, rope-jumping} — rope-jumping is the gag-action slot.

**Bubbles** (`BUBBLE_STYLES` 7)
- [ ] All 7 targeted: {speech, thought, shout, whisper, ambient, caption, narrator}. Inherit SB's
      stress scenes as FIXTURES where the story permits (RULING-033 A1.4; SB stream = sb, board rev 16).

**Music** (`MUSIC_ACTIONS` 6 · `MUSIC_TRACKS` 3 · `MUSIC_MOODS` 6)
- [ ] Actions ≥4 of {enter, exit, switch, duck, swell, hold}; tracks ≥2 of {ambient_data,
      retro_curious, tense_investigation}; moods motivated by beat (playful, contemplative, triumphant…).

**SFX** (`SFX_NAMES` 4)
- [ ] All 4: {data_blip, explosion, typewriter, pop} — each on a motivated beat, not sprayed.

**Notation path** (`MomentNotationSchema` kinds 4) — A1.4 names "the notation path" explicitly
- [ ] ≥3 of {equation, glossary, citation, algorithm}. Teaching engine gives natural homes
      (academy Rod cites; a glossary term; an algorithm the street mage shortcuts).

**Text-layout moments** (`MomentTextLayoutSchema` kinds 9)
- [ ] ≥5 of {bullet-reveal, value-counter, quote-pull, code-snippet, location-card, numbered-list,
      key-value-grid, tagline, badge-row}.

**Diagram moments** (`MomentDiagramSchema` kinds 5)
- [ ] ≥2 of {matrix, linear, log, point-cloud, ortho} — a meeting-cost matrix is a natural fit.

**Container / formal content** (`ContainerContentSchema` / `MomentContainerSchema`)
- [ ] ≥2 of {theorem, definition, proof-step, equation, prose} — the "academy" register's showpiece.

**Code blocks** (`CODE_BLOCK_LANGS` 12)
- [ ] ≥1 code-snippet in a supported lang (e.g. `bash` or `typescript`) — motivated, not decorative.

**Furniture** (`FURNITURE_KINDS` 6 · `FURNITURE_POSITIONS` 9)
- [ ] ≥3 of {whiteboard, terminal, dashboard, sticky-notes, framed-posters, plant} — the meeting
      room dresses itself (whiteboard + sticky-notes are on-topic gold).

**Stage events / structural** (`StageEventSchema`)
- [ ] `splitScreen` at least once (academy-vs-street side-by-side is the teaching engine made visual);
      frameCaption / locationCaption / overlayText exercised.

> **Coverage honesty:** this is a TARGET list, not a promise every token ships — some may not earn a
> place in a good arc, and forcing them would fail A1.4's own "a showcase nobody watches fails" clause.
> The moments SOW (rev-c) records ACTUAL coverage with a per-moment map; any deliberately-skipped
> token is named there with its reason (circle of control — recorded, not silently dropped).

## 4. THE ARC (STRUCTURAL SKETCH — content STUBBED pending the producer note)

> **GATED (A1.2):** the operator authors the BRIEF (topic + producer note). TOPIC is fixed —
> *"Why do we need meetings?"* The standing note on record is *angle: history of meetings over
> meeting-theory literature; tone: lighthearted and jokey*. **This section's CONTENT does not
> proceed until the operator confirms or revises that note + any must-include/must-avoid.** What
> follows is the VEHICLE (how the cast + teaching engine carry the question), not the content — a
> concrete thing to react to, not a settled arc.

Proposed structural spine (vehicle only, pending brief):
1. **The cold open** — a meeting is about to happen; Mator (earnest new operator) asks the honest
   dumb-smart question the whole audience is thinking: *do we even need this?* (mator/confused).
2. **The academy answer** — Prof Rod, spellbook out, gives the theory: what the literature/history
   says meetings are FOR (notation path: a citation, a definition, a diagram — the "paper says").
3. **The street rebuttal** — Quackster, deadpan: *yeah, that breaks in production* — the practical
   hack, what a real team actually does (splitScreen academy-vs-street; the teaching engine's core).
4. **The collision → synthesis** — the two provenances grind against each other and land on the
   real answer (the reveal beat: profrod/reveal + swell + push-in on the payoff panel).
5. **The CTA** — narrator scaffolding closes; the one move the viewer can make this week (warm-cta).

Once the note lands, research (§5) fills the actual content into this vehicle; if the note revises
tone/angle, the vehicle adjusts before research spend. **No historical/meeting-theory research is
done until the note is confirmed** (A1.2 — that spend is content, and content follows the brief).

## 5. RESEARCH & EXECUTION PLAN (the phased path; each phase files its own SOW rev)

- **rev-b — authoring-surface recon + brief confirmation.** Read `content/episodes/001-memory-
  architecture.md` and `002-loops-forever.md` to EOF (the `.md` AUTHORING syntax — distinct from the
  compiled IR I read this rev); read one `.episode-cache/*.ir.json` for the compiled shape. Confirm
  the producer note. Refine the §3 checklist against the real authoring vocabulary. *Gated on: the note.*
- **rev-c — the script + moment map.** Author the episode `.md` in `ducktyper/content/episodes/`
  (provision a `feat/ep01` worktree off `ducktyper` per CLAUDE.md §10 ritual, ONE step per block, at
  this point — not before, since rev-a/b touch no code). Map every §3 checklist row to a concrete
  moment; record actual coverage.
- **rev-d — compile green.** `make`-target compile end-to-end; the compile is the behavioral proof
  (RULING-033 §1.4 frames 002's compile as the voice-path proof — same discipline here). Ledger claims
  bound to commits with checks that RUN the gate, not presence-checks (CLAUDE.md §14).
- **DOWNSTREAM (not ep01-authored, sequenced by RULING-033 §1):** editorial-recon cold-lints the
  compiled episode (§1.6); materialize + render → operator eyes/ears (§1.7); ship; then Master files
  the minutes-measurement (§1.8). ep01's deliverable is the compiled, coverage-complete, arc-sound
  episode; the measurement is Master's.

## 6. Drift & questions raised for Master (recorded, not designed around)

1. **Repo-naming drift:** `STATE.md` self-titles "sovereignagents-sows" and derives from
   `sows@ebd6559`, but the live repo dir is `org/` (HEAD `afb6a03`). The spawn packet routes to
   pre-restructure paths (`ducktyper/sow`, `ducktyper/ruling`) that no longer exist. Not a blocker
   (I found the real homes), but the packet and STATE title carry stale location facts — flagging so
   the next ep01/Master reader isn't sent hunting. `sow_repo: org` used here; correct if the canonical
   repo name differs.
2. **sow-authoring skill is STALE against the linter (governance-docs-first, CLAUDE.md §13).** The
   filed `sow-authoring-SKILL.md` teaches Rev 13's field set and does NOT carry the `project:` field;
   the live `sow-lint` (v0.4, canonical Rev 14) FAILS a `ducktyper/sow/` SOW that lacks `project:`
   (the backfill migration BOOT-LITTLE-CLAUDE §7 flagged as live). Added `project: ducktyper` to
   conform (repo-level product, distinct from `sow: ep01` the stream — the exact two-field conflation
   the boot doc warned two streams hit the same day). The skill needs a Rev 14 sync to add the field +
   bump its doctrine-Rev header; flagging for whoever owns authoring/ (the currency-enforcer's own doc
   went stale — §13's recurring disease).
3. **voiceId recast timing:** if ep01 compiles before voice-cast's R2 sitting lands egbert/pilaster,
   the episode renders on current config voices (walnut/orion) and re-renders after the recast
   (RULING-011 F4's known deliberate break). Not ep01's call — recording the sequencing so the render
   verdict (§1.7) isn't surprised. No action requested; RULING-033 §2 already treats the sitting as
   precede-ship-not-gate-draft.

## Channel audit (mandatory)
All decisions, findings, and the drift/questions this session are filed HERE, in this SOW — none left
in chat. The producer-note request is an OPERATOR checkpoint (A1.2), not a decision to file.

## Resume pointer
A fresh ep01 Claude resumes at: confirm the producer note is answered; then rev-b (read the `.md`
authoring surface to EOF, refine §3), then rev-c (provision `feat/ep01` off ducktyper, author the
script). Nothing is committed to `ducktyper` yet; this SOW is the only ep01 artifact in `org`.
