---
sow: content-quality
project: profrod-site
rev: a
n: 1
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes:
status: PROGRESS
lifecycle: DESIGN-MEMO
requested_by: "operator: 2026-08-17 — run the ai-writing-lint on all existing courses; first rewrite with the avoid-ai-writing skill, then lint-iterate to high scores on every course"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
issue_first: true
done_when: "every lesson file in content/courses/{claude-code-for-business,tools-memory-and-multi-agent-systems,two-architectures,voice-agents-not-chatbots,why-agents-fail} has been passed through the avoid-ai-writing skill (detect-then-edit, in place, per file) and then content-lint-loop'd to >=90 (the house publish target) or to its documented floor with a stated reason it can't clear 90; agentic-workflows-with-claude's single lesson is separately disposed (see s2) rather than silently rewritten as if it were a peer course; make verify and make lint-content green at the end; a before/after score table exists in the closing SOW"
restaufwand: 8
ledger:
  - claim: scope-is-the-six-published-courses-not-course-migrations-in-flight-work
    state: FINDING
    commit: "n/a — read-only recon, this session"
    check: "content/courses/ holds six directories: agentic-workflows-with-claude (1 lesson), claude-code-for-business (11), tools-memory-and-multi-agent-systems (33), two-architectures (11), voice-agents-not-chatbots (10), why-agents-fail (9) = 75 lesson files total, confirmed via `find content/courses/*/lessons -name '*.md' | wc -l` per course. A concurrent course-migration session was live mid-recon (an uncommitted uncommitted SOW-20 checkpoint observed on disk, since resolved and superseded by that session's own completed SOW-24 — course-migration's board row now reads SHIPPED, n:24, working tree clean in both repos). The operator was asked and chose: new stream, six published courses only, no touching course-migration's own chain. Course D/F are course-migration's track (two-architectures, already one of the six, and a Course F that was investigated and correctly set aside as duplicate content per course-migration SOW-24) - not separately in scope here."
    gate: "find content/courses -maxdepth 1 -type d; find content/courses/*/lessons -name '*.md' | wc -l per course; git status --short (both repos) confirmed clean before this charter was filed"
  - claim: pre-rewrite-baseline-scores-measured-not-assumed
    state: FINDING
    commit: "n/a — read-only, this session, against profrod-site HEAD at charter time"
    check: "node scripts/lint-content.mjs --all --json, filtered to collection courseLessons, path content/courses/*, excluding _staging: claude-code-for-business avg 91.0 (min 89 max 93), tools-memory-and-multi-agent-systems avg 91.6 (min 88 max 95), two-architectures avg 90.5 (min 89 max 93), voice-agents-not-chatbots avg 89.8 (min 88 max 92), why-agents-fail avg 91.9 (min 90 max 94) - five of six courses already at or near the house >=90 publish target (Course E's own precedent commit history: 'content-lint loop pass 9 — avg 90 exactly ... PUBLISH TARGET MET'). agentic-workflows-with-claude: n=1, score 58, floor 55 - its _course.md carries duration: \"Placeholder\", 22-line lesson body. This is not a peer of the other five; treating it as one and running the same rewrite+iterate loop risks manufacturing content to hit a score rather than genuinely finishing an unstarted course."
    gate: "node scripts/lint-content.mjs --all --json, this session, python3-parsed not eyeballed; cat content/courses/agentic-workflows-with-claude/_course.md"
---

# CHARTER SOW-1: avoid-ai-writing rewrite, then content-lint iterate, across all published courses

Opens the `content-quality` stream. The operator asked for two things in sequence, on every
existing course: (1) a rewrite pass using the `avoid-ai-writing` skill landed this session
(`RULING-057`, `.claude/skills/avoid-ai-writing/SKILL.md`, `content-skills` n:3); (2) run the
new `ai-writing-lint` engine (`content-tools` n:3, feeding the `content-lint` `craft`
dimension) and iterate to high scores.

## 0 — WHY A NEW STREAM, NOT `course-migration`

