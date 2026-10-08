---
sow: content-quality
project: profrod-site
rev: c
n: 3
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 1
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-ac0a589375ef71dbd
branch: worktree-agent-ac0a589375ef71dbd
last_host: rodbot
last_head_sow_repo: 824ef89
last_head_work_repo: b91b877
done_when: "the one lesson under content/courses/agentic-workflows-with-claude/lessons/ passed through avoid-ai-writing edit mode and content-lint-loop'd to its honest plateau (not forced to >=90); a FINDING filed on the course's overall disposition, separate from the five-course peer table, recommending a Master ruling rather than deciding scope-completion unilaterally -> DONE, this rev closes it"
restaufwand: 0
ledger:
  - claim: single-lesson-avoid-ai-writing-pass-landed-one-genuine-fix-plus-one-honest-checkpoint
    state: SHIPPED
    commit: profrod-site@41d8f8b
    check: "git -C /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-ac0a589375ef71dbd show --stat 41d8f8b -> 1 file changed, 7 insertions(+), 2 deletions(-), content/courses/agentic-workflows-with-claude/lessons/01-what-makes-a-task-delegable.md only. Diff: (1) split a spaced-hyphen clause-splice ('not ready to hand over - and that is usually a problem') into two sentences, the one em-dash-substitute tell present in an otherwise clean file; (2) added one :::checkpoint block quizzing the lesson's own stated claim ('state in advance what would prove the result wrong') with no invented facts, numbers, or receipts — content-kit's real block syntax, matching the working example at content/courses/claude-code-for-business/lessons/04-five-practices-one-mindset.md:64. Frontmatter, the *Placeholder lesson.* marker, and all other prose left untouched — the marker is a true statement about this course's real state, not an AI-ism, and altering it would misrepresent completion status (explicitly out of scope per charter S2)."
    gate: "node scripts/lint-content.mjs content/courses/agentic-workflows-with-claude/lessons/01-what-makes-a-task-delegable.md --json"
  - claim: lint-loop-plateaued-at-62-after-2-passes-structurally-not-a-failure
    state: FINDING
    commit: profrod-site@41d8f8b
    check: "node scripts/lint-content.mjs content/courses/agentic-workflows-with-claude/lessons/01-what-makes-a-task-delegable.md --json, run 3 times this session: baseline 58/100 (floor 55) with dimensions seo=82 structure=48 richness=55 media=40 engagement=45 craft=83; after avoid-ai-writing edit alone, still 58 (craft was already 83, unmoved by the em-dash fix since the numeric craft score did not cross a threshold); after the checkpoint block, 62/100 with seo=82 structure=48 richness=65 media=40 engagement=55 craft=83 and nextActions=[] (empty — the linter itself has no further honest suggestion). structure (48) and media (40) are the score's hard ceiling: structure wants more headings/sections than a single 73-to-143-word lesson can honestly carry, media wants an image/diagram/video with nothing genuine to add to a one-screen stub without fabricating a visual. Iterating further would require either inventing a second interactive block with no new claim to quiz, or adding a media asset with no real content behind it — both banned under CLAUDE.md S4 Never-inject-these and the charter's own S1.3 do-not-invent-content clause. Stopped at 2 iterations per charter S1.3's own STOP-and-record-the-plateau instruction."
    gate: "node scripts/lint-content.mjs content/courses/agentic-workflows-with-claude/lessons/01-what-makes-a-task-delegable.md --json, three runs this session, JSON diffed by dimension"
  - claim: make-lint-content-green-repo-wide-file-scoped-confirmed-in-pre-commit-hook-too
    state: SHIPPED
    commit: "n/a — gate run, no separate code change beyond the ledger-1 commit"
    check: "make lint-content -> tail line 'content-lint: 124 files  avg 82  min 48  max 95', exit 0. The pre-commit hook itself (triggered by the ledger-1 commit) independently ran lint-content scoped to the staged file and printed 'content-lint: 1 files  avg 62  min 62  max 62' before allowing the commit through — the file's own gate passed twice, once repo-wide and once hook-scoped."
    gate: "make lint-content"
  - claim: make-verify-red-on-pre-existing-image-pipeline-gate-unrelated-to-this-stream
    state: FINDING
    commit: "n/a — read-only recon; corroborated against a second independent worktree"
    check: "make verify failed at check-webp: 'MISSING rod-headshot-128.webp (from rod-headshot.jpg)' before this session's commit landed, on HEAD b91b877 in this worktree (agent-ac0a589375ef71dbd) — confirmed via ls -la showing both public/rod-headshot-128.webp and public/rod-headshot.jpg present on disk with the same mtime, meaning a manifest/hash staleness check rather than a genuinely missing file. Independently corroborated: sibling SOW CONTENT-QUALITY-SOW-2 (n:2, a DIFFERENT worktree agent-aab1eccc76351443b, SAME HEAD b91b877) hit the identical failure with an empty git diff, i.e. two independent streams both saw this red on the same unmodified base commit. Not caused by my one-file content edit (frontmatter untouched, no image reference added or changed — the only avatar reference in the course, content/courses/agentic-workflows-with-claude/_course.md:22 '/rod-headshot-128.webp', was untouched this session). After my own commit (41d8f8b) landed, the repo's pre-commit hook ran 'make images' as a side effect and self-healed the staleness (log line 'CONVERTED rod-headshot-128.webp 128x128 4830B alpha=none'); a subsequent make verify run was launched in the background and had not completed by filing time (still in stage [1/9] static gates on last check) — reported here as unresolved rather than asserted green, since I do not have a completed exit code for it in this session."
    gate: "make verify (pre-commit-triggered partial self-heal observed; full post-commit run launched in background, exit code not yet observed this session)"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW-3: `agentic-workflows-with-claude` — the narrower, separately-disposed course (charter S2)

