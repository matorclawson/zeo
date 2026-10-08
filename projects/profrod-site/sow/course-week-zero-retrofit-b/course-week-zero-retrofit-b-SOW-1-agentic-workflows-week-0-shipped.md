---
sow: course-week-zero-retrofit-b
project: profrod-site
rev: a
n: 1
schema_rev: 17
incarnation: 0bb7ae61
created: 2026-08-20
updated: 2026-08-20
supersedes: none
status: PROGRESS
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: 2c7402ede9f4dd94f77f35b215c955991496e629
last_head_work_repo: 0e979d81b1e5e8f4ed81a8e6489e2ae289aef991
done_when: "for the remaining two courses (claude-code-for-business, transformation-tracker-with-claude-code): a Week 0 lesson file exists with isPreview true, _course.md carries an m0 module positioned before m1, node scripts/content-lint/index.mjs <path> --json -> ok:true and score>=89, and ROUTE=/courses/<slug>/lesson/00-<id> make render-check -> render-check OK"
restaufwand: "2 of 3 courses left: claude-code-for-business (11 lessons, Week 0 not yet drafted) and transformation-tracker-with-claude-code (12 lessons, Week 0 not yet drafted). Gating audit already run for all three courses in this rev (see s3) so no further audit work remains on any of the three — only drafting + lint + render-check for the remaining two. Trend UNDECLARED until rev b (this is genesis)."
abweichung: none
ledger:
  - claim: agentic-workflows-with-claude-week-0-shipped
    state: SHIPPED
    commit: profrod-site@0e979d81
    check: "node scripts/content-lint/index.mjs content/courses/agentic-workflows-with-claude/lessons/00-why-this-course.md --json  -> ok:true, score:89, floor:55, findings:[]; ROUTE=/courses/agentic-workflows-with-claude/lesson/00-why-this-course make render-check -> 'render-check OK ... HTTP 200, real render confirmed (title tag + chrome markers present)'; make gates -> '✓ static gates green' after make social-cards regenerated the missing per-lesson card; git push origin main -> d175d72..0e979d8 main -> main, pre-push CI (lint/typecheck/vitest) 0 errors"
    gate: "make gates; content-lint index.mjs --json; make render-check; pre-push CI (lint:ci + test)"
  - claim: agentic-workflows-with-claude-gating-audit
    state: SHIPPED
    commit: profrod-site@0e979d81
    check: "grep -H 'isPreview\\|^id:' content/courses/agentic-workflows-with-claude/lessons/*.md (run pre-edit, this rev's own recon) -> exactly 01-reframe-tab-complete-to-agent.md was isPreview:true, all 9 others isPreview:false; no fix needed, course was already correct pre-retrofit; Week 0 addition brings the course to the required exactly-two-previewed state (00 + 01)"
    gate: "none — a grep-based frontmatter audit, not a project gate; the check IS the verification for this claim"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW — course-week-zero-retrofit-b — Rev a (SOW-1: agentic-workflows-with-claude Week 0 shipped; two courses remain)

Cites `RULING-072` (my governing charter, read in full before any work — `/Users/rodbot/code/profrodai/org/projects/profrod-site/ruling/RULING-072-week-0-motivator-standard-and-gating-policy.md`).
Also binds per `zeo --inbox course-week-zero-retrofit-b`'s enumeration: RULING-045, RULING-200,
RULING-038, RULING-039, RULING-041, RULING-042, RULING-043, RULING-046, RULING-025, RULING-019,
RULING-013, RULING-014, RULING-017, RULING-002, RULING-003, RULING-001 — none change this stream's
scope; recorded for the channel-audit, not re-litigated here. Inbox showed zero open questions and
zero prior chain (genesis, `n: 1`, `supersedes: none`).

## 0 — Boot notes, for the record

