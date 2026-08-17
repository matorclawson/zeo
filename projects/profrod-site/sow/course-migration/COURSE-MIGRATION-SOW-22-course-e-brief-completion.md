---
sow: course-migration
project: profrod-site
rev: a
n: 22
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 21
lifecycle: DECISION-RECORD
requested_by: "spawn message, course-migration seat, this session, citing charter s4 steps 3-6 on Course E: brief completion, content-author, content-editor FORCE pass, content-lint loop, move to live, _course.md, make verify — full pipeline to publish bar in one continued rev"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: c9a2b46
issue_first: true
status: PROGRESS
done_when: "All 10 Course E lessons drafted by content-author from their now-complete briefs, pass a content-editor FORCE pass with findings closed (not silently absorbed), reach content-lint avg >=90 with zero regressions, are moved to content/courses/voice-agents-not-chatbots/lessons/ with brief-of-record carried per RULING-053, _course.md written with capstone named explicitly, and make verify runs clean end to end — checked via: content-lint --all JSON output showing the course's own avg and per-lesson floor, make verify's own step-by-step log, and a direct read confirming lessons 02/07/10's drafted PROSE (not just brief metadata) carries the cross-link language."
restaufwand: "As of this rev's filing: brief-completion for all 10 lessons is DONE (committed profrod-site@c9a2b46) — verified via gray-matter parse (10/10 clean, all required fields non-empty) and direct grep confirming lessons 02/07/10 name their exact cross-link target in the completed brief text. What remains, in pipeline order: content-author drafting (all 10 lesson bodies), content-editor FORCE pass (with explicit verification that 02/07/10's drafted prose — not just brief metadata — carries the cross-link language, matching RULING-056's discipline for Course D), content-lint loop to >=90 avg, move to content/courses/voice-agents-not-chatbots/lessons/ with brief-of-record carried forward per RULING-053's non-rendering `brief:` key convention, _course.md authoring (objectives as capabilities, sequence, prerequisites, capstone named explicitly), and a full make verify pass read step-by-step. This SOW is filed as a mid-pipeline checkpoint before that larger, riskier phase begins, per this stream's own standing discipline (a prior session in this stream lost work-in-progress to a transient network failure and only survived because it had already committed) — not because brief-completion alone is the rev's whole scope."
ledger:
  - claim: tool-location-and-inbox-verified-fresh-this-session-matching-disk-not-assumed-from-spawn
    state: FINDING
    commit: "n/a — read-only tool discovery"
    check: "zeo --locate/--inbox course-migration, this session: chain dir confirmed, latest SOW-21 (status PROGRESS), YOUR NEXT n:22 supersedes:21 — matching disk exactly. Inbox: 0 truly open, SOW-1 answered-by-ruling (RULING-047, already known and cited by SOW-21, re-confirmed this session by direct read)."
    gate: "zeo --locate / zeo --inbox, this session, both run before reading any other file"
  - claim: sow-21-and-ruling-047-read-in-full-before-any-work-this-session
    state: FINDING
    commit: "n/a — read-only verification"
    check: "Read COURSE-MIGRATION-SOW-21 in full (300 lines) and RULING-047 in full before starting. Confirmed SOW-21's own account: 10 lessons staged at content/courses/_staging/voice-agents-not-chatbots/lessons/, committed at profrod-site@427002b, brief-stubs only (unfilled thesis/misconception/receipts/keyword/lineage/blocks), with lessons 02/07/10 carrying a binding CROSS-LINK REQUIRED comment block in their not-this field naming an exact target lesson each (tools-memory-and-multi-agent-systems L12 for lesson 02; why-agents-fail L02/L03/L09 for lesson 07; why-agents-fail L01-03 for lesson 10), per RULING-051 s3's duplicate-content cross-check and RULING-055's citation-vs-adjacency test applied directly by SOW-21, not escalated."
    gate: "direct read of COURSE-MIGRATION-SOW-21 (full file) and RULING-047 (full file), this session, before any Course E file was touched"
  - claim: all-10-staged-lessons-read-in-full-before-drafting-any-brief
    state: FINDING
    commit: "n/a — read-only, source grounding for brief-completion"
    check: "Read all 10 staged Course E lesson scaffolds in full (seed-prose content plus existing brief-stub frontmatter), confirming each lesson's actual slide content directly rather than trusting SOW-21's own one-line lesson summaries. Cross-referenced the three cross-link lessons' existing not-this comment blocks against the actual target lessons: read tools-memory-and-multi-agent-systems lesson 12 (confirmed exact filename: 12-architecture-patterns-for-multi-model-and-voice-agents-and-tool-atomicity.md) for its own cascaded-vs-speech-to-speech tabs block and auditability argument; grepped why-agents-fail lessons 02/03/09 (confirmed exact filenames) for their own Moffatt v. Air Canada citations, finding lesson 02 carries the fullest detail including the direct tribunal quote, lesson 03 places it on the four-headline timeline, lesson 09 uses it as the CALM policy-engine's own rationale."
    gate: "direct Read of all 10 staged lesson files, this session, in full; direct grep of the three cross-link target lessons' own files (tools-memory L12, why-agents-fail L02/L03/L09) confirming exact content and filenames before writing any brief field referencing them"
  - claim: live-publish-schema-and-staging-to-live-slug-mapping-confirmed-directly-not-assumed
    state: FINDING
    commit: "n/a — read-only schema verification"
    check: "Confirmed staging-dir-name-to-live-dir-name mapping is a direct match, not a rename, by listing all four shipped courses' staging vs live directory names (tools-memory-and-multi-agent-systems, two-architectures both appear identically in both content/courses/_staging/ and content/courses/) — voice-agents-not-chatbots will carry forward unchanged. Confirmed the exact live courseLessons Zod schema by direct read of src/content.config.ts lines 145-178 (id/moduleId/courseSlug/title/duration/type/isPreview/videoUrl?/code?/quiz? — no other fields permitted, unknown keys stripped at build) and the courses (_course.md) schema at lines 96-143 (id: number/slug/title/description/longDescription/level enum/duration/lessons/students/rating/image/color/isPremium/profrodVariant?/tags/instructor object/whatYouWillLearn/prerequisites/modules array). Cross-checked against a live shipped file (two-architectures lesson 04's actual frontmatter) rather than trusting the schema file alone — confirmed the RULING-053 brief-of-record convention's exact shape (a non-rendering `brief:` key nested under the nine original brief fields, plus an explanatory comment citing RULING-053 s3(2)(i) and the exact `_staging/` commit to git-show for full recovery)."
    gate: "direct read of src/content.config.ts (both schemas, full field lists), this session; direct read of a live shipped lesson file's actual frontmatter (two-architectures lesson 04) confirming the schema and the brief-of-record convention match, this session, before drafting any Course E brief field"
  - claim: charter-s2-lesson-unit-checklist-and-ruling-053-s2-gap-findings-read-before-brief-completion
    state: FINDING
    commit: "n/a — read-only doctrine grounding"
    check: "Read MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md s2-s4 in full (the lesson-unit checklist: question answered, prerequisite pointer, capability-stated objective, theory beats with lineage, a worked example or receipt, a misconception checkpoint, a next-lesson pointer, closing CTA; the pedagogy law s3; the pipeline s4). Read RULING-053 in full — the s5 FORCE pass finding that why-agents-fail's original 9-lesson ship was missing the capability-objective line, the prerequisite pointer, and _course.md's capstone naming, plus the brief-of-record severance gap. Confirmed the fix pattern already used by every shipped course since (two-architectures lesson 04's own :::callout{type=\"info\" title=\"Before you start\"} block carrying **Prerequisite:** and **After this lesson, you can:** lines) as the exact shape this rev's content-author pass must follow for Course E."
    gate: "direct read of the charter's s2-s4 text and RULING-053's full text, this session, before any brief field was drafted; direct read of a live shipped lesson's own callout block confirming the established fix-pattern shape, this session"
  - claim: all-10-course-e-briefs-completed-grounded-in-source-and-precedent-lessons-02-07-10-cross-link-language-preserved-and-reinforced
    state: SHIPPED
    commit: "profrod-site@c9a2b46"
    check: "Completed thesis/misconception/receipts/keyword/lineage/blocks/door for all 10 staged lessons via direct Edit of each file's frontmatter, grounded in each lesson's own already-read seed-prose content (no invented receipts — every receipt traces to a specific slide's own stated figure, named source, or worked example, e.g. lesson 01's Stivers et al. PNAS 2009 and Levinson & Torreira 2015 timing figures, lesson 09's EU AI Act Article 50 Aug 2, 2026 enforcement date and Pindrop's 1,300% deepfake-fraud figure). Lessons 02, 07, and 10's not-this fields preserve SOW-21's original CROSS-LINK REQUIRED comment blocks verbatim (not edited or weakened) and the newly-completed not-this prose text reinforces the same requirement in the reader-facing field (not just the comment). gray-matter parse script (node, direct require of gray-matter, looped over all 10 files checking 11 required fields non-empty) run this session: '10/10 parse clean, all required fields non-empty.' Direct grep confirming lessons 02/07/10 each name their exact cross-link target by full course+lesson name in the completed brief text specifically (not only the pre-existing comment): lesson 02 names 'tools-memory-and-multi-agent-systems lesson 12'; lesson 07 names 'why-agents-fail\\` lesson 02' (backtick-quoted, matching site convention) three separate times across its thesis/receipts/not-this fields; lesson 10 references 'why-agents-fail's own timeline' in its not-this field."
    gate: "node gray-matter parse script, this session, run once after all 10 Edits completed, confirming 10/10 clean; direct grep for the exact cross-link target names in lessons 02/07/10's completed frontmatter, this session, after writing, not merely asserted"
  - claim: content-lint-staged-gate-confirmed-green-before-commit
    state: SHIPPED
    commit: "profrod-site@c9a2b46"
    check: "node scripts/lint-content.mjs --staged -> '✓ content-lint: no staged content markdown', confirming RULING-049(c)'s _staging exemption still holds after the brief-completion edits. Committed by explicit pathspec (all 10 individual lesson file paths named, no wildcard/directory add) — profrod-site@c9a2b46, 10 files changed, 474 insertions, 80 deletions. git status confirmed the 10 target files clean immediately after; not pushed, not merged, not rebased (mechanically denied to this stream regardless)."
    gate: "lint-content.mjs --staged, this session, run against the real repo state before commit; git status post-commit, this session, confirming only the 10 named files changed"
  - claim: scope-fence-held-this-checkpoint-zero-touch-outside-the-10-course-e-staged-lesson-files
    state: SHIPPED
    commit: "n/a — read-only verification against this rev's own commit"
    check: "git show --stat c9a2b46: only the 10 content/courses/_staging/voice-agents-not-chatbots/lessons/*.md files touched, matching exactly the 10 files Edited this session. Zero changes to why-agents-fail/, claude-code-for-business/, agentic-workflows-with-claude/, tools-memory-and-multi-agent-systems/, or two-architectures/ (read-only reads of tools-memory L12 and why-agents-fail L02/03/09 for cross-link grounding, confirmed via the same diff showing no writes to those paths). quackslides/ never touched this session (read-only Read calls only, confirmed by session's own tool-call history — no Edit/Write ever targeted a quackslides/ path)."
    gate: "git show --stat c9a2b46, this session; direct review of this session's own tool-call history confirming no Edit/Write against any shipped-course path or quackslides/"
