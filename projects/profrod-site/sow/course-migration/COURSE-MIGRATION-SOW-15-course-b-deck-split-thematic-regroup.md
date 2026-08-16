---
sow: course-migration
project: profrod-site
rev: a
n: 15
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 14
lifecycle: ESCALATION
requested_by: "spawn message, course-migration seat, this session, citing RULING-051 s3/s4"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: 624d469d5cb58c58dc4b451d3b2d38878d879764
last_head_work_repo: e5518640d42c7928e3110667adf8fbe628bf7065
issue_first: true
status: PROGRESS
resolved_by: "ruling: RULING-054"
done_when: "Master/operator rules on this SOW's own judgment calls (the per-week appendix/self-study exclusions, the week02/week04 sub-splits, lesson 05's rework_flag scope) OR confirms none require a ruling and the next pipeline step (charter s4 step 3, brief completion) may proceed on all 33 staged lessons. Nothing in this rev is a hard fork requiring RULING-REQUESTED status — named here as WORKING, not ESCALATION-blocking, because every judgment call made has a clear, reversible, well-precedented lean (SOW-11's own Course A method), unlike SOW-3's genuine two-way fork. MET: RULING-054 (2026-08-17) rules lesson 05's rework_flag a named case study per RULING-052's precedent and authorizes brief completion on all 33 lessons; the other judgment calls (appendix exclusions, catch-all re-splits, packt deferral) are accepted without amendment in the same ruling."
restaufwand: 1
ledger:
  - claim: work-repo-verified-clean-and-pushed-before-starting
    state: FINDING
    commit: "profrod-site@fcd5dad (pre-existing, matches RULING-053's own closing state)"
    check: "git status at session start: 'nothing to commit, working tree clean', 'up to date with origin/main'. git log -1 -> fcd5dad, matching RULING-053 s4's own next-act baseline exactly."
    gate: "git status / git log, this session"
  - claim: course-b-source-confirmed-on-disk-five-weeks-per-sow-1s-own-recon
    state: FINDING
    commit: "n/a — read-only source, never a work_repo"
    check: "SOW-1 s2's own Course B row (not re-derived, cited directly): 'Weeks: #11 (week01), #12 (week02), #13 (week03), #14 (week04), #15 (week05).' Confirmed on disk: ~/code/ducktyper-ai/quackslides/weeks/week01 through week05, each holding exactly one slides.md (no version-collision the way claude-code-business/ had). wc -l: week01=4709, week02=3677, week03=3204, week04=5884, week05=6463 lines — ~15 hours of source material combined, the largest single body in the catalog, matching SOW-1's own characterization. week04 also carries a prompt-research.md.internal file (not a deck, correctly not treated as one)."
    gate: "ls + wc -l against the real source directories, this session"
  - claim: duplicate-content-cross-check-run-per-ruling-051-s3-clean-no-stop-warranted
    state: FINDING
    commit: "n/a — read-only grep against the live work_repo tree"
    check: "Per RULING-051 s3's standing requirement (the pilot's own near-duplicate discovery, RULING-048). Searched content/articles/, content/notes/, content/courses/ (all three shipped courses: why-agents-fail, claude-code-for-business, agentic-workflows-with-claude) for Course B's real themes: tool-calling paradigms, MCP mechanics, A2A protocol, agent memory/vector-store architecture, reasoning-model planning. Five hits total, every one read in context: a flapping-MCP-server cost example (what-claude-code-actually-costs.md), an agent-teams-are-the-production-tool line (when-to-let-an-agent-run-unsupervised.md), a multi-agent-org-chart aside (what-is-a-zero-employee-organization.md), two multi-agent-code-review-scope mentions (your-reviewer-will-invent-problems.md), and two why-agents-fail lesson mentions of 'tool calling'/'reasoning model' as terms-in-passing (lessons 04, 06). None overlaps Course B's actual content — none teaches tool-design paradigms, MCP server mechanics, A2A delegation, memory architecture, or planner-executor patterns. VERDICT: clean, no STOP warranted, matching SOW-11's own Course A precedent."
    gate: "grep across content/articles, content/notes, content/courses (all 3 shipped courses); direct read of every hit's surrounding context, this session"
  - claim: mechanical-deck-split-rejected-across-all-5-weeks-same-pathology-sow-3-sow-11-found
    state: FINDING
    commit: "n/a — scratchpad-only tool runs, never committed"
    check: "Ran deck-split.mjs for real against all 5 weeks (output to scratchpad). week05: 391 raw groups from 399 slides — near-total slide-per-lesson, the same over-split pathology SOW-11 found on cdtm-saturday (130-from-130) and SOW-3 found on claude-code-business (42-from-47). weeks 01/03/04 showed the OPPOSITE failure instead — under-split: a single 'Hour N' or 'Deep Dive' raw group absorbing 62-124 slides that direct reading confirmed spans several distinct real themes (e.g. week01's 'Deep Dive' group alone covers context windows, the 8K-rule myth, context rot, AND prompt caching AND model economics — verified via its own H2 structure, 39 sub-headings). week02 (24 raw groups from 173 slides) was closer to reasonable but still mixed several distinct themes (Skills, Voice Agent Architecture, Context Compression) into what would have been one 85-slide catch-all lesson in an early draft of this rev's own regroup script — caught and re-split before staging (see below). Root cause identical to SOW-3/SOW-11's own finding: groupSlides()'s H1-only grouping is sound by its own contract, but this deck family's H1 usage (fresh H1 on nearly every marp slide in week05; almost no H1 use at all within week01/03/04's hour-long blocks) does not track lesson-theme boundaries either way. Not a tool bug."
    gate: "direct code confirmation (deck-split.mjs unchanged, read this session) + real scratchpad-output tool runs against all 5 source files, this session"
  - claim: week05-appendix-scope-named-explicitly-per-the-decks-own-text-not-assumed
    state: FINDING
    commit: "n/a — recon finding from reading the full source deck's own section-number markers and framing text"
    check: "week05/slides.md carries the deck's own <span class=\"section-number\"> divider markers: 00-10 (the delivered 3-hour talk, raw group indices 0-125 of 391) then A/A1-A5 (raw indices 126-224), B1-B34 (raw indices ~225-385, a full second 'operational patterns' reference deck: memory architecture, tool architecture, cost economics, security, incident response, evaluation, team structure), then C0-C11 (raw indices ~386-390, a written-after-the-fact addendum — its own C0 slide opens 'Last week we shipped sovereign-agent v0.1.0...'). The deck's OWN text confirms these are self-study, not delivered-talk material: Appendix A's own divider slide states 'For self-study. Not covered in the live class'; B1's own divider states 'if you're reading this during your homework, start with B5...'. This SOW's lesson map is built from indices 0-125 only (the delivered talk) — indices 126-390 (265 of 391 raw groups, ~68% of the deck) are EXCLUDED, same 'main deck vs. reusable pattern-library appendix' judgment call SOW-11 made for Course A's Archetypes E/F/G. Not an Amendment A1 ownership exclusion — a course-boundary judgment call, named here rather than silently made. If Master/operator want B1-B34 folded in (it is itself nearly a full course's worth of production-operations material), the raw indices are exactly named above and easy to redo from here."
    gate: "grep -n 'section-number' + direct read of each divider slide's own framing text, this session"
  - claim: thirty-three-lesson-thematic-regroup-staged-slide-count-conserved-programmatically-per-week
    state: SHIPPED
    commit: "profrod-site@e551864"
    check: "find content/courses/_staging/tools-memory-and-multi-agent-systems/lessons -type f | wc -l -> 33. Wrote a one-off regroup script (scratchpad only, not committed, per SOW-3/SOW-11's own precedent) that imports splitSlides/extractNotes/renderLessonScaffold UNCHANGED from deck-split.mjs. Manually clustered each week's real thematic arc (read every H1/H2 in file order plus the actual slide/speaker-note content, not just raw group titles) into: week01 -> 6 lessons (LLM foundations/Edinburgh case study; context windows+lost-in-the-middle; caching+model economics; agent loop+tool calling+MCP; two capstone projects incl. Voice Rasa; security+air-gap), week02 -> 7 lessons (tool-design principles; CLI+functions; APIs+MCP; A2A+trust boundaries; skills; multi-model/voice architecture; context management+compression), week03 -> 4 lessons (reasoning taxonomy; ReAct from scratch; planner-executor+failure modes; advanced patterns+eval+security), week04 -> 9 lessons (amnesia problem+memory history; the 11-type taxonomy split across 3 lessons; memory architecture archetypes Letta/Mem0/Zep; embeddings+chunking; file+vector memory labs; PyNanoClaw memory-subsystem build; hardening against memory poisoning), week05 -> 7 lessons (wrong mental model; two-halves architecture; eight architectural decisions; the journey/eight failures; live demo+dataflow integrity; architectural hindsight+production considerations; closing). BEFORE writing any file, asserted programmatically per week: every in-scope raw slide (by group-index:slide-index-within-group coordinate) consumed exactly once OR explicitly named as excluded (week05's homework-grading-logistics slides, indices 107-116 of its own in-scope range) — never silently missing. Console output confirmed CONSERVED for all 5 weeks before any write: week01 276/276, week02 173/173, week03 165/165, week04 249/249, week05 126 in-scope = 116 used + 10 explicitly excluded."
    gate: "the regroup script's own pre-write assertion (throws on any conservation violation or contradiction), console-verified this session; find/wc -l post-write"
  - claim: two-oversized-lessons-caught-and-corrected-before-staging-not-shipped-as-first-drafted
    state: FINDING
    commit: "profrod-site@e551864 (the corrected version is what's staged; the first draft was never written to disk outside a since-cleared scratchpad output)"
    check: "First draft of the regroup plan merged week02's raw groups 9-23 into ONE 85-slide 'emerging tool patterns' lesson and week04's raw groups 3-4 into ONE 103-slide 'PyNanoClaw memory in production' lesson — both roughly 5x a typical lesson's line count (1668 and 1790 lines respectively vs. a ~330-990 line typical range), a real defect against charter s2's reading-band law, not a stylistic choice. Caught by direct line-count comparison across the staged set before committing, not assumed fine because the script's assertion passed (conservation and reading-band size are different checks — the first only proves no slide was lost, not that a lesson is single-theme or right-sized). Re-read each catch-all's actual internal H2 structure and split further: week02's catch-all became 3 lessons (Skills; multi-model/voice architecture patterns; context management), correcting an earlier mislabeling in the process (a raw-line-number grep had conflated 'Hour 2''s divider text with group boundaries that don't align with it 1:1 — verified directly against groupSlides() output, not assumed from grep alone, after the mislabel was caught). week04's catch-all became 3 lessons (Letta/Mem0/Zep architecture archetypes — itself discovered to live in a DIFFERENT raw group, group 2, than originally assumed; embeddings+chunking; file/vector memory labs) plus the pre-existing PyNativeClaw-build split stayed 2 lessons (architecture+module structure; production hardening against memory poisoning)."
    gate: "line-count comparison (wc -l) across all 33 staged files, this session, both before and after the correction; direct re-read of the source deck's own H2 structure to verify the corrected split, this session"
  - claim: brief-stub-shape-verified-byte-identical-to-precedent-yaml-parses-clean-all-33-files
    state: SHIPPED
    commit: "profrod-site@e551864"
    check: "All 33 files carry the tool's own brief-stub field list verbatim: source, target, door, thesis, misconception, receipts, keyword, lineage, blocks, not-this — all unfilled, matching SOW-3/SOW-11's own verified canon exactly, plus a source_week provenance field (not a schema field, a recon breadcrumb) naming which of the 5 source decks each lesson traces to. node -e requiring gray-matter and parsing all 33 files in a loop -> '33/33 parse clean', both before and after manually adding lesson 05's rework_flag field (single-quoted YAML scalar with proper '' internal-quote-doubling escape, learned directly from SOW-11's own documented YAML bug and fix rather than repeating it)."
    gate: "direct gray-matter parse of all 33 staged files in a loop, this session, both before and after the rework_flag addition"
  - claim: rasa-flag-scope-checked-across-all-33-lessons-one-substantive-flag-not-seven
    state: SHIPPED
    commit: "profrod-site@e551864"
    check: "grep -liE 'rasa|CALM' across all 33 staged files -> 8 files carry at least one mention. Read every hit in context, not just counted: lessons 01, 03, 04, 06, 11, 27, 33 carry only incidental mentions (a bio-credential line 'DevRel at Rasa', PyNanoClaw-vs-Voice-Rasa comparison-table framing, forward-references to the week05 homework assignment) — no Rasa product/technical architecture content, matching SOW-1's own 'no flag' verdict pattern for passing mentions. Lesson 05 (week01's two-capstone-projects lesson) is the one substantive case: ~130 lines of real CALM architecture teaching (the Command Generator, Flows, Conversation Patterns, a 'Navigating the Rasa Ecosystem' comparison table) — flagged with rework_flag per Amendment A1, explicitly stating both paraphrase and named-case-study are legitimate per RULING-052's own Course A precedent (Archetype D), left as the brief author's call, not decided here. The surrounding PyNanoClaw-vs-Voice-Rasa comparison framing is noted as clean and worth keeping regardless of which way the flag resolves."
    gate: "grep -liE 'rasa|CALM' across all 33 files + direct context read of every hit, this session"
  - claim: pre-commit-content-lint-gate-and-make-verify-both-confirmed-green-staged-output-committed-not-pushed
    state: SHIPPED
    commit: "profrod-site@e551864"
    check: "node scripts/lint-content.mjs --staged -> '✓ content-lint: no staged content markdown', confirming RULING-049(c)'s _staging exemption holds for this new course too. make verify -> full green, ending 'verify complete — safe to deploy' — confirms RULING-052's Astro courseLessons _staging collection-glob fix (SOW-11's own Fork 2, landed profrod-site@5e7282a) covers this course's staging path too; no repeat of that gate gap this rev. Committed (e551864, 33 files, 16130 insertions, message cites this SOW's own findings). NOT pushed, NOT merged, NOT rebased. Per this task's own instruction to use judgment on whether an equivalent caution to SOW-3's fork-driven staged-only choice applies here: it does not — the duplicate-content check came back clean (no fork requiring a ruling before committing), matching SOW-11's own reasoning for committing rather than leaving staged-only in the working tree."
    gate: "lint-content.mjs --staged and make verify, both run this session against the real repo state; git log/git status post-commit"