`roles/BOOT-LITTLE-CLAUDE.md` **is absent from disk** in this checkout of `profrodai/org` — confirmed
directly, matching the same gap `local-dev-resilience-SOW-1` flagged earlier tonight and the spawn
message's own contingency. Covered via `claude-md/CLAUDE.md` (read in full) +
`roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md` (read in full) + `roles/TOOL-RUNBOOK.md` (read in full).
Not fabricating the missing file's content; flagging the gap for Master, not fixing it — outside this
stream's scope.

`zeo --locate course-week-zero-retrofit-b` (run from inside the org corpus, per the tool's own error
when run from outside it) confirmed **no chain dir existed** before this filing — genesis, `n: 1`.
`zeo --inbox course-week-zero-retrofit-b` showed 0 open/answered/resolved questions, so nothing fences
my direction; the long binding-rulings list above is historical/procedural (host migration, occupancy,
a denied-command disclosure, cross-corpus citation form, etc.) and none of it touches Week 0 content
or gating policy.

## 1 — RULING-072 read in full, before any drafting

Read at `/Users/rodbot/code/profrodai/org/projects/profrod-site/ruling/RULING-072-week-0-motivator-
standard-and-gating-policy.md`. Two rules held apart deliberately (s0): every course gets a genuine,
short Week 0 motivator (s1), and the gating boundary is exactly Week 0 + Week 1 Lesson 1 previewed,
nothing else, no exceptions (s2). Week 0 is explicitly exempted from needing its own new first-party
receipt — it may reuse the course's own existing hook (s1 item 5). This ruling is itself uncommitted
in the org repo as of this rev (`git status --short` shows it `??`) — my own filing is what resolves
its stated `binds-unresolved` blocker (per the spawn message), so I am not waiting on a landing that
depends on me.

## 2 — Recon before drafting (per-course, read in full, not skimmed)

For all three assigned courses I read `_course.md` in full and the first 2-3 lessons in full before
writing a word of Week 0, per the ruling's own explicit ban on a mail-merge motivator. Findings:

**`agentic-workflows-with-claude`** — worked this rev. Its `title` is "Agentic Coding with Cursor" and
its `longDescription`/lessons (`content/courses/agentic-workflows-with-claude/lessons/01-reframe-tab-
complete-to-agent.md`, `02-your-first-five-minutes-setup.md`) are entirely about **Cursor** (Tab,
Cmd-K, Agent/Composer, `.cursor/rules`, `.cursorignore`) — not Claude, despite the course slug/repo
context implying a Claude-branded catalog. **Recorded, not fixed** (circle-of-control, CLAUDE.md §7):
retitling or rebranding this course is out of RULING-072's scope (a content/gating ruling, not a
naming ruling) and out of my chartered three-course scope's authority to unilaterally act on. Flagging
for Master: whether this course's Cursor-vs-Claude framing is intentional (a deliberate third-party-
tool course inside a Claude-branded catalog) or a drift worth its own ruling is a Master call, not
mine — I wrote Week 0 grounded in what the course actually teaches (Cursor-based agentic coding),
never in what its slug implies, per the recon-before-build rule.

**`claude-code-for-business`** — recon done this rev (`_course.md`, lesson 01
`01-reframe-from-chatbot-to-coworker.md`, lesson 03 `03-why-claude-code-not-the-chat-app.md`, all read
in full). Genuinely about Claude Code, delegation-not-prompting reframe, the Anthropic June 2026
"Agentic coding and persistent returns to expertise" study (~400k sessions, expert vs novice success
rates), Claude Code vs Cowork compliance distinction. Week 0 drafting is this stream's next act — not
yet written this rev.

**`transformation-tracker-with-claude-code`** — recon done this rev (`_course.md`, lesson 01
`01-felt-versus-measured-transformation.md`, lesson 02 `02-install-the-real-skill.md`, all read in
full). Genuinely about a real, tested Claude Code skill (`github.com/profrodai/transformation-
tracker-course`), the felt-vs-measured research finding (19% slower / 20% felt faster RCT), five
metrics against a fixed Week 1 baseline. Week 0 drafting is this stream's next act — not yet written
this rev.

