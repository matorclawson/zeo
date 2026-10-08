---
sow: tutorial-courses-langgraph
project: profrod-site
rev: c
n: 3
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: b
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01.local
last_head_sow_repo: 11fae09daa701b9eef7b1c4b3115628fbf9bfe76
last_head_work_repo: 7334c4df2b9b8ce8c3a0ef2b9b051ab7167f638d
issue_first: true
done_when: "lessons 02, 03, 04 (2/3/4's ungrounded-receipt search) each resolve to a stated disposition, and lessons 6/7's split question resolves once their own briefs are drafted"
restaufwand: 6
ledger:
  - claim: sow-2-held-uncommitted-by-master-per-tool-defect-not-my-filing-fault
    state: FINDING
    commit: "n/a — status recorded, not a change; org repo HEAD confirmed 5daec1d, SOW-2 still staged (A) not committed"
    check: "git status --short at session resume: RULING-065, RULING-066, and this stream's own SOW-2 still show as staged (A), matching the Master's own direct message that they would hold the batch uncommitted pending the tool owner's fix to the resolved-by-missing-citation defect (a pre-existing, corpus-wide gate bug independently confirmed by the Master against the ALREADY-LANDED RULING-047, which throws the identical warning today). Not touched this rev; the Master's own batch to land."
    gate: "git status --short, this session, cross-checked against the Master's own message"
  - claim: lesson-01-drafted-adversarially-self-edited-scores-94-zero-findings
    state: SHIPPED
    commit: "profrod-site@7334c4d"
    check: "node scripts/content-lint/index.mjs against a non-destructive full-pack probe copy (temp file under content/courses/_lint-probe-langgraph/lessons/, deleted immediately after each read, never committed, methodology matched to COURSE-MIGRATION-SOW-17's own probe technique cited below) -> ok: true, score: 94, floor: 55 (courseLessons pack), 0 findings, 0 nextActions. Committed to profrod-site content/courses/_staging/langgraph-agent-orchestration/lessons/01-get-started-with-langgraph-the-current-way.md at 7334c4d, pushed to origin/main (90b2010..7334c4d), pre-push gate (lint:ci + vitest + astro check, the full make verify-equivalent) confirmed 0 errors, 0 warnings."
    gate: "content-lint full pack via non-destructive probe (score/findings) + the real profrod-site pre-push hook (lint:ci, vitest, astro check), both run this session"
  - claim: lesson-05-drafted-adversarially-self-edited-scores-92-zero-findings
    state: SHIPPED
    commit: "profrod-site@7334c4d"
    check: "Same probe methodology -> ok: true, score: 92, floor: 55, 0 findings. One informational nextAction (ai-writing/low-ttr, type-token ratio 0.399 vs 0.40 threshold, estGain 3) left unaddressed on purpose: score already clears the 89 program floor by 3 points and forcing synonym variation on a topic this narrow (tool-calling, keyword matching) risks tripping avoid-ai-writing's own synonym-cycling tell — the content-lint-loop skill's own guidance against grinding for marginal gains applied here. Committed and pushed alongside lesson 01 at 7334c4d."
    gate: "content-lint full pack via non-destructive probe, this session; same pre-push gate as lesson 01"
  - claim: two-real-defects-caught-by-adversarial-self-review-before-scoring-not-shipped-as-first-drafted
    state: FINDING
    commit: "n/a — the fix IS the shipped content at 7334c4d; this claim records what the FORCE-stance pass caught"
    check: "First lesson-01 probe run: score 52 on the meaningless frontmatter pack (staging location), uninformative by design. First REAL full-pack probe (after moving to a temp non-_staging path) surfaced a directive/tabs-labels finding (used ### headers instead of the kit's required labels= attribute -- fixed by reading content-kit's own paste-ready skeleton rather than retyping from memory, exactly the failure mode that skill warned about) and an em-dash rate of 5.67/1000 against a hard max of 1/1000 (six body-prose dashes converted to periods/commas). Lesson 05's first probe additionally surfaced a checkpoint directive silently failing to parse at all -- traced by direct inspection of parse.mjs's parseContentFile output (directives: [...] with 'checkpoint' missing from the list even though the attrs-validator raised no finding on it) to a nested, unescaped double-quote inside the checkpoint's own question= attribute value corrupting remark-directive's attribute parse. Fixed by using single quotes for the nested quotation instead of an escaped double-quote -- a real, generalizable finding for every future directive this stream or any sibling stream authors: NEVER put a literal double-quote inside a directive attribute value, escaped or not."
    gate: "direct node -e inspection of parseContentFile's returned directives array, this session, before and after the fix, confirming 'checkpoint' appeared in the directive-name list only after the quote fix"
  - claim: second-api-currency-finding-named-in-lesson-05-source-uses-pre-function-calling-pattern
    state: FINDING
    commit: "profrod-site@7334c4d (the finding is authored directly into lesson 05's own body and brief)"
    check: "Direct read of langgraph-tutorial-implementing-tool-calling-node-unit-21-exercise-2/page.mdx lines 184-196 (quoted verbatim in lesson 05's brief and body): the source's own tool-call decision logic is `if \"capital of France\" in last_message`, a hardcoded substring match, not the model's native structured tool-calling output. This is a second, distinct API-currency gap from SOW-1's create_react_agent finding -- not a deprecated import, but a pre-2023-function-calling PATTERN the source teaches as current in 2025. Cited and contrasted against tools-memory-and-multi-agent-systems lesson 09's own history table (prompt-hack Action: parsing, 2022-2023, superseded by June-2023 function calling) as the receipt grounding this lesson's misconception-first hook."
    gate: "direct read of the source file's exact lines, this session, quoted with line numbers in the lesson's own brief for falsifiability"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# TUTORIAL-COURSES-LANGGRAPH SOW-3 — lessons 01 and 05 drafted, adversarially self-edited, both clean above the 89 floor

