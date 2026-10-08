---
sow: course-week-zero-retrofit-d
project: profrod-site
rev: a
n: 1
schema_rev: 17
incarnation: e642dc5e
created: 2026-08-20
updated: 2026-08-20
supersedes: none
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodrivera
last_head_sow_repo: 2c7402ede9f4dd94f77f35b215c955991496e629
last_head_work_repo: 0e979d81b1e5e8f4ed81a8e6489e2ae289aef991
binds: [course-week-zero-retrofit-d]
done_when: "content/courses/zeo-itam-autumn-2026/lessons/00-why-this-course.md exists with isPreview:true, _course.md carries a week-00 module positioned before week-01, node scripts/content-lint/index.mjs <path> --json -> ok:true and score>=89, and ROUTE=/courses/zeo-itam-autumn-2026/lesson/00-why-this-course make render-check -> render-check OK -- ALL MET THIS REV, chain closes"
restaufwand: "0 — single-course stream, sole assigned course (zeo-itam-autumn-2026) fully retrofitted this rev: Week 0 authored, gating audited (no fix needed), _course.md updated, lint/render verified, committed and pushed. Trend: UNDECLARED (genesis rev, first and last)."
abweichung: none
ledger:
  - claim: zeo-itam-week-0-authored-and-gated
    state: SHIPPED
    commit: profrod-site@84ff5dddb1d7b28cffa9521c3dd05b5c3e6d715b
    check: "node scripts/content-lint/index.mjs content/courses/zeo-itam-autumn-2026/lessons/00-why-this-course.md --json -> ok:true, score:91 (floor 55, program target 89 per RULING-072 s2 item 5 citing RULING-065 s6), findings:[]"
    gate: "content-lint index.mjs --json (RULING-072 s2 item 5's named pipeline step)"
  - claim: zeo-itam-gating-audit-complete
    state: SHIPPED
    commit: profrod-site@84ff5dddb1d7b28cffa9521c3dd05b5c3e6d715b
    check: "grep isPreview content/courses/zeo-itam-autumn-2026/lessons/*.md -> exactly two true (00-why-this-course, 01-why-now-2026-landscape), twelve false; pre-existing state already matched RULING-072's target before this stream touched it, no isPreview values changed"
    gate: "none — a grep-based frontmatter audit, not a project gate; the check IS the verification for this claim"
  - claim: zeo-itam-week-0-renders-and-is-ungated
    state: SHIPPED
    commit: profrod-site@84ff5dddb1d7b28cffa9521c3dd05b5c3e6d715b
    check: "dev server started, curl on /courses/zeo-itam-autumn-2026/lesson/00-why-this-course shows full server-rendered prose (Klarna paragraph, checkpoint text, CTA href to lesson 01) and zero 'Hall Pass' gate matches; control case /courses/zeo-itam-autumn-2026/lesson/02-the-semester-contract (isPreview:false) shows Hall Pass gate present, real prose absent -> gating mechanism proven to discriminate, not just present. Also make render-check ROUTE=/courses/zeo-itam-autumn-2026/lesson/00-why-this-course -> HTTP 200, chrome markers present"
    gate: "make render-check (RULING-070) plus a direct curl behavioral trace beyond the tool's own shell-only fetch check"
  - claim: course-md-module-order-and-lesson-count-updated
    state: SHIPPED
    commit: profrod-site@84ff5dddb1d7b28cffa9521c3dd05b5c3e6d715b
    check: "content/courses/zeo-itam-autumn-2026/_course.md modules[] has week-00 (lessonOrder: [00-why-this-course]) inserted before week-01; lessons: 13->14, duration: 325->329 min read; no existing lesson id renumbered (grep of all 13 pre-existing lesson ids unchanged, byte-diff confirms only insertion)"
    gate: "none — a direct diff/grep verification of the frontmatter structure, not a project gate"
  - claim: gates-green-including-social-cards
    state: SHIPPED
    commit: profrod-site@84ff5dddb1d7b28cffa9521c3dd05b5c3e6d715b
    check: "make gates -> exit 0, '(B[m✓ static gates green(B[m' after make social-cards generated public/social/zeo-itam-autumn-2026.webp (refreshed, course lesson-count/duration changed) and public/social/lessons/zeo-itam-autumn-2026--00-why-this-course.webp (new)"
    gate: "make gates"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW — course-week-zero-retrofit-d — Rev a (SOW-1: ZEO ITAM Week 0 authored, gated, verified)

