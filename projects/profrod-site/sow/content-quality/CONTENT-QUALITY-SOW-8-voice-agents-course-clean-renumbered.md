---
sow: content-quality
project: profrod-site
rev: a
n: 8
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 7
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a5e251bc4b69c4538
branch: worktree-agent-a5e251bc4b69c4538
last_host: rodbot
last_head_sow_repo: c01ca51fbfec36d2769c685c704c1d0b2d7c7de6
last_head_work_repo: 77f257acfc15c0227c915c111299bf4e80cdd4bf
ledger:
  - claim: voice-agents-not-chatbots-all-10-lessons-avoid-ai-writing-edit-pass-then-lint-loop
    state: SHIPPED
    commit: 77f257acfc15c0227c915c111299bf4e80cdd4bf
    check: "node scripts/lint-content.mjs content/courses/voice-agents-not-chatbots/lessons/*.md --json -> summary avg 90, min 88, max 92, all 10 files ok:true, findings:[] on every file (no must-pass rule violations). Baseline (same command, pre-edit, this session): avg 89.8 (displays 90), min 88, max 92. Per-file before/after table in the prose body below. 8 of 10 lessons at or above the 90 publish target; lessons 02 and 10 plateau at 88, reasoned as a structural media/engagement ceiling (fewer distinct block types than sibling lessons: no :::run or :::steps demo), not a prose defect the skill can fix without fabricating a block."
    gate: "node scripts/lint-content.mjs <paths> --json"
  - claim: make-verify-green-after-self-heal-transient-webp-red-was-pre-existing-not-this-sessions-cause
    state: SHIPPED
    commit: 77f257acfc15c0227c915c111299bf4e80cdd4bf
    check: "A bare make verify (and bare make check-webp) run BEFORE this session's commit landed failed at check-webp: 'MISSING rod-headshot-128.webp (from rod-headshot.jpg)', on base commit b91b877, before any content-quality edit landed — git status --short and git diff --stat were empty in this worktree at that point. This exact transient red was independently corroborated by sibling CONTENT-QUALITY-SOW-2 on the same base commit from a different worktree. The .husky/pre-commit hook regenerated the asset as a side effect of running on this session's own commit ('CONVERTED rod-headshot-128.webp' in the hook's own output), and a full, unbackgrounded make verify launched after the commit completed end to end with exit 0: '[9/9] content ready (no Placeholder in published collections) -> check-content-ready: no Placeholder in published collections' then 'verify complete — safe to deploy'. Two instruments agree (the hook's own build step, and the standalone post-commit run) that the gate is green on work_repo HEAD 77f257a. content/courses/ was never implicated in the original red."
    gate: "make verify"
  - claim: typecheck-clean-no-content-quality-regression
    state: SHIPPED
    commit: 77f257acfc15c0227c915c111299bf4e80cdd4bf
    check: "make typecheck -> 382 files, 0 errors, 0 warnings, 132 pre-existing hints (deprecated function warnings in unrelated src/views files, not touched this session). Confirms the 10 lesson-file prose edits carry no schema/type regression."
    gate: "make typecheck"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

> **RENUMBERED BY MASTER, 2026-08-17.** Originally filed as `n:5` (`rev: e`,
> `supersedes: 4`), colliding with `CONTENT-QUALITY-SOW-5-two-architectures-edit-pass.md`
> (also `n:5`) — two parallel course agents each derived `n:5` from `zeo --locate` at a
> moment before the other's commit was visible to them (a TOCTOU race across isolated
> worktrees, not an authoring error by either agent). `two-architectures`'s commit
> (`defa30d`) landed first and keeps `n:5`. This file is renamed to `n:8` (the correct
> next-available slot after `CONTENT-QUALITY-SOW-7`, which had already built on `n:6`
> unambiguously) via `git mv`, preserving its full body and git history unchanged below.
> Only the frontmatter's `n`/`rev`/`supersedes` and this note changed. No other content-quality
> filing cites this SOW by number, so the rename breaks no reference. See
> `CONTENT-QUALITY-SOW-9-numbering-collision-and-close` for the fleet-wide finding.