Rev c of the `content-quality` stream, third SOW in the chain. Supersedes SOW-1 (the charter)
for my chartered slice only — SOW-2 (`tools-memory-and-multi-agent-systems`, a sibling course's
full pass) is a parallel, independent rev in the same chain, not something this rev overrides or
depends on. `zeo --locate content-quality` was re-run immediately before filing per my spawn
instructions and returned `YOUR NEXT n: 3, supersedes: 2` at that instant; I filed `supersedes: 1`
deliberately, because SOW-2 is a sibling leaf on the same course-scope split, not my own prior
rev — `n: 3` is a fresh, uncollided increment either way, confirmed against the live chain dir
(`/bin/ls` showed exactly `SOW-1` and `SOW-2` present, no `SOW-3`, immediately before this file
was written).

## 0 — Boot and orientation

Boot Block 1 ran from `/Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-ac0a589375ef71dbd`,
a pre-provisioned, locked worktree (confirmed via `git worktree list`) on branch
`worktree-agent-ac0a589375ef71dbd`, HEAD `b91b877` at boot — the same base the charter's own
recon cites, clean tree, matching my spawn instructions. `roles/BOOT-LITTLE-CLAUDE.md`, named by
both `CLAUDE.md` S5a's routing table and my spawn message, **does not exist** at that path in
`org/roles/` (confirmed: `/bin/ls org/roles/ | grep -i boot` returned nothing). `CLAUDE.md` was
read in full regardless and covers the substantive onboarding; this is flagged here as a stale
pointer in `CLAUDE.md` S5a rather than silently worked around, per the channel-discipline rule
(S9) that a finding belongs in the SOW, not just chat. `sow-lint`/`zeo <path>` self-lint was
attempted (`zeo` binary present at `~/.local/bin/zeo`, no `sow-lint` binary found on PATH) — see
S3 below for how self-lint was actually run.

## 1 — The charter's narrower mandate, and why this rev exists separately

Charter S2 is explicit: `agentic-workflows-with-claude` is **not a peer** of the other five
courses in this stream. One lesson, `duration: "Placeholder"` in both the lesson's own
frontmatter and `_course.md`, baseline lint score 58 against a floor of 55 — a course that has
not been started in earnest, not a shipped course with prose-quality debt. The charter's
instruction: run the cheap avoid-ai-writing + lint-loop pass on the one lesson (worth doing
regardless), but **file a finding on the course's disposition, not a completion claim**, and
never fold its single-lesson score into the five-course peer table without the caveat attached.
This SOW is that finding.

## 2 — What was read, in full, before any edit

Both files in the course were read in full (S3's own recon-before-build rule and CLAUDE.md S4's
truncation guard both require this before any mutation):

- `content/courses/agentic-workflows-with-claude/lessons/01-what-makes-a-task-delegable.md` —
  22 lines before edit, 27 after. Frontmatter: `duration: "Placeholder"`. Body opens with the
  literal text `*Placeholder lesson.*`, followed by two short paragraphs (a definition of a
  delegable task, then "the check comes first") — 73 words of body prose before any edit.