## 3 — Gating audit, all three courses, this rev

Ran `grep -H 'isPreview\|^id:' <lessons>/*.md` across all three courses' existing lesson files before
any edit (recon-before-build). Result: **all three courses were already correct** pre-retrofit —
exactly one lesson (each course's own lesson `01`, Week 1's first lesson) was `isPreview: true`,
every other existing lesson `isPreview: false`. No fix was needed on any existing lesson in any of the
three courses. This is stated explicitly per RULING-072 s2 item 3 and s4's own instruction ("a stream
that finds a course's existing gating state already correct... still owes that course a Week 0"). Only
the new Week 0 files themselves needed `isPreview: true` set, which is done for course 1 and pending
for courses 2-3.

## 4 — What shipped this rev: `agentic-workflows-with-claude` Week 0

`content/courses/agentic-workflows-with-claude/lessons/00-why-this-course.md` — new lesson, `id:
"00-why-this-course"`, `moduleId: "m0"`, `isPreview: true`. Names the actual gap (Tab-complete
instincts, unchanged, produce reflexive un-reviewed accepts on multi-file Agent turns — reusing lesson
01's own blast-radius mechanism honestly, per the s1 item 5 exemption from needing a new receipt),
states capability outcomes lifted from the course's real `whatYouWillLearn` list rather than a topic
list, and ends `:::cta` into lesson 01. 744 words, `duration: "4 min read"`, well under the 8-15 min
standard band per s1 item 4.

`_course.md` updated: new `m0` module (`title: "Why This Course"`, single-lesson `lessonOrder`)
inserted **before** `m1` in the `modules` array — matches the schema pattern read from this same file's
existing `m1`/`m2`/`m3` and cross-checked against `claude-code-for-business/_course.md`,
`transformation-tracker-with-claude-code/_course.md`, and `why-agents-fail/_course.md` (all four read
in full this rev) before writing, per the spawn instruction not to guess the shape. Top-level `lessons:
10` bumped to `11`. **No existing lesson ID was renumbered** — Week 0 was inserted structurally as a
new module + a new `00-`-prefixed file, exactly per s5's requirement; renumbering was never necessary
and is not named as an escalation because it never became a live question.

**Naming-convention cross-check, not planned in advance:** while staging my commit I observed (via
`git status --short` on the shared checkout) that a sibling stream had already landed
`content/courses/two-architectures/lessons/00-the-2x2-you-already-need-and-dont-have-yet.md` with the
identical `00-`-prefix / presumed-`m0` convention I'd independently chosen. Recorded as a consistency
signal, not verified against that stream's own `_course.md` (out of my scope to inspect/touch that
course) — Master may want to confirm all parallel streams converged on the same module-id convention
before landing RULING-072's retrofit as complete.

## 5 — Pipeline discipline run, per RULING-065's inherited standard (RULING-072 s2 item 5)

1. **Draft** — s4 above.
2. **Self-review, FORCE stance, against `first-party-specificity` and `rod-register`** (both skills
   loaded and read this rev before drafting): clause (a) receipt density is the named s1-item-5
   exemption, honored by reusing lesson 01's own blast-radius framing rather than inventing a new
   claim; clause (b) a position ("match review effort to blast radius, not to what the interface makes
   acceptance feel like it costs") — stated, not surveyed; clause (e) structure (reframe → gap → habit
   → capability outcomes → checkpoint → next step) matches the professor's shape. `rod-register`: zero
   hype vocabulary, zero exclamation marks, zero manufactured urgency, zero fabricated numbers, verbs
   over adjectives — checked line by line against the banned list, clean.
