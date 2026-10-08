---
sow: course-migration
project: profrod-site
rev: b
n: 11
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: a
lifecycle: ESCALATION
requested_by: "ruling: RULING-051"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: d1bf88d
last_head_work_repo: bb9fbf5
issue_first: true
status: SHIPPED
resolved_by: "ruling: RULING-052"
done_when: "Master/operator rules the two named forks (FORK 1: Archetype D paraphrase-vs-named-case-study; FORK 2: the courseLessons/_staging Astro gate gap — fix content.config.ts, or accept make verify staying red on any staged course until a course exits staging, or another resolution). Neither fork blocks charter s4 step 3 (brief completion) on lessons 01-08, which may proceed once spawned; lesson 09's brief completion should wait for FORK 1's answer so it isn't written twice."
restaufwand: 2
ledger:
  - claim: work-repo-verified-clean-and-pushed-before-starting
    state: FINDING
    commit: "profrod-site@26d4bac (pre-existing, matches RULING-051 s0's cited HEAD exactly)"
    check: "git status at session start: 'nothing to commit, working tree clean', 'up to date with origin/main'. git log -1 -> 26d4bac, byte-identical to the hash RULING-051 s0 cites as the pilot's final verified-pushed state."
    gate: "git status / git log, this session"
  - claim: both-course-a-source-files-verified-on-disk-single-canonical-version-each
    state: FINDING
    commit: "n/a — read-only source, never a work_repo"
    check: "ls ~/code/ducktyper-ai/quackslides/weeks/cdtm-saturday/ and .../why-ai-projects-fail/ each show exactly ONE file (slides.md) — no version-collision the way the pilot's claude-code-business/ had (slides.md vs slides_v1.md vs slides_legacy.md, SLIDES-SOW-7's problem). Canonicity is trivial here, not assumed. wc -l: cdtm-saturday/slides.md = 3925 lines, 132 '^---$' separators, 133 H1 headings, 34 H2 headings. why-ai-projects-fail/slides.md = 1540 lines, 41 separators, 28 H1 headings, 0 H2 headings. Precise slide counts via the tool's own splitSlides() logic (gray-matter frontmatter strip + /\\n---\\n/ split): cdtm-saturday = 130 slides, why-ai-projects-fail = 40 slides. These are the real, measured numbers — SOW-1's row #1/#17 estimates (~131, ~40) were close but not exact; not trusted blind."
    gate: "wc -l / grep -c, and a direct node invocation of deck-split.mjs's exported splitSlides() against both files, this session"
  - claim: deck-split-tool-interface-and-behavior-verified-against-source
    state: FINDING
    commit: "profrod-site@bb9fbf5 (no change to the tool itself — read-only review, then run against real source)"
    check: "Read scripts/content-tools/deck-split.mjs in full (223 lines). Confirmed interface: 'node scripts/content-tools/deck-split.mjs <deck.md> --out <dir> [--course slug] [--json]'. groupSlides() (lines 81-94) groups strictly on H1 — an H2 attaches to the running group, does NOT start a new one (this is more conservative than my own spawn brief's paraphrase of 'H1/H2 boundaries', verified by reading the code, not trusted from the prompt — the prompt's summary was imprecise on this point). Ran it for real against cdtm-saturday/slides.md (--out to scratchpad, not committed): produced 130 lesson scaffolds from 130 slides — near-total 1:1, the identical over-split pathology SOW-3 found on claude-code-business (which got 42 scaffolds from 47 slides). Rejected as shipped output per charter s2's 'never slide-per-lesson' rule, not patched into the tool — this deck's H1 usage (a fresh H1 on nearly every marp slide, including sub-beat and divider slides) doesn't track lesson-theme boundaries, same root cause SOW-3 named, not a tool bug."
    gate: "direct code read + a real (uncommitted, scratchpad-output) tool run, this session"
  - claim: site-cross-check-for-prior-migration-or-duplication-clean-no-stop-warranted
    state: FINDING
    commit: "n/a — read-only grep against the live work_repo tree"
    check: "Per RULING-051 s3's explicit requirement (the pilot's own duplication near-miss, SOW-3's FORK). Searched content/articles/, content/notes/, content/courses/ for 'why (ai )?agents? fail', 'harness.engineering', 'archetype' (case-insensitive). Found 4 articles under content/articles/ tagged category: \"Harness Engineering\" (your-chat-history-is-not-a-system-of-record.md, what-claude-code-actually-costs.md, claude-code-permissions-are-your-org-chart.md, when-to-let-an-agent-run-unsupervised.md) — but read each title/excerpt: state-as-disk, cost-per-token, permission-prompt-approval-rate, and delegation-timing respectively. None overlaps Course A's actual theme (diagnosing WHY agents fail via harness-engineering archetypes); they share only a category label. grep for 'archetype', 'Rasa', 'CALM' anywhere in content/ returns EMPTY. Also found and inspected content/courses/agentic-workflows-with-claude/ — a second pre-existing course (1 placeholder lesson, 'what makes a task delegable', verification-discipline focus) not mentioned anywhere in the course-migration SOW chain or the charter; topically distinct from Course A (delegation/verification practice vs. failure-diagnosis archetypes) and not quackslides-derived. Not a duplication concern on the pilot's own byte-level standard, but flagged here as a fact found and cross-checked rather than silently passed over, since the pilot's own lesson was 'cross-check, don't assume.' VERDICT: clean, no STOP warranted, proceeded."
    gate: "grep across content/articles, content/notes, content/courses; direct file reads of the 4 flagged articles and the second course's _course.md, this session"
  - claim: cdtm-saturday-structure-materially-richer-than-sow-1s-summary-main-deck-is-ABC-only-appendix-is-DEFG
    state: FINDING
    commit: "n/a — recon finding from reading the full source deck's headings and speaker notes"
    check: "grep -nE '^# ' against the full 3925-line file, all 133 H1 headings read in file order (not just SOW-1's row-1 one-line topic summary). The deck's own speaker notes at line 2308-2330 (the Appendix's own framing slide) state directly: 'CDTM Saturday uses Archetypes A, B, C from the main deck. Future workshops cherry-pick from the appendix... Rasa customer events: Archetype D... Banks: E+F+G...' This means the actually-DELIVERED 3-hour talk is Archetypes A/B/C only (lines 126-2307, ~59% of the file); the Appendix (Archetypes D through G, lines 2308-3925, ~41% of the file) is explicitly framed by the deck's own author as a separate reusable pattern-library for OTHER workshops, not part of this session or this course's natural spine. SOW-1's row #1 measured only Archetype D's ~450 lines as the rework flag and did not surface that the appendix continues for three more archetypes (E: decision support, F: document intelligence, G: enterprise copilot) unrelated to Course A's approved map entry. Course A per RULING-051/SOW-1 is 'cdtm-saturday + why-ai-projects-fail' as ONE course on the 'why agents fail — harness-engineering diagnosis' theme; Archetypes E/F/G are a different, broader curriculum (closer in shape to Course B's or a new course's material) and were EXCLUDED from this rev's lesson map on that basis — not dropped from the corpus (Amendment A1 doesn't apply, nothing here is a Rasa-ownership exclusion), simply out of THIS course's scope per the map SOW-1/RULING-051 actually approved. Named here rather than silently decided, since it is a real judgment call about course boundaries, not a mechanical fact."
    gate: "full grep + close read of the deck's own appendix-framing speaker notes, this session"
  - claim: rasa-flag-scope-is-broader-than-sow-1s-single-appendix-framing-three-surfaces-not-one
    state: FINDING
    commit: "n/a — recon finding"
    check: "grep -inE 'rasa' across cdtm-saturday/slides.md: 24 hits, NOT confined to Archetype D. Three distinct surfaces: (1) Archetype B's own architecture Q&A ('should we use Rasa for the structured half?' — lines 1279-1617, inside the delivered main-deck content); (2) the main deck's OWN closing section ('Where to keep learning' / 'Now go build the harness', lines 2221-2307) names github.com/RasaHQ/why-agents-fail as the flagship course-repo call-to-action multiple times AND includes a direct licensing pitch ('On Rasa: I'm DevRel at Rasa. If your project would benefit, we should talk' / Q&A note: 'Rasa license conversations'); (3) Archetype D's appendix case study (lines 2330-2765, ~435 lines, matches SOW-1's ~450-line estimate closely) — the deep CALM architecture/flow-DSL content. why-ai-projects-fail/slides.md checked separately: 4 Rasa mentions, all bio/credibility framing only ('I lead developer relations at Rasa') plus one CSS-comment palette label — no product/architecture content, matches SOW-1 row #17's 'ROD-OWN, no flag' verdict exactly, re-confirmed not just trusted."
    gate: "grep -inE 'rasa|CALM' against both full source files, every hit read in context, this session"
  - claim: nine-lesson-thematic-regroup-staged-slide-count-conserved-programmatically
    state: SHIPPED
    commit: "profrod-site@bb9fbf5"
    check: "find content/courses/_staging/why-agents-fail/lessons -type f | wc -l -> 9. Wrote a one-off regroup script (scratchpad only, not committed to the repo, per SOW-3's own precedent) that imported splitSlides/extractNotes/renderLessonScaffold UNCHANGED from deck-split.mjs (doctrine: proven instrument copied, not reimplemented). Manually clustered the deck's real thematic arc (read every H1 in file order plus the actual slide/speaker-note content, not just titles) into 9 lessons: 3 from why-ai-projects-fail (why-ai-projects-fail's own 28 raw H1 groups -> 3 lessons: the demo/disconnect hook, the five warning signs, what good looks like), 6 from cdtm-saturday (the deck's 95 in-scope raw H1 groups, indices 0-94 of 130 -- the main deck's intro/vocabulary/cost-matrix framing, Archetype A, Archetype B, Archetype C, the A/B/C synthesis+wrap, and Archetype D -- -> 6 lessons). Archetypes E/F/G (raw indices 95-129, 35 groups) deliberately excluded per the finding above. BEFORE writing any file, asserted programmatically: every in-scope raw H1 group consumed exactly once (no duplicate, no gap) and total slide count conserved (why-ai-projects-fail: 40 raw = 40 regrouped, all 28 raw groups used; cdtm-saturday: 130 raw total, 95 in-scope raw groups used exactly once, 95 in-scope slides regrouped, 35 out-of-scope E/F/G slides named and excluded by count, not silently dropped). Console output confirmed both CONSERVED lines before any write. Two content-free divider slides (a '10-minute break' stage direction, an 'Appendix' section header) were folded into the start of the adjacent lesson (06 and 09 respectively) rather than given their own scaffold or silently deleted, since deck-split.mjs's own contract has no 'skip this slide' provision and this SOW's task explicitly said reuse the tool's functions, not reimplement policy beyond the grouping choice itself."
    gate: "the regroup script's own pre-write assertion (throws on any conservation violation), console-verified this session; find/wc -l post-write"
  - claim: rework-flags-attached-to-exactly-the-three-lessons-that-carry-rasa-adjacent-content-per-amendment-a1
    state: SHIPPED
    commit: "profrod-site@bb9fbf5"
    check: "3 of 9 lesson files carry a rework_flag frontmatter field (verified: grep -l rework_flag content/courses/_staging/why-agents-fail/lessons/*.md -> exactly 06, 08, 09). Lesson 06 (Archetype B): flags the Rasa Q&A beat, recommends paraphrase to 'policy-bound dialogue engine', Rasa nameable as one example. Lesson 08 (A/B/C synthesis+wrap): flags the repo-link + licensing-pitch lines specifically, notes the surrounding synthesis/failure-catalogue content is clean and should be KEPT, only the pitch needs rework — not a blanket lesson-level flag. Lesson 09 (Archetype D): flags the full CALM case study, states BOTH options per Amendment A1 and my own task's instruction (paraphrase to provider-agnostic language, OR keep as a named case study) as the brief author's call, explicitly not decided here, and explicitly states it must not be dropped either way. None of the 9 lessons exclude any material on ownership grounds — Amendment A1's own text ('no week is excluded... FLAGGED for paraphrase/rework, not disqualified at inventory time') is satisfied by construction, not asserted."
    gate: "grep -l rework_flag across the 9 staged files; direct read of the frontmatter text in each of the 3 flagged files, this session"
  - claim: brief-stub-shape-verified-byte-identical-to-the-pilots-own-canon-and-yaml-parses-clean
    state: SHIPPED
    commit: "profrod-site@bb9fbf5"
    check: "All 9 files carry the tool's own brief-stub field list verbatim: source, target, door, thesis, misconception, receipts, keyword, lineage, blocks, not-this — all unfilled, matching SOW-3's own verified canon exactly (byte-compared, no drift). FOUND AND FIXED A BUG DURING THIS SESSION: my first regroup-script pass wrote rework_flag as a double-quoted YAML scalar containing the flag text's own embedded double-quoted phrases (e.g. \\\"the Rasa sweet spot\\\") unescaped — this broke gray-matter's YAML parse on all 3 flagged files (verified: 'can not read a block mapping entry' error, reproduced before fixing). Fixed by switching to a single-quoted YAML scalar with the standard '' internal-quote-doubling escape, then re-ran the regroup and re-verified: node -e requiring gray-matter and parsing all 9 files in a loop -> 'ALL 9 FILES PARSE CLEAN' for all 9, fields listed per file, rework_flag present on exactly 06/08/09 as expected. This was caught by direct verification, not assumed clean from the script's own success exit code."
    gate: "direct gray-matter parse of all 9 staged files in a loop, this session, both before (caught the bug) and after (confirmed the fix) the YAML-escaping fix"
  - claim: pre-commit-content-lint-gate-confirmed-clean-staged-output-committed-not-pushed
    state: SHIPPED
    commit: "profrod-site@bb9fbf5"
    check: "git add content/courses/_staging/ then ran the actual pre-commit hook's own gate command (node scripts/lint-content.mjs --staged) directly -> '✓ content-lint: no staged content markdown', confirming RULING-049(c)'s _staging exemption (collections.mjs + index.mjs) holds exactly as documented for this new course, not just the pilot's. Committed (bb9fbf5, 9 files, 3653 insertions, message cites this SOW). git status post-commit: 'ahead of origin/main by 1 commit', working tree clean. NOT pushed, NOT merged, NOT rebased — per this task's explicit scope and CLAUDE.md's push discipline. Unlike SOW-3's own staged output, this rev carries no blocking content-fork (the site-overlap check above came back clean, not a fork requiring a ruling before committing) — so per this task's own instruction ('use your own judgment for whether an equivalent caution applies'), committing was judged correct rather than leaving it staged-only in the working tree."
    gate: "lint-content.mjs --staged (this session, against the real pre-commit hook's own command); git log/git status post-commit"
  - claim: gate-defect-found-astro-courseLessons-collection-has-no-_staging-exclusion-unlike-content-lint
    state: RULING-REQUESTED
    commit: "n/a — this is a finding about src/content.config.ts, a file this task's scope does not authorize me to edit (deck-split + scaffold only, no tooling/gate changes)"
    check: "Ran make verify against the committed staging output: content-lint's own stage passed clean (57 files, avg 72, all staging exempted correctly — '✓ static gates green'), but the typecheck stage failed: astro content sync threw InvalidContentEntryDataError on content/courses/_staging/why-agents-fail/lessons/01-....md, missing required fields (id, moduleId, courseSlug, title, duration, type, isPreview) that the unfilled brief-stub deliberately doesn't have yet. Root cause, confirmed by reading src/content.config.ts:136-137: the courseLessons collection's own glob ('**/lessons/*.md', base './content/courses') has NO _staging exclusion, unlike content-lint's collections.mjs/index.mjs which RULING-049(c) fixed. Spawned a research agent to check whether the pilot (SOW-3 through SOW-6) ever hit and resolved this exact gap: confirmed NOT a rediscovery — SOW-4 (line ~291) named 'confirm content.config.ts's collection globs' as an open option (c) at the time, but RULING-049 and SOW-5's landed fix scoped the exemption to content-lint's own tooling only; src/content.config.ts was never touched, and the pilot's own SOW-5 full make-verify run happened only AFTER the pilot's staging dir had already been rm -rf'd (fully authored, retargeted to the real course dir) — so the pilot itself never actually exercised this path far enough to hit the bug. This is a genuinely new, real, reproducible finding, not a re-litigation. NOT fixed by me: editing src/content.config.ts is a build/gate-tooling change outside this task's explicit scope (deck-split + scaffold, no tooling changes authorized) and outside my standing to decide unilaterally given it changes a schema gate every future course's staging will hit. Escalated per CLAUDE.md's ESCALATE discipline rather than silently patched or silently ignored. My lean (not a decision): the fix is almost certainly the same shape as RULING-049(c)'s content-lint fix — add a _staging early-exclusion to courseLessons' glob or a filter alongside it in content.config.ts — but I have not verified whether Astro's glob loader supports an exclude pattern cleanly or requires a different mechanism (e.g. a post-load filter), so I am not proposing exact code."
    gate: "make verify, this session, full run to the typecheck failure; direct read of src/content.config.ts:136-137; a spawned research agent's independent check of SOW-3 through SOW-6 for prior handling of this exact gap"
