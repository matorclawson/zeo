---
name: Course genres and school
overview: "File this as project-scope RULING-047, then land it in three sequential phases: genre/durability on the live catalogue, curated courses of study (with draft paths for you to cut), then the cutaway school map only after checkpoint progress can be plotted."
todos:
  - id: file-047
    content: File RULING-047 + Master asking SOW in org; self-lint; landing_commit self
    status: completed
  - id: phase1-schema
    content: Discriminated genre schema in content.config.ts + courses.ts + content-lint; make verify fails bad TOOL/METHOD/OUTCOME/SERIAL fields
    status: completed
  - id: phase1-frontmatter
    content: Write genre (+ tool/version/verified_at, deliverable, running/term) on all 10 live _course.md after owed TOOL dates exist
    status: completed
  - id: phase1-ui
    content: Durability stamp + STALE; catalogue genre filter; ungate syllabus locks; rod-register A2; ITAM first-mention phrase
    status: completed
  - id: phase2-schema-pages
    content: Study-path collection, /study/[slug], cross-links from member courses
    status: completed
  - id: phase2-drafts
    content: Land operator-accepted drafts (desk-task, Cursor-tracker, production, ITAM term); omit Voice until it has siblings
    status: completed
  - id: phase3-map
    content: Cutaway rooms as nav with checkpoint position; no arcade grammar; only after Phase 2 live and progress persists
    status: completed
isProject: false
---

# Course genres, courses of study, cutaway school

## 0 — File the ruling (corpus, before any site change)

**Home:** [`org/projects/profrod-site/ruling/RULING-047-what-a-course-is.md`](/Users/riverar/repos/rodriveracom/profrodai/org/projects/profrod-site/ruling/) (next free integer: org tops out at **046**). Scope `program:profrod-site`, `authority: operator` (your text; Master files), `landing_commit: self`, `genre: ruling`. Asking artifact: a short Master session SOW so `requested_by` is a path, not a chat.

Body is your §§0–10, plus three bytes-checked notes (not silent rewrites of the decision):

- **§1a verified:** `Claude Code for Business` is an **OUTCOME**. [`content/courses/claude-code-for-business/_course.md`](content/courses/claude-code-for-business/_course.md) names the leave-withs (reconciliation, renewals tracker, reusable monthly report). Genre files as `outcome`; **title stays** until a separate rename act.
- **§9 closed this turn:** keep the SERIAL card public. [`org/ruling/RULING-017-zeo-term-cleared-and-the-brand-canon-home.md`](/Users/riverar/repos/rodriveracom/profrodai/org/ruling/RULING-017-zeo-term-cleared-and-the-brand-canon-home.md) **A2** discharged D19 for teaching surfaces; first-mention remains the full phrase. [`.claude/skills/rod-register/SKILL.md`](.claude/skills/rod-register/SKILL.md) still repeats the old “nowhere public” fence — that skill is **stale** and updates with Phase 1 copy work. Catalogue title `ZEO ITAM · Autumn 2026` stays; first public mention on the card/hero uses “Zero-Employee Organization (ZEO)” per A2 guardrail 1 (title can keep the acronym as in-context shorthand once the phrase has appeared).
- **§10 pointer:** school-backend `RULING-201` is a **ghost** in this corpus ([`RULING-038`](/Users/riverar/repos/rodriveracom/profrodai/org/ruling/RULING-038-the-migration-was-orderly-and-the-board-is-four-fifths-false.md) §4). Cite the live fence as this ruling §5 plus the implementation in [`src/lib/stores/reportCard.ts`](src/lib/stores/reportCard.ts). Do not pretend 201 is on disk; do not expand this job to backfill 201.

Self-lint the ruling per [`org/authoring/ruling-authoring-SKILL.md`](/Users/riverar/repos/rodriveracom/profrodai/org/authoring/ruling-authoring-SKILL.md) before commit. Index regenerates via `zeo --ruling-index`; do not hand-edit [`org/ruling-index.md`](/Users/riverar/repos/rodriveracom/profrodai/org/ruling-index.md).