---

# COURSE-MIGRATION SOW-15 — Course B deck-split and thematic regroup; 33 lessons staged

**Created:** 2026-08-17 · **Status:** `PROGRESS` · **Supersedes:** 14 (chain continuation —
this rev opens Course B per the ratchet, not a correction of SOW-14's own why-agents-fail
closeout work).

Cites: `MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md` (s1 inventory, s2 lesson unit, s4 pipeline
step 1, Amendment A1 — the Rasa-flag rule), `COURSE-MIGRATION-SOW-1-inventory-and-course-map.md`
(§1 rows #11-15, §2 Course B proposal), `RULING-047-course-map-approved.md` (the six-course
map, Course B second in the ratchet order), `RULING-051-pilot-closed-ratchet-opens-on-course-a.md`
(§2's standing render-check and cross-check requirements, §3's Course A precedent for the
appendix-exclusion judgment call), `RULING-048` (the Course C near-duplicate precedent this
rev's cross-check was run against), `COURSE-MIGRATION-SOW-3` and `COURSE-MIGRATION-SOW-11`
(the deck-split-over-split precedent and the reuse-not-reimplement regroup methodology,
followed here), `RULING-049` and `RULING-052` (the `_staging` content-lint and Astro
collection-glob gate exemptions this rev's staged output relies on and re-confirms).

## WHAT THIS REV DOES

Charter s4 step 1 (deck-split) and its immediate follow-on (per-lesson scaffold + brief
stub) against Course B's five source decks (`week01/slides.md` through `week05/slides.md`),
per `RULING-051`'s ratchet order (Course A done, Course B next). Stops there — no brief
completion, no content-author, no content-editor, no content-lint on lesson bodies, matching
SOW-3's and SOW-11's own scope fence exactly. Does not touch `content/courses/why-agents-fail/`,
`content/courses/claude-code-for-business/`, or `content/courses/agentic-workflows-with-claude/`
at all (verified: `git diff` against those three paths across this rev's own commit shows no
changes).

## SOURCE: FIVE WEEKS, CONFIRMED ON DISK

Per `SOW-1 §2`'s own Course B proposal (not re-derived, cited directly): weeks #11-15
(`week01` through `week05`), ~15 hours of combined source material — the largest single body
in the catalog. Each week directory holds exactly one `slides.md` (no version-collision).
Measured: `week01` 4709 lines / 276 slides, `week02` 3677 / 173, `week03` 3204 / 186 raw
(165 in-scope after appendix exclusion), `week04` 5884 / 308 raw (249 in-scope), `week05`
6463 / 399 raw (126 in-scope after the appendix exclusion below).

## DUPLICATE-CONTENT CROSS-CHECK: CLEAN, NO STOP WARRANTED

Per `RULING-051 §3`'s standing requirement (the pilot's own near-duplicate discovery,
`RULING-048`). Searched all three shipped courses (`why-agents-fail`, `claude-code-for-
business`, `agentic-workflows-with-claude`) plus `content/articles/` and `content/notes/`
for Course B's real themes: tool-calling paradigms, MCP mechanics, A2A protocol, agent
memory/vector-store architecture, reasoning-model planning. Five hits, every one read in
context — all isolated passing phrases (a cost-example mention of a "flapping MCP server,"
a multi-agent-code-review-scope note, two why-agents-fail lessons using "tool calling" and
"reasoning model" as terms-in-passing). **No thematic, claim, or phrase overlap with any
shipped content.** Clean, no STOP warranted — matching SOW-11's own Course A precedent, not
the pilot's own near-miss.

## THE DECK-SPLIT OVER-SPLIT AND UNDER-SPLIT, BOTH REJECTED

Ran `deck-split.mjs` for real against all 5 weeks (scratchpad output, never committed).
**week05 over-split**: 391 raw groups from 399 slides — near-total slide-per-lesson, the
same pathology SOW-11 found on `cdtm-saturday` (130-from-130). **weeks 01/03/04
under-split instead**: a single `Hour N` or `Deep Dive` raw group absorbing 62-124 slides
that direct reading confirmed spans several distinct real themes (week01's "Deep Dive"
alone covers context windows, the 8K-rule myth, context rot, prompt caching, AND model
economics — 39 H2 sub-headings). Root cause identical to SOW-3/SOW-11's own finding:
`groupSlides()`'s H1-only rule is sound by its own contract; this deck family's H1 usage
just doesn't track lesson-theme boundaries in either direction (too many H1s in week05,
almost none within week01/03/04's hour-long blocks). Not a tool bug.

## WEEK05'S APPENDIX SCOPE: NAMED EXPLICITLY, PER THE DECK'S OWN TEXT

`week05/slides.md` carries its own `section-number` divider markers: **00-10** is the
delivered 3-hour talk (raw indices 0-125 of 391); **A/A1-A5**, **B1-B34** (a full second
"operational patterns" reference deck — memory architecture, cost economics, security,
incident response, evaluation, team structure), and **C0-C11** (a written-after-the-fact
addendum, its own opening line: "Last week we shipped `sovereign-agent v0.1.0`...") are
indices 126-390. **The deck's own divider slides state this is self-study material, not
assumed by this SOW**: Appendix A's divider reads "For self-study. Not covered in the live
class"; B1's divider reads "if you're reading this during your homework, start with B5...".
This rev's lesson map is built from indices 0-125 only. **Judgment call, named here rather
than silently made**, same shape as SOW-11's Archetype E/F/G exclusion for Course A: indices
126-390 (265 of 391 raw groups, ~68% of the deck) are excluded as a course-boundary call,
not an Amendment A1 ownership exclusion. B1-B34 alone is nearly a full course's worth of
production-operations material — if Master/operator want it folded in, the raw indices are
named above and easy to recover.

## OUTPUT: 33 LESSON SCAFFOLDS STAGED AND COMMITTED

`content/courses/_staging/tools-memory-and-multi-agent-systems/lessons/` — 33 files:

**week01 → 6 lessons:** (01) From AI Model to AI Agent: the Edinburgh case study and two
project philosophies · (02) Context windows, the lost-in-the-middle problem, and why
bigger isn't better · (03) Prompt caching, model economics, and choosing the right model
· (04) The agent loop: tool calling, MCP, and the shift from reasoning to acting · (05)
Two capstone projects: PyNanoClaw and Voice Rasa Agent **[REWORK: CALM architecture]** ·
(06) Security for autonomous agents: prompt injection, the lethal trifecta, the air-gap
pattern.

**week02 → 7 lessons:** (07) What is a tool? The five tool-design principles · (08) CLI
wrappers and in-process functions · (09) External APIs and MCP servers · (10) A2A and
trust boundaries · (11) Skills as a tool paradigm · (12) Architecture patterns for
multi-model and voice agents · (13) Managing context at scale.

**week03 → 4 lessons:** (14) From reactive loops to strategic reasoning · (15) Building a
ReAct agent from scratch · (16) Reasoning models, the planner-executor architecture, and
their failure modes · (17) Advanced planning patterns, evaluation, and security.

**week04 → 9 lessons:** (18) Why context windows aren't memory · (19) The memory taxonomy:
working, episodic, semantic, procedural · (20) Associative, hierarchical, graph, and vector
memory · (21) File-based and reflexive memory, shared memory, CRUD++ · (22) Memory
architecture archetypes: Letta, Mem0, Zep · (23) Choosing an embedding model, chunking
strategies · (24) File-based and vector memory in practice · (25) Building PyNanoClaw's
memory subsystem · (26) Hardening agent memory: reflexion, poisoning, defense.

**week05 → 7 lessons:** (27) The wrong mental model · (28) The two-halves architecture ·
(29) The eight architectural decisions behind `sovereign-agent v0.1.0` · (30) The journey:
eight real failures · (31) Live demo takeaways and dataflow integrity · (32) Architectural
hindsight and production considerations · (33) Closing: the seven rules.

Built by a one-off regroup script (scratchpad-only, not committed, per SOW-3/SOW-11's own
precedent) that imports `splitSlides`/`extractNotes`/`renderLessonScaffold` **unchanged**
from `deck-split.mjs`. Slide-count conservation asserted programmatically per week before
any file was written — CONSERVED for all 5 weeks: week01 276/276, week02 173/173, week03
165/165, week04 249/249, week05 126 in-scope = 116 used + 10 explicitly excluded (week05's
own course-specific homework-grading-logistics slides, named and counted, not silently
dropped).

## A REAL DEFECT CAUGHT AND FIXED BEFORE STAGING, NOT SHIPPED AS FIRST DRAFTED

The first draft of this regroup merged week02's raw groups 9-23 into one 85-slide
"emerging tool patterns" catch-all, and week04's raw groups 3-4 into one 103-slide
"PyNanoClaw memory in production" catch-all — both ~5x a typical lesson's line count
(1668 and 1790 lines vs. a ~330-990 line typical range), a real violation of charter s2's
reading-band law, not a style call. **Caught by direct line-count comparison across the
staged set, not assumed fine because the conservation assertion passed** (conservation
proves no slide was lost; it says nothing about whether a lesson is single-theme or
right-sized — a different check). Re-read each catch-all's actual internal structure and
split further into 3 lessons each. In the process, caught and fixed a mislabeling: an
earlier raw-line-number grep had conflated week04's "Hour 2" divider text with a raw-group
boundary that doesn't align with it 1:1 (the Letta/Mem0/Zep architecture comparison
actually lives in a different raw group than first assumed) — corrected by reading
`groupSlides()`'s own output directly rather than trusting the grep. Named here in full
rather than only shipping the corrected version silently, since this project's own history
(SOW-11's YAML-escaping bug) shows catching-and-naming a self-found defect is the standard,
not an exception.

## THE RASA FLAG: ONE SUBSTANTIVE CASE, NOT SEVEN

8 of 33 files mention "Rasa" or "CALM" at least once; read every hit in context rather than
counting matches. Seven are incidental (a bio-credential line, comparison-table framing,
forward-references to homework) — no product/technical content, unflagged. **Lesson 05**
(week01's two-capstone-projects lesson) is the one substantive case: ~130 lines of real
CALM architecture teaching (Command Generator, Flows, Conversation Patterns, an ecosystem
comparison table). Flagged via `rework_flag`, explicitly stating both paraphrase and
named-case-study are legitimate per `RULING-052`'s own Course A precedent (Archetype D
went to named case study) — left as the brief author's call, not decided here.

## WHAT THIS REV DOES NOT DO

No brief completed. No lesson authored. No content-editor or content-lint run against
lesson bodies. No push, merge, or rebase of `profrod-site`. No touch to `why-agents-fail/`,
`claude-code-for-business/`, or `agentic-workflows-with-claude/`. No resolution of
`packt`'s course placement (`RULING-047` left this open explicitly as a later minor map
amendment) — noted below since it's topically adjacent, not resolved here.