---

# COURSE-MIGRATION SOW-11 — Course A deck-split and thematic regroup; two forks named

**Created:** 2026-08-16 · **Status:** `WORKING` · **Supersedes:** none (fresh `n:11`, first
rev; chain continuation from SOW-10, which closed the pilot — this rev opens Course A per
the ratchet, not a correction of SOW-10's own content).

Cites: `MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md` (s1 inventory, s2 lesson unit, s4 pipeline
step 1/2, Amendment A1 — the Rasa-flag rule), `COURSE-MIGRATION-SOW-1-inventory-and-course-map.md`
(§1 rows #1/#7/#17, §2 Course A proposal), `RULING-051-pilot-closed-ratchet-opens-on-course-a.md`
(§3 Course A scope + the known rework flag, §4 next act — this SOW's own charter),
`COURSE-MIGRATION-SOW-3-deck-split-pilot-lesson-scaffolds.md` (the deck-split-over-split
precedent and the reuse-not-reimplement regroup methodology, followed here), `RULING-049`
and `COURSE-MIGRATION-SOW-5` (the `_staging` content-lint gate exemption this rev's staged
output relies on and re-confirms).

## WHAT THIS REV DOES

Charter s4 step 1 (deck-split) and its immediate follow-on (per-lesson scaffold + brief
stub) against Course A's two source decks (`cdtm-saturday/slides.md`, `why-ai-projects-fail/
slides.md`), per `RULING-051 §4`'s next-act. Stops there — no brief completion, no
content-author, no content-editor, no content-lint on lesson bodies, matching SOW-3's own
scope fence exactly. Does not touch `content/courses/claude-code-for-business/` or
`content/courses/agentic-workflows-with-claude/` at all.

## SOURCE VERIFICATION (not trusted from SOW-1's estimates)

Both source directories hold exactly one `slides.md` each — no version-collision the way
the pilot's `claude-code-business/` had, so canonicity needed no SLIDES-SOW-7-style
resolution here. Measured directly: `cdtm-saturday/slides.md` — 3925 lines, 130 slides
(via the tool's own `splitSlides()`), 133 H1 headings, 34 H2 headings. `why-ai-projects-fail/
slides.md` — 1540 lines, 40 slides, 28 H1 headings, 0 H2 headings. Close to but not
identical to SOW-1's row estimates (~131, ~40) — measured fresh, per this task's own
instruction not to trust stated numbers blindly.

## THE DECK-SPLIT OVER-SPLIT, REJECTED — SAME PATHOLOGY AS THE PILOT

Ran `deck-split.mjs` for real against `cdtm-saturday/slides.md` (output to scratchpad,
never committed). Produced **130 lesson scaffolds from 130 slides** — near-total
slide-per-lesson, the same failure shape SOW-3 found on `claude-code-business` (42 from
47). Root cause identical to SOW-3's own finding: `groupSlides()`'s H1-only grouping rule
is sound and conservative by its own contract, but this deck (a marp export) puts a fresh
H1 on nearly every slide, including short divider/sub-beat slides that are not standalone
lesson topics. Not a tool bug — flagged, not silently patched, per this task's own
instruction.

## A STRUCTURAL FINDING SOW-1 DID NOT SURFACE: THE MAIN DECK IS A/B/C ONLY

Reading every one of the 133 H1 headings in file order (not just SOW-1's one-line topic
summary) surfaced something material: **the deck's own speaker notes say directly that
the delivered CDTM Saturday talk is Archetypes A, B, C only** (lines 126–2307). Everything
from line 2308 onward is an explicit **Appendix — "Additional archetypes... for workshops
beyond CDTM"** — Archetypes D, E, F, G, framed by the deck's own author as a separate
reusable pattern-library for *other* audiences (Rasa customer events, banks, insurance,
enterprise-transformation events), not part of this session and not obviously part of
Course A's approved map entry either.

**Judgment call, named here rather than silently made:** I scoped this rev's lesson map to
the main deck (A/B/C) **plus Archetype D** (the one rework flag `RULING-051` explicitly
named as already-decided-to-execute), and **excluded Archetypes E, F, G** (35 of the
deck's 130 raw slide-groups) as out of Course A's scope — they read as a different,
broader curriculum (decision support, document intelligence, enterprise copilot; closer in
shape to Course B or a possible new course) than "why agents fail," and neither SOW-1's
Course A proposal nor `RULING-051` mentions them. This is **not** an Amendment A1
ownership-exclusion (E/F/G aren't flagged as Rasa-adjacent any more than A/B/C are before
D) — it is a course-boundary judgment call. If Master/operator want E/F/G folded into
Course A anyway (making it a much larger course, or want them spun into their own course
under the existing map's slot for such material), that is easy to redo from here — the
raw groups are exactly the ones the regroup script's own conservation check already
counted and named (indices 95–129), not lost or hard to recover.

## THE RASA-FLAG SCOPE IS BROADER THAN A SINGLE APPENDIX

`RULING-051 §3` named "Archetype D's Rasa CALM appendix" as the one known rework flag.
Reading the full deck, the real footprint is **three surfaces, not one**: (1) Archetype
B's own Q&A beat inside the *main* deck ("should we use Rasa for the structured half?"),
(2) the main deck's own closing section — `github.com/RasaHQ/why-agents-fail` as the
flagship course-repo call-to-action, plus a direct DevRel licensing pitch ("talk to me
about developer licenses"), and (3) Archetype D's deep case study (~435 lines, matching
SOW-1's ~450-line estimate). All three are flagged (not excluded) in the staged output,
per Amendment A1. `why-ai-projects-fail` re-confirmed clean — its 4 Rasa mentions are bio/
credibility framing only, matching SOW-1 row #17's verdict exactly.

## SITE CROSS-CHECK: CLEAN, NO STOP WARRANTED

Per `RULING-051 §3`'s explicit requirement (the pilot's own near-duplicate discovery).
Searched `content/articles/`, `content/notes/`, `content/courses/` for Course A's themes.
Four articles share a "Harness Engineering" *category* tag but cover different material
(state/disk, cost, permissions, delegation-timing) — no theme, claim, or phrase overlap.
`archetype`/`Rasa`/`CALM` appear nowhere in shipped content. One thing worth naming: a
second pre-existing course, `content/courses/agentic-workflows-with-claude/` (1 placeholder
lesson on delegation/verification), exists on the site but is not mentioned anywhere in
this SOW chain or the charter — topically distinct from Course A, not quackslides-derived,
not a duplication concern, but flagged here as a fact found rather than silently passed
over.

## OUTPUT: 9 LESSON SCAFFOLDS STAGED AND COMMITTED

`content/courses/_staging/why-agents-fail/lessons/` — 9 files:

1. The demo worked, the project failed (14 slides, from `why-ai-projects-fail`)
2. Five warning signs your AI project is about to fail (17 slides)
3. What good looks like, and the three questions to ask (9 slides)
4. Why harness engineering exists as a discipline (17 slides, from `cdtm-saturday`)
5. Archetype A — research and synthesis agents (19 slides)
6. Archetype B — process and workflow agents (20 slides) **[REWORK: Rasa Q&A beat]**
7. Archetype C — decision-support agents (13 slides)
8. What's the same, what's different, and where to go from here (13 slides) **[REWORK: repo link + licensing pitch]**
9. Archetype D — conversational agents with policy enforcement (13 slides) **[REWORK: full CALM case study]**

Built by a one-off regroup script (scratchpad-only, not committed, per SOW-3's own
precedent) that imports `splitSlides`/`extractNotes`/`renderLessonScaffold` **unchanged**
from `deck-split.mjs`. Slide-count conservation asserted programmatically before any file
was written: every in-scope raw H1 group consumed exactly once, `why-ai-projects-fail`
fully conserved (40 raw = 40 regrouped), `cdtm-saturday` conserved for its 95 in-scope
groups with the 35 out-of-scope E/F/G groups named and counted, not silently dropped.
Two content-free divider slides ("10-minute break", "Appendix" header) folded into the
adjacent lesson's opening rather than given their own file or deleted.

**Bug found and fixed this session:** the first script pass wrote `rework_flag` as a
double-quoted YAML scalar containing the flag text's own embedded double-quoted phrases,
unescaped — broke `gray-matter`'s parse on all 3 flagged files. Fixed with proper
single-quoted YAML escaping, re-verified all 9 files parse clean with the correct
`rework_flag` presence on exactly lessons 06/08/09.

Committed at `profrod-site@bb9fbf5` (9 files, 3653 insertions). **Not pushed.**

## FORK 1 — ARCHETYPE D: PARAPHRASE OR NAMED CASE STUDY? NOT DECIDED HERE

Per this task's own framing and Amendment A1, both options are legitimate: paraphrase
into fully provider-agnostic "structured dialogue management" language, or keep Rasa CALM
as a named, credited case study now that ownership isn't the blocker. **My lean:** given
Archetype D is genuinely the deepest, most concrete architecture in the whole deck (six
components, a real flow-DSL example, explicit cost/failure-mode data) and the deck's own
"why this matters" framing is inseparable from why Rasa built it this way, a *named case
study* likely serves the lesson's pedagogy better than a scrubbed generic pattern — but
this is exactly a brief-time editorial call, not a scaffold-time one, and I have not
decided it. Left as an open field in the brief stub and named explicitly in the
`rework_flag`.

## FORK 2 — GATE DEFECT: ASTRO'S `courseLessons` COLLECTION HAS NO `_staging` EXCLUSION

`make verify` against the committed staging output: `content-lint`'s own stage passed
clean (`_staging` correctly exempted, per `RULING-049(c)`), but Astro's content-collection
typecheck threw `InvalidContentEntryDataError` on the staged files — missing required
schema fields the brief stub deliberately doesn't have yet. Root cause: `src/content.config.ts:
136-137`'s `courseLessons` collection glob (`**/lessons/*.md` under `content/courses`) has
**no `_staging` exclusion**, unlike `content-lint`'s own `collections.mjs`/`index.mjs`
which `RULING-049(c)` fixed. Confirmed via a spawned research pass over SOW-3 through
SOW-6 that this is **not** a rediscovery of an already-closed gap: the pilot's own SOW-4
named "confirm `content.config.ts`'s collection globs" as an open option at the time, but
`RULING-049`'s landed fix scoped the exemption to `content-lint`'s tooling only —
`content.config.ts` was never touched, and the pilot's own full `make verify` run happened
only *after* its staging dir had been fully authored and retargeted (no longer staged), so
the pilot never actually exercised this exact path far enough to trip it.

**Not fixed by me** — editing `src/content.config.ts` is a build/gate-tooling change
outside this task's explicit scope (deck-split + scaffold only) and affects every future
course's staging, not just mine. Escalating rather than silently patching or silently
shipping past it. **My lean (not a decision):** the fix is almost certainly the same shape
as `RULING-049(c)`'s own — a `_staging` exclusion on the `courseLessons` glob or a filter
alongside it — but I haven't verified whether Astro's `glob()` loader supports a clean
exclude pattern or needs a different mechanism, so I'm not proposing exact code. **Practical
consequence in the meantime:** `make verify`'s full chain will fail on ANY course's staged,
unfilled scaffolds under `content/courses/_staging/`, not just this course's — this blocks
nothing about THIS rev's own scope (deck-split + stub, done), but the next spawn (brief
completion, then content-author) should know `make verify` will stay red until either this
gate gap is fixed or the staging directory is emptied/retargeted the way the pilot's was.

## WHAT THIS REV DOES NOT DO

No brief completed. No lesson authored. No content-editor or content-lint run against
lesson bodies. No fix to `src/content.config.ts` (Fork 2, escalated). No decision on
Archetype D's paraphrase-vs-case-study fork (Fork 1, escalated). No push, merge, or
rebase of `profrod-site`. No touch to `claude-code-for-business/` or
`agentic-workflows-with-claude/`.

## RESUME POINTER

Two forks named above are the only things fencing the *next specific direction* (a
confident brief-completion pass on lesson 09 that assumes one Rasa-handling answer, or a
`make verify`-green claim before Fork 2 is resolved). Everything else is unfenced: charter
s4 step 3 (brief completion) can proceed on lessons 01–08 immediately: none of those carry
an open editorial fork, and Fork 2's gate gap only blocks a *green* `make verify`, not the
authoring work itself, which was never expected to pass `make verify` mid-stream anyway
(the pilot's own SOW-4/SOW-5 didn't either, until authoring was complete).

## RECEIPT

`resolved_by` will be added to this SOW's own next rev (or a superseding rev files
`resolved_by: "ruling: RULING-NNN"`) once Master/operator rules FORK 1 and FORK 2 above —
per the sow-authoring skill's closure mechanism, matching SOW-1's own convention.

## CHANNEL AUDIT

All findings, the source verification, the structural surprise (main deck is A/B/C only),
the broadened Rasa-flag scope, the site cross-check, and both forks are filed here in
full. Nothing is summarized only in chat or left for the next spawn to rediscover from
scratch.

— `course-migration` stream, 2026-08-16.

---

## REV B — 2026-08-16 — both forks answered by RULING-052 (Master)

**RULING-052**
(`projects/profrod-site/ruling/RULING-052-archetype-d-named-case-study-and-the-staging-gate-fixed.md`)
rules both forks. **Fork 2 (gate defect):** fixed directly by Master, `profrod-site@5e7282a`
— `content.config.ts`'s `courses`/`courseLessons` collections now exclude `_staging/**`
via a `!`-prefixed tinyglobby pattern, verified against `make verify` both red (reproducing
this SOW's own failure) and green (after the fix), independent of this stream's own account.
**Fork 1 (Archetype D):** this stream's own lean adopted — named case study, Rasa CALM
credited by name, not paraphrased into generic language. The other two Rasa surfaces
(lessons 06, 08) stay flagged for rework exactly as originally scoped; unaffected by this
ruling.

This rev makes no other change to rev `a`'s findings above — the source verification, the
A/B/C-only structural finding, the E/F/G exclusion, the site cross-check, and the 9-lesson
regroup all stand as filed. Only the frontmatter (`status`, `resolved_by`) and this closing
section are added, per the corpus's append-only-on-landed-revs convention.

— Master (profrod-site), 2026-08-16.
