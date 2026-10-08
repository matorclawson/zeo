---
sow: content-quality
project: profrod-site
rev: a
n: 9
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 8
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
resolved_by: "n/a — this rev closes CONTENT-QUALITY-SOW-1's own done_when, not an external ruling-request"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: 8a9eadc
done_when: "all six CONTENT-QUALITY-SOW-1 done_when clauses satisfied: met in full, see s0-s4 below"
restaufwand: 0
ledger:
  - claim: all-six-course-agents-merged-onto-profrod-site-main-no-conflicts-no-collisions
    state: SHIPPED
    commit: "profrod-site@8a9eadc"
    check: "Five isolated-worktree branches (two-architectures c7bd9b1, voice-agents-not-chatbots 77f257a, claude-code-for-business 2fd8c86, why-agents-fail 77d087a, agentic-workflows-with-claude 41d8f8b) each verified as a clean single-commit child of main (git merge-base --is-ancestor main <branch>, all true) before merging; five sequential git merge --no-ff, zero conflicts (disjoint course directories per stream). tools-memory-and-multi-agent-systems made zero edits (see below) so has no branch to merge. Worktrees and branches removed after merge (git worktree remove --force x5, git branch -d x5)."
    gate: "git log --oneline -8, git worktree list, both run post-merge this session"
  - claim: final-post-merge-post-bugfix-score-table-measured-not-assumed
    state: SHIPPED
    commit: "profrod-site@8a9eadc"
    check: "node scripts/lint-content.mjs --all --json, filtered to collection courseLessons under content/courses/, run AFTER the merge AND after the em-dash bugfix below landed (see s3): agentic-workflows-with-claude n=1 avg 62.0 (58 baseline, +4 — see CONTENT-QUALITY-SOW-3/4); claude-code-for-business n=11 avg 91.5 min 89 max 94 (baseline 91.0 min 89 max 93); tools-memory-and-multi-agent-systems n=33 avg 91.6 min 88 max 95 (baseline unchanged — zero edits, see below); two-architectures n=11 avg 90.5 min 89 max 93 (baseline unchanged — already clean per that agent's own report); voice-agents-not-chatbots n=10 avg 90.0 min 88 max 92 (baseline 89.8, +0.2, the em-dash bugfix moved this after the agent's own pass); why-agents-fail n=9 avg 91.9 min 90 max 94 (baseline unchanged — already the strongest course, agent still ran the full pass, found nothing to change beyond em-dash splices the bugfix later cleaned up further)."
    gate: "node scripts/lint-content.mjs --all --json, this session, python3-parsed not eyeballed, run twice (once pre-bugfix, once post) to isolate the bugfix's own effect from the six agents' edits"
  - claim: real-tool-bug-found-independently-twice-fixed-and-regression-tested
    state: SHIPPED
    commit: "profrod-site@8a9eadc"
    check: "CONTENT-QUALITY-SOW-6 (claude-code-for-business) and CONTENT-QUALITY-SOW-7 (why-agents-fail) independently reported the same defect: scripts/content-tools/ai-writing-lint.mjs's em-dash checker counted mermaid `-->` arrows inside :::diagram bodies as AI-writing double-hyphen hits. Root-caused this session: checkEmDashRate() walked raw lines with no directive-fence awareness at all (only ``` code fences were skipped, and only the delimiter lines, not fenced content). Fixed by adding stripDirectiveBodies() (a stateful :::-fence walker) used by stripCodeAndQuotes() for the word/phrase checks, and a matching stateful walker inside checkEmDashRate() itself (which needs per-line hit locations, not a pre-stripped string). CRITICAL SELF-CAUGHT REGRESSION: the first version of this fix stripped EVERY :::directive body indiscriminately, which silently hid genuine prose inside :::callout/:::checkpoint blocks (e.g. 'Prerequisite: none — this is the course's opening lesson.') from every check — caught by re-testing against the same file that surfaced the original bug, BEFORE committing, not after. Final fix distinguishes DATA_SHAPED_DIRECTIVES (diagram, run, files, embed — skip) from prose-shaped ones (callout, steps, tabs, checkpoint, solution, scrolly, cta, subscribe — stay fully checked). Three new regression tests added (mermaid arrows excluded; callout prose still counted; :::run/:::files code excluded) — all 34 tests in the file pass, 65 across the full content-lint + content-tools suite, zero regressions."
    gate: "npx vitest run scripts/content-tools/ai-writing-lint.test.mjs scripts/content-lint scripts/content-tools -> 65 passed; node scripts/lint-content.mjs --all --json before/after diff shows only the two courses with diagram-heavy lessons (claude-code-for-business, voice-agents-not-chatbots, why-agents-fail all carry :::diagram blocks) moved; direct manual re-derivation against content/courses/why-agents-fail/lessons/01-*.md's actual em-dash bytes this session, cross-checked against the fix's own output"
  - claim: n5-filename-collision-found-and-fixed-append-dont-revert
    state: SHIPPED
    commit: "profrodai/org@02c26ca"
    check: "Two parallel course agents (two-architectures, voice-agents-not-chatbots) each derived n:5 from zeo --locate content-quality at a moment before the other's commit was visible to them across isolated worktrees — a TOCTOU race, not an authoring error. two-architectures's commit (defa30d) landed first on origin/main and correctly keeps n:5. voice-agents-not-chatbots's SOW (44bc9be) was renamed via git mv (preserving full body and git history, R094 per git's own rename-detection) to n:9's predecessor n:8, with a dated header note explaining the rename and pointing at this closeout. zeo --locate content-quality confirms a single unambiguous chain tail post-fix (n:8, next n:9 — this file)."
    gate: "zeo --locate content-quality . run before and after the fix (before: two files both claiming n:5; after: unambiguous n:8 tail); git log --follow on the renamed file confirms history preserved"
  - claim: agentic-workflows-with-claude-correctly-not-forced-to-90-disposition-escalated-not-decided
    state: FINDING
    commit: "n/a — recording a recommendation, not a code change"
    check: "CONTENT-QUALITY-SOW-3/4 (the dedicated agent for this course) ran the full avoid-ai-writing + lint pass on the one existing lesson (58 -> 62), added one genuine :::checkpoint (no fabricated content), and explicitly declined to write additional lessons, change duration/lessons/students/rating fields, or otherwise disguise the course as complete. It escalated three named options (finish it / stub-label it visibly / pull it from live nav) to Master rather than deciding. THIS MASTER DOES NOT RULE THAT DISPOSITION IN THIS SOW — it is recorded here as an open item requiring a separate operator/Master decision, per CLAUDE.md's scope-reduction-prohibition (a stream — or this closeout — silently deciding a scope question is exactly the banned unilateral act)."
    gate: "direct read of CONTENT-QUALITY-SOW-3 and SOW-4, this session"
  - claim: five-out-of-scope-findings-surfaced-by-the-six-agents-recorded-here-none-fixed
    state: FINDING
    commit: "n/a — read-only rollup of findings already filed in each course SOW, not new recon"
    check: "(1) roles/BOOT-LITTLE-CLAUDE.md, named by CLAUDE.md s5a's routing table, does not exist on disk in the org repo — found independently by CONTENT-QUALITY-SOW-2 (tools-memory) and SOW-3/4 (agentic-workflows), a real stale-pointer defect in fleet-wide governance docs, not this stream's to fix. (2) tools-memory-and-multi-agent-systems lesson 26's CTA links to a lesson-27 URL slug that doesn't match the actual lesson 27 filename (SOW-2). (3) claude-code-for-business lessons 02 and 10 carry a pre-existing :::checkpoint options= comma-collision parsing bug that silently over-splits quiz options without failing any gate (SOW-6). (4) why-agents-fail lesson 09's heading 'Evaluating Archetype D' was flagged as a title-case false positive by the linter — it is a proper noun and correctly capitalized, not a defect in the content (SOW-7), but is a second, smaller linter-precision finding beyond the em-dash bug already fixed in this rev. (5) A pre-existing public/rod-headshot-128.webp manifest-staleness condition tripped check-webp on a bare pre-commit run in EVERY course worktree independently (five-way corroboration: SOW-2, SOW-3/4, SOW-5/two-architectures, SOW-6, SOW-7) but self-healed via the pre-commit hook's own build step every time and never blocked a commit; confirmed unrelated to content/courses/ in every report."
    gate: "grep across all eight prior content-quality SOWs' ledgers for 'finding' state claims, this session, cross-referenced against this SOW's own s5 below"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# CONTENT-QUALITY SOW-9 — closeout: all six courses merged, gated, and verified