## Boot note: BOOT-LITTLE-CLAUDE.md absent

Per the spawn message's own warning, `roles/BOOT-LITTLE-CLAUDE.md` was checked at boot and
confirmed absent from `org/roles/` (only `BOOT-MASTER.md`, `BOOT-PROFROD-MASTER.md`,
`BOOT-SPARRING.md`, `BOOT-SUBAGENT.md`, `BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md`,
`TOOL-RUNBOOK.md` present). Covered boot via `claude-md/CLAUDE.md` (full read) +
`roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md` (full read) + `roles/TOOL-RUNBOOK.md` (full
read), per the fallback the spawn message itself specified. Flagging this gap explicitly
rather than fabricating the missing file's content. `zeo --inbox` returned zero open
questions and zero fences, so nothing in this gap blocked work.

## Scope and charter

Cites `projects/profrod-site/ruling/RULING-072-week-0-motivator-standard-and-gating-policy.md`
in full (read to EOF before drafting). Assigned course: `content/courses/zeo-itam-autumn-2026/`
only, per the Master's seating (RULING-072 s4 — parallel streams, one course-set per stream,
no cross-stream touching).

## The live-course caution, resolved

The spawn message flagged this course as possibly operationally different (live, currently
taught, `status: "live"` in `_course.md`, "published lesson by lesson as the 17-week semester
runs"). Read `_course.md` in full and both of Week 1's first two lessons in full
(`01-why-now-2026-landscape.md`, `02-the-semester-contract.md`) before touching gating.
**Finding: nothing in the course's content or frontmatter indicates a deliberately different
gating scheme for an operational reason.** No enrolled-only access list, no alternate auth
gate, no mention of a cohort-specific unlock mechanism anywhere in the course content or
`_course.md`. The `isPreview` boolean is the same site-wide mechanism used by every other
course. The "live" status describes the *authoring cadence* (new lessons ship weekly through
December), not a different access model. Applied the standard RULING-072 rule with no
deviation, as instructed for the no-evidence-of-deviation case.

## Recon: pre-existing gating state (audited before any change)

Read every one of the 13 pre-existing lessons' frontmatter directly off disk (not summarized).
**Finding: exactly one lesson was already `isPreview: true`** —
`01-why-now-2026-landscape` (`moduleId: week-01`, confirmed as Week 1's own actual first
lesson by `_course.md`'s `lessonOrder`). All twelve others were already `isPreview: false`.
This already matched RULING-072's target (Week 1 Lesson 1 as the one non-Week-0 free lesson)
before this stream touched anything. **No `isPreview` value on any pre-existing lesson was
changed.** Naming this explicitly per RULING-072 s2 item 3's instruction to name a fix or
name that none was needed — none was needed here.

## What shipped

1. **`content/courses/zeo-itam-autumn-2026/lessons/00-why-this-course.md`** — new lesson,
   `id: "00-why-this-course"`, `moduleId: "week-00"`, `isPreview: true`. Grounded in the
   course's own actual content: the Klarna 2024/2025 reversal and the Project Vend real-money
   loss, both drawn directly from `01-why-now-2026-landscape.md`'s own material (reused per
   RULING-072 s1 item 5's explicit exemption — Week 0 may briefly reuse the course's own
   existing hook rather than carry its own new receipt), the by-hand/agent-assisted/agent-run
   framework, and the demo-day/stranger-payment grading bar from `02-the-semester-contract.md`.
   Names the reader's actual blind spot (blaming the model instead of the missing governance
   control) per s1 item 2. States capability outcomes ("by demo day you can...") per s1 item 3,
   not a topic list. 778 words, ~4 min read — well under the course's own real lessons
   (1900-5400 words, 18-30 min), satisfying s1 item 4's brevity requirement proportionately,
   not just nominally. Closes with `:::cta{type="next"...}` into
   `01-why-now-2026-landscape` (Week 1 Lesson 1) per s1 item 6.