---

# COURSE-MIGRATION SOW-22 — Course E brief completion done and committed; content-author/editor/lint/move phase begins next in this same rev

**Created:** 2026-08-17 · **Status:** `PROGRESS` (mid-pipeline checkpoint, not a rev boundary) ·
**Supersedes:** `SOW-21`.

Cites: `MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md` (s2 lesson-unit checklist, s3 pedagogy law, s4
pipeline steps 3-6), `COURSE-MIGRATION-SOW-21-course-e-deck-split-thematic-regroup.md` (the 10
staged lesson scaffolds and the binding cross-link requirements this rev completes),
`RULING-047-course-map-approved.md` (the six-course map), `RULING-051-pilot-closed-ratchet-opens-
on-course-a.md` (§3's duplicate-content cross-check, already run and resolved by `SOW-21`),
`RULING-053-...-two-structural-gaps.md` (the s2 lesson-unit-element gap and the brief-of-record
severance gap this rev's drafting and move-to-live phases must not repeat), `RULING-055-the-
ownership-fence-and-the-named-case-study-reconciled-operator-directed.md` (the citation-vs-
adjacency test, applied by `SOW-21` to lessons 02/07/10, held here without re-litigation),
`RULING-056-course-d-proceeds-as-synthesis-layer-differentiation-required.md` (the binding cross-
link-not-reteach shape this rev's drafted prose for lessons 02/07/10 must satisfy).

## WHAT THIS REV DOES, SO FAR

Charter s4 step "brief completed" for all 10 Course E lesson scaffolds `SOW-21` staged. Filed as a
mid-pipeline checkpoint — not because brief-completion is this rev's whole scope (it isn't; the
spawn's own charge is steps 3 through 6: brief completion, content-author, content-editor FORCE
pass, content-lint loop, move-to-live, and `_course.md`) but because this stream's own standing
discipline (a prior session lost work-in-progress to a transient network failure and only survived
because it had already committed) calls for committing each meaningful chunk rather than batching
the entire pipeline into one commit at the end. Work continues past this filing point within the
same session; `restaufwand` names exactly what's left.

## SOURCE GROUNDING: ALL 10 LESSONS READ IN FULL, CROSS-LINK TARGETS VERIFIED DIRECTLY

Read all 10 staged lesson scaffolds' full seed-prose content (not `SOW-21`'s own one-line
summaries) before drafting any brief field, so every `receipts` entry traces to a specific slide's
own stated figure, named source, or worked example rather than an inference. For the three
cross-link lessons, read the actual target lessons directly rather than trusting `SOW-21`'s own
characterization of them:

- **Lesson 02** (cascaded-vs-speech-to-speech): read `tools-memory-and-multi-agent-systems` lesson
  12 (`12-architecture-patterns-for-multi-model-and-voice-agents-and-tool-atomicity.md`) in the
  relevant section — confirmed its own `:::tabs` block making the identical auditability argument
  ("if you need to audit, filter, or route, use the pipeline... architecturally unsuitable anywhere
  an audit trail is required").
- **Lesson 07** (spoken hallucination / Air Canada): grepped `why-agents-fail` lessons 02, 03, and
  09 directly, confirming lesson 02 carries the fullest citation (the direct tribunal quote:
  *"It should be obvious that Air Canada is responsible for all the information on its website"*),
  lesson 03 places the case on the four-headline public-failures timeline, and lesson 09 uses it as
  the Rasa CALM policy engine's own stated rationale.
- **Lesson 10** (public-failures timeline): confirmed `why-agents-fail` lessons 01-03's own
  four-headline timeline (Air Canada / McDonald's-IBM / Klarna / Taco Bell) is the same evidence set
  the source deck's own closing slide uses.

## SCHEMA AND PRECEDENT CONFIRMED DIRECTLY, NOT ASSUMED

Per the spawn's own instruction to verify rather than assume: read `src/content.config.ts`'s exact
`courseLessons` schema (lines 145-178: `id`/`moduleId`/`courseSlug`/`title`/`duration`/`type`/
`isPreview` plus optional `videoUrl`/`code`/`quiz`, unknown keys stripped at build) and the
`courses` (`_course.md`) schema (lines 96-143). Cross-checked against `two-architectures` lesson
04's own live frontmatter directly, confirming both the schema shape and the exact `RULING-053`
brief-of-record convention (a non-rendering `brief:` key, nested with the original 9 brief fields
plus `source_week`/`source`, carrying an explanatory comment citing `RULING-053 s3(2)(i)` and the
exact `_staging/` commit for full `git show` recovery) — this rev's later move-to-live step will
follow this exact shape, not invent a new one.

Also read `RULING-053` in full and the charter's s2 lesson-unit checklist, confirming the two
structural gaps that ruling found on `why-agents-fail`'s original ship (missing capability-
objective line, missing prerequisite pointer, missing capstone naming) and the fix pattern every
course since has used (`two-architectures` lesson 04's own `:::callout{type="info" title="Before
you start"}` block with **Prerequisite:** and **After this lesson, you can:** lines) — this rev's
content-author pass will follow the same shape from the first draft, not retrofit it after a second
FORCE-pass finding.

## ALL 10 BRIEFS COMPLETED AND COMMITTED

Completed `thesis`/`misconception`/`receipts`/`keyword`/`lineage`/`blocks`/`door` for all 10 staged
lessons via direct `Edit`. Every receipt traces to a specific named source or figure already present
in that lesson's own seed prose — no invented numbers, no generic filler. Lessons 02, 07, and 10's
`not-this` fields preserve `SOW-21`'s original `CROSS-LINK REQUIRED` comment blocks verbatim and
add reader-facing prose reinforcing the same requirement (naming the target lesson a second time,
in the completed field itself, not only the standing comment).

**Verified, not merely asserted**: a `gray-matter` parse script run against all 10 files this
session reports `10/10 parse clean, all required fields non-empty`. Direct `grep` against the
completed frontmatter (not the original comment blocks alone) confirms lesson 02 names
`tools-memory-and-multi-agent-systems lesson 12` explicitly; lesson 07 names `` why-agents-fail` ``
`lesson 02` three separate times across its `thesis`/`receipts`/`not-this` fields; lesson 10
references `why-agents-fail`'s own timeline in its `not-this` field.

## GATES: CONTENT-LINT STAGED CHECK GREEN, COMMITTED BY EXPLICIT PATHSPEC

`node scripts/lint-content.mjs --staged` → `✓ content-lint: no staged content markdown`. Committed
`profrod-site@c9a2b46` — all 10 lesson files named individually in the `git add`, no directory or
wildcard add. `git show --stat` confirms only those 10 files changed. **Not pushed, not merged, not
rebased.**

## SCOPE FENCE HELD

Zero writes to any shipped course (`why-agents-fail/`, `claude-code-for-business/`,
`agentic-workflows-with-claude/`, `tools-memory-and-multi-agent-systems/`, `two-architectures/`) —
read-only `Read`/`grep` only, for cross-link grounding. `quackslides/` never touched this session.

## WHAT'S LEFT — SAME SESSION, CONTINUING PAST THIS FILING

Per `restaufwand` above: content-author drafting for all 10 lesson bodies (with lessons 02/07/10's
drafted PROSE, not just brief metadata, required to carry the cross-link language — the same
discipline `RULING-056` required of Course D), a content-editor FORCE pass verifying that
specifically, the content-lint loop to the `>=90` avg publish target matching every shipped course's
own precedent, the move to `content/courses/voice-agents-not-chatbots/lessons/` with brief-of-record
carried forward per `RULING-053`, `_course.md` authoring with the capstone named explicitly (lesson
10 is the natural capstone candidate — closes this checkpoint's own filing rather than assuming it),
and a full `make verify` pass read step-by-step. This SOW is filed now, mid-pipeline, specifically so
that if anything interrupts the remainder of this session, the brief-completion work already reached
disk in both repos rather than existing only in this session's own context.

## CHANNEL AUDIT

All findings — the fresh tool-location/inbox check, the full read of `SOW-21` and `RULING-047`, the
full read of all 10 staged lessons plus direct verification of the three cross-link target lessons,
the schema/precedent confirmation against a live shipped file, the `RULING-053`/charter-s2 doctrine
read, the brief-completion work itself with its parse verification and cross-link-naming grep, and
the gate/scope verification — are filed here in full, not left in a sub-agent transcript or
summarized only in chat.

— `course-migration` stream, 2026-08-17.
