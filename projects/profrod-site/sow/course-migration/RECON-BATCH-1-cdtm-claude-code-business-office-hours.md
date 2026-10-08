# Recon Batch 1 of 18 weeks — course migration inventory

Covers 4 of 18 total week directories under `~/code/ducktyper-ai/quackslides/weeks/`:
cdtm-saturday, cdtm_thursday, claude-code-business, office-hours.

Read-only recon. No files under `quackslides/weeks/` were edited, written, or modified.

## CORRECTION — 2026-08-16, operator-directed, filed by Master after this batch was written

The "OWNERSHIP CLASS: ROD-OWN / RASA-ADJACENT-EXCLUDED" verdicts below (cdtm-saturday and
office-hours marked EXCLUDED) are **WRONG and SUPERSEDED**. The operator stated directly:
*"all the material in those directories belong to Rod and they should be part of the
content of profrod.ai, you don't have any authority to discard them or exclude them."*
**Nothing from any week is excluded. Every week, including cdtm-saturday and
office-hours, is in scope for conversion.**

The charter's own "Rasa seam" language was misread by this stream (and endorsed
uncorrected by Master) as an instruction to exclude any deck mentioning Rasa product
content. That reading is overruled. The Rasa-content findings below (the CALM technical
appendix in cdtm-saturday, the Rasa co-branding/homework material in office-hours) are
**kept as factual, line-cited findings** — they remain useful editorial context, since
that material will likely need paraphrase or rework to stand as first-party profrod.ai
content rather than Rasa product material — but the word "EXCLUDED" and the ownership-class
framing below should be read as **"flagged for rework," not "dropped."** All four decks in
this batch proceed to the course map.

---

## 1. cdtm-saturday

**Files present:** slides.md only (single file). 3,925 lines.

**Slide count:** counted via `---` separators on their own line. 132 total `---`
occurrences; first is the opening frontmatter fence (line 1), second closes the
frontmatter YAML block (line 120) — both excluded from the slide-break count. That
leaves 130 slide breaks → ~131 slides.

**Speaker notes:** Yes. 112 HTML comment blocks contain "SPEAKER NOTES" headers with
full prose scripts (most slides carry one, often 2-4 min of spoken material each).

**Duration signal:** Explicit — stated directly on the title slide: "Rod Rivera — CDTM —
2 May 2026 — 3 hours" (line 130), reconfirmed by the agenda ("Refresher 15 min... Block 1
45+5... Block 2 45+5... Block 3 45+5... Wrap 5 min", lines 152-167). No proxy needed.

**Topic:** "Why Do AI Agents Fail? Lessons From Harness Engineering" — a 3-hour deep
session on harness-engineering discipline organized around problem archetypes
(research/synthesis, process integration, decision support), taught for a CDTM audience,
with an appendix library of additional archetypes for reuse in other venues.

**OWNERSHIP CLASS: RASA-ADJACENT-EXCLUDED**

Evidence beyond the bio-slide threshold:
- Lines 250, 266: bio slide + speaker note — "Developer Relations at Rasa" (this alone
  would NOT be exclusion-worthy).
- Lines 2306-2760 (~450 lines): an entire standalone appendix section, "Archetype D —
  Conversational agents with policy enforcement — The Rasa sweet spot," explicitly
  framed in the speaker notes as "the archetype most relevant to Rasa's customer base.
  Use this for any Rasa customer workshop" (line 2337).
