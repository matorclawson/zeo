---
sow: content-quality
project: profrod-site
rev: f
n: 6
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 5
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a8d54a90b514b7026
branch: worktree-agent-a8d54a90b514b7026
last_host: rodbot
last_head_sow_repo: defa30d
last_head_work_repo: 2fd8c86188d2cb2a59de9d8e579f04a8776cf70d
done_when: "all 11 lesson files under content/courses/claude-code-for-business/lessons/ read in full, passed through avoid-ai-writing edit mode, and re-linted via node scripts/lint-content.mjs <path> --json until score >=90 or a documented plateau -> DONE, this rev closes it"
restaufwand: 0
ledger:
  - claim: baseline-scores-measured-against-live-tool-not-assumed-from-charter
    state: FINDING
    commit: "n/a — read-only, this session, against work_repo HEAD b91b877 before any edit"
    check: "node scripts/lint-content.mjs --all --json, filtered in-session to the 11 files under content/courses/claude-code-for-business/lessons/: avgScore 91.0, minScore 89, maxScore 93 — matches the charter's own baseline finding exactly (CONTENT-QUALITY-SOW-1). Per-file: 01=91 02=91 03=89 04=91 05=92 06=91 07=93 08=91 09=92 10=89 11=91. Dominant nextAction across all 11: ai-writing/em-dash-rate (craft dimension), plus scattered Tier1A hits (genuine/genuinely on 03,06; unpack/unpacking on 02)."
    gate: "node scripts/lint-content.mjs content/courses/claude-code-for-business/lessons/*.md --json"
  - claim: avoid-ai-writing-edit-mode-applied-to-all-11-lessons-em-dash-splices-and-tier1a-hits-fixed
    state: SHIPPED
    commit: profrod-site@2fd8c86188d2cb2a59de9d8e579f04a8776cf70d
    check: "git -C /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a8d54a90b514b7026 show --stat HEAD -> exactly the 11 lesson files, 96 insertions/96 deletions, nothing else touched. Every prose em-dash splice replaced with a comma, period, colon, or parenthetical per the skill's fix pattern (varied per sentence to avoid uniform punctuation, itself an avoid-ai-writing rhythm rule); genuine/genuinely (Tier1A) cut from lessons 03 and 06 where used as hollow intensifiers. Diagram-block mermaid arrows (--> ), fenced code/CSV fixtures, quoted attributions (lesson 09's finance-team quote), and internal <!-- [VERIFY: ...] --> editorial comments (lessons 03, 10) were left untouched per the skill's flag-dont-fix carve-out for structured/quoted/code content — confirmed by reading each file in full before and after every edit (CLAUDE.md §4 truncation guard: no partial-context edits, no whole-file rewrites)."
    gate: "node scripts/lint-content.mjs content/courses/claude-code-for-business/lessons/*.md --json"
  - claim: post-edit-scores-avg-91-point-09-min-89-max-93-ten-of-eleven-at-or-above-90
    state: SHIPPED
    commit: profrod-site@2fd8c86188d2cb2a59de9d8e579f04a8776cf70d
    check: "node scripts/lint-content.mjs content/courses/claude-code-for-business/lessons/*.md --json run post-commit: summary {ok:true, avgScore:91, minScore:89, maxScore:93} (91.09 unrounded). Per-file after: 01=91 02=91 03=90 04=91 05=92 06=91 07=93 08=91 09=92 10=89 11=91. findings=[] on all 11 (zero must-pass rule violations). Full before/after table in the prose body below."
    gate: "node scripts/lint-content.mjs content/courses/claude-code-for-business/lessons/*.md --json"
  - claim: lesson-10-plateaus-honestly-at-89-structural-gap-not-a-wording-problem
    state: FINDING
    commit: "n/a — read-only diagnosis after the edit landed"
    check: "lesson 10 (from-demo-to-production-the-compliance-layer.md) dimensions after edit: seo=100 structure=95 richness=93 media=75 engagement=85 craft=80. All genuine prose em-dashes fixed (verified: only mermaid --> arrows and one internal VERIFY comment remain, both correctly excluded from AI-writing scope). No nextAction beyond the now-false-positive em-dash-rate flag was surfaced by the linter, meaning richness(93)/media(75) gaps have no prose-level fix available — the charter's own predicted plateau shape (structural richness/media gap the prose skill can't fix, e.g. a missing diagram or checkpoint). Capped at one genuine attempt per the content-lint-loop iteration-cap guidance; did not grind further or invent a block to move the score."
    gate: "node scripts/lint-content.mjs content/courses/claude-code-for-business/lessons/10-from-demo-to-production-the-compliance-layer.md --json"
  - claim: em-dash-rate-rule-has-a-structural-false-positive-on-mermaid-diagram-arrows-and-inline-cli-flags
    state: FINDING
    commit: "n/a — read-only tool diagnosis, scripts/content-tools/ai-writing-lint.mjs:149-172 read this session"
    check: "checkEmDashRate() in scripts/content-tools/ai-writing-lint.mjs strips only code-FENCE marker lines (line 155), not fenced-block bodies, inline code spans, or mermaid diagram bodies inside :::diagram fences. Reproduced directly: node -e regex-matching the same (?<!-)--(?!-) pattern against content/courses/claude-code-for-business/lessons/01-reframe-from-chatbot-to-coworker.md post-edit finds 0 prose hits but 5 mermaid --> arrow hits, matching the linter's reported '5 total'. All 11 files in this course carry :::diagram blocks, so every file's craft dimension is capped by this false-positive floor regardless of prose quality. Not fixed per charter (fixing the diagram syntax to dodge the count would be editing content to game a metric, banned by content-lint-loop's own rule, and would risk breaking the diagram); not fixed in the tool either, since scripts/ is outside this content-editing stream's charter. Recorded for the tool's owner to fix (strip :::diagram bodies and inline code spans from checkEmDashRate's scan, matching stripCodeAndQuotes()'s existing carve-outs used elsewhere in the same file)."
    gate: "node -e reproduction script against ai-writing-lint.mjs's exact checkEmDashRate regex, run this session against 01-reframe-from-chatbot-to-coworker.md and 03-why-claude-code-not-the-chat-app.md"
  - claim: pre-existing-checkpoint-options-comma-collision-bug-in-lessons-02-and-10-not-introduced-this-session-not-fixed
    state: FINDING
    commit: "n/a — read-only diagnosis; the affected options= strings predate this session's edits"
    check: "src/components/content/markdown/useMarkdownComponents.tsx and scripts/content-lint/rules/directives.mjs:82-84 both split a :::checkpoint's options attribute on a bare comma with no escaping. Lesson 02's checkpoint (terminal-first-run) and lesson 10's checkpoint (works-council-trigger) each have a comma INSIDE one option's own text, verified against my own initial full Read of both files before any edit landed on those lines — the extra commas were already there, not introduced by my colon-for-em-dash substitutions. Simulated the exact split(',') logic post-edit: lesson 02 -> 6 array elements instead of 3, lesson 10 -> 4 instead of 3; both still pass the linter's directive/checkpoint-answer range check (answer index still < array length) so this renders wrong in the UI without failing any automated gate. Per the charter's circle-of-control rule (fix only AI-writing issues, record everything else), left unfixed and reported here for a content-structure or engineering stream to correct — the safe fix is replacing the intra-option comma with a colon or semicolon, matching the pattern already used correctly in the other 9 lessons' checkpoints edited this session."
    gate: "python3 script simulating options.split(',') against both files' raw options= attribute text, run this session"
  - claim: make-verify-green-at-close-of-session
    state: SHIPPED
    commit: profrod-site@2fd8c86188d2cb2a59de9d8e579f04a8776cf70d
    check: "make verify -> exit 0, tail line 'verify complete — safe to deploy', all 9 stages passed including gates (boundary/vendor/fonts/scripts/route-meta/images/lint-content), lint, typecheck, test, build, discovery, client deps, js budget, content-ready. Note: an initial make verify run pre-commit failed at check-webp on a PRE-EXISTING stale public/rod-headshot-128.webp unrelated to this course (confirmed via git log -- that path showing last change 2026-08-09, commit 6e7dc2a, and git status/diff empty on that path both before and after my content edits) — the same finding independently reached by CONTENT-QUALITY-SOW-2. This repo's pre-commit hook regenerated the stale webp as a side effect of committing the 11 lesson files, and the second make verify run this session (post-commit) passed clean with no special handling from this stream."
    gate: "make verify"
  - claim: make-lint-content-green-repo-wide
    state: SHIPPED
    commit: profrod-site@2fd8c86188d2cb2a59de9d8e579f04a8776cf70d
    check: "make lint-content -> exit 0, tail line 'content-lint: 124 files  avg 82  min 48  max 95', all 124 files (including this course's 11) individually clear their pack floor; this course's 11 alone: 'content-lint: 11 files  avg 91  min 89  max 93' printed directly in the pre-commit hook's own lint-content run on the staged files"
    gate: "make lint-content"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW-6: claude-code-for-business — avoid-ai-writing edit pass, all 11 lessons

