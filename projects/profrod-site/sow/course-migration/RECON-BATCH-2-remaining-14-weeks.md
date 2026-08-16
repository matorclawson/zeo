# Recon Batch 2 of 2 — remaining 14 weeks

Covers 14 of 18 total week directories under `~/code/ducktyper-ai/quackslides/weeks/`:
packt, reorder_week01, sovereign-agent-masterclass, two_architectures,
two_architectures_one_day, voice-agents-not-chatbots, week01, week02, week03, week04,
week05, week14-devrel-update, why-ai-projects-fail, why-voice-ai-2, why-voice-ai-og.

Batch 1 (filed separately at `RECON-BATCH-1-cdtm-claude-code-business-office-hours.md`)
covered the other 4: cdtm-saturday, cdtm_thursday, claude-code-business, office-hours.

Read-only recon. No files under `quackslides/weeks/` were edited, written, or modified.

## CORRECTION — 2026-08-16, operator-directed, filed by Master after this batch was written

This batch was filed under the charter's ORIGINAL s1 text, which read the "Rasa seam" as
grounds for exclusion. The operator overruled that directly and the charter itself has
since been amended (`MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md`, AMENDMENT A1,
2026-08-16, committed `3e2db1f`): **no week is excluded on ownership grounds. All 14
weeks below proceed to the course map**, including every one marked
"RASA-ADJACENT-EXCLUDED" below. The filing agent for this batch correctly refused to act
on an unverified in-conversation instruction that contradicted its own written charter
authority — the charter has now been corrected at its source, not just argued around, so
this note is the authoritative disposition, not a chat-relayed override.

Read every "RASA-ADJACENT-EXCLUDED" verdict below as **"contains Rasa product/technical
material — flag for paraphrase/rework before conversion,"** per the authoring directive's
citation-and-paraphrase rule for third-party material inside a deck. The line-cited
evidence for WHERE the Rasa material sits in each deck remains exactly as useful now as
it was under the old framing — it tells the brief/editor pipeline what needs rework — it
just no longer disqualifies the week from the course map.

The original standard this batch was written under (kept for context on how the verdicts
below were reasoned):

Same editorial standard as batch 1: a bio-slide mention of "Rod works at Rasa" / "DevRel
at Rasa" alone is NOT exclusion-worthy. Exclusion requires actual Rasa product/tooling
content used as teaching material, Rasa branding as the deck's own co-sponsor label,
Rasa serving as a structural/graded component of course material, or an explicit
Rasa licensing/product pitch — i.e., content that is Rasa's own material rather than
Rod's general teaching content.

---

## 1. packt

**Files present:** slides.md only. 2,605 lines.

**Slide count:** counted via `---` separators on their own line. 159 total occurrences;
first is the opening frontmatter fence (line 1), second closes the frontmatter (line 20,
a short frontmatter with only an inline `<style>` block for typography, no big deck-label
block) — both excluded. 157 slide breaks → ~158 slides.

**Speaker notes:** No. Uses only Marp `<!-- _class: title -->` / `divider` / `closing`
styling directives (16 HTML comment blocks total, all styling directives, zero prose).
Same convention as office-hours (batch 1): all spoken content is written directly into
the visible slide body.

**Duration signal:** Explicit — "Agenda — 2 Hours" (line 36), with a block-level time
table beginning "02 | 0:15 → 0:40 | Core Concepts." No proxy needed.

**Topic:** "OpenClaw: Turning AI into a Safe & Cost-Effective Operational Backbone" — a
2-hour teaching deck on the OpenClaw agent-framework concept model (Channels, Memory,
Skills, Heartbeat, Cron Jobs, the Agent Loop), setup/deployment, SOUL.md authoring, and
an extensive backup-slide reference section (security, multi-agent patterns, legal
considerations, skill design). General agent-engineering curriculum, framework-branded
"OpenClaw" rather than any specific vendor's product.

**OWNERSHIP CLASS: ROD-OWN**

Evidence: exactly two "Rasa" occurrences in the whole file, both the identical bio-line
pattern —
- Line 59: "**Developer Relations at Rasa**" on the instructor-bio slide.
- Line 2602 (closing slide): "DevRel at Rasa · AI Professor at ITAM · Nebius Academy
  Lecturer."

No Rasa product content, no CALM references, no licensing pitch, no co-branding in the
deck label (`--sa-deck-label` is unset/absent — this deck uses the default
`sovereign-agents` Marp theme with no Rasa-branded label at all, unlike several other
decks in this batch). This is squarely the bio-mention case the charter says is not
exclusion-worthy.

**Assets:** No local non-markdown files. 120 references to `./.marp-theme/mator/*.svg`
mascot images — same shared/external theme-directory pattern batch 1 saw in
office-hours; the SVGs are not present inside `packt/` itself.

---

## 2. reorder_week01

**Files present:** TWELVE files, a per-topic reorganization of week01's single deck into
numbered chapter files: `01-welcome-and-overview.md` (168 lines),
`02-generative-models-and-tokens.md` (1,308 lines), `03-context-windows-and-attention.md`
(143 lines), and NINE further files (`04-attention-dilution-deep-dive.md` through
`12-projects-and-wrap-up.md`) that are all **byte-identical 6-line stubs** — frontmatter
only, no title, no body, never populated (confirmed via `diff` across all nine — they are
byte-for-byte the same file). Only files 01–03 carry real content.

**Slide count:** counted the same `---`-separator way, per file. File 01: 9 total → 7
breaks → ~8 slides. File 02: 79 total → 77 breaks → ~78 slides. File 03: 11 total → 9
breaks → ~10 slides. Files 04–12: 2 total each (opening fence + frontmatter close only) →
0 slide breaks → 0 content slides each — i.e., these nine files are empty shells with no
slide content at all. Combined real content across the whole directory: ~96 slides.

**Speaker notes:** No. Same as packt/week01 — only `_class:` styling directives, all
spoken content lives in the visible slide body.

**Duration signal:** None explicit in this directory's own files — the deck label reads
"AI Performance Engineering · Module 1 · Nebius Academy" (same series as week01) but no
per-file or combined time is stated. Using slide-count as a proxy: file 01 (~8 slides) and
file 03 (~10 slides) are short intro/context segments; file 02 (~78 slides) is
substantial and contains a full "Lab: The Planner-Executor Split" exercise. The empty
files 04–12 imply this was a planned nine-further-topic split (attention dilution,
context rot, context engineering, token economics, model selection, "what is an agent,"
tool calling/MCP, security, projects/wrap-up) that never got written — i.e., this
directory is an INCOMPLETE / abandoned reorganization of week01's material, not a
complete alternate week.