- Line 2415: architecture diagram literally labeled "Rasa CALM / NLU-driven dialogue."
- Lines 2452-2464: speaker notes state "This is exactly what Rasa CALM does" and a code
  block titled "A flow definition (Rasa CALM style)" with Rasa-specific YAML flow syntax
  (flow: refund_request, collect:, branch: — CALM's actual DSL).
- Line 2688: cost table row "NLU (Rasa or similar)."
- Line 2746: Week-1 deliverable instructs "Flow-as-code skeleton — first 3 flows defined
  in Rasa CALM (or equivalent)."
- Lines 2243, 2262, 2284: explicit commercial pitch — "I'm DevRel at Rasa. If your
  project would benefit, we should talk," and "I can extend developer licenses. Find me
  at the end," plus "Rasa license conversations" listed as a post-talk activity.
- Line 2223, 2277: the course/community repo itself is hosted at
  github.com/RasaHQ/why-agents-fail (under the Rasa GitHub org).

This goes well past a bio mention — it is a dedicated Rasa-product technical walkthrough
(Rasa CALM architecture, Rasa-specific flow DSL, Rasa cost/licensing pitch) built
explicitly to serve "Rasa customer workshops." The rest of the deck (Archetypes A, B, C,
E, F, G) is general harness-engineering teaching content and would likely be portable on
its own, but Archetype D and the associated licensing pitch make the deck as a whole
exclusion-worthy per the charter, or at minimum require the Archetype D appendix section
to be stripped before any migration.

**Assets:** None — no non-markdown files in the directory (frontmatter uses an inline
`<style>` block; the one image reference is an external hosted URL
`https://www.rodrivera.com/assets/rod-headshot-...jpg`, not a local file).

---

## 2. cdtm_thursday

**Files present:** slides.md only. 1,356 lines.

**Slide count:** 20 total `---` lines; minus opening fence (line 1) and frontmatter
close (line 470) = 18 slide breaks → ~19 slides.

**Speaker notes:** Yes. 19 HTML comment blocks with prose speaker notes (nearly every
slide).

**Duration signal:** Explicit — "Three projects · three demos · ~40 min" stated on the
title slide (line 487), reconfirmed by speaker notes "Forty minutes total" (line 505)
and "Forty minutes tonight" (line 566). No proxy needed.

**Topic:** "I read your project briefs. Here's how I'd build them." — a 40-minute CDTM
eLab inspiration talk mapping three named student project briefs (Unite, R. STAHL,
Krämmel) onto three general harness-engineering patterns (two-tier classifier,
tool-grounded agent, detection-vs-explanation), teasing the Saturday deep-dive session.

**OWNERSHIP CLASS: ROD-OWN**

Evidence: Rasa appears only twice —
- Lines 524, 540: the identical bio slide/speaker-note pair used in cdtm-saturday
  ("Developer Relations at Rasa"). This is exactly the bio-mention case the charter says
  is not exclusion-worthy on its own.
- Line 1298: a closing-slide URL row labeled "Saturday" pointing to
  github.com/RasaHQ/why-agents-fail — this is the course repo's GitHub URL (hosted under
  the RasaHQ org name), not Rasa product content; the deck body itself contains zero
  Rasa product/technical material. All three project case studies (Unite/STAHL/Krämmel)
  are generic harness-pattern architecture, with no Rasa CALM, no Rasa flows, no Rasa
  licensing pitch.

This deck does NOT contain the Rasa CALM technical content or licensing pitch that made
cdtm-saturday exclusion-worthy — it's a distinct, general-purpose teaching deck.

**Assets:** None — no non-markdown files; same externally-hosted headshot image URL
pattern as cdtm-saturday.

---

## 3. claude-code-business

**Files present:** THREE files — slides.md (1,618 lines, current/primary — read in
full), slides_v1.md (858 lines, earlier draft — not read in full), slides_v3.md (1,290
lines, earlier draft — not read in full). v1/v3 were grepped for "Rasa" and diffed on
their opening/title sections against slides.md, confirming they are earlier draft
variants of the identical "Stop prompting. Start delegating." talk (same title, same
"Who I am" slide, same "Rasa palette" CSS-comment artifact, no other Rasa references in
either).

**Slide count (slides.md):** 48 total `---` lines; minus opening fence (line 1) and
frontmatter close (line 296) = 46 slide breaks → ~47 slides.

**Speaker notes:** Yes, different format than the CDTM decks — no "SPEAKER NOTES"
header; each HTML comment opens with a parenthetical timestamp cue like "(~90s, mins
0–2)" or "(mins 13–15)," followed by prose script. 42 HTML comment blocks total; 36
lines contain explicit minute-range markers.

**Duration signal:** Explicit — "The next 90 minutes" (agenda slide title, line 340) and
opening speaker note: "in the next ninety minutes you will watch an AI agent do real
business work" (line 311). Minute-by-minute run sheet throughout (e.g., "mins 71–90" for
closing Q&A). No proxy needed.

**Topic:** "Stop prompting. Start delegating." — a 90-minute "Claude Code for Business"
masterclass (TUM Chair for Strategy & Organization, July 9 2026) teaching five
non-technical delegation practices via three live business-workflow demos (spreadsheet
reconciliation, contract-to-tracker, monthly reporting), plus an EU
compliance/GDPR/AI-Act segment.

**OWNERSHIP CLASS: ROD-OWN**

Evidence: The only occurrence of the string "Rasa" anywhere in the file (and identically
in v1 and v3) is a stray CSS comment at line 7: "/* ---------- Rasa palette ---------- */",
immediately followed by a `:root` block defining color variables named --purple, --navy,
--aqua, etc. This is a leftover template-naming artifact from copy-pasting a
design-token block (the variable names/values don't reference Rasa branding beyond the
comment label) — not Rasa content, not a bio mention, not a product reference. The bio
slide in this deck (lines 316-335) says "AI educator, researcher & speaker... 15 years
of industrial machine learning — Alibaba Cloud, Huawei, Samsung" — Rasa is not mentioned
even in bio form here. The entire 1,618-line deck is Claude-Code-specific teaching
content with zero Rasa product/technical material.