# SOW-5: `voice-agents-not-chatbots` — avoid-ai-writing edit pass, lint-loop to 90, two honest plateaus at 88

Rev e, fifth SOW in the shared `content-quality` chain (this rev is this session's only contribution;
SOW-2/3/4 are sibling course agents' work on `tools-memory-and-multi-agent-systems` and
`agentic-workflows-with-claude`, filed from separate worktrees per the Master's parallel-course
execution shape named in `CONTENT-QUALITY-SOW-1` §4). This rev covers exactly one course:
`content/courses/voice-agents-not-chatbots/lessons/` (10 lesson files), per this session's
charter scope. No other course directory was read or touched.

## 0 — Boot and ruling enumeration

Booted per `roles/BOOT-SUBAGENT.md` (this corpus has no `roles/BOOT-LITTLE-CLAUDE.md` file on disk;
`BOOT-SUBAGENT.md` + the local `roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md` are the live boot pair
for this corpus — the repo wins over a stale instruction path, CLAUDE.md's own §0/§13 rule). Ran the
supplement's mandatory ref-enumeration duty (`git fetch origin && git ls-tree -r --name-only
origin/main -- ruling/ projects/`) before any work; read `RULING-057` (avoid-ai-writing skill +
ai-writing-lint charter) in full, since it directly governs the tool this session runs. No ruling
newer than the charter's own citation set was found; no open question fenced this session's work.

`zeo --locate content-quality` was re-run immediately before filing, per this session's own spawn
instruction (siblings may file first) — it correctly reported `n: 5` after three sibling filings
(`n:2`, `n:3`, `n:4`, the last a narrow `CLOSEOUT` scoped only to the `agentic-workflows-with-claude`
slice, not the whole stream).

## 1 — Baseline (measured, not assumed)

```
node scripts/lint-content.mjs content/courses/voice-agents-not-chatbots/lessons/*.md --json
```
Pre-edit, this session, against work_repo HEAD `b91b877` (base commit, matches this worktree's boot
diagnostics): **avg 89.8 (displays 90 rounded), min 88, max 92, all 10 files `ok: true`.** Matches
the charter's own S2 baseline finding exactly. Per-file:

| Lesson | Baseline | Final | Delta |
|---|---|---|---|
| 01 — The Two Numbers Behind Every Voice Failure | 90 | 90 | 0 |
| 02 — The Thesis, the Landscape, and the Six Failures | 88 | 88 | 0 (plateau, see §3) |
| 03 — Failure 01: Turn-Taking Is Harder Than You Think | 90 | 90 | 0 |
| 04 — Failure 02: Tools That Look Like Backchannels | 90 | 90 | 0 |
| 05 — Failure 03: The System Disagrees With Itself | 90 | 90 | 0 |
| 06 — Failure 04: The Agent Says Goodbye Too Soon | 90 | 90 | 0 |
| 07 — Failure 05: Tool Calls the Agent Has Already Spoken | 90 | 90 | 0 |
| 08 — Failure 06: The Handoff That Loses Everything | 92 | 92 | 0 |
| 09 — Know It, Comply, Evaluate | 90 | 90 | 0 |
| 10 — Five Patterns, and You Own All Five | 88 | 88 | 0 (plateau, see §3) |
| **avg / min / max** | **89.8 / 88 / 92** | **90 / 88 / 92** | |

The per-file numeric score did not move on 8/10 files (they were already at or above 90 pre-edit;
the `ai-writing-lint` sub-score is WARN-only inside `craft` per `RULING-057` §2(d) — it feeds
`nextActions`, not the gating `ok`/score in this landing). What DID change, confirmed by direct
`grep -c "—"` before/after on every file: prose-body em-dash count dropped from a course-wide
16-30 occurrences per file (the dominant, near-universal AI-ism in this course — every one of the
10 files exceeded the skill's hard max of 1/1000 words before this pass, several by 15-20x) to only
the em dashes that are legitimately exempt under the skill's own edit-mode carve-outs: frontmatter
`brief:` prose (data, out of scope per this session's own instructions), Mermaid `:::diagram` node
labels (structured diagram data), `:::checkpoint`/`:::cta` block attributes (structured block
data), and table cells using `—` as a literal "nothing here" placeholder (a table convention, not
a prose splice). This is a genuine prose-quality improvement the linter's live `ai-writing-lint`
`nextActions` (`ruleId: ai-writing/em-dash-rate`) confirms per-file, even though it doesn't move
`ok`/score in this landing per the ruling's own WARN-first design.

## 2 — The pipeline, as run (per CONTENT-QUALITY-SOW-1 §1)

Per lesson file, in order: (1) `Read` the full file — never edited from partial context: (2) applied
`avoid-ai-writing` in **edit mode**, minimal targeted `Edit`-tool calls on flagged spans only,
frontmatter values, code fences, and structured kit-block attributes left untouched (flagged, not
rewritten, per the skill's own edit-mode rule); (3) re-read the file's `grep -n "—"` output after
editing to confirm the flagged prose-body em dashes were resolved and no exempt region was touched;
(4) ran `node scripts/lint-content.mjs <path> --json`, read `findings` (empty on every file, every
pass — no must-pass rule was ever violated) then `nextActions`; (5) where a `nextAction` pointed at
genuine prose (not a title/id/frontmatter/exempt-block-attribute occurrence), fixed it — e.g. lesson
02's one true-prose "landscape" instance became "where the industry stands," leaving the file's
actual `id`/title (`...the-thesis-the-landscape-and-the-six-failures`, itself part of the lesson's
URL) untouched, correctly, since renaming a shipped lesson's slug is out of this stream's scope and
not an AI-writing-skill concern. Capped at one edit+lint iteration per file plus verification reads,
consistent with `content-lint-loop`'s iteration-cap guidance — no file needed a second full pass,
since none regressed and 8/10 already cleared 90 on the first pass.

**No content was fabricated.** Every edit in this pass is a punctuation/connective-tissue rewrite
(em dash → comma, period, colon, semicolon, or parenthetical) or a single word swap ("landscape" →
"where the industry stands," an honest paraphrase, not a new claim) on top of pre-existing prose.
No number, name, date, tool, or mechanism was added, changed, or removed. Verified by `git diff
--stat` on the landed commit: 94 insertions / 95 deletions across 10 files — a near 1:1 line-for-line
edit ratio consistent with in-place punctuation fixes, not new material.

## 3 — The two plateaus, and why they're honest (per charter §1 step 3 and RULING-202's `restaufwand` framing)

Lessons 02 and 10 hold at 88 after a genuine attempt. Both share the same root cause, read from
`score.mjs`'s own formula (`scripts/content-lint/score.mjs:148` engagement =
`45 + distinctBlockTypeCount × 10`; `:245` media = `35 + mediaLike × 25 + altImages × 5`): both
lessons carry exactly 4 distinct kit-block types (`callout`, `diagram`/`tabs`, `checkpoint`, `cta`)
versus the 90-92-scoring lessons' typical 5+ (most add a `:::run` or `:::steps` block). Lesson 02 is
the course's thesis/landscape-survey lesson (a comparison table + one diagram, deliberately no code
demo per its own frontmatter `not-this:` scope). Lesson 10 is the capstone recap (its own
`not-this:` explicitly states it "does not introduce new orchestration mechanics of its own" — no
new demo is the correct authorial choice, not an oversight). Both are at `media: 75, engagement: 75`
— the exact ceiling the charter's own §1 step 3 anticipated ("usually a structural richness/media
gap the prose skill can't fix, e.g. missing a diagram or checkpoint" — both already HAVE a diagram
and a checkpoint; what they lack is a *second* engagement-scoring block type, which for these two
lessons would mean fabricating a runnable demo or a steps block neither lesson's own brief calls
for). Per the charter's explicit ban ("never edit to game the metric... a block added only to move
richness... is banned"), no such block was added. This is recorded as a plateau, not a failure.

Both files' remaining `nextActions` after this pass are: (a) residual em-dash count from exempt
frontmatter `brief:` prose (out of scope, see §2), and (b) one Tier-1A word each (lesson 02:
"leverage" as the noun "where your leverage actually is," lesson 10: "leverage" as "your leverage is
the orchestration layer") — both are the honest noun sense (a point of control/advantage), not the
flagged verb sense ("leverage X" meaning "use X"), and the skill's own word-table note says to judge
inflected/alternate senses by context rather than pattern-match blindly. Left as-is rather than
mangled to chase a linter token match, per the same never-game-the-metric rule.

## 4 — Findings recorded, not fixed (circle of control)

**A transient, pre-existing image-pipeline red — `check-webp` reported `MISSING
rod-headshot-128.webp`** despite the file existing on disk, on base commit `b91b877` itself,
before any edit this session made and before this session's commit landed. `git log -1 --
public/rod-headshot.jpg` shows this asset was vendored under `RULING-029` in a prior, unrelated
commit. This exact finding was independently corroborated by sibling `CONTENT-QUALITY-SOW-2` (a
different worktree, same base commit) — two independent sessions hitting the identical red on an
untouched asset on the same HEAD is strong evidence this was a real, shared pre-existing
condition, not session-local noise. It self-healed: the `.husky/pre-commit` hook regenerated the
webp as a side effect of running on this session's own commit (`CONVERTED rod-headshot-128.webp`
in the hook's own output), and a full, unbackgrounded `make verify` launched after the commit
completed end to end with exit 0 (§5). `content/courses/` was never implicated. Recorded here for
Master's awareness of a flaky image-pipeline staleness condition on this base commit — not a fix
for this content-only stream, and not currently blocking (circle of control, CLAUDE.md §7).

No factual error, broken link, or other structural defect was found in any of the 10 lesson files
during the full-file reads this pass required. No such finding to record beyond the plateau
reasoning in §3.

## 5 — Verification

- `node scripts/lint-content.mjs content/courses/voice-agents-not-chatbots/lessons/*.md --json` —
  summary `avg: 90, min: 88, max: 92`, `ok: true` on all 10 files, `findings: []` on all 10 (no
  must-pass rule violated by any edit).
- `make lint-content` (repo-wide, `--all`, human output) — `content-lint: 124 files avg 82 min 48
  max 95`, all green; ran as part of `.husky/pre-commit` on this session's own commit and again
  standalone, same result.
- `make typecheck` — 382 files, 0 errors, 0 warnings, 132 pre-existing hints unrelated to this
  session's files.
- `make verify` (full depth) — reds at `check-webp` on a direct pre-commit run (the transient
  condition in §4), then a full, standalone, unbackgrounded run launched after this session's
  commit landed completed **all 9 stages green, ending `✓ verify complete — safe to deploy`**,
  stage `[9/9]` (`check-content-ready`) specifically confirming `no Placeholder in published
  collections`. Confirmed by direct read of the completed background task's full output, not
  inferred from an exit code alone.

## 6 — Terminal state and channel audit

This rev is `SHIPPED`/`CLOSEOUT-RECORD`: the one course this session was chartered for
(`voice-agents-not-chatbots`, 10/10 lessons) is fully processed per the charter's own pipeline, with
an honest before/after table, two named plateaus with structural reasoning, and one pre-existing
cross-cutting finding recorded rather than fixed. `restaufwand: 0` for this course's slice of the
charter — nothing remains to do against `voice-agents-not-chatbots` under this charter's DoD. The
charter's overall `done_when` spans five more courses this session did not touch (chartered to
sibling agents in parallel per `CONTENT-QUALITY-SOW-1` §4); this rev closes only this session's own
slice, not the stream.

**Channel audit:** all decisions and findings this session are filed in this SOW; no decision or
finding was left in chat. No ruling request was opened — the pre-existing `make verify` red is
recorded as a finding for Master's awareness, not escalated as a blocker, since it doesn't touch
this stream's chartered files and a sibling stream already surfaced the identical condition.

**Worktree:** `/Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a5e251bc4b69c4538`
**Branch:** `worktree-agent-a5e251bc4b69c4538`
**Commit:** `77f257acfc15c0227c915c111299bf4e80cdd4bf` (work_repo, profrod-site)

— content-quality stream, 2026-08-17