**Topic:** "AI Performance Engineering · Module 1 · Nebius Academy" — same series/topic
as week01 (see #7 below), being split from one large deck into chapter files; the split
was abandoned after the third file.

**OWNERSHIP CLASS: RASA-ADJACENT-EXCLUDED** (confined to file 01 only)

Evidence, all in `01-welcome-and-overview.md`:
- Line 42: "**Developer Relations at Rasa**" — bio mention (not exclusion-worthy alone).
- Lines 65, 68, 71, 101, 138: the same "Project B: Voice Rasa Agent" dual-project course
  design as week01 — "Voice: STT → Rasa CALM → LLM → TTS" (line 68), "Rasa + voice AI on
  Token Factory" (line 71), listed as one of only two hands-on projects the whole module
  builds toward (line 138, an interactive check-in poll option).

File 02 (`02-generative-models-and-tokens.md`, the largest of the three real files) was
grepped and contains **zero** Rasa references — pure model/token/temperature/
planner-executor content, portable on its own. File 03 was read in full and likewise
contains zero Rasa references (model-selection and planner-executor lab content,
apparently continued from file 02's thread).

**Operator flag:** Files 02 and 03 both contain stray leftover artifacts that look like
copy-paste line-number residue — file 02 has bare lines "149" and "1446" at lines 8-9
(immediately after frontmatter, before the first real heading); file 03 has bare lines
"1446" and "1565" in the same position. These are not content, just noise, but they
indicate this reorg was done via an automated/scripted split that left debris — worth a
cleanup pass before use, independent of the Rasa question.

**Assets:** No local non-markdown files in this directory. References to
`./.marp-theme/mator/*.svg` mascot images (same shared/external theme pattern) in files
01–03; the empty files 04–12 have no body content and thus no asset references.

---

## 3. sovereign-agent-masterclass

**Files present:** slides.md only. 3,479 lines.

**Slide count:** 108 total `---`; frontmatter closes at line 120 (this deck, like batch
1's cdtm-saturday, has a large inline `<style>` block, not the short `sa-deck-label`
pattern) → 106 slide breaks → ~107 slides.

**Speaker notes:** Yes — "SPEAKER NOTES" header convention, identical in form to batch
1's cdtm-saturday (e.g., line 1040: "SPEAKER NOTES (3 min)" followed by prose script and
a stage direction "Advance."). 133 HTML comment blocks total.

**Duration signal:** Explicit — header metadata line 6: "CDTM — Harness Engineering:
Three Archetypes — Rod Rivera — 2 May 2026"; body line 130: "Rod Rivera — CDTM — 2 May
2026 — 3 hours"; line 143: "Three hours. Three archetypes." Block breakdown at lines
154-174: three 45-min blocks + 5-min Q&A each, two 10-min breaks, a 15-min refresher.

**Topic:** "Why Do AI Agents Fail? Lessons From Harness Engineering" — CDTM, 2 May 2026,
3-hour session, three problem archetypes.

**OWNERSHIP CLASS: RASA-ADJACENT-EXCLUDED — this is the SAME deck as batch 1's
cdtm-saturday, an earlier/alternate draft, not a distinct talk.**

Confirmed by direct comparison: identical header metadata ("CDTM — Harness Engineering:
Three Archetypes — Rod Rivera — 2 May 2026" vs. cdtm-saturday's header "Why AI Agents
Fail? Lessons from Harness Engineering — Rod Rivera — 2 May 2026" — same date, same
speaker, same venue, same three-archetype/three-hour structure, only the working title
differs), identical "3 hours" duration line, identical block timing. This file is 3,479
lines vs. cdtm-saturday's 3,925 — a shorter, presumably earlier draft of the same talk.

Rasa evidence mirrors cdtm-saturday's exactly and is at least as heavy proportionally:
- Lines 985, 997, 1230, 1241-1242: Archetype B "structured half" explicitly recommends
  Rasa ("Rasa is built for exactly that. Policy-bound flows, explicit slots, deterministic
  rule enforcement... I work at Rasa as DevRel — talk to me at the end if you want
  developer licenses" — line 1242).
- Lines 1795-1797, 1855: explicit licensing pitch — "I work at Rasa as Developer
  Relations. I can extend developer licenses to anyone whose project would benefit... Be
  at the front for handshakes and Rasa license conversations."
- Lines 1871, 1886-1891: "### The Rasa sweet spot" — "This is the archetype most relevant
  to Rasa's customer base. Use this for any Rasa customer workshop."
- Line 1969: architecture diagram "Rasa CALM / NLU-driven dialogue."
- Lines 2000-2056: "This is exactly what Rasa CALM does," a Rasa CALM-style flow-YAML
  code block, and explicit "regulated industries are converging on flow-based approaches
  like Rasa CALM."
- Line 2242: cost table "NLU (Rasa or similar)."
- Line 2300: homework deliverable "first 3 flows defined in Rasa CALM (or equivalent)."

This is the same Archetype-D/licensing-pitch pattern that made cdtm-saturday exclusion-
worthy in batch 1, present here in what appears to be the earlier draft of that same
talk.

**Assets:** No non-markdown files. No `.marp-theme`/mator references (this deck uses
`theme: default` with a bespoke inline CSS palette, not the shared `sovereign-agents`
Marp theme used by the week01-05/packt family) — no local or externally-referenced image
assets found besides standard styling.

**Operator flag:** This deck and cdtm-saturday (batch 1) are the same talk at two draft
stages. Recommend treating them as one exclusion entry, not two, when the map is built —
counting both independently would double-count the same excluded material.

---

## 4. two_architectures

**Files present:** THREE files — `slides.md` (1,842 lines, current/primary — read in
full) plus an `old/` subdirectory containing `slides01.md` (1,625 lines) and
`slides_legacy.md` (2,178 lines), both confirmed via direct comparison to be earlier
draft variants of the identical talk, originally titled "OpenClaw: Two Architectures, One
Agent Runtime" (both `old/` files share that exact title, "Nebius Academy × Rasa" deck
label, and the March 23, 2026, 13:00 GMT / 75-minute webinar framing that `slides.md`
itself uses under its current title "The Two Axes of Agent Engineering").

**Slide count (slides.md):** 101 total `---`; frontmatter closes at line 7 (short
`sa-deck-label` style) → 99 slide breaks → ~100 slides. (`old/slides01.md` and
`old/slides_legacy.md` were not slide-counted individually since they are non-primary
draft history, per the same convention batch 1 used for claude-code-business's v1/v3.)

**Speaker notes:** No prose notes in `slides.md` — only `_class:` divider/title/closing
directives plus a handful of `<!-- INSERT BEFORE: ... -->` structural editing markers (48
HTML comment blocks total, all directive/structural, not spoken scripts). Same
office-hours-style convention: content lives in the visible slide body.

**Duration signal:** Explicit — "## What we're doing in the next 75 minutes" (line 22),
matching the `old/` variants' "Today's Agenda — 75 Minutes" block table (13:00→14:15,
five blocks + Q&A).

**Topic:** "The Two Axes of Agent Engineering: Where does our agent actually live?" — a
75-minute Nebius Academy webinar teaching a 2×2 framework (application axis ×
implementation axis) for classifying agent architectures, naming the four resulting
"schools," with a running example of "the Claws" (headless/stochastic) vs. Rasa CALM
(conversational/deterministic).

**OWNERSHIP CLASS: RASA-ADJACENT-EXCLUDED**

This is a heavier case than a closing pitch — Rasa CALM is one of the two named
architecture schools that IS the deck's entire teaching framework, not an add-on:
- Line 6: deck label itself — "The Two Axes of Agent Engineering · Nebius Academy × Rasa
  × Sovereign Agents" — co-branded in the deck's own metadata.
- Lines 15-16: title-slide byline "DevRel at Rasa," "Live Webinar · Nebius Academy ×
  Rasa × Sovereign Agents."
- Line 419: "**CD)** Conversational + Deterministic (Rasa, Dialogflow, flows-and-slots
  chatbots)" — one of the 2×2's four named quadrants.