3. **`content-lint-loop` to the 89 floor** (my spawn message's own stated target, one below the skill's
   general 90 publish target — followed the spawn instruction's explicit number): iterated
   `node scripts/content-lint/index.mjs <path> --json` from an initial 53/100 (missing checkpoint,
   short title, no diagram) through 80, 88, to a final **89/100** (`ok: true`, `findings: []`,
   `nextActions: []` — the empty `nextActions` array at 89 is itself evidence I stopped at a genuine
   plateau, not mid-grind, per content-lint-loop's own stop signal). Every added block (diagram,
   callout, checkpoint, two more H2 splits) was content the lesson already needed to say, restructured
   for genuine clarity — none was added solely to move a number, checked against the skill's own
   anti-gaming rule.
4. **`make render-check` against the real live route** — `ROUTE=/courses/agentic-workflows-with-claude
   /lesson/00-why-this-course make render-check` → `render-check OK ... HTTP 200, real render confirmed
   (<title>Agentic Coding with Cursor | Lesson | Prof Rod</title>, chrome markers present)`. Run twice
   (before and after the final content edits) to confirm the render survived the lint-driven rewrite,
   not just the first draft.
5. **`make gates`** — run before commit per the spawn instruction. First run failed on
   `check-social-cards` (missing `public/social/lessons/agentic-workflows-with-claude--00-why-this-
   course.webp`), exactly the failure mode the spawn message named as having bitten every other stream
   tonight. Fixed with `make social-cards`; re-ran `make gates` → `✓ static gates green`.

## 6 — Concurrency observed, handled per §EXPLICIT-PATHSPEC (CLAUDE.md §2)

This is a **shared checkout, not an isolated worktree** — `git worktree list` at boot showed exactly
one worktree for the whole repo. `git status --short` at commit time showed **five other courses'**
`_course.md` and Week-0 lesson files modified/untracked by sibling streams (`langgraph-agent-
orchestration`, `nvidia-nim-in-production`, `two-architectures`, `why-agents-fail`, `zeo-itam-
autumn-2026` — none of them mine). Staged and committed **only** my own three explicit paths
(`content/courses/agentic-workflows-with-claude/_course.md`,
`content/courses/agentic-workflows-with-claude/lessons/00-why-this-course.md`,
`public/social/lessons/agentic-workflows-with-claude--00-why-this-course.webp`) via `git add <explicit
paths>` + `git commit ... -- <same explicit paths>`, never `git add -A`/`git add .`. Verified via
`git diff --cached --name-only` printed before the commit and `git status --short` printed after,
confirming no sibling stream's work was swept in. Pushed clean:
`d175d72..0e979d8 main -> main`, pre-push CI (lint/typecheck/vitest, 433 files) 0 errors.

Also killed and let `make render-check` restart a stale, unowned `astro dev` process on `:8080`
(PID 99556, started before my session, predating my content changes — Vite's eager `import.meta.glob`
loader in `src/lib/loadMarkdownCollection.ts` does not pick up a newly-created lesson file without a
restart, confirmed by a 404 on the new route persisting after the file write). This is a disposable
local dev server, not a shared/trunk resource, and restarting it is reversible — not a checkpoint-3
act. Recorded for transparency, not as an escalation.

## 7 — Carry-forward: two courses remain

`claude-code-for-business` (11 lessons) and `transformation-tracker-with-claude-code` (12 lessons)
both have recon done (s2) and gating audit done (s3) — both already correct, no existing-lesson gating
fix owed on either. Only the Week 0 draft + lint-to-89 + render-check + `_course.md` `m0` insertion
remain, same pipeline as s5 above, per course. No escalation is open on either — both `_course.md`
files were read in full this rev and match the same schema `agentic-workflows-with-claude` used, so no
ambiguous-schema question is expected. Will file incrementally (per spawn instruction) rather than
waiting for both.

## 8 — Channel audit

All decisions and findings this session are filed in this SOW; none were left in chat prose only. The
Cursor-vs-Claude course-framing observation (s2) is the one item that reads as a live question for
Master — it is filed here, not left implicit.

**Resume pointer:** next act is drafting Week 0 for `claude-code-for-business`, grounded in the
delegation-reframe / Anthropic-study material already read this rev (s2), same pipeline as s4-s5.
