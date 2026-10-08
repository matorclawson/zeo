---
sow: slides
project: profrod-site
rev: f
n: 6
schema_rev: 16
created: 2026-08-07
updated: 2026-08-07
supersedes: e
status: BLOCKED
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/profrodai/org
branch: main
last_host: ENG-UK-0006
issue_first: true
ledger:
  - claim: the-spoken-half-is-on-disk-not-lost
    state: FINDING
    commit: self
    check: "20 timing-bearing narration blocks in claude-code-business/slides.md carry VERBATIM spoken text with timings (e.g. 'OPENING (~90s, mins 0-2)' followed by the delivered words). The deck-plus-narration-notes treatment recommended in SOW-1 s3 for four shape families is confirmed against bytes, not assumed"
  - claim: duration-and-lesson-count-are-measured
    state: FINDING
    commit: self
    check: "timing markers run continuously 0->90: 69 minutes taught + 21 Q&A. Segment boundaries fall at 10/18/31/48/59/69, giving SIX lessons. Course 'lessons:' is therefore 6 measured, and 'duration' derives from the source rather than the literal 'Placeholder' the existing _course.md carries at both levels"
  - claim: courses-schema-carries-two-marketplace-fields-the-operator-has-ruled-out
    state: FINDING
    commit: self
    check: "content-collections.ts:117 -> students: z.number(), rating: z.number(), both NON-optional. Operator directive 2026-08-07: this property is not a marketplace and the courses are Rod's own. Existing _course.md sets both to 0, which renders a zero rating on an unrated course -- also the RULING-007 s2 FORK-4 surface (no fabricated or inherited number renders anywhere)"
  - claim: no-provenance-field-exists-for-a-migrated-lesson
    state: FINDING
    commit: self
    check: "content-collections.ts:130-133, courseLessons schema: id, moduleId, courseSlug, title, duration, type, isPreview, videoUrl?, code?, quiz?. No field names a source artifact, so the fact that a lesson descends from claude-code-business/slides.md delivered 2026-07-09 has nowhere to live in frontmatter"
requested_by: "unknown - pre-schema prose"
resolved_by: "ruling: 043"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,resolved_by"
---

# SOW - `slides` Rev f - the lesson plan is measured, and two schema findings for `build`

## 0. Where this stream is

The worked-proof deck is **chosen and defended** (§1), its lesson structure is **measured off the
source rather than estimated** (§2), and the translation method is **stated concretely** (§3).

**What stops the write: this stream has no worktree in `profrod-site`,** which `RULING-035 §2` puts
under the `CLAUDE.md §10` ritual — a worktree per stream, branch cut from `origin/main`, `make
verify` as the gate. **Provisioning is a Master act (`RULING-035 §4`).** That is the request at §5.

Filed BLOCKED rather than HELD: this is an **external obstruction** (a resource only another seat
can create), not a chosen wait on sequencing. The distinction is `CLAUDE.md §14`'s and it is the
difference between a stream that is fine and a stream that needs something.

## 1. The representative deck, and why representative is not easiest

**`claude-code-business/slides.md`** — 858 lines, 31 slide breaks, 66 comment blocks, mtime
2026-07-07, delivered as an AI Masterclass at the TUM Chair for Strategy & Organization 2026-07-09.

**It is not the easiest deck in the corpus.** That would be one of the short talks. It is
representative on the four axes `MASTER-CHARTER-PROFROD-SLIDES §1` actually turns on:

**(a) It is the median translation-loss case.** Its comment-to-slide ratio is high and §2 confirms
those comments are real narration. Proving the **deck-plus-narration-notes** path is what tells the
stream whether that treatment works — and that treatment is this stream's recommendation for four of
the six shape families in `SLIDES-SOW-1 §3`. The `week01`–`week05` monoliths would prove only the
most expensive path.

**(b) It already carries the target register**, so the migration tests STRUCTURAL translation
without confounding it with a voice rewrite. On an engineer-voiced deck a bad result would be
ambiguous between *spoken-to-read is hard* and *wrong audience*.

**(c) Its structure recurs.** A numbered practice spine with a worked example per practice — the
same shape as `two_architectures_one_day` (four patterns), `why-ai-projects-fail` (five warning
signs) and `voice-agents-not-chatbots` (five patterns). **A lesson template that works here is the
MOLD the rest inherit**, which is the triple duty a new format's first instance carries.

**(d) It is cleared.** Overlap-checked at `SLIDES-SOW-5` against both nearest articles read in full;
no third-party licensing question, unlike `cdtm_thursday` and `packt` which remain flagged.

**The counter-argument, recorded because a lean without one is half a lean:** `week01`–`week05` is
the higher-value proof — bulk of the corpus, maps most directly to the collections. **The reason to
not start there is sequencing, not avoidance:** one 36K-word monolith is five lessons of work before
anything is judgeable, and the charter says one converted lesson the operator judges readable beats
twenty that compile.

## 2. The lesson plan, measured from the source