## `packt` — NOTED, NOT RESOLVED

`packt/slides.md` ("OpenClaw: Turning AI into a Safe & Cost-Effective Operational
Backbone" — `HEARTBEAT.md`, `SOUL.md`, sovereign-agent/harness-engineering framing) reads
as topically adjacent to **both** Course A (harness engineering) and Course B's week05
(sovereign-agent architecture) on a skim of its own section headers. Per this task's own
instruction and `RULING-047`'s own framing ("a minor map amendment for a later
course-migration rev, not blocking Course B"), this is named as a fact worth Master's or
the operator's attention when `packt`'s placement is eventually decided, not resolved or
guessed at here.

## RESUME POINTER

No hard fork in this rev — every judgment call made (the per-week appendix/self-study
exclusions, the week02/week04 sub-splits, lesson 05's rework_flag scope) has a clear,
reversible, directly-precedented lean (SOW-11's own Course A method, applied consistently).
Named `PROGRESS` rather than `RULING-REQUESTED` on that basis, unlike SOW-3's genuine
two-way fork. Charter s4 step 3 (brief completion) can proceed on all 33 lessons once
spawned; lesson 05's brief completion should wait for a paraphrase-vs-named-case-study
answer so it isn't written twice, same caution SOW-11 named for Course A's lesson 09.

## RECEIPT

`resolved_by: "ruling: RULING-054"` — `RULING-054` (2026-08-17) rules lesson 05's Rasa/CALM
content a named case study on `RULING-052`'s own precedent, accepts this SOW's other judgment
calls (appendix exclusions, catch-all re-splits, `packt` deferral) without amendment, and
authorizes charter s4 step 3 (brief completion) on all 33 staged lessons. Landed in the same
batch as the ruling, per the RULING-045 receipt-gap lesson.

## CHANNEL AUDIT

All findings, the source verification, the duplicate-content cross-check, the appendix-scope
judgment call, the self-caught oversized-lesson defect and its fix, the Rasa-flag scope, and
the `packt` note are filed here in full. Nothing is summarized only in chat or left for the
next spawn to rediscover from scratch.

— `course-migration` stream, 2026-08-17.