**Created:** 2026-08-20 · **Status:** `PROGRESS` · **Supersedes:** SOW-2 (`b`).

Cites: `TUTORIAL-COURSES-LANGGRAPH-SOW-2-map-ruled-brief-stage-opens.md` (this rev's direct
predecessor, held uncommitted by the Master pending a tool-defect fix, unrelated to this rev's
own content), `RULING-066` (the map this rev's two lessons execute against), `COURSE-MIGRATION-
SOW-17-course-b-live-editor-pass-lint-loop-course-md-rasa-fence-question.md` (the non-destructive
probe methodology this rev copies rather than reinvents), `content-lint-loop`, `content-kit`,
`avoid-ai-writing`, `first-party-specificity`, `rod-register`, `seo-craft` skills (all loaded and
actively applied during drafting, not as a late pass, per the spawn instruction).

## WHAT THIS REV DOES

Drafts lesson 01 (quickstart rebuild against the confirmed `create_react_agent` deprecation) and
lesson 05 (tools basic loop, grounded via citation to `tools-memory-and-multi-agent-systems`
lesson 09) per SOW-2's own resume pointer — the two lessons SOW-1's own receipt search already
cleared for API-currency and receipt path. Both authored directly by this stream (interim:
content-author/content-editor roles are not yet built per the directive's own CHARTER C status;
this stream performed both the draft and the adversarial FORCE-stance review itself, same interim
the inherited charter's s5 assigns to the Master for course-migration, applied here to the
authoring stream itself since no separate editor seat exists for this program).

## THE NON-DESTRUCTIVE PROBE METHODOLOGY, NAMED

`content/courses/_staging/` is exempted from `courseLessons` schema validation and from
`content-lint`'s classification (it scores as `collection: unknown, pack: frontmatter` — a
meaningless score for real content, confirmed directly: lesson 01 scored 52/100 on this
meaningless pack before any real signal was available). Real signal requires the file to live
under `content/courses/<slug>/lessons/` outside `_staging/`. Rather than promote prematurely,
this rev used `COURSE-MIGRATION-SOW-17`'s own precedent technique: a temporary copy at
`content/courses/_lint-probe-langgraph/lessons/`, scored with the real `courseLessons` full pack,
deleted immediately after each read (`rm` + `rmdir`, never `rm -rf` — the deny-listed form —
confirmed clean via `git status --short` after every deletion), never committed. This technique
is not this stream's invention; it is SOW-17's own documented method, applied here to a
single-lesson-at-a-time probe rather than a 33-file batch.

## TWO REAL DEFECTS CAUGHT BY THE ADVERSARIAL PASS, NOT SHIPPED AS FIRST DRAFTED

Per the inherited charter's s5 and this stream's own instruction to review its draft adversarially
(FORCE stance) against `first-party-specificity` and `rod-register` before treating a lesson as
done: two genuine authoring bugs were caught by running the real linter rather than trusting the
draft's own apparent correctness.

**Lesson 01:** the `:::tabs` block used `### Current (...)` / `### Deprecated (...)` markdown
headers instead of the kit's actual required `labels="a,b"` attribute syntax with `---`-separated
panels — a `directive/tabs-labels` finding, fixed by copying the kit's paste-ready skeleton
exactly rather than retyping from memory (the content-kit skill's own explicit warning about this
failure mode, confirmed live). Six body-prose em dashes at a 5.67/1000-word rate against the
hard max of 1/1000 — converted to periods and commas per `avoid-ai-writing`'s own fix pattern.

**Lesson 05:** a more subtle bug. The `:::checkpoint` block silently failed to register as a
parsed directive at all — confirmed by direct inspection of `parseContentFile`'s returned
`directives` array (`checkpoint` was absent from the name list, even though the attrs-validator
raised no finding, because a directive the parser never recognizes never reaches the validator
either). Root cause: the checkpoint's `question=` attribute value contained a nested, escaped
double-quote (`\"You are a helpful assistant.\"`), which corrupted `remark-directive`'s own
attribute-value parsing. Fixed by switching the nested quotation to single quotes. **This is a
generalizable finding for this stream and any sibling stream**: a directive attribute value must
never contain a literal double-quote character, escaped or not — the failure is silent (no error,
no finding, just an invisibly-dropped block) and would have shipped a lesson one full retention
block short of what its own brief promised.

## A SECOND API-CURRENCY FINDING, NAMED IN LESSON 05 ITSELF

Direct read of the source's unit-21-exercise-2 file (`langgraph-tutorial-implementing-tool-
calling-node-unit-21-exercise-2/page.mdx`, lines 184-196) surfaced a second, distinct
API-currency gap from SOW-1's `create_react_agent` finding: the source's own tool-call decision
logic is a hardcoded substring match (`if "capital of France" in last_message`), not the model's
native structured tool-calling output. This isn't a deprecated import; it's a pre-2023
function-calling-era PATTERN taught as current in a 2025 tutorial. Lesson 05 makes this the
misconception-first hook, quoting the source's own exact line for falsifiability rather than
making a general "this is old" claim, and contrasts it against the cited
`tools-memory-and-multi-agent-systems` lesson 09's own history table.

## SCORES, RECORDED

| Lesson | Score | Floor | Findings | Notes |
|---|---|---|---|---|
| 01 — Get Started with LangGraph, the Current Way | 94/100 | 89 | 0 | Clears floor by 5 |
| 05 — Tools, the Basic Loop, and Why Keyword Matching Fails | 92/100 | 89 | 0 | Clears floor by 3; one informational TTR nextAction (0.399 vs 0.40) left unaddressed — see reasoning below |

**On the lesson 05 TTR next-action, left unaddressed on purpose:** `content-lint-loop`'s own
closing rule bans editing content to game a metric. Forcing additional vocabulary variation on a
topic this narrow (tool-calling mechanics, keyword matching, one worked example) risks tripping
`avoid-ai-writing`'s own synonym-cycling tell in the other direction — the skill explicitly warns
that forced variation reads as thesaurus abuse. With the lesson already 3 points clear of the
89 floor, this is the content-lint-loop skill's own "stop grinding for marginal gains" case, not a
gap left out of laziness.

## COMMIT AND PUSH RECEIPT (work_repo)

Both lessons committed to `profrod-site` at `7334c4d` (`content/courses/_staging/langgraph-
agent-orchestration/lessons/01-...md` and `05-...md`), by explicit pathspec, pushed to
`origin/main` (`90b2010..7334c4d`). The pre-push hook ran the full gate (`lint:ci` ESLint strict,
`vitest run`, `astro check`) — confirmed 0 errors, 0 warnings, 134 pre-existing hints unrelated
to this rev's files (deprecated-API warnings in unrelated site source, not content).

## RESUME POINTER

Lessons 02, 03, 04 (the ungrounded-receipt lessons per SOW-1 s5) remain the next real work: their
receipt search continues at brief stage per `RULING-066`'s confirmation, and each resolves to
grounded, contrast-grounded, or explicitly cut/re-scoped before authoring — not before. Lessons
6 and 7's possible 2-way split is deferred to their own brief-drafting moment per `RULING-066`'s
explicit instruction, whichever way it lands stated with a reason. Lesson 08 (human-in-the-loop
and production deployment, new material) has no source file to brief against and waits behind
02-04 in sequence per SOW-2's own stated order, though nothing prevents drafting it out of order
if 02-04's receipt search stalls — noted as a live option, not decided here.

**On this SOW's own held predecessor:** SOW-2 remains staged, uncommitted, held by the Master per
their own direct message pending a tool-owner fix to the `resolved-by-missing-citation` gate
defect (independently confirmed by the Master against the already-landed `RULING-047`, which
throws the identical false-positive today). This rev does not touch those staged files — they are
the Master's batch to land. This rev's own `supersedes: b` citation is correct regardless of
SOW-2's commit status: the SOW chain's logical sequence is unaffected by which commit batch a
given file physically lands in.

## CHANNEL AUDIT

The probe methodology, both caught defects, the second API-currency finding, and the held-SOW-2
status are all filed here in full. Nothing is summarized only in chat.

— `tutorial-courses-langgraph` stream, 2026-08-20.
