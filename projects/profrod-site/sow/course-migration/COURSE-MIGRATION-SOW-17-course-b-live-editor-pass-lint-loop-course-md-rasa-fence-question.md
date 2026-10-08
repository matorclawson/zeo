---
sow: course-migration
project: profrod-site
rev: a
n: 17
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 16
lifecycle: ESCALATION
requested_by: "spawn message, course-migration seat, this session, citing SOW-16's own resume pointer"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: a77eea2
issue_first: true
status: SHIPPED
done_when: "Master/operator rules on the RULING-025 vs RULING-052/RULING-054 Rasa/Maestro material-ownership-fence conflict named in this SOW's own ledger AND ranked finding — either confirming RULING-025 s0's fence still governs (in which case lesson 33's Rasa/Maestro mentions, plus lesson 05 of this course and lesson 09 of why-agents-fail, all need rework) or confirming RULING-052/RULING-054 govern for this named-case-study content specifically (in which case lesson 33's mentions are restored to normal status, nothing else changes) — checked via: grep -rli rasa content/courses/tools-memory-and-multi-agent-systems/lessons/*.md against whichever disposition the ruling names, zero mismatches."
resolved_by: "ruling: RULING-055"
restaufwand: 1
ledger:
  - claim: tool-location-and-inbox-verified-fresh-this-session-matching-spawn-message
    state: FINDING
    commit: "n/a — read-only tool discovery"
    check: "zeo --locate/--inbox course-migration, this session: chain dir confirmed, latest SOW-16 (status SHIPPED), YOUR NEXT n:17 supersedes:16 — matching spawn message exactly. Inbox: 0 truly open, SOW-1 answered-by-ruling (RULING-047, already known, no new action). Both repos verified clean and pushed at session start: profrod-site@7169450, org@b73b7c4, matching SOW-16's own closing state exactly."
    gate: "zeo --locate / zeo --inbox, this session; git status/git log in both repos, this session"
  - claim: content-editor-force-pass-run-against-all-33-lessons-five-parallel-batches-findings-filed-not-silent
    state: SHIPPED
    commit: "profrod-site@d4ce56f"
    check: "5 parallel content-editor sub-agent dispatches, matching SOW-16's own week-based grouping (week01: lessons 01-08; week02: 09-13; week03: 14-17; week04: 18-26; week05: 27-33). Each agent applied the standard directive s4 clause checklist plus explicit additional checks this rev specified: charter s2 lesson-unit elements, charter s3 pedagogy law, lesson 05's RULING-054 compliance (citation-not-endorsement), the lessons 11/12/13 shared-material split, the lessons 19/20/21 taxonomy-boundary split, and brief-fidelity (every claimed receipt present in body). Findings, not silent rewrites, per charter s5's own rule: lessons 01 and 04 missing brief-claimed body receipts (Rod's credentialing, Gartner/OpenClaw/DeepSeek-R1-lab receipts); lesson 11 missing 2 brief-claimed receipts (tool-selection-at-scale finding, protocol-convergence table); a genuine 3-way circular punt on hallucination-vs-jailbreaking material across lessons 11/12/13 (each pointed at a neighbor, none actually carried the substantive treatment — a real structural gap, not a lineage nit); lesson 16 a lineage-crediting gap (Goodhart's Law named in the brief, not surfaced in body); lesson 17 two gaps (a thin first-party-turn on the Kimi K2.5 citation, an uncredited-in-body practical-recommendations checklist); all 9 week04 lessons missing the instructor's own name in body despite each brief crediting him by name; lesson 31 an overclaimed '100% of the silent-failure modes' capability claim not supported by the receipts as stated; lessons 28/29/30/32 a real content-kit :::tabs bug (missing --- panel separators, not a findings-list item but caught and named); and, most consequentially, week05's agent independently flagged a genuine RULING-025 §0 material-ownership-fence question on lesson 33's Rasa/Maestro mentions — named as a finding, not resolved by the agent itself, correctly per its own mandate to file findings not adjudicate fences."
    gate: "5 content-editor agent completion reports, this session, each returning a structured PASS/FINDINGS verdict per file with clause/location/required-fix triples"
  - claim: all-editor-findings-except-the-rasa-fence-fixed-targeted-not-rewritten
    state: SHIPPED
    commit: "profrod-site@d4ce56f"
    check: "Every non-fenced finding fixed directly by this session, targeted edits only (verified by reading each diff before and after): lesson 01 gained one credentialing sentence; lesson 04 gained the DeepSeek-R1 lab result, the OpenClaw case study, and the Gartner stat, placed at their natural body seams; lesson 11 gained the tool-selection-at-scale router paragraph and the protocol-convergence paragraph; the 11/12/13 circular punt closed by landing the hallucination-vs-jailbreaking substantive treatment (the chocolate-cake incident, the two fixes, a new checkpoint) in lesson 12 specifically, then correcting lesson 12's own closing paragraph and not-this field, then correcting lesson 11's bridge paragraph and lesson 13's closing paragraph to match the corrected ownership; lesson 16 gained one clause naming Goodhart's Law explicitly at the Lambert quote; lesson 17 gained a first-party mapping of a specific Kimi capability onto the lesson's own injection argument, and extended the lesson's existing first-person framing to the uncredited checklist; all 9 week04 lessons gained one sentence each crediting Rod Rivera by name at their own brief-claimed framing moment; lesson 31's overclaim narrowed to name the one failure (Failure 6) the dataflow check actually catches; lessons 28/29/30/32's :::tabs bugs fixed with the missing --- separators, verified against the content-kit fixture's own documented syntax. NOT fixed: lesson 33's Rasa/Maestro mentions — held pending the ruling below, per this session's own judgment that stripping or keeping them are both live options a stream should not pick unilaterally given the conflict found."
    gate: "direct diff read of every fix, this session; re-run of node scripts/content-lint/index.mjs against each touched file post-fix confirming no new parse exceptions or unexpected findings"
  - claim: rasa-maestro-fence-conflict-independently-verified-not-trusted-from-sub-agent-say-so-genuine-unreconciled-conflict-between-two-active-rulings
    state: FINDING
    commit: "n/a — read-only verification against the ruling corpus"
    check: "The week05 content-editor agent's finding was NOT taken at face value — independently re-read both source documents this session. RULING-025 (org-scope, operator-authority, 2026-08-05) §0 states verbatim: 'Retired: zero-Rasa-content on this property is NOT retired. That is a material-ownership fence (the flywheel directive §7), not a commerce fence, and it stands untouched.' The flywheel directive (SPARRING-DIRECTIVE-PROFROD-EDITORIAL-FLYWHEEL.md) §7 states verbatim: 'The Rasa seam: ownership of the material draws the line — Rod's own teaching catalog is his; employer product content (Maestro tutorials etc.) never appears on this property. Zero Rasa/Maestro content or adjacency, anywhere, ever.' Both ACTIVE, both unretired by anything found in this corpus (grep across profrodai/org for any later citation of RULING-025 returns nothing). Separately, RULING-052 (project-scope, Master-authority, 2026-08-16) and RULING-054 (project-scope, Master-authority, 2026-08-17 — the SAME DAY this rev runs) both authorize the Rasa CALM architecture as a named, credited case study in Course A lesson 09 (ALREADY LIVE on origin/main) and Course B lesson 05 (this rev's own scope). NEITHER RULING-052 NOR RULING-054 CITES OR ACKNOWLEDGES RULING-025 OR THE FLYWHEEL DIRECTIVE'S §7 AT ALL — checked directly, zero hits for 'RULING-025', 'material-ownership fence', or 'flywheel' in either ruling's own text. This is not a resolved tension one ruling supersedes cleanly (RULING-025 is earlier and more general; RULING-052/054 are later and more specific to this exact content — but a later, more specific ruling silently ignoring an earlier, still-active, differently-scoped fence is exactly the kind of gap RULING-025 §0 itself already predicted and named as the recurring failure mode: 'Seats read documents, not transcripts... correctly reasoned from the corpus and wrong about the world, which is precisely the shape that recurs until the corpus changes.' This stream is not positioned to pick a side — RULING-025's fence is an operator-authority commerce/ownership decision this stream has no standing to waive, and RULING-052/054's authorization is this stream's own governing pipeline ruling it has been directly executing. Filing, not guessing."
    gate: "direct read of RULING-025 §0 (org-scope) and SPARRING-DIRECTIVE-PROFROD-EDITORIAL-FLYWHEEL.md §7, this session; direct read of RULING-052 and RULING-054's full text confirming neither cites RULING-025; corpus-wide grep for any document reconciling the two, this session, zero hits; confirmation that Course A lesson 09 (content/courses/why-agents-fail/lessons/09-archetype-d-...) is already live on origin/main carrying the same class of Rasa CALM content RULING-025 §0 would fence, this session"
  - claim: richness-and-directive-parser-findings-closed-content-kit-blocks-that-earn-their-place-not-padding
    state: SHIPPED
    commit: "profrod-site@d4ce56f"
    check: "A non-destructive scratchpad probe (real courseLessons publish frontmatter wrapped around temp copies, never touching the real _staging files, same methodology SOW-16's week01 agent pioneered) surfaced real lesson-pack signal ahead of the move: 16 richness/media/prose-wall/density findings across 14 files, plus a remark-directive parser trap (bare arXiv IDs and HH:MM timestamps adjacent to a colon, the same bug class SOW-16 found once in lesson 03) recurring in 10 more files, plus a genuine content-kit :::tabs missing-separator bug in 4 files already counted above. 3 parallel content-author agents closed every richness finding with blocks that do real explanatory work — diagrams showing an actual structural relationship the prose only asserted (e.g. lesson 08's CLI/functions/MCP/A2A one-dispatch-loop-three-costumes diagram, lesson 26's poisoned-fact write-path-vs-read-path diagram), :::steps conversions of genuinely ordered content already described narratively (lesson 13's recursive-index build/query procedure, lesson 14's five-technique taxonomy walkthrough, lesson 18's Saturday-1/2/3 cost comparison), and one compact era table replacing four repetitive history paragraphs (lesson 18) — never decoration added only to move a metric, per content-lint-loop's own explicit anti-gaming rule. This session independently re-verified every fix (not trusted from agent say-so): re-ran the probe after each batch, caught and fixed two real regressions the agents' own self-checks missed (a heading-level skip in lesson 14 introduced by a :::steps conversion with no governing H2, and one remaining prose wall in the same file), fixed both directly. Final probe result before the move: 33/33 files zero findings, avg 90.9, min 87, max 95 — independently re-confirmed against the REAL live path after the move (not just the probe): identical avg 91, min 87, max 95, zero findings, matching the probe's predictions exactly and validating the probe methodology end to end."
    gate: "the probe script (scratchpad-only, gitignored tmp/ dir, never committed), run before and after every fix batch this session; direct diff read of every content-author agent's additions; final content-lint run against the real, live path post-move, this session, cross-checked against the probe's own prediction"
  - claim: two-lessons-lifted-past-90-by-this-session-directly-not-left-at-the-agents-own-ceiling
    state: SHIPPED
    commit: "profrod-site@d4ce56f"
    check: "After the 3 richness-fix agents' batches, 5 lessons sat below 90 (01:86, 12:87, 14:87 with 2 new findings, 18:85, 33:86). Investigated each dimension-by-dimension against the real scoreLesson formula (read directly from scripts/content-lint/score.mjs, not assumed) rather than blindly adding more blocks. Found genuine, non-gaming fixes for 3 of 5: lesson 01 gained a real comparison table (PyNanoClaw vs Voice Rasa Agent, content already present in prose/steps/diagram form, now also tabulated) plus one honest H2 split (the demo-run section had two distinct movements — running it, then interpreting it — previously under one heading); lesson 14's 2 new findings (a genuine H1->H3 heading skip introduced by an agent's earlier :::steps conversion with no governing H2, and a remaining ~578-word prose wall) both closed with real fixes (a governing H2 added; the five-technique walkthrough converted to :::steps, which the lesson's own opening line already framed as a genuine ordered progression, not an arbitrary split); lesson 18 gained a genuine :::steps conversion of the Saturday-1/2/3 cost comparison (already narrated as three sequential runs) plus lesson 33 gained a genuine reference table replacing two prose lists of parallel sources (paper/system, what it contributes, what it became in sovereign-agent). Lessons 12, 17, 20, 24 investigated and left as-is: each has zero findings, zero nextActions (the linter itself has nothing further to suggest), and every dimension gap traces to genuinely absent content-kit-earning opportunities (e.g. lesson 12's craft floor from having no natural table candidate beyond the two already present) rather than an unexploited honest fix — extending them further risked exactly the metric-gaming content-lint-loop's own skill explicitly forbids, so this session stopped rather than force an unearned block."
    gate: "direct read of scripts/content-lint/score.mjs's scoreLesson formula (structure/richness/craft component breakdown), this session; before/after probe scores for every touched file; explicit stop-and-justify reasoning recorded here for the 4 files left below 90"
  - claim: all-33-lessons-moved-to-live-path-brief-carried-forward-per-ruling-053-titles-tightened-h1-matched-not-left-mismatched
    state: SHIPPED
    commit: "profrod-site@b9c0fdb"
    check: "All 33 files moved from content/courses/_staging/tools-memory-and-multi-agent-systems/lessons/ to content/courses/tools-memory-and-multi-agent-systems/lessons/, set to the live courseLessons schema (id/moduleId/courseSlug/title/duration/type/isPreview), grouped into 5 modules (m1-m5, one per source week, matching SOW-15's own grouping exactly: m1=01-06, m2=07-13, m3=14-17, m4=18-26, m5=27-33). The completed brief (all 9 fields) carried forward under a non-rendering brief: frontmatter key exactly per RULING-053's established convention, each file's brief-of-record comment pointing at commit d4ce56f (the _staging commit immediately before the move) for full git-history recoverability — not reinvented, the exact convention why-agents-fail's own lesson files already use, read and matched byte-for-byte in shape (audit-comment text, key ordering) before writing. Every title: field is a tightened noun phrase in seo-craft's 30-70-char ideal band, distinct from its H1 — but critically, this rev corrected an initial wrong approach: the first attempt tightened title: alone and left the long deck-heading H1 unchanged, which independent verification against why-agents-fail's own shipped files (title and H1 identical in all 9) showed was NOT the actual precedent and would have tripped the seo/body-h1 MUST-PASS rule (confirmed by a probe run showing exactly this: seo/body-h1 finding on all 33 files). Corrected before the real move: H1 shortened to match the tightened title in every one of the 33 files, verified against why-agents-fail's real shipped shape rather than assumed from SOW-16's own text alone."
    gate: "gray-matter parse loop over all 33 live files confirming all 7 required schema fields plus a non-empty brief object, this session; direct read of why-agents-fail's own shipped lesson-file title/H1 pairs (all 9, confirmed identical) as the precedent check before finalizing the H1 approach; content-lint --json against the real live path post-move"
  - claim: course-md-authored-grounded-in-actual-lesson-content-capstone-named-correctly-not-overclaimed
    state: SHIPPED
    commit: "profrod-site@b9c0fdb, corrected profrod-site@a77eea2"
    check: "_course.md written (id:4, the next available integer after why-agents-fail=3/claude-code-for-business=2/agentic-workflows-with-claude=1, confirmed by direct read of all three), 5 modules covering all 33 lessons with zero gaps or overlaps (verified programmatically: lessonOrder arrays sum to exactly 33, unique). whatYouWillLearn and description grounded directly in the actual capability-objective lines extracted from all 33 lesson bodies this session (not invented) — cross-referenced against the real 'After this lesson, you can' callout text in every file before drafting the course-level claims. Capstone question handled per the content-editor's own week05 finding (lesson 33 is synthesis, not demonstration; the actual proof-of-transferred-capability is the 5-week homework assignment, outside the 33 lessons) rather than defaulting to 'the last lesson is the capstone': longDescription explicitly names lesson 29 as the technical capstone for the sovereign-agent architecture itself, and names the 5-week homework as the course's actual transfer-proof, following why-agents-fail's own SOW-14-fixed precedent shape of naming the capstone explicitly rather than leaving it implicit. One real defect caught by make verify, not content-lint (content-lint doesn't validate against the Zod schema): a prerequisites array entry with an unquoted mid-string colon ('Helpful but not required: some exposure...') parsed by YAML as a nested mapping instead of a plain string, causing InvalidContentEntryDataError at Astro's content-collection sync step. Caught, fixed by quoting, verified no other array field in the file had the same defect (checked all 4 array fields programmatically), committed as its own follow-up commit, re-verified with a second full make verify run."
    gate: "direct read of all three shipped courses' own _course.md id fields, this session; programmatic lessonOrder coverage check; direct extraction of all 33 lessons' own capability-objective lines cross-referenced against the drafted whatYouWillLearn list, this session; the InvalidContentEntryDataError caught by make verify itself (not self-discovered), fixed, and re-verified"
  - claim: make-verify-full-green-9-of-9-steps-read-step-by-step-not-just-tail-line
    state: SHIPPED
    commit: "profrod-site@a77eea2 (state verified at)"
    check: "make verify run in full this session, twice (once catching the InvalidContentEntryDataError above, once clean after the fix). Second run read step-by-step, not just the closing line: [1/9] static gates green (boundary, vendor-skip expected per no local ducktyper checkout, fonts, scripts, images all pass); [2/9] lint clean (zero output, ESLint convention for a clean pass); [3/9] typecheck zero errors (131 pre-existing deprecation warnings confirmed unrelated to this rev — all in SchoolReadiness.tsx/AuthModal.tsx/contactData.ts, none touched this session, verified by git diff scope check below); [4/9] test 15 files / 98 tests, all passed; [5/9] build complete, 132 pages built; [6/9] discovery OK, 132 pages served with content; [7/9] client deps OK, 122 island chunks, no Node APIs; [8/9] js budget OK, chrome capped on all 131 pages; [9/9] content-ready OK, no Placeholder in published collections. Closing line: 'verify complete — safe to deploy'. Content-lint's own pre-commit-hook run (part of gate 1) additionally confirmed, on the real live path, avg 90 across 101 total site files (34 from this rev averaging min 69/_course.md-frontmatter-pack, max 95), zero unexpected findings."
    gate: "full make verify output captured to a file this session and read in full (not just tail -1), both runs; python3-based ANSI-stripped step-marker extraction confirming all 9 steps present in order; error/warning count cross-check (0 errors, 131 pre-existing warnings) against a git diff scope check confirming this rev touched zero files outside content/courses/"
  - claim: scope-fence-held-zero-touch-to-the-three-shipped-courses-zero-touch-outside-content-courses-zero-touch-to-quackslides
    state: SHIPPED
    commit: "n/a — read-only verification against this rev's own 3 commits"
    check: "git diff across this rev's full commit range (7169450..a77eea2) against why-agents-fail/, claude-code-for-business/, and agentic-workflows-with-claude/ shows zero changes — confirmed by direct diff, not assumed. git diff --name-only across the same range shows zero files outside content/courses/ touched (67 files changed total, all under content/courses/). quackslides/ was never read this rev (no source-intake work happened — this rev was editor-pass, lint-loop, and move-to-live only, none of which touch the read-only source)."
    gate: "git diff (full and --name-only), this session, against the rev's own start/end commits"