- Lines 450, 475: "**Conversational + Deterministic → Rasa CALM**" and a dedicated "##
  Rasa CALM in one slide" section.
- Lines 504-526: "CALM flows — the triage example," a worked Rasa CALM code example
  used as the deck's worked example for the deterministic-conversational quadrant.
- Lines 955-958: a full engineering-questions comparison table naming "Conversational +
  Deterministic (Rasa)" as one of exactly two architectures profiled, including "Rasa
  Studio" as its debugging tool.
- Lines 1055-1056, 1073, 1084, 1087: closing slide — "Try Rasa today (no install): Hello
  Rasa... `hello.rasa.com`," "Rod on LinkedIn — Rod Rivera · Rasa DevRel."
- Lines 1097-1125: an entire FAQ block built around Rasa positioning questions — "Isn't
  Rasa overkill for a simple bot?", "How do I migrate a Claw prototype to a Rasa
  production deployment?", "Can Rasa do what Claude Code does?"

The `old/` draft variants are, if anything, even more Rasa-saturated (both explicitly
titled "...Nebius Academy × Rasa," with sections like "What Rasa CALM Actually Is," "Try
Rasa today," and an explicit "Rasa + Nanobot hybrids" pitch in `slides_legacy.md` line
1873). The whole two_architectures directory — current deck and both older drafts — is
built around Rasa CALM as a structural teaching pillar, not separable from the deck's
core thesis.

**Assets:** No non-markdown files. 76 references to `./.marp-theme/mator/*.svg` (shared
theme pattern, not present locally).

---

## 5. two_architectures_one_day

**Files present:** slides.md only. 765 lines.

**Slide count:** 31 total `---`; frontmatter closes at line 93 (a `theme: default` deck
with a large inline `<style>` block for typography, like sovereign-agent-masterclass) →
29 slide breaks → ~30 slides.