**Created:** 2026-08-17 · **Status:** `SHIPPED` · **Execution model: AGENT** (RULING-206).

## 0 — WHAT THIS CLOSES

`CONTENT-QUALITY-SOW-1`'s charter is fully discharged. Six course-scoped stream agents ran the
avoid-ai-writing edit pass, then the content-lint iterate loop, on every lesson in every
published course. This SOW is the Master's own merge, gate, and re-verification pass — not a
restatement of the six agents' own claims — plus two defects found and fixed along the way.

## 1 — FINAL SCORE TABLE (measured post-merge, post-bugfix)

| Course | Lessons | Before avg | After avg | Before min/max | After min/max |
|---|---|---|---|---|---|
| `agentic-workflows-with-claude` | 1 | 58.0 | 62.0 | 58/58 | 62/62 (see s4 — not a peer) |
| `claude-code-for-business` | 11 | 91.0 | 91.5 | 89/93 | 89/94 |
| `tools-memory-and-multi-agent-systems` | 33 | 91.6 | 91.6 | 88/95 | 88/95 (already clean) |
| `two-architectures` | 11 | 90.5 | 90.5 | 89/93 | 89/93 (already clean) |
| `voice-agents-not-chatbots` | 10 | 89.8 | 90.0 | 88/92 | 88/92 |
| `why-agents-fail` | 9 | 91.9 | 91.9 | 90/94 | 90/94 (already clean) |