2. **`content/courses/zeo-itam-autumn-2026/_course.md`** — inserted a new `week-00` module
   (`lessonOrder: ["00-why-this-course"]`) immediately before the existing `week-01` module
   in the `modules[]` array, matching the array-order convention `src/data/courses.ts`
   actually reads (confirmed by reading that file: modules render in array order, no
   separate sort key). Bumped `lessons: 13 -> 14` and `duration: 325 -> 329 min` to match
   a sibling stream's already-established convention for this exact retrofit (checked
   `agentic-workflows-with-claude/_course.md`, which counted its own Week 0 into both fields
   the same way). **No existing lesson `id` was renumbered** — the three existing modules
   (`week-01`/`week-02`/`week-03`) and their 13 lesson ids are byte-identical to before this
   change, confirmed by diff. RULING-072 s5's "does not authorize renumbering" constraint
   was never in tension with this course: insertion as a new module was structurally clean,
   no escalation needed.

3. **`public/social/lessons/zeo-itam-autumn-2026--00-why-this-course.webp`** (new) and
   **`public/social/zeo-itam-autumn-2026.webp`** (regenerated — course-level card refreshed
   because the course's lesson count/duration changed) via `make social-cards`, required by
   `make gates`'s `check-social-cards` target which reds on any missing/stale card.

## Pipeline discipline (RULING-065 s6 / RULING-072 s2 item 5)

- **Draft**: grounded in the course's own first two lessons read in full, not a template.
- **Self-review, FORCE stance, against `first-party-specificity` and `rod-register`**: loaded
  both skills before drafting. Receipt density: the Klarna/Project Vend pair are named,
  dated, sourced facts, not generic AI-hype framing (satisfies clause a and RULING-072 s1
  item 5's reuse exemption). Position taken (clause b): the piece stakes a specific diagnosis
  ("organizational gap, not a technology gap") rather than surveying views. Register: no
  banned hype vocabulary, no fabricated numbers, professor voice throughout, verified by
  loading `rod-register` and cross-checking the banned list before and after drafting.
- **`content-lint-loop` to the 89 floor** (RULING-072 s2 item 5 explicitly names the 89
  floor for this program, not the skill's own default 90 publish target — followed the
  ruling's number). First pass scored 53/100 (below even the pack's 55 commit floor):
  no checkpoint, em-dash rate 3.75/1000 (max 1/1000), one AI-writing marker. Revised:
  added a genuine `:::callout` (receipt reuse), `:::checkpoint` (retention), a
  `:::diagram` showing the actual diagnostic branch this course teaches (not decorative —
  distinct content from the table above it), a `:::steps` block with real pre-Week-1
  actions, fixed both em-dashes, removed an "isn't X, it's Y" construction the AI-writing
  skill flags. Final score **91/100**, `ok: true`, zero `findings`. One remaining
  `nextAction` (`landscape` flagged as a Tier-1A AI marker) is a false positive: the only
  occurrence is inside the CTA's `href` value, which is the real, correct filename of
  lesson 01 (`01-why-now-2026-landscape.md`) — not prose, not editable without breaking the
  link. Per CLAUDE.md's own doctrine (`RULING-013 §3` analog: never rewrite a correct
  citation to appease a known false positive), left as-is and named here rather than chased.
- **`make render-check`** against the real live route,
  `ROUTE=/courses/zeo-itam-autumn-2026/lesson/00-why-this-course` — HTTP 200, chrome markers
  present. Went one level past this tool alone, since `render-check.mjs` uses plain `fetch`
  (confirmed by reading `scripts/render-check.mjs:76,142`), which only proves the HTML shell
  and `<title>`, not a client-hydrated island's actual content — presence, not the specific
  behavior this claim needs. Started the dev server directly, fetched the lesson route with
  `curl`, and confirmed by Level-4 grep: the real prose (Klarna paragraph, checkpoint
  question text, CTA href) is present in the server-rendered HTML (via `LessonIsland`'s
  SSR-then-hydrate, confirmed for `isPreview:true` lessons specifically by the route file's
  own RULING-061 §2b comment at `src/pages/courses/[slug]/lesson/[lessonId].astro`), and
  zero "Hall Pass Required" gate matches. Then ran the SAME check against a known-gated
  lesson (`02-the-semester-contract`, `isPreview:false`) as a control: Hall Pass present,
  real prose absent. This proves the gating mechanism actually discriminates on this
  specific lesson, not merely that a page returns 200.

## `make gates`

First run reded on `check-social-cards` (missing cards for this lesson and three sibling
streams' concurrently-added Week 0 lessons in the same shared tree — `agentic-workflows-
with-claude`, `langgraph-agent-orchestration`, `nvidia-nim-in-production`, `why-agents-fail`
all showed as untracked/modified in `git status` at the same time; this is a shared working
tree across parallel streams, not a merge conflict). Ran `make social-cards`, which
regenerated cards for all nine missing/stale entries across every stream's in-flight work.
Re-ran `make gates` -> `static gates green`. **Only my own course's two social-card outputs
are named in this SOW's commit; the other streams' cards are their own concern to commit or
not, not mine** — `make social-cards`' side effect of touching sibling files is disclosed
here, not silently absorbed into my commit.

## Commit discipline

Per §2 §EXPLICIT-PATHSPEC: committed by explicit pathspec, four files, all under
`content/courses/zeo-itam-autumn-2026/` and `public/social/`:
- `content/courses/zeo-itam-autumn-2026/lessons/00-why-this-course.md`
- `content/courses/zeo-itam-autumn-2026/_course.md`
- `public/social/zeo-itam-autumn-2026.webp`
- `public/social/lessons/zeo-itam-autumn-2026--00-why-this-course.webp`

No other file staged. `git diff --cached --name-only` printed and checked before commit
(discipline followed even though this is the SOW's own record, not a pasted block — the
same shared-tree risk applies under the agent execution model as under paste-relay).

## Channel audit

All decisions and findings this session are filed in this SOW; no ruling-request was needed
(no fence encountered — `zeo --inbox` returned zero open questions at boot, and the only
judgment call, the live-course gating caution, resolved to "no deviation" on the evidence
found, stated above rather than left in chat). No exceptions.

## Terminal state

This is the chain's first and, absent further instruction, closing SOW: the charter (author
Week 0, audit gating, update `_course.md`, verify render) is fully discharged for this
stream's one assigned course. `status: CLOSEOUT`, citing `RULING-072` as the relieving
charter (the ruling's own scope for this stream — one course, `zeo-itam-autumn-2026` — is
now complete). `next_three_acts` omitted per the stand-down ruling's own terms: CLOSEOUT
carries no owed next acts unless a successor is expected, and none is chartered for this
single-course stream.

## Resume pointer (if ever needed)

If a future Claude resumes this stream: the work is done and committed. Re-verify via
`node scripts/content-lint/index.mjs content/courses/zeo-itam-autumn-2026/lessons/00-why-
this-course.md` (expect `ok:true`, score >= 89) and `ROUTE=/courses/zeo-itam-autumn-2026/
lesson/00-why-this-course make render-check`. If either regresses, that is drift introduced
after this SOW, not unfinished work from it.