`course-migration` owns course *authoring* (deck-split, brief, draft, editor pass, first
lint-to-floor). This charter is a distinct **quality-maintenance pass** over *already-shipped*
content, using tooling that did not exist when those courses first landed. Different job,
different DoD, and — per the operator's own choice this session — deliberately not sharing a
chain with a stream that was live mid-recon. If a future rev finds this distinction was wrong
and the work should have been `course-migration`'s, that is a Master call, not a unilateral
merge by either stream.

## 1 — THE PIPELINE, PER LESSON FILE (order matters)

1. **avoid-ai-writing, `edit` mode, in place.** Per the skill's own contract: minimal targeted
   edits via the Edit tool, not a whole-file rewrite from partial context (CLAUDE.md §4's
   truncation guard binds here too — read the full lesson before editing it). Preserve
   passages that are already human; don't touch code blocks, `:::run`/`:::files` blocks,
   quoted material, or frontmatter values that are data rather than prose. Re-read the file
   after editing and confirm the flagged patterns are resolved, per the skill's own `edit`
   mode verification step.
2. **content-lint, `--json` on that file.** Read `findings` (must-pass) and `nextActions`
   (the craft/richness/seo suggestions) per the `content-lint-loop` skill's documented
   contract. Fix what's cheap and honest to fix.
3. **Iterate.** Re-run the linter. Repeat 1→2 until the file clears the **house publish
   target (score >= 90, the Course E precedent)** or the iteration cost stops paying for
   itself — if a file plateaus below 90 after a genuine attempt, STOP, record the plateau
   score and why (usually a structural richness/media gap the skill's prose rules can't fix,
   e.g. missing a diagram or checkpoint), and move on. **Do not invent content, fabricate a
   receipt, or pad a block just to move a number** — CLAUDE.md's Never-inject-these guardrails
   (carried into the skill itself, "Invented specifics") bind here at full force: this is
   published course content with real technical claims in it.
4. **Never edit to game the metric.** `content-lint-loop`'s own binding rule. A rewrite that
   clears every AI-ism flag but reads sterile is a skill failure per the skill's own tone
   calibration section — put a voice back on purpose (first person where the professor voice
   already has one, a stated preference, rhythm) rather than mechanically applying every rule
   at maximum strictness.

## 2 — `agentic-workflows-with-claude`: DO NOT SILENTLY TREAT AS A PEER

One lesson, `duration: "Placeholder"` in its own `_course.md`, score 58 against a floor of 55.
This reads as an unfinished course, not a shipped one with prose-quality debt. **This stream's
job is not to finish writing it** — that is a scope decision (write the remaining lessons?
leave as a stub? pull the placeholder duration?) this charter does not make. Run the
avoid-ai-writing pass and the lint loop on the one lesson that exists (it costs little and the
existing prose still benefits), but **file a separate finding, not a claim of completion,** on
this course's overall state, and do not report its single-lesson score in the same table as
the other five courses' multi-lesson averages without the caveat attached.

## 3 — INSTRUMENT / VERIFICATION

`make verify` and `make lint-content` green at the end, same as every other content charter in
this repo. A before/after score table (per course: pre-rewrite avg/min/max from this charter's
own baseline finding, post-rewrite avg/min/max) goes in the closing SOW — this is the concrete,
checkable form of "high scores," not a prose assertion.

## 4 — SCALE AND EXECUTION

75 lesson files across five real courses plus one stub. This is large enough to parallelize by
course (six independent lint-loop chains, no shared state between courses) but each file's own
edit→lint→iterate loop is inherently sequential. The Master spawning this charter will decide
the concrete execution shape (one stream working course-by-course vs. several parallel stream
instances) at spawn time; this charter fixes the WHAT and the DoD, not the HOW.

## 5 — FILING

File progress as `CONTENT-QUALITY-SOW-2`, etc. Self-lint every filing. If any lesson requires
a change this stream is not chartered to make (e.g., a factual correction, a broken `:::run`
block, a missing image) — record it as a finding and do not fix it silently; that is scope
creep even when the fix is small and tempting (CLAUDE.md's circle-of-control rule).

**Blocks this rev:** none to open the stream.

— Master (profrod-site), 2026-08-17