**Freshness window (STALE):** not set in the ruling (§8). Implementation carries one constant (proposal: **90 days**, from 2026 agent-tool churn). STALE renders when `verified_at` is older than that; you can change the number without amending the ruling.

**`verified_at` is not today’s date.** TOOL stamps are owed from a real last-check of the named version. Inventing a date to pass `make verify` is a fence violation (no fabricated numbers).

---

## Catalogue as it sits (what Phase 1 changes)

Ten published `_course.md` files. Schema in [`src/content.config.ts`](src/content.config.ts) and a **drifting** runtime twin in [`src/data/courses.ts`](src/data/courses.ts) (`status: live` exists only on the runtime side). Catalogue [`src/views/Courses.tsx`](src/views/Courses.tsx) filters by **level only**. Cards: [`src/components/courses/CourseSyllabusCard.tsx`](src/components/courses/CourseSyllabusCard.tsx). Lint required fields: [`scripts/content-lint/rules/schema.mjs`](scripts/content-lint/rules/schema.mjs). `make verify` already includes `lint-content` + `astro check`.

```mermaid
flowchart LR
  subgraph phase1 [Phase 1]
    Genre[genre frontmatter]
    Stamp[durability stamp]
    Filter[catalogue genre filter]
  end
  subgraph phase2 [Phase 2]
    Paths[path collection]
    PathPages["/study pages"]
  end
  subgraph phase3 [Phase 3]
    Map[cutaway school]
    Pos[checkpoint position]
  end
  phase1 --> phase2 --> phase3
```

---

## Phase 1 — taxonomy (no map)

**Zod: discriminated union on `genre`**, in both `content.config.ts` and `courses.ts` (close the `status` drift in the same pass).

| Genre | Required extras | Forbidden |
|---|---|---|
| `tool` | `tool:` (named product), `tool_version:`, `verified_at:` (ISO date) | — |
| `method` | — | `verified_at` (lint **fails**; it would confess a tool course) |
| `outcome` | `deliverable:` | — |
| `serial` | `running: true`, `term:` (e.g. Autumn 2026) | presenting as evergreen |

`make verify` fails a TOOL course with missing/unparseable `verified_at`. SERIAL already has `status: "live"` on ITAM; keep it, do not replace `running`.

**Initial assignment** (body-checked; written into each `_course.md`):

- **TOOL:** Agentic Coding with Cursor · LangGraph Agent Orchestration · NVIDIA NIM in Production
- **METHOD:** Why Agents Fail · Two Architectures · Tools, Memory and Multi-Agent Systems · Voice Agents, Not Chatbots
- **OUTCOME:** The 12-Week Transformation Tracker · Claude Code for Business (`deliverable:` from the longDescription’s leave-withs)
- **SERIAL:** ZEO ITAM Autumn 2026 (`running: true`, `term: "Autumn 2026"`)

**Durability stamp** on card + course hero (not a footer disclaimer):

- TOOL: checked against `{tool} {tool_version}` on `{verified_at}`; **STALE** badge if outside the window
- METHOD: teaches a discipline that outlives the examples (register copy, not slogan)
- OUTCOME: names the `deliverable:`
- SERIAL: term + live; never mixed into evergreen chrome without the date

**Catalogue:** genre chips as the **primary** filter (level can stay as a second row). Shareable `?genre=method`. Empty genre still lists every course.

**§4 vs the syllabus Lock icon:** [`CourseCurriculum.tsx`](src/views/course/CourseCurriculum.tsx) greys non-preview lessons and draws a lock unless `hasSubscribed`. That is “complete/subscribe to unlock,” banned by name. Phase 1 **ungates lesson reachability**: every lesson URL works; Kit/subscribe stays a CTA, not a door. `isPreview` may remain as a “start here” hint, not a gate. `prerequisites:` stay display-only strings; copy must not imply permission.

**rod-register:** replace the absolute D19 ban with RULING-017 A2 (full phrase on first mention; teaching surfaces cleared).

**Out of Phase 1:** path pages, map, rename of Claude Code for Business, certificate art, paid tiers.

---