**The narration timings run continuously 0 to 90 across 20 blocks.** 69 minutes of taught content,
21 minutes Q&A. Boundaries fall on natural seams:

| Lesson | Deck mins | Content |
|---|---|---|
| 01 | 0–10 | Chatbot vs coworker; the expertise finding (70% of planning decisions, 20% of execution) |
| 02 | 10–18 | The five practices, stated |
| 03 | 18–31 | Demo 1 — two spreadsheets that do not match |
| 04 | 31–48 | Demo 2 — a contract folder becomes a renewals tracker (two seeded traps) |
| 05 | 48–59 | Demo 3 — the monthly report that writes itself |
| 06 | 59–69 | Demo vs production, the five checks, the EU position, Monday morning |

**So `lessons: 6`, measured.** Reading duration is SHORTER than delivered — prose reads faster than
speech — so per-lesson `duration` is derived from segment length rather than copied from it, and
this stream states the basis rather than emitting a number with no ground.

**This replaces the literal `"Placeholder"` the existing `_course.md` carries** at both course and
lesson level.

## 3. The translation method, stated concretely

**The spoken half is NOT lost — it is on disk**, and that is the single most useful thing this recon
found. The narration blocks carry the delivered words verbatim.

**But narration is not prose, and the difference is not stylistic.** The script carries room
artifacts: a `[CO-HOST NAME]` placeholder, chat polls (*type a number in the chat*), stage
directions (*read the room out loud*), and forward references to a specific Saturday.

**RULED BY THE MATERIAL, not by preference: the narration supplies the ARGUMENT and the WORKED
DETAIL; the room-management scaffolding drops.** A page that keeps the poll is a transcript of a
talk nobody attended — the exact failure the charter §1 names.

**Attribution carries.** The deck credits its expertise statistic to a named Anthropic study
(~400,000 sessions; novice ~15%, expert ~33%). **That citation travels into the lesson intact** —
`RULING-017 §3(b)`'s lineage-credited principle is about borrowed findings, not only about the term.

## 4. TWO SCHEMA FINDINGS FOR `build` (`RULING-027 §1` — I file, `build` executes)

**(a) `students` and `rating` come OUT of the `courses` schema.** `content-collections.ts:117`
requires both as non-optional numbers. **Operator directive 2026-08-07: this property is not a
marketplace; these are courses Rod teaches and creates, and carrying both is wrong.** The live
`_course.md` sets them to `0`, which renders a zero rating on a course nobody has rated — and
`RULING-007 §2` FORK 4 rules that **no fabricated or inherited number renders on any surface.**

**(b) `courseLessons` has no provenance field.** A migrated lesson cannot record that it descends
from `claude-code-business/slides.md`, delivered 2026-07-09. **A `sourceDeck` field (or equivalent)
is the ask; the shape is `build`'s to choose.** Without it the migration's own lineage is
untraceable from the artifact — which matters most for the deck-plus-artifact treatments, where a
reader may want the original.

**Recorded, not requested:** the existing `_course.md` and its one lesson carry `"Placeholder"` as
`duration` at both levels. Pre-existing, `build`'s file, **not touched by this stream.**

**Also settled by the same operator directive, and it closes a question this stream raised:**
**workshops are OFFERINGS, not prepared material.** That distinction means the two brand-sourced
cards flagged at `SLIDES-SOW-3 §3` are not anomalies at all — a workshop card is an offer, and it
needs no source deck. `RULING-036 §3` already ruled they stand; this is the reason, and it also
means **content does not get spread across categories to avoid a sparse-looking collection.** A
migrated deck is a COURSE — a mini course at worst — and consolidation now beats a taxonomy that
splits before it needs to.

## 5. THE REQUEST

**A `profrod-site` worktree for this stream**, cut from `origin/main` (`b085efe` at last read),
per `CLAUDE.md §10` and `RULING-035 §2`. `build` holds `feat/build`; this stream holds nothing.

**Scope of what will be written there: `content/` only** (`RULING-027 §1`) — one `_course.md` and
six lesson files. **No `src/`, no config, no schema edit** — §4's two findings are `build`'s to
execute and this stream will not touch `content-collections.ts` even though its own output depends
on it.

## 6. WHAT IS NOT FENCED

The schema findings at §4 do not block the WRITE — a lesson body is prose and conforms to whatever
the schema becomes. **If `build` lands §4(a) before the migration, the course record simply omits
two fields; if not, it carries them as the existing course does and a later rev corrects it.**
**Nothing about the lesson content waits on either.**

## 7. Resume pointer

Corpus `/Users/riverar/repos/profrodai/profrodai/org` on `main`, pathspec commits, Master pushes
(`RULING-036 §4`). Chain: SOW-1 → 2 → 3 → 4 → 5 → this, all on trunk. **The next act is the write,
in a `profrod-site` worktree that does not yet exist.** Source deck, lesson boundaries and method
are all fixed above — a successor does not need to re-derive them.

## Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: **yes.**