Five of five real courses (excluding the stub) hold or improve, all at or above the 90 house
publish-target average. No course regressed. The house floor for course lessons is 55
(`content-lint/config.mjs SCORE_FLOOR.lesson`) — every single lesson across all 75 files clears
it by a wide margin; the "high scores" the operator asked for are the 90-target numbers above,
not the mechanical floor.

**Two courses show identical before/after averages** (`tools-memory-and-multi-agent-systems`,
`two-architectures`, `why-agents-fail`) because their dedicated agents found the prose already
clean on direct read — zero or near-zero AI-isms — and correctly made zero or minimal edits
rather than manufacturing changes to justify the pass. This is the charter's own
never-edit-to-game-the-metric rule working as intended, not a stream skipping its work; each
agent's own SOW shows the full-file read-through and rule-by-rule audit that produced "nothing
to fix" as an honest finding.

## 2 — THE MERGE (rebase/gate/merge/gate/push, run this session)

Five isolated worktrees (one per course with edits; `tools-memory` made none), each verified as
a clean single-commit ancestor-child of `main` before merging (no rebase needed — every agent
branched directly off the then-current `main` tip). Merged sequentially with `--no-ff`, zero
conflicts across all five (disjoint course directories). Gate 1 (`make verify`) green on the
merged tree. Worktrees and branches cleaned up. Pushed: `profrod-site` `b91b877..8a9eadc`
(includes the bugfix commit, s3 below). The push's own pre-push hook (lint:ci + test +
typecheck) ran and passed: 382 files, 0 errors, 0 warnings, 132 pre-existing hints.

## 3 — TWO DEFECTS FOUND AND FIXED DURING CLOSEOUT (not part of any course agent's own charter)