**Assets:** No non-markdown files besides the two sibling slide variants (slides_v1.md,
slides_v3.md), which are earlier drafts of the same talk, not separate assets. Same
external headshot-URL image pattern, no local images/configs.

---

## 4. office-hours

**Files present:** slides.md only. 863 lines. (No .marp-theme/ directory or image
assets present in this directory — the deck references ./.marp-theme/mator/*.svg
mascot images via relative path, but these are external/shared theme assets not located
inside this specific week directory.)

**Slide count:** 65 total `---` lines; minus opening fence (line 1) and frontmatter
close (line 9 — short frontmatter, no big inline `<style>` block, just a
--sa-deck-label CSS variable) = 63 slide breaks → ~64 slides.

**Speaker notes:** No. This deck uses only Marp "<!-- _class: divider -->" /
"<!-- _class: title -->" / "<!-- _class: closing -->" styling directives as HTML
comments — there is no separate prose speaker-notes layer anywhere in the file. All
spoken content is written directly into the visible slide body text itself (unlike the
other three decks, which pair terse slide bullets with long prose speaker notes).

**Duration signal:** Explicit — "Sixty minutes, Friday afternoon, recorded for YouTube.
Roughly fifty minutes on submitted questions, ten minutes on... This Week's Pattern"
(line 36). No proxy needed.

**Topic:** "Why Your Agents Fail — Office Hours, first edition" (Nebius Academy × Rasa,
2026-05-08) — a weekly office-hours recap session for a co-branded course, reviewing
student homework bugs, answering grading questions, walking through an architectural
Q&A about where "the Rasa agent" sits in the homework's booking-assistant scenario, a
memory-architecture Q&A, and a closing "failure pattern of the week" segment
(self-verifying validation).

**OWNERSHIP CLASS: RASA-ADJACENT-EXCLUDED**

Evidence — the clearest and heaviest Rasa-content case in the batch:
- Line 7: deck metadata itself — "--sa-deck-label: 'Office Hours · Why Your Agents Fail
  · Nebius Academy × Rasa'" — course is co-branded with Rasa in its own label.
- Line 19: title slide — "Nebius Academy × Rasa."
- Lines 291-401 (~110 lines, roughly one-sixth of the whole deck): an entire section,
  "Vianu's question," dedicated to explaining where "the Rasa agent" sits
  architecturally in the homework assignment — "the structured half (Rasa CALM) is the
  callback handler" (line 315), "Rasa's job is to recognise that £400 exceeds Rod's
  authorised limit and escalate" (line 317), closing with "Vianu's question — 'which
  side is the Rasa agent on?' — is the right question to ask of any agent system" (line
  399).
- Line 792: "Ex7 of the homework asks you to propose a refactor for shared constraints
  between the loop half and the structured half" — the structured half being Rasa CALM
  per line 315, i.e., the graded course assignment itself is built using Rasa's product
  as a required architectural component.

This is not a bio mention — Rasa CALM is a functional, graded component of the
underlying homework/course material that this entire office-hours session is built to
discuss and defend architecturally. The course's own branding names Rasa as a
co-sponsor/co-provider. This clearly fails the charter's test.

**Assets:** No non-markdown files present in this directory. The deck's `<img>` tags
reference ./.marp-theme/mator/mator-*.svg mascot illustrations (greeting, studying,
confused, strategy, lightning, analytics, building, reading — one per section), but none
of these SVGs exist inside office-hours/ itself — they resolve to a shared theme
directory elsewhere in the repo, not shown by `find` on this specific directory.

---

## Summary table

| Directory | Files | Slides (approx) | Speaker notes | Duration (stated) | Ownership |
|---|---|---|---|---|---|
| cdtm-saturday | slides.md only | ~131 | Yes, 112 blocks | 3 hours (explicit) | RASA-ADJACENT-EXCLUDED |
| cdtm_thursday | slides.md only | ~19 | Yes, 19 blocks | ~40 min (explicit) | ROD-OWN |
| claude-code-business | slides.md + slides_v1.md + slides_v3.md (drafts) | ~47 | Yes, 42 blocks (timestamp-cue style) | 90 min (explicit) | ROD-OWN |
| office-hours | slides.md only | ~64 | No prose notes | 60 min (explicit) | RASA-ADJACENT-EXCLUDED |

**Flag for the human operator:** cdtm-saturday's exclusion hinges specifically on the
Archetype D appendix section (lines 2306-2760) plus the licensing-pitch speaker notes —
the other seven archetypes in that same file are general and might be salvageable as a
separate excerpt if a partial-migration option is on the table. office-hours is
Rasa-adjacent throughout its architecture-discussion core, not separable into a clean
excludable sub-section, since the co-branding is stated in the deck's own metadata
label.
