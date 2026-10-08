---
sow: course-migration
project: profrod-site
rev: a
n: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: 45f1cbd04a4a49359230064b9763b999efaa6770
last_head_work_repo: c793b61eb7fd4e9537b3b72068afdb0ddc536cd4
issue_first: true
done_when: "the operator approves a course map (as proposed, or amended); nothing is authored under content/courses/ until then, per the charter's own gate"
restaufwand: 1
ledger:
  - claim: all-18-weeks-inventoried-per-charter-s1-fields
    state: FINDING
    commit: "profrodai/org@45f1cbd (RECON-BATCH-1 and RECON-BATCH-2, both corrected per Amendment A1)"
    check: "RECON-BATCH-1-cdtm-claude-code-business-office-hours.md (4 weeks) and RECON-BATCH-2-remaining-14-weeks.md (14 weeks), both in this dir, record per-week: slides.md presence, slide count + counting method, speaker-notes presence + format, duration signal (explicit citation or stated proxy), one-line topic, ownership/content-provenance note, and assets — every field the charter s1 requires. 18/18 weeks covered, verified by directory listing against both files' coverage headers."
  - claim: no-week-is-excluded-per-amendment-a1
    state: SHIPPED
    commit: "profrodai/org@3e2db1f (charter Amendment A1) and profrodai/org@45f1cbd (both recon batches corrected to match)"
    check: "grep -c 'EXCLUDED' on both recon files still shows the original per-week evidence text, but MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md's Amendment A1 section (committed 3e2db1f) strikes s1/s6's exclusion clause verbatim, and both recon files carry a dated correction note preceding their findings stating the verdicts below read as 'flag for rework' not 'exclude.' This SOW's own course map (below) places every one of the 18 weeks somewhere in the map — none dropped."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# COURSE-MIGRATION SOW-1 — the 18-week inventory and the proposed course map

**Created:** 2026-08-16 · **Status:** `RULING-REQUESTED` · **Cites:** `MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md` (as amended, A1), `SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING.md`, `RULING-007 s3/s4`.