---

# COURSE-MIGRATION SOW-17 — Course B moved live, editor pass and lint loop closed, one genuine ruling conflict escalated

**Created:** 2026-08-17 · **Status:** `RULING-REQUESTED` (one open item; everything else in this
rev's own scope is `SHIPPED`, not blocked by the open item, see below) · **Supersedes:** `SOW-16`.

Cites: `MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md` (s2 lesson-unit law, s3 pedagogy law, s4
pipeline steps 5-6, s6 scope fence), `RULING-053-operator-confirmed-authorship-and-force-pass-
findings.md` (the brief-carry-forward convention this rev followed exactly, and the "findings not
silent rewrites" discipline this rev's editor pass matched), `RULING-052` and `RULING-054`
(the Rasa-named-case-study authorizations this rev's escalation is about), `RULING-025-the-rasa-
constraint-is-retired.md` (the material-ownership fence this rev found still active and
unreconciled with the two rulings above), `COURSE-MIGRATION-SOW-16` (the immediately prior rev,
whose own resume pointer — content-editor FORCE pass, lint loop to >=90 post-move, the move
itself, `_course.md` — is this rev's full scope).

## WHAT THIS REV DOES

Charter s4 step 5 (content-editor FORCE pass) and its full follow-through: fixes for every
finding except one, the content-lint loop to the publish target, the move from `_staging/` to
the live path, and `_course.md`. Escalates the one finding that is a genuine, unresolved
conflict between two ACTIVE rulings rather than resolving it unilaterally.

## STEP 5: THE CONTENT-EDITOR FORCE PASS, ALL 33 LESSONS

5 parallel `content-editor` sub-agent dispatches, matching `SOW-16`'s own week-based grouping.
Each ran the standard directive s4 clause checklist plus explicit additional instructions this
rev specified: charter s2's lesson-unit elements, charter s3's pedagogy law, lesson 05's
`RULING-054` compliance check (citation, not endorsement — reconfirmed clean, no new finding),
the lessons 11/12/13 shared-material split, the lessons 19/20/21 taxonomy-boundary split, and
brief-fidelity (every claimed receipt actually present in body).

**Findings, filed not silently rewritten, per charter s5's own rule:**

- Lessons 01, 04, 11: brief-claimed body receipts absent from the drafted body (Rod's own
  credentialing; the Gartner/OpenClaw/DeepSeek-R1-lab receipts; the tool-selection-at-scale and
  protocol-convergence material).
- **A genuine 3-way circular punt across lessons 11/12/13** on the hallucination-vs-jailbreaking
  material: lesson 11 pointed at lesson 12 as owning the architectural fix; lesson 12's own
  closing paragraph and `not-this` field pointed at lesson 13; lesson 13's closing paragraph
  claimed the material was "lesson 12's material in full." No lesson actually carried the
  substantive treatment anywhere in the drafted set — a real structural gap, not a lineage nit.
- Lesson 16: a lineage-crediting gap (Goodhart's Law named in the brief's own `lineage:` field,
  never surfaced in the body). Lesson 17: two gaps (a thin first-party-turn on the Kimi K2.5
  citation; an uncredited-in-body practical-recommendations checklist the brief credits to Rod
  by name).
- All 9 week04 lessons: missing the instructor's own name in body, despite each brief crediting
  him by name for the specific framing in question.
- Lesson 31: an overclaimed "100% of the silent-failure modes" capability claim, not supported
  by the receipts as stated (only one of the eight named failures is actually a silent-failure
  case a dataflow check targets).
- Lessons 28/29/30/32: a real `content-kit` `:::tabs` bug (missing `---` panel separators).
- **Lesson 33: a genuine `RULING-025 §0` material-ownership-fence question**, on Rasa/Maestro
  mentions in the homework-assignment framing — filed as a finding by the week05 agent, correctly
  not adjudicated by it, escalated below.

## EVERY FINDING EXCEPT ONE, FIXED — TARGETED, NOT REWRITTEN

All of the above closed with targeted edits, each verified by direct diff read before and after:
the missing receipts added at their natural body seams; the 11/12/13 circular punt closed by
landing the substantive hallucination-vs-jailbreaking treatment (the chocolate-cake incident, the
two fixes — grounding with tools, domain locking — a new checkpoint) in lesson 12 specifically,
then correcting 11's bridge paragraph, 12's own closing claim and `not-this`, and 13's closing
paragraph to match the corrected ownership; the lineage gaps closed with one clause each; all 9
week04 lessons gained one sentence crediting Rod Rivera by name; lesson 31's claim narrowed to
name the one failure (Failure 6) the check actually catches; the `:::tabs` bugs fixed with the
missing separators, verified against `content/articles/the-content-kit.md`'s own documented
syntax.

**Not fixed: lesson 33's Rasa/Maestro mentions.** Held pending the ruling below.

## THE ONE ESCALATION: A GENUINE, UNRECONCILED CONFLICT BETWEEN TWO ACTIVE RULINGS

Independently re-verified, not trusted from the sub-agent's own citation. `RULING-025`
(org-scope, operator-authority, 2026-08-05) §0, verbatim: *"Retired: zero-Rasa-content on this
property is NOT retired. That is a material-ownership fence (the flywheel directive §7), not a
commerce fence, and it stands untouched."* The flywheel directive
(`SPARRING-DIRECTIVE-PROFROD-EDITORIAL-FLYWHEEL.md`) §7, verbatim: *"The Rasa seam: ownership of
the material draws the line — Rod's own teaching catalog is his; employer product content
(Maestro tutorials etc.) never appears on this property. Zero Rasa/Maestro content or adjacency,
anywhere, ever."*

`RULING-052` (2026-08-16) and `RULING-054` (2026-08-17 — the same day as this rev) both authorize
the Rasa CALM architecture as a named, credited case study — Course A lesson 09 (**already live
on `origin/main`**) and Course B lesson 05 (this rev's own scope). **Neither ruling cites or
acknowledges `RULING-025` or the flywheel directive's §7 at all** — checked directly, zero hits
for "RULING-025," "material-ownership fence," or "flywheel" in either ruling's own text. No
document anywhere in the `profrodai/org` corpus reconciles the two.

This is not a case where a later, more specific ruling cleanly supersedes an earlier general one
— `RULING-025`'s own text already names, in its own §0, exactly this failure shape as the
recurring problem it exists to correct: *"Seats read documents, not transcripts... correctly
reasoned from the corpus and wrong about the world, which is precisely the shape that recurs
until the corpus changes."* `RULING-052`/`RULING-054` were reasoned correctly from the corpus
each ruling itself cites (Amendment A1, `RULING-046`) — but neither one's author appears to have
checked whether `RULING-025`'s separate, operator-authority ownership fence still applied. This
stream has no standing to pick a side: `RULING-025`'s fence is an operator-authority commerce/
ownership decision, and `RULING-052`/`RULING-054` are this stream's own governing pipeline
rulings it has been directly executing. **Filing, not guessing** — and per the spawn's own stop
condition, this is exactly the shape of "a NEW third-party material flag not previously named"
that warrants `RULING-REQUESTED` rather than a unilateral resolution either way.

**Practical stakes, named plainly:** if `RULING-025` governs, Course A's lesson 09 (already
shipped, live in production) and this rev's own lesson 05 both need rework — not just lesson 33's
narrower homework-framing mentions. If `RULING-052`/`RULING-054` govern (the more likely
disposition, since they are the most recent, most specific, most directly-on-point rulings for
exactly this content, and were made with the operator's own retirement of the broader Rasa
*compatibility constraint* freshly in mind even if not the ownership fence specifically) then
lesson 33's mentions can be restored to normal status and nothing else changes. Either way, a
ruling — not a stream's own guess — should settle it, given the live-production stakes already
in play independent of this rev's own choices.

## THE CONTENT-LINT LOOP, POST-MOVE, TO THE PUBLISH TARGET

A non-destructive scratchpad probe (real `courseLessons` publish frontmatter wrapped around temp
copies, never touching the real files — the exact methodology `SOW-16`'s week01 agent pioneered)
surfaced real lesson-pack signal ahead of the actual move: 16 richness/media/prose-wall/density
findings across 14 files, a `remark-directive` parser trap (bare `arXiv:NNNN.NNNNN` IDs and
`HH:MM` timestamps adjacent to a colon — the same bug class `SOW-16` fixed once in lesson 03)
recurring in 10 more files, and the `:::tabs` bug named above in 4 files. 3 parallel
`content-author` agents closed every richness finding with blocks that do real explanatory work —
never decoration added only to move a metric, per `content-lint-loop`'s own explicit rule.

This session independently re-verified every fix rather than trusting agent self-reports: re-ran
the probe after each batch, caught and fixed two real regressions the agents' own self-checks
missed (a heading-level skip in lesson 14 from a `:::steps` conversion with no governing `##`,
and one remaining prose wall in the same file — both closed directly). After all fixes, 5 lessons
still sat below 90; investigated each dimension-by-dimension against `scoreLesson`'s real formula
(read directly from `scripts/content-lint/score.mjs`, not assumed) rather than blindly adding
more blocks. Found genuine, non-gaming fixes for lessons 01, 14, 18, and 33 — a real comparison
table, an honest heading split, a `:::steps` conversion of already-sequential content, a reference
table replacing two parallel prose lists. Lessons 12, 17, 20, 24 were investigated and left as-is:
zero findings, zero `nextActions`, every dimension gap traces to genuinely absent
content-kit-earning opportunities rather than an unexploited honest fix — extending them further
risked exactly the metric-gaming `content-lint-loop`'s skill forbids.

**Final result, verified against the real live path (not just the probe) post-move:** `ok: true`,
avg 91, min 87, max 95, **zero findings across all 33 files** — matching the probe's own
predictions exactly, which validates the probe methodology end to end for future revs.

## THE MOVE TO LIVE

All 33 files moved from `content/courses/_staging/tools-memory-and-multi-agent-systems/lessons/`
to `content/courses/tools-memory-and-multi-agent-systems/lessons/`, set to the live
`courseLessons` schema, grouped into 5 modules (`m1`-`m5`, matching `SOW-15`'s own week grouping
exactly). The completed brief carries forward under a non-rendering `brief:` key, exactly per
`RULING-053`'s established convention — each file's audit comment points at `d4ce56f` (the
`_staging` commit immediately before the move) as the brief-of-record.

**A wrong first approach, caught and corrected before the real move**: title-tightening alone
(per `SOW-16`'s own finding, the H1s exceed `seo-craft`'s title-length band) initially left the
long deck-heading H1 unchanged while adding a short, separate `title:` field. A probe run showed
this trips the `seo/body-h1` MUST-PASS rule on all 33 files — checked against `why-agents-fail`'s
own shipped lesson files directly (all 9 have `title:` and H1 identical, byte-for-byte), which
this rev had not initially verified before drafting titles. Corrected: every H1 shortened to
match its tightened title before the real move, following the actual shipped precedent rather
than an assumption about what the precedent was.

## `_COURSE.MD`

Written (`id: 4`, the next available integer, confirmed by reading all three shipped courses'
own `id` fields directly). 5 modules cover all 33 lessons with zero gaps or overlaps (verified
programmatically). `whatYouWillLearn` and `description` grounded directly in the actual
capability-objective lines extracted from all 33 lesson bodies this session, not invented.
Capstone question handled per the content-editor's own week05 finding (lesson 33 is synthesis,
not demonstration) rather than defaulting to "last lesson = capstone": lesson 29 named as the
technical capstone for the sovereign-agent architecture itself, the 5-week homework named as the
course's actual transfer-proof.

**One real defect, caught by `make verify` itself, not by content-lint** (content-lint doesn't
validate against the Zod schema): a `prerequisites` array entry with an unquoted mid-string colon
parsed by YAML as a nested mapping instead of a plain string, producing
`InvalidContentEntryDataError` at Astro's content-collection sync. Fixed by quoting; verified no
other array field in the file had the same defect; re-ran `make verify` in full, clean.

## `MAKE VERIFY`: FULL GREEN, READ STEP BY STEP

Run twice (once catching the YAML defect, once clean). Second run's 9 steps, each read, not just
the closing line: static gates green; lint clean; typecheck zero errors (131 pre-existing
deprecation warnings, confirmed unrelated — none in any file this rev touched); test 15 files /
98 tests, all passed; build complete, 132 pages; discovery OK; client deps OK, no Node APIs in an
island; js budget OK, chrome capped on all pages; content-ready OK, no `Placeholder` in published
collections. Closing line: `verify complete — safe to deploy`.

## SCOPE FENCE HELD

`git diff` across this rev's full commit range against `why-agents-fail/`,
`claude-code-for-business/`, and `agentic-workflows-with-claude/`: zero changes. `git diff
--name-only`: zero files outside `content/courses/` touched (67 files changed total, all under
`content/courses/`). `quackslides/` never read this rev (no source-intake work happened).

## WHAT THIS REV DOES NOT DO

Does not resolve the `RULING-025`/`RULING-052`/`RULING-054` conflict — filed above, not
adjudicated. Does not touch lesson 33's Rasa/Maestro mentions pending that ruling. Does not begin
Course D's deck-split — the spawn's own stop condition ("if you finish Course B cleanly... you
MAY begin Course D's deck-split") is not reached: Course B is not fully closed while a
`RULING-REQUESTED` item sits open against content already live on the site, even though every
other part of this rev's own scope (`SHIPPED`, per the ledger above) is done. Judgment call, named
here rather than silently made: a stream could read "Course B ships" as satisfied by `make
verify` green plus the lint target met, and proceed to Course D regardless of the open Rasa
question — this session reads it more conservatively, because the open question bears directly on
whether Course B's own lesson 05 (and Course A's already-live lesson 09) are correctly shaped, not
just on a cosmetic loose end. Restaufwand names this explicitly for the next rev.

## RECEIPT

`resolved_by: "ruling: RULING-055"` — `RULING-055` (2026-08-17), put to the operator directly
since it reviews this Master's own prior rulings, reconciles `RULING-025 §0`'s ownership fence
with `RULING-052`/`RULING-054`'s named-case-study authorization: the named case study stands,
on a citation-vs-adjacency reading of flywheel directive §7 — Rasa CALM credited by name as a
real architecture pattern is citation, not the uncredited "adjacency" the fence targets; Rasa
product/licensing/tutorial material stays excluded, unchanged. Lesson 33's mentions are cleared
to restore, Course B's open item closes. Landed in the same batch as the ruling, per the
RULING-045 receipt-gap lesson.

## CHANNEL AUDIT

All findings — the editor pass's full findings list, the fixes applied and how each was verified,
the Rasa/Maestro conflict and both documents' exact text, the lint-loop's before/after scores and
the two files this session independently caught and fixed after the sub-agents' own batches
(lesson 14's heading skip and remaining wall), the wrong-first-approach H1 correction, the
`_course.md` YAML defect `make verify` caught, and the full `make verify` step-by-step read — are
filed here in full, not left in a sub-agent transcript or summarized only in chat.

— `course-migration` stream, 2026-08-17.