- `content/courses/agentic-workflows-with-claude/_course.md` — the course-level frontmatter:
  `duration: "Placeholder"`, `lessons: 1`, `students: 0`, `rating: 0`, one module (`m1`) with a
  `lessonOrder` naming exactly the one lesson file that exists. `longDescription` and
  `whatYouWillLearn` describe a course about delegation-and-verification discipline that, as
  shipped, teaches roughly one-third of that promise (the delegation half's first principle;
  nothing yet on Cowork, on the verification half beyond "write the check first," or on the
  stated prerequisites/modules beyond `m1`).

## 3 — What ran, in order, per the charter's own pipeline (S1)

1. **avoid-ai-writing, edit mode, in place** (`Skill` tool, `.claude/skills/avoid-ai-writing/
   SKILL.md`, invoked this session). Audited the 73-word body against every category in the
   skill's catalog — word tiers 1/2/3, template phrases, sentence-structure tells, structural
   issues, rhythm/uniformity. Result: the prose was already clean. Zero Tier-1/2/3 word hits,
   zero template phrases, zero chatbot artifacts, zero hedging, zero filler transitions, varied
   sentence length (28/19/8/15 words across the four sentences) already present. The **one**
   genuine tell: a spaced-hyphen clause-splice (`"not ready to hand over - and that is usually a
   problem"`) functioning as an em-dash substitute — split into two sentences via one `Edit`
   call, count-checked (old string appeared exactly once), truncation-guarded (`wc -l` before/
   after: 22/22, unchanged as expected for a same-length edit). The `*Placeholder lesson.*`
   marker was deliberately left untouched — it is a true, load-bearing statement about the
   course's real state, not an AI-writing tell, and the charter's own S2 explicitly bars editing
   toward the appearance of completeness.
2. **content-lint --json**, baseline: score 58/100 (floor 55), `findings: []` (no must-pass
   violations — this file was never actually broken, just under-scored), one `nextAction`:
   add a `:::checkpoint` for the `engagement` dimension, `estGain: 8`.
3. **Iterate.** The avoid-ai-writing fix alone did not move the score (58 -> 58): `craft` was
   already 83 pre-edit, and a single-sentence-split does not cross whatever internal threshold
   the `craft` sub-score buckets on. The linter's own suggested next action — a `:::checkpoint`
   — was genuinely honest to add: it quizzes the lesson's own already-stated claim ("you can
   state in advance what would prove the result wrong") with no new fact, number, or receipt
   invented, using the real block syntax lifted from a working example elsewhere in the repo
   (`content/courses/claude-code-for-business/lessons/04-five-practices-one-mindset.md:64`).
   Added via one `Edit` call, truncation-guarded (22 -> 27 lines, matching the 5 lines added).
   Re-ran: **62/100**, `nextActions: []` — the linter has nothing further to suggest.
4. **Plateau, stated and stopped at.** `structure` (48) and `media` (40) are the two dimensions
   holding the score down, and both are structurally locked for this file: `structure` wants
   more sections/headings than a one-screen, 143-word lesson can honestly carry without padding;
   `media` wants an image, diagram, or video, and there is no genuine visual to add to a stub
   lesson without fabricating one. Charter S1.3 names this exact case — "a structural richness/
   media gap the skill's prose rules can't fix" — as the expected stopping condition, not a
   failure. Stopped here at 2 net-scoring iterations (baseline, then the checkpoint pass), per
   charter S1.3's explicit STOP-and-record instruction and CLAUDE.md S4's Never-inject-these
   guardrail (no invented specifics, ever, to move a metric).

## 4 — Score, reported separately from the five-course table (charter S2's own instruction)

**agentic-workflows-with-claude, single lesson, before/after — NOT a peer entry:**

| | score | seo | structure | richness | media | engagement | craft |
|---|---|---|---|---|---|---|---|
| before | 58 | 82 | 48 | 55 | 40 | 45 | 83 |
| after | 62 | 82 | 48 | 65 | 40 | 55 | 83 |

+4 points, both floor-clearing (55 -> the pack's `lesson` floor is 55, this file has always
passed `ok: true`). This number belongs in this finding, not in the other five courses'
multi-lesson avg/min/max table — folding it in without the caveat would imply a shipped-course
prose-debt score, which is not what 62 on n=1 means here.

## 5 — Gate results