Rev f of the `content-quality` stream, sixth SOW in the chain. Closes out my chartered scope:
the `claude-code-for-business` course, 11 lesson files under
`content/courses/claude-code-for-business/lessons/`. `SHIPPED`: real edits landed
(unlike SOW-2 and SOW-5's already-clean findings), the course average moved, and `make
verify`/`make lint-content` are green.

## 0 — Boot and inbox

Boot ran from `/Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a8d54a90b514b7026`,
a pre-provisioned worktree on branch `worktree-agent-a8d54a90b514b7026`, base HEAD `b91b877`
(the two commits landing the avoid-ai-writing skill and the ai-writing-lint engine, per
`RULING-057`). Inbox for `content-quality` was empty — no open ruling requests, nothing
answered — at session start. `zeo --locate content-quality` was re-run three times across the
session (before the pipeline, mid-session, and immediately before filing) precisely because the
charter warned five sibling agents are running this same charter on other courses in parallel;
`n` moved from 2 to 4 to 6 across those three checks, confirming the warning was live and correct
to heed rather than assume.

## 1 — The pipeline, as run

Per lesson file: read in full, apply avoid-ai-writing in edit mode (Edit tool, minimal targeted
spans, never a whole-file rewrite), re-lint with `node scripts/lint-content.mjs <path> --json`,
read `findings` then `nextActions`, fix what's cheap and honest, stop at 90+ or a genuine
plateau. Every file was read in full before any edit (CLAUDE.md §4's truncation guard) and
re-read after editing (the skill's own edit-mode verification step) — confirmed via the Read
tool's file-state tracking, no partial-context edits.

**The dominant finding, confirmed within the first two files and then systematic across all 11:**
every lesson carries a `:::diagram{...}` mermaid block, and `ai-writing-lint.mjs`'s
`checkEmDashRate()` (lines 149-172) does not strip fenced-block bodies or inline code spans
before scanning for the double-hyphen substitute pattern — only the fence marker lines
themselves. Mermaid's `-->` arrow syntax and inline code like `` `claude --version` `` both trip
the same regex a real em-dash-splice would. This means **every file in this course has an
unfixable residual "em-dash-rate" nextAction** no matter how clean the prose is, because 100% of
the residual hits after my edits are diagram arrows or code spans, verified line-by-line for
lessons 01, 02, and 03 by reproducing the linter's exact regex in a standalone script (ledger
entry above). I did not chase this to zero: doing so would mean rewriting mermaid arrow syntax
or stripping CLI flag examples, which is editing content to dodge a tool artifact, not fixing an
AI-ism — exactly what `content-lint-loop`'s "never edit to game the metric" rule forbids. This is
recorded as a tool finding for whoever owns `scripts/content-tools/ai-writing-lint.mjs` to fix
(the same carve-out pattern already exists in the same file's `stripCodeAndQuotes()`, just not
wired into `checkEmDashRate`).

## 2 — Before / after score table

| # | Lesson | Before | After | Δ | Status |
|---|---|---|---|---|---|
| 01 | reframe-from-chatbot-to-coworker | 91 | 91 | 0 | at target, em-dash splices fixed, craft cap is diagram-arrow false positive |
| 02 | your-first-five-minutes-setup | 91 | 91 | 0 | at target, em-dash splices fixed; "unpacking" kept (literal installer-extraction sense, not the AI-ism metaphor) |
| 03 | why-claude-code-not-the-chat-app | 89 | 90 | +1 | cleared target, genuine/genuinely cut, em-dash splices fixed |
| 04 | five-practices-one-mindset | 91 | 91 | 0 | at target, minor em-dash fixes |
| 05 | practice-01-brief-before-you-delegate | 92 | 92 | 0 | at target, em-dash splices fixed |
| 06 | practice-02-right-size-the-task | 91 | 91 | 0 | at target, genuine/genuinely cut, em-dash splices fixed |
| 07 | practice-03-demand-evidence-not-assurances | 93 | 93 | 0 | at target, heaviest edit (17 em-dash fixes across CSV-adjacent prose, CSV fixtures untouched) |
| 08 | practice-04-durable-instructions-reusable-workflows | 91 | 91 | 0 | at target, em-dash splices fixed around code-fence content, fences untouched |
| 09 | practice-05-drafted-not-sent | 92 | 92 | 0 | at target, quoted attribution's em dash correctly left alone |
| 10 | from-demo-to-production-the-compliance-layer | 89 | 89 | 0 | **plateau** — all prose em-dashes fixed, gap is richness(93)/media(75), not wording |
| 11 | your-monday-morning-plan | 91 | 91 | 0 | at target, em-dash splices fixed |
| **avg** | | **91.0** | **91.09** | **+0.09** | 10/11 at or above 90; 1 documented plateau |

Course-level: `node scripts/lint-content.mjs content/courses/claude-code-for-business/lessons/*.md --json`
→ `{"ok": true, "avgScore": 91, "minScore": 89, "maxScore": 93}`, `findings: []` on every file.

## 3 — The one plateau: lesson 10

`from-demo-to-production-the-compliance-layer.md` sits at 89, one point under the house publish
target, after a genuine full pass (13 prose em-dash fixes, confirmed zero remaining prose
em-dashes — only mermaid arrows and one internal `<!-- [VERIFY: ...] -->` editorial comment
remain). Its dimension breakdown: `seo=100 structure=95 richness=93 media=75 engagement=85
craft=80`. The linter surfaced no `nextAction` beyond the em-dash false positive already
addressed, meaning there is no cheap, honest prose fix left — the gap is `richness`/`media`,
which per the charter's own prediction means "usually a structural richness/media gap the prose
skill can't fix, e.g. missing a diagram or checkpoint." This file already has a `:::diagram` and
a `:::checkpoint`; closing the gap further would mean adding more structural content (another
diagram, another block), which is out of this stream's charter (avoid-ai-writing + lint-loop, not
content authoring) and risks inventing material to hit a number. Stopped here per the
content-lint-loop iteration cap rather than grinding.

## 4 — Two structural findings, not fixed, per circle-of-control

**(a) The em-dash-rate mermaid/code-span false positive** (ledger entry above) affects all 11
files' `craft` dimension ceiling in this course and is very likely present in every other course
in this charter too, since `:::diagram` is a standard block across the site's course content.
This is a tool bug in `scripts/content-tools/ai-writing-lint.mjs`, not a content defect — flagged
for the tool's owner, not fixed by this content-editing stream.

**(b) A pre-existing `:::checkpoint options=` comma-collision bug** in lessons 02 and 10, present
before this session touched either file (verified against my own initial full Read of both,
taken before any edit landed on the affected line). Both `useMarkdownComponents.tsx` and
`scripts/content-lint/rules/directives.mjs` split `options` on a bare comma with no escaping;
both affected options strings have a comma inside one option's own text, which silently
over-splits the quiz into more choices than intended without failing any automated gate (the
`answer` index stays in-range regardless of the extra splits). I did not fix this — it is a
content-structure/rendering defect, not an AI-writing style issue, and is exactly the kind of
"factual error, broken block, or structural defect unrelated to AI-writing style" the charter
says to record, not silently fix. The safe fix (replace the intra-option comma with a colon,
matching the pattern I used correctly in the other 9 checkpoints I touched this session) is
described in the ledger entry for whoever picks this up.

## 5 — Verification

- `make verify`: initially red at `check-webp` on a stale `public/rod-headshot-128.webp`,
  confirmed pre-existing (last touched 2026-08-09, commit `6e7dc2a`, untouched by this session's
  diff both before and after) and independently found by `CONTENT-QUALITY-SOW-2`. This repo's
  pre-commit hook regenerated the asset as a side effect of committing the 11 lesson files; a
  second `make verify` run post-commit passed clean end to end (`verify complete — safe to
  deploy`), so the close-out state is genuinely green, not caveated.
- `make lint-content`: exit 0, `124 files avg 82 min 48 max 95` repo-wide; this course's 11 files
  print their own `11 files avg 91 min 89 max 93` line within that same run.
- `git diff --cached --name-only` was printed and checked before every commit; only the 11
  lesson files under this course's `lessons/` dir were ever staged. No other course's directory,
  and no `_course.md`, was touched this session.

## 6 — Resume pointer

This course's chartered scope is complete (`restaufwand: 0`). Nothing carries forward for this
course specifically. The two structural findings in §4 are addressable by a future content-
structure or tooling stream, not by a re-run of this same avoid-ai-writing pass — re-running
`avoid-ai-writing` on these 11 files again would find nothing new (findings are already empty,
scores are stable, and the residual em-dash nextAction is a confirmed tool false positive, not
unaddressed prose).

**Channel audit:** all decisions and findings this session are filed in this SOW; none are only
in chat. No ruling was requested — no fork or ambiguity required Master's judgment this session.

**Worktree:** `/Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a8d54a90b514b7026`
**Branch:** `worktree-agent-a8d54a90b514b7026`
**Commit:** `profrod-site@2fd8c86188d2cb2a59de9d8e579f04a8776cf70d`

— content-quality stream, 2026-08-17