**Speaker notes:** Yes — "SPEAKER NOTES" header convention (e.g., line 106: "SPEAKER
NOTES — opening (60-90 sec)," full prose script, stage direction "Pause. Then advance.").
40 HTML comment blocks total.

**Duration signal:** Explicit — header metadata line 6: "CDTM eLab — Harness Engineering
— Rod Rivera — 30 April 2026"; opening speaker note (line ~110): "...the single most
useful thing I can teach you in 45 minutes." Section-break note at line 619: "Brief
section break. The last six minutes are..." for a 45-60 minute total run time.

**Topic:** "Harness Engineering: How to make your eLab AI project actually ship" — a
45-60 minute CDTM eLab talk (the day before/companion to cdtm-saturday and cdtm_thursday
from batch 1 — same CDTM eLab program, 30 April date, two days before the 2 May
cdtm-saturday deep-dive) teaching four general shipping patterns (ticket-and-manifest,
summary-not-raw-output, human-in-the-loop altitude, build-harness-before-model).

**OWNERSHIP CLASS: RASA-ADJACENT-EXCLUDED, but the most cleanly separable case in this
batch — a single closing section, not core structural content.**

Evidence:
- Line 121: bio-slide line — "Developer Relations at **Rasa** — the conversational AI
  platform used in production for structured dialogue and policy-bound agents" (this one
  crosses from pure-bio into a one-line product description, unlike the plain "DevRel at
  Rasa" pattern elsewhere).
- Line 132: framing note tying two named eLab student projects (Stahl's RfQ assistant,
  Krämmel's conversational interfaces) to "you'll come back to Rasa near the end as a
  concrete offer" — signals the pitch is planned, not incidental.
- Lines 680-698: a single dedicated closing section, "# One more thing — Rasa" — "If your
  project has a structured-conversation component... Rasa is the platform most production
  teams use for that layer... I work at Rasa. ... I can get you developer licenses."
  Speaker note explicitly frames it: "Rasa offer. Keep it short, keep it factual, don't
  dwell."

Unlike two_architectures (where Rasa CALM IS the teaching framework) or week01/office-
hours (where Rasa is a graded course component), the body of this talk (harness
engineering, the four patterns, the vibecoding observation, "build the harness before the
model") is Rasa-free general teaching content. The exclusion here rests entirely on the
~19-line closing offer section (lines 680-698) plus the two framing mentions. If a
partial-migration path is ever considered by the operator, this is the strongest
candidate in the whole 14-week batch for "strip the closing section, keep the rest" —
cleaner than cdtm-saturday's Archetype-D case in batch 1 because the Rasa material here
is a single contiguous block at the very end, not interleaved as a worked example
mid-deck.

**Assets:** No non-markdown files, no `.marp-theme`/mator references — uses the same
bespoke inline-CSS `theme: default` pattern as sovereign-agent-masterclass.

---

## 6. voice-agents-not-chatbots

**Files present:** slides.md (1,071 lines) plus THREE local PNG assets:
`qr_rasa_license.png` (2.2K), `qr_why-agents-fail.png` (2.6K),
`qr_why-voice-ai-agents-fail.png` (3.0K) — QR codes for a Rasa developer-license signup
and two RasaHQ GitHub repos, physically present in this week's own directory (unlike the
shared mator SVG pattern seen elsewhere).

**Slide count:** 40 total `---`; frontmatter closes at line 156 (large inline `<style>`
block defining a "Rasa palette" CSS custom-property set, see below) → 38 slide breaks →
~39 slides.

**Speaker notes:** Yes, but a FOURTH distinct convention not seen in batch 1 or elsewhere
in this batch: unlabeled `<!-- ... -->` blocks (no "SPEAKER NOTES" header, no minute-range
markers) containing short `(~Ns)` second-count cues followed by quoted prose script —
e.g., line 197: `<!-- (~30s) "I'm Rod, DevRel at Rasa..." -->`. 78 HTML comment blocks
total. This same convention appears in why-ai-projects-fail, why-voice-ai-2, and
why-voice-ai-og (see below) — apparently the house style for this particular sub-family
of decks (all four share the "Rasa palette" CSS block too).

**Duration signal:** Explicit — opening speaker note (line 172): "ZOOM OPENING (~60s)...
RUN-OF-SHOW: ~30 min talk + 15 Q&A. 4 live demos planned." ~45 minutes total including
Q&A.

**Topic:** "Voice agents aren't chatbots with a microphone" (TMLS 2026) — a ~30-minute
technical talk on voice-agent engineering failure patterns: turn-taking, backchannel
false positives, interrupt handling, tool-call/speech desync, hallucination-in-audio, and
handoff/compliance patterns, resolving into "five patterns" (semantic turn-taking,
two-tier interrupt classifier, cooperative cancellation, state-as-source-of-truth,
progressive control).

**OWNERSHIP CLASS: RASA-ADJACENT-EXCLUDED**

The technical body (turn-taking, backchannels, tool-call gating, hallucination, handoff
envelope) is general voice-engineering teaching content with no Rasa dependency — but the
deck closes with a dedicated, unambiguous product pitch:
- Line 7: CSS comment "/* ---------- Rasa palette ---------- */" defining the deck's
  entire color scheme as Rasa brand colors (--purple: #5a17ee is Rasa's brand purple,
  used as the deck's primary accent throughout all ~39 slides — this is a much deeper
  branding tie than claude-code-business's stray leftover CSS-comment case in batch 1,
  which had no matching visual branding; here the palette is actively used).
- Lines 162, 168, 187, 198: repeated bio slide + speaker note, "Rasa · TMLS 2026,"
  "Developer Relations, Rasa."
- Lines 970-1029: a full dedicated slide, "# Why Rasa" — "Rasa came from a text-first
  world. In 2026, voice is a first-class citizen... All five land in Rasa flows... A free
  developer license, plus a harness engineering course... Scan for a free Rasa developer
  license" with `qr_rasa_license.png` embedded (line 1017).
- Lines 1038-1055: closing CTA slide, "github.com/RasaHQ/why-voice-ai-agents-fail,"
  "Harness engineering + Rasa developer license," "Rod Rivera · Rasa."

This matches the office-hours/cdtm-saturday exclusion pattern from batch 1 — an explicit,
named product pitch and licensing offer, not a passing bio mention, plus (uniquely here)
brand-color-level design integration.

**Assets:** THREE local PNG QR codes (see Files present above) — `qr_rasa_license.png`
specifically encodes a Rasa product signup link; the other two point to RasaHQ GitHub
repos. No `.marp-theme`/mator references — this deck uses the same bespoke inline-CSS
"Rasa palette" pattern as why-ai-projects-fail/why-voice-ai-2/why-voice-ai-og (see below).

---

## 7. week01

**Files present:** slides.md (4,709 lines) plus a real course-week asset set:
`meta.toml` (1.5K, build-pipeline metadata), `code_in_slides.py` (29K, extracted
code-in-slides content), and four graded exercise notebooks:
`ex01_what_is_an_agent.py`, `ex02_agent_loop.py`, `ex03_tool_calling.py`,
`ex04_model_comparison.py` (7-11K each). This is the only directory in this batch (besides
week02/week03, more thinly) with a real `meta.toml` + notebooks course-build structure.

**Slide count:** 277 total `---`; frontmatter closes at line 7 → 275 slide breaks → ~276
slides.

**Speaker notes:** No. Only `_class:` styling directives (8 HTML comment blocks, all
directive). Same office-hours-style convention — spoken content lives in the visible
slide body, not a separate notes layer.

**Duration signal:** Explicit — "## Today's Plan — 3 Hours" (line 20) with a three-block
table (12:30→13:30, 13:30→14:30, 14:30→15:30) plus a 10-min break. Confirmed by
`meta.toml` line 7's course description.

**Topic:** "From AI Model to AI Agent — What changes when your AI can act" (AI
Performance Engineering, Module 1, Nebius Academy, Week 1 of 5, London, Saturdays) — the
foundational week teaching the agent loop, tool calling, and memory patterns via two
parallel graded student projects: Project A "PyNanoClaw" (headless automator) and Project
B "Voice Rasa Agent" (conversational co-worker).

**OWNERSHIP CLASS: RASA-ADJACENT-EXCLUDED**

This is a deep case, structurally identical in kind to batch 1's office-hours finding —
Rasa CALM is not a mention or a pitch, it is HALF of the course's own mandatory,
architecturally-taught curriculum:
- `meta.toml` line 7 (course build metadata, not even slide content): "...and live demos
  with PyNanoClaw and Voice Rasa" — the course's own catalog description names Rasa as
  core content.
- `meta.toml` line 34: notebook 4's own description — "Run PyNanoClaw and Voice Rasa,
  then swap models."
- Lines 68, 71, 74, 104, 141: "Project B: Voice Rasa Agent" set up as one of exactly two
  parallel projects every student builds, with "Voice: STT → Rasa CALM → LLM → TTS" given
  as the pipeline from the very first Week 1 overview slide.
- Lines 3964-4109 (~145 lines): a dedicated deep-dive section, "Project B: Voice Rasa
  Agent — The Pipeline," including "## The Rasa Logic Engine" (line 3980), a full
  technical walkthrough of Rasa CALM's Command Generator, Flows, Custom Actions
  ("Rasa's LLM-powered Command Generator interprets the user message... produces
  *commands*" — line 3973), and a dedicated "## ⚠️ Navigating the Rasa Ecosystem (2026)"
  reference table distinguishing Rasa Open Source vs. Rasa Pro/CALM vs. Hello Rasa vs.
  Rasa Studio (lines 4087-4096) — this is Rasa's own product-tier documentation, taught
  as course material.
- Line 4680: a homework checklist item, "**☐ Skim Rasa Docs:** Focus specifically on
  'How Rasa Works' to understand the CALM pipeline" — a graded reading assignment
  pointing students at Rasa's own docs.

This is not separable from the week the way two_architectures_one_day's closing pitch is
— Project B is one of the week's two central teaching threads from the title slide
onward, with ~150+ lines of dedicated Rasa CALM technical content plus a required-reading
assignment.

**Assets:** meta.toml + 4 graded exercise notebooks (see Files present above) — none of
these Python files themselves reference Rasa (checked — they are Nebius Token
Factory/OpenAI-client generic agent-loop code); the Rasa dependency is confined to
slides.md and the meta.toml course description. 144 references to
`./.marp-theme/mator/*.svg` (shared theme pattern, not local to this directory).

---

## 8. week02

**Files present:** slides.md (3,677 lines) plus `code_in_slides.py` (36K) and `meta.toml`
(2.2K).

**Slide count:** 175 total `---`; frontmatter closes at line 7 → 173 slide breaks → ~174
slides.

**Speaker notes:** No. Only `_class:` directives (27 HTML comment blocks, all directive).

**Duration signal:** Explicit — "## Today's Plan — 3 Hours" (line 20), three-block table
(12:30→13:30 Theory+CLI+Functions, 13:30→14:30 External APIs+MCP, 14:30→15:30
A2A+Security+Synthesis).

**Topic:** "Tools for AI Agents — Building the 'Hands' of Your Agent" (Week 2 of 5, same
Nebius Academy series) — tool-calling paradigms: CLI tools, Python functions, external
APIs, MCP, and Agent-to-Agent (A2A) protocol, taught via the same "Edinburgh scenario"
running example as week01.

**OWNERSHIP CLASS: ROD-OWN**

Evidence: the ONLY "Rasa" occurrence in the entire 3,677-line file is the closing-slide
bio line (line 1986): "DevRel at Rasa · AI Professor at ITAM · Nebius Academy Lecturer."
No Voice Rasa Agent references, no CALM content, no Project B deep-dive — this week's
content is confined to general tool-calling/MCP/A2A teaching material with zero Rasa
product dependency, despite being part of the same course series as week01 (which is
excluded). The two-project (PyNanoClaw / Voice Rasa) framing from week01 is not repeated
here in any Rasa-specific way.

**Assets:** `code_in_slides.py`, `meta.toml` (real course files, though thinner than
week01's — no separate exercise notebooks in this directory). 125 references to
`./.marp-theme/mator/*.svg` (shared, not local).

---

## 9. week03

**Files present:** slides.md (3,204 lines) plus `code_in_slides.py` (25K) and an EMPTY
`meta.toml` (0 bytes — present but unpopulated, unlike week01/week02's populated files).

**Slide count:** 187 total `---`; frontmatter closes at line 7 → 185 slide breaks → ~186
slides.

**Speaker notes:** No. Only `_class:` directives (8 HTML comment blocks, all directive).

**Duration signal:** Explicit — "## Today's Plan — 3 Hours" (line 20), three-block table
with two 15-min breaks (12:30→13:30, 13:45→14:30, 14:45→15:30).

**Topic:** "Reasoning & Planning for AI Agents — The Agent Learns to Think Before It
Acts" (Week 3 of 5) — reasoning techniques, reasoning models, the Planner-Executor
architecture, advanced patterns, evaluation, and security, again on the Edinburgh
scenario.

**OWNERSHIP CLASS: ROD-OWN**

Evidence: the ONLY "Rasa" occurrence in the file is the identical closing-slide bio line
(line 3200): "DevRel at Rasa · AI Professor at ITAM · Nebius Academy Lecturer" — same
pattern as week02. No Rasa product/technical content anywhere in the reasoning/planning
curriculum.

**Assets:** `code_in_slides.py` present; `meta.toml` present but empty (0 bytes — an
operator-flag-worthy gap if this directory were to be used for a real course build, since
week01/week02's `meta.toml` carries real catalog metadata and this one carries none). 70
references to `./.marp-theme/mator/*.svg` (shared, not local).

---

## 10. week04

**Files present:** slides.md (5,884 lines) plus `prompt-research.md.internal` (810K,
16,166 lines) — NOT a slide deck. Confirmed by reading its structure: it is a raw LLM
prompt-engineering scratch artifact, opening with "we are preparing the material for week
4 of our course, this is what we've covered so far:" followed by the FULL text of weeks
1-3's slides.md files pasted in verbatim inside `<week1>...</week1>`, `<week2>...</week2>`,
`<week3>...</week3>` tags, plus a `<week4_data>...</week4_data>` block — i.e., this is the
prompt used to generate week04's content, retained as a working file, not course
material itself. It should not be read as a fifth slide variant.

**Slide count (slides.md):** 309 total `---`; frontmatter closes at line 7 → 307 slide
breaks → ~308 slides.

**Speaker notes:** No. Only `_class:` directives (18 HTML comment blocks, all directive).

**Duration signal:** Explicit — "## Today's Plan — 3 Hours" (line 20), three-block table
with two 15-min breaks (12:30→13:30 Foundations/History/Taxonomy/CRUD, 13:45→14:30
Architectures/Embeddings/Vector Stores, 14:45→15:30 PyNanoClaw Memory/Security/
Production).

**Topic:** "Memory for AI Agents — The Agent Learns to Remember" (Week 4 of 5) — memory
subsystem taxonomy, embeddings, vector stores, and integrating a memory subsystem into
PyNanoClaw specifically (not Voice Rasa).

**OWNERSHIP CLASS: ROD-OWN**

Evidence: in `slides.md`, both "Rasa" occurrences (lines 4523, 5881) are the identical
closing-slide bio line, appearing twice because the deck apparently has two closing
sections (a mid-deck wrap and a final closing). No Rasa product/technical content — this
week's PyNanoClaw-only memory-architecture content has no Voice Rasa Agent component.

The `prompt-research.md.internal` scratch file DOES contain the full week01 Rasa content
(pasted verbatim as the `<week1>` context block, lines 48-4708 mirror week01's Rasa
references) plus two more closing-bio-line repeats at lines 6702 and 11597 (inside the
pasted week2/week3 context) — but this is inherited context from the other weeks' actual
files, already accounted for under week01/02/03 above, not new content, and not a slide
deck.

**Assets:** No local non-markdown asset files besides the `.internal` prompt scratch
file. 138 references to `./.marp-theme/mator/*.svg` (shared, not local).

**Operator flag:** `prompt-research.md.internal` is an 810KB, 16K-line working artifact
that should probably not be treated as course source material at all when the course map
is built — it is prompt-engineering scaffolding, not slideware, and its presence in the
directory could be confusing if scanned automatically by filename pattern alone.

---

## 11. week05

**Files present:** slides.md only. 6,463 lines — the largest single deck in this batch.

**Slide count:** 401 total `---`; frontmatter closes at line 9 (multi-line style block) →
399 slide breaks → ~400 slides — the largest slide count of any deck recon'd across both
batches.

**Speaker notes:** No prose-notes layer as such, but a distinct structural convention not
seen elsewhere: `<!-- ===== DECISION N ===== -->` markers (8 of them, lines 316-781)
delimiting the "eight architectural decisions" section, alongside the standard `_class:`
divider/title/closing directives. 82 HTML comment blocks total, mostly structural/
directive, not spoken prose.

**Duration signal:** Explicit — "# Three hours, five arcs" (line ~78) with a five-row
timing table: 0:00-0:45 architecture, 0:45-1:30 the journey, 1:30-2:00 live demo, 2:00-2:30
dataflow integrity, 2:30-3:00 homework handoff.

**Topic:** "Week 5 — Sovereign Agent: How we learned to stop the LLM from lying to us"
(final week of the 5-week Nebius Academy series) — the capstone week, teaching the
`sovereign-agent` framework's architecture (8 design decisions, loop-half/structured-half
split, session directories, handoff protocol), a live demo against real Nebius LLMs, a
dataflow-integrity/production-monitoring segment, and the release of a 5-week follow-on
homework assignment.

**OWNERSHIP CLASS: RASA-ADJACENT-EXCLUDED, but distinctly more separable than week01 —
Rasa is confined to the homework-assignment section and a comparative appendix, not the
architecture teaching itself.**

Evidence for exclusion:
- Line 66: agenda table itself — "**2:30–3:00** | Homework — 5-week assignment:
  integrate Rasa + voice."
- Lines 1790-1911 (the "5-week assignment" section): "the structured half takes manager
  callbacks via **Rasa CALM** + voice" (line 1790); Exercise 6 of 9 is literally titled
  "Rasa integration" — "Write `examples/edinburgh_research/rasa_half.py` — a
  `StructuredHalf` subclass that... spawns a Rasa Docker container" (line 1843); Exercise
  7 is "Handoff bridge... loop → handoff file → Rasa → memory writeback"; Exercise 8 is
  "Voice pipeline... for manager-Rasa conversation." Grading criteria (line 1911)
  explicitly require "Rasa handoff round-trips."
- Line 2320 (glossary): "Structured half — ...In homework: augmented with Rasa CALM."
- Lines 5284-5310: an appendix, "Appendix — LangGraph vs Rasa scope handling," using a
  real "student observation" comparing framework behaviors — ends with "The lesson isn't
  'use Rasa'" and a generalized takeaway about framework defaults, i.e., this section
  uses Rasa as one example among general framework-design lessons rather than as a
  product pitch.

Evidence for separability: the deck's actual 3-hour teaching content (the "Three hours,
five arcs" — architecture, journey, live demo, dataflow integrity) is entirely about the
`sovereign-agent` framework itself and is Rasa-free; Rasa appears only in (a) the final
30-minute homework handoff segment describing a 5-week FOLLOW-ON assignment that extends
beyond this class session, and (b) one comparative appendix slide using Rasa as a
secondary example of a general point. Unlike week01 (where Rasa is one of two core
projects taught IN the session) or office-hours (where Rasa is graded, in-session,
architecturally core), week05's own live 3-hour content never teaches Rasa CALM directly
— it only assigns it as homework. This sits between two_architectures_one_day's clean
single-section case and week01's deeply-integrated case; flagging as a partial-exclusion
candidate for operator review (strip lines 66, 1780-1911, 2320, and the appendix
5284-5310, and the remaining ~6,100 lines of architecture/demo/production content look
migration-ready).

**Assets:** No non-markdown files present. 49 references to `./.marp-theme/mator/*.svg`
(shared, not local) — notably fewer proportionally than week01-04 despite being the
longest deck, consistent with week05 leaning more on code blocks/diagrams-in-text than
mascot imagery.

---

## 12. week14-devrel-update

**Files present:** slides.md only. 498 lines — the shortest deck in this batch.

**Slide count:** 29 total `---`; frontmatter closes at line 180 (large inline `<style>`
block, Rasa/IBM-Plex branded) → 27 slide breaks → ~28 slides.

**Speaker notes:** No. Only `_class:` styling directives (`teal`, `dark`, `title` — 7
HTML comment blocks, all directive). No prose-notes layer.

**Duration signal:** None explicit and none applicable — this is not a timed talk or
teaching session. Using slide-count as a proxy only in the loose sense that ~28 slides is
short; there is no "audience minutes" concept for this artifact at all.

**Topic:** "DevRel Weekly Update — Rod Rivera — Week of March 22–28, 2026" — an INTERNAL
STATUS REPORT to Rasa leadership/team, covering completed events (Edinburgh, London),
North America event pipeline (Chicago, Plano, Minneapolis, Dallas, Charlotte), partnership
updates (Speechmatics developer-license bundle, Nebius Academy enrollment numbers,
Giskard, AWS), an internal "bandwidth" escalation about Rod being a "one-man band" for
event logistics, and an explicit "Asks for today" slide requesting management decisions.

**OWNERSHIP CLASS: RASA-ADJACENT-EXCLUDED — but a DIFFERENT kind of exclusion than every
other deck in both batches: this is not teaching material with incidental Rasa content,
it is Rod's own internal Rasa employment/DevRel-job reporting artifact.** Per the
charter's ownership test (Rod's own teaching catalog vs. employer/product-adjacent),
this is unambiguously the latter — there is no teaching content here to separate out at
all. Representative evidence:
- Line 187: title slide itself, "DevRel Weekly Update."
- Lines 209-499 throughout: internal metrics ("51 registrations... 4.4 average rating"),
  named colleagues and their positions (Alan, Carl the Voice PM, Alex the AE, Katie from
  events, Maria from marketing, Mike Gesell), internal resourcing complaints ("Rod, alone,
  setting up food 20 minutes before the event starts" — line 450), a north-star-metric
  table (line 477-485) reporting Rasa's own developer-license signup funnel, and direct
  asks of Rasa management (line 489-499: "Resources conversation... Katie has declined.
  The current model is not sustainable").
- Line 230-260: even the one technical/demo content block ("Live 'Bank Heist': Rasa CALM
  vs. Unconstrained LLM Agent") is described purely as a marketing/GTM asset ("Proved
  Rasa can generate massive top-of-funnel interest," "Positioned Rasa as the central hub
  for the Voice AI Bundle") rather than as teaching material with a lesson to extract.

This is not a course week at all and does not belong in the course map's candidate pool
under any framing — it is Rod's own DevRel job-reporting document, entirely about Rasa's
internal business, with zero portable teaching content.

**Assets:** No non-markdown files. No `.marp-theme`/mator references — bespoke inline
CSS (IBM Plex Sans/Mono, Rasa-adjacent navy/purple palette) matching the why-*/
voice-agents-not-chatbots family's styling, though this deck's actual color tokens
(`#EFF1FF` background, `#080327` text) are hardcoded directly rather than defined via the
"Rasa palette" `:root` CSS-variable block those other decks use.

---

## 13. why-ai-projects-fail

**Files present:** slides.md only. 1,540 lines.

**Slide count:** 41 total `---`; frontmatter closes at line 250 (large inline `<style>`
block with the "Rasa palette" `:root` CSS-variable pattern, see #6/#14/#15) → 39 slide
breaks → ~40 slides.

**Speaker notes:** Yes — the fourth-convention unlabeled `<!-- ... -->` blocks with
`(~Ns)` cues, same as voice-agents-not-chatbots and the why-voice-ai decks (e.g., line
266: `(~60s). "Good morning. Almost everyone in this room is..."`). 112 HTML comment
blocks total — the highest prose-note density of any deck in this batch.

**Duration signal:** Implicit only — no explicit total-minutes statement found; the
opening speaker note says "For the next half hour I want to show you why" (line 266
area), and the closing note says "(~30s + Q&A)" (line ~1530), suggesting roughly a
30-40 minute talk plus Q&A, but this is inferred from speaker-note phrasing rather than
a stated agenda/time table. Treating this as a soft-explicit signal (a phrase stating
"half hour," not a hard proxy from slide count alone), though weaker than the
block-table decks.

**Topic:** "The demo worked. The project failed." — a business-audience talk (likely a
board/exec/vendor-evaluation audience, per the opening note: "on the other side of an AI
pitch — evaluating a vendor, approving a budget, advising a client") on why AI pilot
projects fail in production despite successful demos: the harness-vs-model distinction,
five warning signs (no eval, wrong starting workflow, no escalation path, liability
exposure, unmeasured cost), and a closing "three questions" + "five questions card"
framework for evaluating AI vendor pitches.

**OWNERSHIP CLASS: ROD-OWN**

Evidence: exactly four "Rasa" occurrences, all early in the deck and all bio-pattern:
- Line 262: bio slide — "Rod Rivera / Developer Relations, Rasa."
- Line 280: same bio card — "Developer Relations at Rasa."
- Line 292: opening speaker-note credibility line — "I'm Rod, I lead developer relations
  at Rasa, and I teach the engineering of reliable AI agents at Nebius Academy and ITAM."

No further Rasa mentions anywhere in the remaining ~1,250 lines. The entire closing
(read in full, lines 1436-1540) is a general CTA pointing to `sovereignagents.co` and
`@profrodai` — no Rasa product pitch, no licensing offer, no QR code, no RasaHQ repo
link, unlike every other deck in the why-*/voice-agents-not-chatbots family. This is a
clean bio-mention-only case despite sharing the "Rasa palette" CSS block with its
siblings — the palette here is purely inherited styling, never surfaced as branding in
the content itself beyond the credibility-establishing bio line.

**Assets:** No non-markdown files, no `.marp-theme`/mator references — same bespoke
"Rasa palette" inline-CSS pattern as voice-agents-not-chatbots/why-voice-ai-2/
why-voice-ai-og (IBM Plex Sans, `--purple: #5a17ee` etc.), used here purely as inherited
visual styling with no other Rasa content riding along with it.

---

## 14. why-voice-ai-2

**Files present:** slides.md (1,953 lines) plus two local PNG assets:
`qr_why-agents-fail.png` (2.6K), `qr_why-voice-ai-agents-fail.png` (3.0K) — the same two
RasaHQ-repo QR codes seen in voice-agents-not-chatbots, but NOT the `qr_rasa_license.png`
license-signup QR (that one is absent from this directory).

**Slide count:** 48 total `---`; frontmatter closes at line 259 (same "Rasa palette" CSS
pattern) → 46 slide breaks → ~47 slides.

**Speaker notes:** Yes — same fourth-convention unlabeled `<!-- ... -->` blocks with
`(~Ns)` cues as voice-agents-not-chatbots and why-ai-projects-fail (e.g., line 276:
"SPEAKER NOTES" actually appears here as a literal grep hit — checked directly: this file
does contain three literal "SPEAKER NOTES" string occurrences at lines 276, 316, 334, but
they are inline mid-sentence uses of the phrase as a label word within otherwise-identical
unlabeled comment blocks, not a structural header convention like sovereign-agent-
masterclass's — confirmed by reading context around line 276). 93 HTML comment blocks
total.

**Duration signal:** Implicit only, similar to voice-agents-not-chatbots's sibling
pattern — no explicit total-minutes table; the topic and structure ("Six failures, one
talk" per its own section header) suggest a single-session conference talk in the
30-45 minute range by comparison to its sibling decks, but no hard number is stated in
this file.

**Topic:** "Voice is not text with audio glued on top" — an EXPANDED draft ("Six
failures, one talk," per its own header, vs. why-voice-ai-og's "Four failures, one
talk") of the same voice-agent-failure-patterns talk that later became
voice-agents-not-chatbots ("Six failures, five patterns" — the most evolved of the three
variants). Confirmed via header-by-header diff against why-voice-ai-og: same opening
("Who I am"), same "Voice is not text with audio glued on top" title slide, expanded
with two more failure sections (tool-calls-already-spoken, the handoff/cold-transfer
material) that why-voice-ai-og doesn't yet have.

**OWNERSHIP CLASS: RASA-ADJACENT-EXCLUDED — same pattern as voice-agents-not-chatbots,
an earlier draft stage of the same talk lineage.**

Evidence:
- Line 7: "Rasa palette" CSS block, same as its siblings.
- Lines 265, 271, 291, 302: bio slide + speaker-note credibility line, "Rasa · 2026,"
  "Developer Relations, Rasa," "I lead developer relations at Rasa, the conversational AI
  platform a lot of you have probably encountered."
- Line 1199: mid-talk framing line — "Rasa does this through what we call flows. Pipecat
  and LiveKit have their own implementations. The shape is the same" — used as a real
  example inside the "progressive control" pattern explanation (more embedded in the
  teaching body than voice-agents-not-chatbots's later, more cleanly-separated version).
- Lines 1881-1949: closing section — "Rasa came from a text-first background... In 2026,
  voice is a first-class citizen," "2026.rasa.com," GitHub links to both
  `github.com/RasaHQ/why-voice-ai-agents-fail` and `github.com/RasaHQ/why-agents-fail`,
  closing signature "Rod Rivera · Rasa," and a prepared Q&A answer: "'Does Rasa work
  without the deterministic flow layer?' → 'Yes, but you give up the progressive control
  story.'"

Same exclusion basis as voice-agents-not-chatbots (dedicated Rasa closing pitch, branded
CSS palette, RasaHQ repo links), but Rasa is slightly MORE embedded here — the line-1199
mid-talk reference ties Rasa directly into the core "progressive control" pattern
explanation rather than being confined to the closing section alone, making this version
marginally less separable than its later-evolved sibling.

**Assets:** Two local QR-code PNGs (see Files present). Same "Rasa palette" CSS,
no `.marp-theme`/mator references.

---

## 15. why-voice-ai-og

**Files present:** slides.md only. 1,247 lines — no local QR-code PNG assets (unlike its
two siblings above), though it references the same RasaHQ GitHub URLs as plain text links
rather than QR-code images.

**Slide count:** 29 total `---`; frontmatter closes at line 259 (same "Rasa palette" CSS
pattern) → 27 slide breaks → ~28 slides — the shortest and, per the internal evidence
below, the ORIGINAL/earliest draft of the three-decks-in-one-lineage voice-AI talk family.

**Speaker notes:** Yes — same fourth-convention unlabeled `<!-- ... -->` blocks with
`(~Ns)` cues; one literal "SPEAKER NOTES" string occurrence at line 277 (same
inline-label-word pattern as why-voice-ai-2, not a structural header). 54 HTML comment
blocks total.

**Duration signal:** Implicit only — no explicit total-minutes table in this file either;
"og" per its own section header (line 420) is "Four failures, one talk" — the shortest/
earliest of the three variants, so if anything a shorter single-session talk than its two
descendants.

**Topic:** "Voice is not text with audio glued on top" — the ORIGINAL ("og") draft of
the same talk lineage as why-voice-ai-2 (its direct descendant, expanding "four failures"
to "six failures") and voice-agents-not-chatbots (the most evolved descendant, "six
failures, five patterns," eventually delivered at TMLS 2026 per that deck's own title
slide). Confirmed via direct header diff: why-voice-ai-og has "Four failures, one talk"
(line 420) where why-voice-ai-2 has "Six failures, one talk" at the equivalent position,
and lacks the tool-call-desync and handoff/cold-transfer sections that were added in the
later two drafts.

**OWNERSHIP CLASS: RASA-ADJACENT-EXCLUDED — earliest draft of the same excluded lineage
as why-voice-ai-2 and voice-agents-not-chatbots.**

Evidence, same pattern as its two descendants:
- Line 7: "Rasa palette" CSS block.
- Lines 265, 271, 274, 292, 303: bio slide + speaker-note credibility line, plus (unique
  to this draft) a bio-slide URL "https://2026.rasa.com" (line 274) not present in the
  later drafts' bio slides (they moved that URL to the closing section only).
- Line 967: mid-talk framing line, identical to why-voice-ai-2's line 1199 — "This is a
  pattern, not a product. Rasa does this through what we call flows."
- Lines 1078-1141: closing section, same "Rasa came from a text-first background...
  2026.rasa.com... If you evaluated Rasa for voice in 2024 and decided it wasn't ready"
  pitch, GitHub links to both RasaHQ repos as inline text (no QR codes in this earliest
  draft — those were added in later revisions), closing signature "Rod Rivera · Rasa ·
  @profrodai · 2026.rasa.com," and the same prepared Q&A answer about the deterministic
  flow layer.

**Assets:** No local non-markdown files (no QR PNGs — this earliest draft used plain-text
URLs instead, later revisions added the QR-code graphics). Same "Rasa palette" CSS,
no `.marp-theme`/mator references.

**Operator flag:** why-voice-ai-og, why-voice-ai-2, and voice-agents-not-chatbots are
three draft stages of ONE talk, not three distinct talks — recommend treating as a single
exclusion entry in the course map (the same double-counting risk flagged for
sovereign-agent-masterclass/cdtm-saturday above), with voice-agents-not-chatbots as the
canonical/most-evolved version if any single version needed to be referenced.

---

## Summary table

| Directory | Files | Slides (approx) | Speaker notes | Duration | Ownership |
|---|---|---|---|---|---|
| packt | slides.md only | ~158 | No (visible-body style) | 2 hours (explicit) | ROD-OWN |
| reorder_week01 | 3 real files + 9 empty stubs | ~96 (files 01-03 only; 04-12 empty) | No (visible-body style) | none explicit (proxy: short/short/substantial) | RASA-ADJACENT-EXCLUDED (file 01 only; files 02-03 clean) |
| sovereign-agent-masterclass | slides.md only | ~107 | Yes, 133 blocks (SPEAKER NOTES header) | 3 hours (explicit) | RASA-ADJACENT-EXCLUDED (= batch 1's cdtm-saturday, earlier draft) |
| two_architectures | slides.md + old/slides01.md + old/slides_legacy.md (drafts) | ~100 | No (visible-body + structural markers) | 75 min (explicit) | RASA-ADJACENT-EXCLUDED |
| two_architectures_one_day | slides.md only | ~30 | Yes, 40 blocks (SPEAKER NOTES header) | ~45-60 min (explicit) | RASA-ADJACENT-EXCLUDED (cleanly separable closing section) |
| voice-agents-not-chatbots | slides.md + 3 QR PNGs | ~39 | Yes, 78 blocks ((~Ns) cue style) | ~45 min (explicit) | RASA-ADJACENT-EXCLUDED |
| week01 | slides.md + meta.toml + code_in_slides.py + 4 exercise .py | ~276 | No (visible-body style) | 3 hours (explicit) | RASA-ADJACENT-EXCLUDED |
| week02 | slides.md + code_in_slides.py + meta.toml | ~174 | No (visible-body style) | 3 hours (explicit) | ROD-OWN |
| week03 | slides.md + code_in_slides.py + empty meta.toml | ~186 | No (visible-body style) | 3 hours (explicit) | ROD-OWN |
| week04 | slides.md + prompt-research.md.internal (not a deck) | ~308 | No (visible-body style) | 3 hours (explicit) | ROD-OWN |
| week05 | slides.md only | ~400 | No prose layer (DECISION markers + directives) | 3 hours (explicit) | RASA-ADJACENT-EXCLUDED (homework/appendix only — most separable of the deep cases) |
| week14-devrel-update | slides.md only | ~28 | No (visible-body style) | not applicable (internal report) | RASA-ADJACENT-EXCLUDED (not teaching material at all — internal DevRel status report) |
| why-ai-projects-fail | slides.md only | ~40 | Yes, 112 blocks ((~Ns) cue style) | ~30-40 min (soft-explicit) | ROD-OWN |
| why-voice-ai-2 | slides.md + 2 QR PNGs | ~47 | Yes, 93 blocks ((~Ns) cue style) | not stated (proxy: sibling comparison) | RASA-ADJACENT-EXCLUDED (draft of same lineage as voice-agents-not-chatbots) |
| why-voice-ai-og | slides.md only | ~28 | Yes, 54 blocks ((~Ns) cue style) | not stated (proxy: sibling comparison) | RASA-ADJACENT-EXCLUDED (earliest draft of same lineage) |

**Batch 2 tally: 5 ROD-OWN (packt, week02, week03, week04, why-ai-projects-fail) · 8
RASA-ADJACENT-EXCLUDED in the clean sense (reorder_week01, sovereign-agent-masterclass,
two_architectures, two_architectures_one_day, voice-agents-not-chatbots, week01,
why-voice-ai-2, why-voice-ai-og) · 1 partial/separable RASA-ADJACENT-EXCLUDED
(week05 — homework+appendix only) · 1 third category (week14-devrel-update — not
teaching material, an internal DevRel report, excluded on different grounds entirely).**

---

## Flags for the human operator

1. **Draft-duplicate lineages spanning both batches — risk of double-counting excluded
   material in the course map.** Two separate lineages were found where a deck in this
   batch is an earlier draft of a deck batch 1 already recon'd:
   - `sovereign-agent-masterclass/slides.md` (this batch) = an earlier draft of
     `cdtm-saturday/slides.md` (batch 1) — same CDTM/2 May 2026/3-hour/three-archetype
     talk, confirmed via matching header metadata.
   - The why-voice-ai-og → why-voice-ai-2 → voice-agents-not-chatbots chain (all three
     in this batch) is one talk evolving across three drafts, not three talks.
   Recommend the course map treat each lineage as ONE excluded entry, not multiple.

2. **`two_architectures/` contains its own two-draft history** (`old/slides01.md`,
   `old/slides_legacy.md`) of the current `slides.md`, all three equally Rasa-saturated —
   internally consistent with the pattern above but worth noting the directory itself
   holds three variants of one excluded talk.

3. **week05 is the strongest partial-exclusion candidate found across both batches.**
   Its 3-hour live-taught content (architecture, journey, demo, dataflow integrity) is
   clean and portable; only the final 30-minute homework-handoff segment (lines
   1780-1911) and one appendix slide (5284-5310) carry Rasa dependency, and both are
   physically contiguous, late-deck blocks — not interleaved with the core teaching.
   This is a better partial-strip candidate than batch 1's cdtm-saturday Archetype-D
   case.

4. **two_architectures_one_day is the cleanest partial-exclusion candidate** — a single
   ~19-line closing section (lines 680-698) plus two short framing mentions, versus a
   45-60 min general-harness-engineering talk that is otherwise Rasa-free.

5. **week14-devrel-update is not teaching material and probably shouldn't enter the
   course map's candidate pool at all**, even as an excluded entry — it's Rod's internal
   Rasa employment status report, with no lesson content to extract or exclude from.

6. **reorder_week01 is an abandoned/incomplete reorganization** — 9 of its 12 files are
   byte-identical empty stubs. If the course map considers using week01's content, it
   likely should reference `week01/slides.md` directly rather than this half-finished
   split, unless the per-topic file boundaries here (context windows, attention
   dilution, context rot, context engineering, token economics, model selection, "what
   is an agent," tool calling/MCP, security) are themselves useful as a LESSON-UNIT
   outline even though the content behind most of them was never written.

7. **Stray copy-paste artifacts** in `reorder_week01/02-generative-models-and-tokens.md`
   (lines 8-9: bare "149" / "1446") and `03-context-windows-and-attention.md` (lines
   9-10: bare "1446" / "1565") — leftover line-number debris from whatever script
   produced the split, unrelated to the Rasa question but worth a cleanup pass.

8. **`week04/prompt-research.md.internal`** (810KB, 16,166 lines) is a prompt-engineering
   scratch artifact, not a slide deck — it should not be picked up if any future tooling
   scans `weeks/*/` for slide files by extension/heuristic rather than by exact filename.

9. **A fourth speaker-notes convention identified in this batch**, not seen in batch 1's
   three conventions (SPEAKER-NOTES-header, minute-range-cue, no-prose-notes): unlabeled
   `<!-- ... -->` blocks with short `(~Ns)` second-count cues, used consistently across
   voice-agents-not-chatbots, why-ai-projects-fail, why-voice-ai-2, and why-voice-ai-og —
   apparently the house style for this "Rasa palette" CSS sub-family of decks
   specifically (all four also share the identical inline `:root` color-token block,
   suggesting they were built from a shared template).

10. **week03's `meta.toml` is present but empty (0 bytes)**, unlike week01/week02's
    populated course-metadata files — a gap if week03 is used as a real course-build
    source later.