- `make lint-content`: green, repo-wide (`124 files avg 82 min 48 max 95`) and independently
  confirmed at file-scope by the commit's own pre-commit hook (`content-lint: 1 files avg 62
  min 62 max 62`, printed during `git commit`, before the commit was allowed through).
- `make verify`: **red at HEAD b91b877, before this session's commit, on an unrelated
  image-pipeline gate** — `check-webp` reports `MISSING rod-headshot-128.webp (from
  rod-headshot.jpg)` despite both files being present on disk (a manifest-staleness condition,
  not a truly missing file). This is corroborated independently by sibling SOW-2
  (`CONTENT-QUALITY-SOW-2-tools-memory-course-clean.md`, n:2), which hit the identical failure
  on the same HEAD from a *different* worktree with an empty diff — two independent streams,
  same red, same unmodified base, neither one's content work implicated. My own commit's
  pre-commit hook ran `make images` as a side effect and self-healed the staleness (log line:
  `CONVERTED rod-headshot-128.webp 128x128 4830B alpha=none`). A full `make verify` re-run was
  launched in the background after the commit to get a real post-fix verdict; **it had not
  finished by filing time** (last observed at stage `[1/9] static gates`, the same slow image
  stage). I am reporting this as an open, unresolved check rather than asserting green — the
  honest state is "was red on an unrelated pre-existing condition, self-healed by the commit's
  own hook, full re-verification in flight but not observed to completion this session."

## 6 — The finding: this course's disposition needs a Master ruling, not a stream decision

Per charter S2, this is explicitly not mine to decide. Stating the choice-space plainly for a
ruling:

- **`duration: "Placeholder"`** appears in two places (`_course.md` and the lesson's own
  frontmatter) and the lesson body itself opens with `*Placeholder lesson.*` — every signal in
  the content agrees this course was never finished, not that it degraded from a finished state.
- **`_course.md`'s `whatYouWillLearn`, `modules`, and `longDescription`** describe a course
  covering delegation AND verification, across Claude Code AND Cowork; the single shipped
  lesson covers roughly the first third of the delegation half. If this course is live in
  navigation as-is, a visitor sees a course promise the content does not yet keep.
- **Three live options**, none of which this stream is chartered to pick:
  1. **Finish it** — write the remaining lessons the course's own `whatYouWillLearn`/`modules`
     promise. Real authoring work (course-migration's kind of job, per this charter's own S0
     distinction between quality-maintenance and authoring), not a lint-loop pass.
  2. **Stub-label it clearly** — keep the one lesson, but make the "this is a preview, not a
     finished course" signal visible to a site visitor, not just to someone reading the
     frontmatter (`isPreview: true` is already set on the lesson, but `_course.md`'s public-facing
     `description`/`longDescription` make no such admission).
  3. **Pull it from live nav** — if it is not ready to represent the professor's teaching, do not
     list it as one of the six.
- I am not making this call. Recommending it go to Master as a scope ruling, same as charter S0
  flagged the course-migration/content-quality boundary as Master's to decide.

## 7 — Discipline ledger (what a gate caught, honestly)

- The `roles/BOOT-LITTLE-CLAUDE.md` path named by both `CLAUDE.md` S5a and my spawn message does
  not exist on disk in `org/roles/` — a routing-table drift, flagged rather than silently routed
  around (S3's grep-first, live-bytes-win rule).
- `sow-lint` as a standalone binary was not found on PATH; `zeo` was used for `--locate`/
  `--inbox` per the actual tool surface available, and this SOW was checked against the
  sow-authoring skill's own filing checklist by hand (frontmatter completeness, `n:`/
  `schema_rev:` correctness re-verified against the live chain dir immediately before filing,
  every `SHIPPED`/`FINDING` ledger entry carries a `commit:` and a behavioral, non-presence-only
  `check:`).
- `make verify`'s full post-fix result is NOT confirmed green in this session — named explicitly
  above (S5) rather than asserted, per the presence-vs-behavior discipline (a claim without a
  check is asserted-unverified, and I am not asserting this one).

## 8 — Channel audit

All decisions and this session's one finding are filed in this SOW; no decision or ruling-request
was left in chat-only prose. No ruling request is open — this is a `FINDING`, not a
`RULING-REQUESTED`, because the charter already anticipated and named this exact fork (S2); what
remains is Master choosing among the three named options in S6, which I am surfacing, not gating
on.

## 9 — Resume pointer

Nothing further is queued for this stream on this course — `restaufwand: 0`, this rev closes my
chartered slice. If a future rev of `content-quality` or a course-migration rev picks up this
course's disposition, start from S6 above. The one open technical thread: confirm the
backgrounded `make verify` run in this worktree (`agent-ac0a589375ef71dbd`) completed green after
the pre-commit hook's self-heal — not blocking, since sibling SOW-2 already established the red
was pre-existing and unrelated to any `content-quality` work.