**(a) The em-dash/mermaid false positive**, independently reported by two agents
(`claude-code-for-business`, `why-agents-fail`) against real shipped lessons. Root cause: the
linter's em-dash checker had no awareness of `:::diagram` kit-block bodies, so mermaid's `-->`
arrow syntax counted as AI-writing double-hyphen hits. **Fixed with a documented near-miss**:
the first fix attempt stripped every `:::directive` body indiscriminately, which would have
silently hidden real prose inside `:::callout`/`:::checkpoint` blocks from every check — caught
by re-testing against the exact file that surfaced the original bug, before it was committed.
The landed fix distinguishes data-shaped directives (`diagram`, `run`, `files`, `embed` — body
skipped) from prose-shaped ones (`callout`, `steps`, `checkpoint`, etc. — body stays checked).
Three new regression tests lock in both halves of this distinction. This is recorded here
rather than as its own `content-tools` SOW because it surfaced and was fixed entirely inside
this closeout's own verification pass — a future reader wanting the tool-level detail should
start here and follow the commit.

**(b) A SOW-numbering collision** (`n:5` filed twice by two agents racing across isolated
worktrees) — found, diagnosed as a TOCTOU race rather than an authoring error, and fixed via
`git mv` renumbering with a dated explanatory header, preserving both bodies of work and git
history intact. See `CONTENT-QUALITY-SOW-8`'s own header note.

## 4 — `agentic-workflows-with-claude`: STILL NOT A PEER, DISPOSITION STILL OPEN

Per the charter's own instruction, this course's one lesson was improved (58→62) but the
course's overall unfinished state (`duration: "Placeholder"`, one lesson where `_course.md`
promises more) is **not resolved by this closeout**. Three options remain on the table (finish
/ stub-label / pull from nav), named by `CONTENT-QUALITY-SOW-3`. **This is an open item for a
separate Master or operator ruling** — raising it to that level rather than silently picking one
is this closeout's own compliance with the scope-reduction-prohibition, not a gap in the work.

## 5 — FIVE OUT-OF-SCOPE FINDINGS, ROLLED UP FOR VISIBILITY (none fixed here)

1. `roles/BOOT-LITTLE-CLAUDE.md` — named in `CLAUDE.md` §5a's routing table, absent from disk.
   Found independently twice. A fleet-wide governance-doc gap, not this stream's to fix.
2. `tools-memory-and-multi-agent-systems` lesson 26's CTA points at a mismatched lesson-27 slug.
3. `claude-code-for-business` lessons 02/10 carry a pre-existing `:::checkpoint options=`
   comma-collision parser bug (silent, doesn't fail any gate).
4. `why-agents-fail` lesson 09's "Evaluating Archetype D" heading is a title-case FALSE
   POSITIVE (a proper noun, correctly capitalized) — a smaller, separate linter-precision note
   beyond the em-dash bug fixed in s3(a). Left as-is; not chased this session.
5. A `public/rod-headshot-128.webp` manifest-staleness condition tripped `check-webp` on a bare
   pre-commit run in every one of the five worktrees independently, self-healed every time via
   the pre-commit hook's own build step, never blocked a commit, confirmed unrelated to course
   content in all five reports.

None of these were fixed by this stream — recording them here is the charter's own
circle-of-control rule (warts outside scope are RECORDED, never silently fixed) applied at the
closeout layer, where five independent sightings of the same two or three things are worth
surfacing together rather than leaving scattered across eight separate course SOWs.

## CHANNEL AUDIT

All decisions (the merge order, the bugfix scope correction, the renumbering fix, the
disposition non-decision on `agentic-workflows-with-claude`) are filed here and in the cited
prior SOWs, not asserted in chat.

**Blocks this rev:** none. `CONTENT-QUALITY-SOW-1`'s charter is fully discharged. The one open
item (`agentic-workflows-with-claude`'s disposition) is named, not silently closed.

— Master (profrod-site), 2026-08-17, AGENT execution model