Per the charter's own gate: **this SOW proposes; it authors nothing.** No file under
`content/courses/` is touched by this filing. The course map below is a lean, not a
decision — the operator rules it, per charter s1 ("the map is filed as RULING-REQUESTED
to the operator... nothing is authored until the map is approved").

## 0 — HOW THIS SOW WAS BUILT, AND ONE CORRECTION OWED UP FRONT

The inventory was done in two batches by spawned recon work (`RECON-BATCH-1-...md`, 4
weeks; `RECON-BATCH-2-...md`, 14 weeks — both in this directory, both read in full before
this SOW was written). Both batches were originally run under the charter's *original*
s1 text, which read "the Rasa seam" as grounds to EXCLUDE any week touching Rasa product
content. **The operator overruled that directly, mid-session:** *"all the material in
those directories belong to Rod and they should be part of the content of profrod.ai, you
don't have any authority to discard them or exclude them."* The charter itself was
amended (Amendment A1, `profrodai/org@3e2db1f`) to strike the exclusion; both recon
batches carry a dated correction note. **This SOW reflects the corrected position: all 18
weeks are in the map below.** Where a week's recon found real Rasa product/technical
content, that is preserved as a REWORK FLAG (what needs paraphrase before the lesson is
first-party profrod.ai content, per the authoring directive's citation-and-paraphrase
rule for third-party material) — never as an omission.

## 1 — THE 18-WEEK INVENTORY (full detail in the two recon files; summarized here)

| # | Directory | Slides | Duration | Speaker notes | Topic | Rework flag |
|---|---|---|---|---|---|---|
| 1 | cdtm-saturday | ~131 | 3h (explicit) | Yes, 112 blocks | Why AI agents fail — harness-engineering archetypes | Yes — Archetype D appendix (~450 lines) is Rasa CALM technical content + licensing pitch; rest of deck is clean |
| 2 | cdtm_thursday | ~19 | ~40min (explicit) | Yes, 19 blocks | Mapping 3 student project briefs to harness patterns | No — bio mention only |
| 3 | claude-code-business | ~47 | 90min (explicit) | Yes, 42 blocks | Claude Code for Business — delegation practices + live demos | No — stray CSS comment only |
| 4 | office-hours | ~64 | 60min (explicit) | No | Office hours — homework review, Rasa-agent architecture Q&A | Yes — Rasa CALM is a graded homework component throughout |
| 5 | packt | ~158 | 2h (explicit) | No | (Packt-branded session — see flag below) | No — ROD-OWN per recon |
| 6 | reorder_week01 | ~96 (3 real files; 9 empty stubs) | none explicit | No | Reordered variant of week01 material | Yes — file 01 only; files 02-03 clean |
| 7 | sovereign-agent-masterclass | ~107 | 3h (explicit) | Yes, 133 blocks | **Earlier draft of #1 (cdtm-saturday)** — same talk | Yes — same as #1; treat as ONE entry, not two |
| 8 | two_architectures | ~100 (+2 draft variants in `old/`) | 75min (explicit) | No | Two architectures compared, Rasa CALM as core framework | Yes — throughout |
| 9 | two_architectures_one_day | ~30 | ~45-60min (explicit) | Yes, 40 blocks | One-day variant of #8 | Yes — cleanly separable closing section only |
| 10 | voice-agents-not-chatbots | ~39 | ~45min (explicit) | Yes, 78 blocks | Voice agents talk (draft lineage, see #14/#15) | Yes — throughout |
| 11 | week01 | ~276 | 3h (explicit) | No | Nebius Academy series wk1 — Edinburgh scenario, two-project framing | Yes — Voice Rasa Agent project + CALM required-reading is half the graded course |
| 12 | week02 | ~174 | 3h (explicit) | No | Nebius series wk2 — tool-calling, MCP, A2A | No — bio mention only |
| 13 | week03 | ~186 | 3h (explicit) | No | Nebius series wk3 | No — ROD-OWN per recon |
| 14 | week04 | ~308 | 3h (explicit) | No | Nebius series wk4 (+ `.internal` prompt-research file, not a deck) | No — ROD-OWN per recon |
| 15 | week05 | ~400 | 3h (explicit) | No | Nebius series wk5 | Yes — homework-handoff + one appendix slide only; most cleanly separable of the deep cases |
| 16 | week14-devrel-update | ~28 | n/a | No | **Internal Rasa DevRel status report — not teaching material** | See §3 below — different question entirely |
| 17 | why-ai-projects-fail | ~40 | ~30-40min (soft-explicit) | Yes, 112 blocks | Why AI projects fail — general talk | No — ROD-OWN per recon |
| 18 | why-voice-ai-2 | ~47 | not stated | Yes, 93 blocks | **Draft of #10's lineage** | Yes — same lineage as #10 |
| 19 | why-voice-ai-og | ~28 | not stated | Yes, 54 blocks | **Earliest draft of #10's lineage** | Yes — same lineage as #10 |

*(19 rows for 18 directories: #7 and #1 are one talk across two drafts, kept as separate
rows here for traceability but collapsed to ONE course-map entry in §2.)*

**Draft-lineage note (both recon files flagged this — carried forward, not re-litigated):**
three separate draft chains exist. (a) `sovereign-agent-masterclass` → `cdtm-saturday`
(#7 is the earlier draft of #1). (b) `why-voice-ai-og` → `why-voice-ai-2` →
`voice-agents-not-chatbots` (#19 → #18 → #10, one talk evolving across three sessions).
(c) `two_architectures` contains its own internal two-draft history
(`old/slides01.md`, `old/slides_legacy.md`) of its own current `slides.md` — one talk,
three files, all in directory #8. **The course map treats each lineage as its single
most-complete version** (the latest/longest draft), not as separate courses — converting
three drafts of one talk into three lessons would be re-teaching, which the charter's
mission statement explicitly forbids ("re-cut through the thesis, never re-taught").

**Packt (#5) — a provenance question this seat cannot resolve alone.** The recon found
this deck reads as `ROD-OWN` (Rasa content did not surface), but the directory name and
likely content signal a Packt-branded/published session — Packt is a publisher, a
different provenance question than the Rasa-employer seam the charter's original s1 was
written against, and Amendment A1's "all material belongs to Rod" ruling addressed the
Rasa question specifically. **Flagged, not resolved:** if this was Packt-commissioned/
published material under a separate agreement, that is a different ownership question
than employer-adjacency, and this seat does not have visibility into any such agreement.
Recommend a quick operator confirmation before #5 enters the map, rather than assuming
Amendment A1 automatically covers a non-Rasa third party.

## 2 — THE PROPOSED COURSE MAP (this stream's lean, not a decision)

Per charter s1: *"A COURSE IS A THEME, NOT A WEEK."* Grouping by theme, not by directory:

### Course A — "Why Agents Fail" (harness-engineering diagnosis)
**Weeks:** #1/#7 (one entry, longest draft used — cdtm-saturday), #17 (why-ai-projects-fail).
**Lean:** ONE course, two lessons-tiers — the short-form diagnosis (why-ai-projects-fail,
~30-40min) as an early lesson, the long-form harness-engineering archetype deep-dive
(cdtm-saturday, 3h) as the course's spine. ~6-8 lessons total by the charter's own
reading-band math (3h deck → 6-10 lessons). **Rework needed:** Archetype D's Rasa CALM
appendix (~450 lines) gets paraphrased into a provider-agnostic "structured dialogue
management" pattern rather than Rasa-specific, or kept as a named case study if the
operator prefers keeping Rasa as a concrete example now that ownership isn't the issue.

### Course B — "Tools, Memory, and Multi-Agent Systems" (the Nebius Academy series spine)
**Weeks:** #11 (week01), #12 (week02), #13 (week03), #14 (week04), #15 (week05).
**Lean:** ONE course, five weeks × 3h each = the largest single body of material in the
catalog (~15 hours source). This is a genuine multi-week curriculum already, not weeks
needing to be RE-grouped — the charter's "several short weeks may be one course" case
doesn't apply here; this is closer to "one big course, one week per unit," ~10-15 lessons
across the five weeks by the charter's math. **Rework needed:** week01's Voice-Rasa-Agent
project thread and required CALM reading need reframing to a provider-neutral or
explicitly-cited-as-example treatment; weeks 02-04 need none; week05's homework-handoff
section is the one truly separable Rasa touchpoint, easy to rewrite standalone.

### Course C — "Delegation for Business, Not Engineering" (non-technical audience)
**Weeks:** #3 (claude-code-business).
**Lean:** ONE course, likely the SHORTEST — single 90-min deck, no Rasa content at all,
already has minute-by-minute structure ready-made for lesson breaks (5 delegation
practices × 3 demos). ~4-6 lessons per the charter's 45min-deck math scaled to 90min.
Strong PILOT CANDIDATE: clean provenance (no rework needed), self-contained, clear
capability objectives already implicit in "Stop prompting. Start delegating."

### Course D — "Two Architectures" (systems-comparison teaching pattern)
**Weeks:** #8/#9 (two_architectures, two_architectures_one_day — same core comparison at
two lengths).
**Lean:** ONE course using the longer variant (#8, 75min) as the spine, with #9's cleanly
separable closing pitch simply dropped (it's a pitch section, not teaching content — this
is a content-quality trim, unrelated to the Rasa question). ~3-5 lessons. **Rework
needed:** Rasa CALM is used throughout as one of the two compared architectures — likely
becomes "architecture B: a rules/flow-based structured dialogue system" with Rasa named
as a real-world example rather than the frame.

### Course E — "Voice Agents, Not Chatbots" (one lineage, one course)
**Weeks:** #10/#18/#19 (one entry, latest/most-complete draft used — voice-agents-not-chatbots).
**Lean:** ONE course from the single most-complete draft. ~45min source → 2-4 lessons per
charter math. **Rework needed:** flagged throughout per recon; specifics need a closer
read at brief-writing time.

### Course F — "Reading the Room" (short/miscellaneous — candidate for notes, not a course)
**Weeks:** #2 (cdtm_thursday), #6 (reorder_week01, files 01-03 only — files 04-12 are
empty stubs, not source material).
**Lean:** LIKELY NOT A COURSE. cdtm_thursday is a 40-minute "teaser" talk explicitly
designed to preview cdtm-saturday (Course A) — it may be better as a short standalone
note/article rather than a course of its own, per charter s1's explicit allowance ("a
thin week may become a note and no course at all"). reorder_week01 reads as a reordering
exercise of week01 (Course B) material rather than independent content — recommend
folding any genuinely new material into Course B's brief process and treating the rest as
non-source.

### Not a course at all — week14-devrel-update
**Not proposed for any course.** Per recon: this is an internal Rasa DevRel status report
to leadership, not teaching material — no lesson objective, no audience-facing content,
nothing pedagogic to convert. This is NOT an ownership exclusion (Amendment A1 doesn't
apply — there's no Rod-authored teaching content here to include or exclude, it's a
different kind of document entirely). **Recommend: explicitly set aside, not converted,
not counted against the 18-week total as "excluded" — it simply isn't course source
material.** Flagged for the operator to confirm rather than assumed.

### Packt (#5) — held pending the provenance question at §1
Not placed in a course above pending the operator's confirmation on whether Packt-branded
material carries a separate ownership question from the Rasa seam Amendment A1 resolved.

## 3 — SUMMARY: SIX COURSES PROPOSED, ONE SET-ASIDE, ONE HELD

**A** (Why Agents Fail) · **B** (Tools/Memory/Multi-Agent — the Nebius spine, largest) ·
**C** (Delegation for Business — cleanest, shortest, strong pilot candidate) ·
**D** (Two Architectures) · **E** (Voice Agents) · **F** (possible notes-only, not courses)
· **week14-devrel-update** set aside (not source material) · **packt** held (provenance
question).

**This stream's pilot lean, if asked:** Course C. Shortest, cleanest (no rework flags),
already has an implicit lesson structure, and would prove the pipeline (brief → author →
editor → lint loop → operator eyes) end-to-end fastest per charter s5's pilot
requirement — the charter says the operator picks, this is only a lean.

## 4 — WHAT THIS SOW DOES NOT DO

Nothing is authored under `content/courses/`. No brief is written. No lesson scaffold
exists yet. Per charter s1's own gate, all of that waits for the operator's ruling on
this map — as proposed, amended, or rejected.

## RECEIPT

`resolved_by` will be added to this SOW's own next rev (or a superseding rev files
`resolved_by: "ruling: RULING-NNN"`) once the operator rules on the map — per the
sow-authoring skill's closure mechanism, so this escalation doesn't repeat the RULING-045
receipt-gap this session already found and fixed once.

## CHANNEL AUDIT

All findings, the corrected inventory, and the course-map proposal are filed here, not
left in chat. The mid-session Rasa-exclusion correction and its charter amendment are
cited by commit hash, not narrated from memory.

— Master (profrod-site), 2026-08-16, consolidating `course-migration`'s two recon batches
per the charter's SOW-1 requirement.