## Phase 2 — courses of study (still no map)

New collection, e.g. [`content/study/*.md`](content/study/) (membership **only** here, never copied onto courses):

- `name`, `slug`, `capability` (“On completion you can X” — never a topic list)
- `courses:` ordered slugs (must exist)
- `duration:` honest total (sum of member `duration` strings, checked in lint — do not invent a round number)

Routes: **`/study/[slug]`** (page title uses the registrar phrase **course of study**). Member course heroes link “Also part of …”. Workshops “track” language is untouched.

**Draft paths for you to accept/reject** (shape tool → method → outcome where the catalogue actually supports it; gaps named, not filled with fake courses):

1. **Put an agent on a desk task** — capability: brief, bound, and check an agent on a task you already own. Members: Why Agents Fail (METHOD) → Claude Code for Business (OUTCOME). Honest gap: no Claude Code **TOOL** course (that title is the outcome). Two courses, not three.
2. **Review agentic edits like a teammate’s PR** — Agentic Coding with Cursor (TOOL) → Why Agents Fail (METHOD) → Transformation Tracker (OUTCOME). Cursor then a running tracker: tool → check → thing that runs.
3. **Agents that survive production** — LangGraph (TOOL) → Two Architectures (METHOD) → Tools, Memory and Multi-Agent (METHOD) → NVIDIA NIM (TOOL). No OUTCOME sibling that is “a running multi-agent system”; do not bolt the tracker on. Flag as method-heavy until an outcome exists.
4. **ITAM Autumn 2026** — SERIAL only, date in the name. Never folded into 1–3 without the term visible.

Voice Agents is a lone METHOD; **no path** until a TOOL/OUTCOME exists. Paths are curated YAML, never tag-generated.

Phase 2 does not open until Phase 1 is live.

---

## Phase 3 — cutaway poster (after Phase 2, and only with position)

**Wait for:** Phase 2 live **and** durable progress (already true for the ITAM pilot: auth + `checkpoint_attempts` + report card). A map with nothing to plot is decoration and stays off the critical path.

**What ships:** a 2D educational cross-section as **real nav** (not a widget beside `/courses`):

| Room | Occupants |
|---|---|
| Workshop / shop class | TOOL |
| Lecture hall | METHOD |
| Science fair | OUTCOME |
| In session | SERIAL |
| Library | articles |
| Notice board | weekly lesson / newsletter |

Empty rooms draw empty. Route line = dotted 1950s arrow. Student sticker moves when a **checkpoint has ever passed** ([`reportCard.ts`](src/lib/stores/reportCard.ts) ever-correct), never on scroll, lesson-open, or time-in-app. Signed-out: school visible, **no fake “you are here.”** Signed-in without checkpoints: same honesty.

**Banned:** XP, levels, worlds, streaks, unlocks, quests, numbered badges, coins, lives, greyed rooms, “complete X to unlock Y.” Vocabulary: course of study, report card, certificate / science-fair ribbon, course, lesson, checkpoint, student.

**Look:** cream, spot colour, ben-day, thick contours, die-cut keylines, Routed Gothic on room labels ([RULING-016](/Users/riverar/repos/rodriveracom/profrodai/org/projects/profrod-site/ruling/RULING-016-routed-gothic-approved-and-the-silent-probe.md)), orbits/starbursts as connective tissue ([visual identity](/Users/riverar/repos/rodriveracom/profrodai/org/brand/PROFROD-VISUAL-IDENTITY-v1.md)). Operator eyes are the verdict on room illustrations; this phase can ship a structurally correct map with placeholder rooms **only if** they read as unfinished apparatus, not as hidden content — prefer shipping rooms you have art for, empty otherwise.

**Progress model change (required for the sticker):** map position must read checkpoint pass, not `lesson_progress.completed_at`. Lesson completion can remain for resume; it must not move the student.

---

## What this plan does not do

Rename any course; design certificates or decide to issue them; set the STALE window as ruling-text (constant + your later number); invent `verified_at` dates; file ghost `RULING-201`; auto-generate paths; start Phase 3 before 1 and 2 are live.
