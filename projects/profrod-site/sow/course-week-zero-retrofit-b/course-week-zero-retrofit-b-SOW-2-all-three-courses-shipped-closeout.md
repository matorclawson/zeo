---
sow: course-week-zero-retrofit-b
project: profrod-site
rev: b
n: 2
schema_rev: 17
incarnation: 0bb7ae61
created: 2026-08-20
updated: 2026-08-20
supersedes: a
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: ef524670c4a5e0c3fda9dc4b3f5b7c00b03fd0f4
last_head_work_repo: 7f3763a8388c2bdf7ca51835c0863a97e89f2d71
done_when: "all three chartered courses (agentic-workflows-with-claude, claude-code-for-business, transformation-tracker-with-claude-code) each have lessons/00-why-this-course.md with isPreview:true, an m0 module in _course.md before m1, content-lint score>=89 with findings:[], and a render-check OK against the live route -> ALL MET, this rev"
restaufwand: "0 of 3 courses left. Chartered scope for this stream is complete. Trend: FALLING to zero across rev a (1 of 3) to rev b (3 of 3)."
abweichung: none
ledger:
  - claim: claude-code-for-business-week-0-shipped
    state: SHIPPED
    commit: profrod-site@662d6b4c
    check: "node scripts/content-lint/index.mjs content/courses/claude-code-for-business/lessons/00-why-this-course.md --json -> ok:true, score:91, floor:55, findings:[], nextActions:[]; ROUTE=/courses/claude-code-for-business/lesson/00-why-this-course make render-check -> 'render-check OK ... HTTP 200, real render confirmed (<title>Claude Code for Business | Lesson | Prof Rod</title>, chrome markers present)'; make gates -> '✓ static gates green' after make social-cards"
    gate: "make gates; content-lint index.mjs --json; make render-check"
  - claim: claude-code-for-business-gating-audit
    state: SHIPPED
    commit: profrod-site@662d6b4c
    check: "grep -H 'isPreview' content/courses/claude-code-for-business/lessons/*.md, pre-edit — exactly 01-reframe-from-chatbot-to-coworker.md was isPreview:true, all others false; no existing-lesson fix needed; post-edit count confirmed exactly 2 previewed lessons (00 + 01) via grep -l 'isPreview: true' *.md | wc -l -> 2"
    gate: "none — grep-based frontmatter audit, the check IS the verification"
  - claim: transformation-tracker-with-claude-code-week-0-shipped
    state: SHIPPED
    commit: profrod-site@7f3763a8
    check: "node scripts/content-lint/index.mjs content/courses/transformation-tracker-with-claude-code/lessons/00-why-this-course.md --json -> ok:true, score:89, floor:55, findings:[], nextActions:[]; ROUTE=/courses/transformation-tracker-with-claude-code/lesson/00-why-this-course make render-check -> 'render-check OK ... HTTP 200, real render confirmed (<title>The 12-Week Transformation Tracker, Run on Claude Code | Lesson | Prof Rod</title>, chrome markers present)'; make gates -> '✓ static gates green' after make social-cards"
    gate: "make gates; content-lint index.mjs --json; make render-check"
  - claim: transformation-tracker-with-claude-code-gating-audit
    state: SHIPPED
    commit: profrod-site@7f3763a8
    check: "grep -H 'isPreview' content/courses/transformation-tracker-with-claude-code/lessons/*.md, pre-edit — exactly 01-felt-versus-measured-transformation.md was isPreview:true, all others false; no existing-lesson fix needed; post-edit count confirmed exactly 2 previewed lessons via grep -l 'isPreview: true' *.md | wc -l -> 2"
    gate: "none — grep-based frontmatter audit, the check IS the verification"
  - claim: all-three-courses-final-gating-cross-check
    state: SHIPPED
    commit: profrod-site@82a04302
    check: "for course in agentic-workflows-with-claude claude-code-for-business transformation-tracker-with-claude-code; do grep -l 'isPreview: true' content/courses/$course/lessons/*.md | wc -l; done -> 2, 2, 2 for all three, run this rev after all three commits landed on origin/main, confirming no sibling-stream concurrent commit disturbed my courses' gating state between rev a and rev b"
    gate: "none — direct enumeration, the check IS the verification"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW — course-week-zero-retrofit-b — Rev b (SOW-2: all three chartered courses shipped, CLOSEOUT)

Supersedes rev a (`course-week-zero-retrofit-b-SOW-1-agentic-workflows-week-0-shipped.md`), which
shipped course 1 of 3 and named the remaining two as `restaufwand`. This rev ships both remaining
courses and closes the chain — chartered scope (RULING-072, batch B: `agentic-workflows-with-claude`,
`claude-code-for-business`, `transformation-tracker-with-claude-code`) is complete.

## 1 — What shipped this rev

**`claude-code-for-business`** — `content/courses/claude-code-for-business/lessons/00-why-this-
course.md`. Recon (done in rev a, re-confirmed here) grounded the motivator in the course's own real
material: the Anthropic June 2026 usage study already cited in the course's own lesson 01 (~400,000
Claude Code sessions, expert-vs-novice success-rate gap, the 70%-planning/20%-execution split), and
the actual pain named per s1 item 2 of the ruling: a backlog of work that was never worth delegating
to a *person*, sitting there because the economics never made sense until now. Capability outcomes
lifted from the course's real `whatYouWillLearn` list. Content-lint iterated 78 -> 87 -> 88 (removed a
`:::steps` block on second look because a syllabus-shaped steps block violates content-kit's own
"order load-bearing" earn-your-place rule AND RULING-072's explicit ban on Week 0 reading as a
curriculum preview — self-caught, not flagged by the linter) -> 91/100 final, via a genuinely useful
person-vs-agent cost comparison table instead. `_course.md` got a new `m0` module before `m1`,
`lessons: 11` -> `12`.

**`transformation-tracker-with-claude-code`** — `content/courses/transformation-tracker-with-claude-
code/lessons/00-why-this-course.md`. Grounded in the course's own opening receipt: the RCT finding
(experienced developers 19% slower while feeling 20% faster) that lesson 01 itself opens with, reused
per the s1 item 5 exemption rather than re-derived as a new claim. Named the actual pain: a 12-week
program has no natural before/after the way a single measured task does, so a felt sense of progress
is structurally *less* trustworthy over 12 weeks, not more. Content-lint iterated 87 -> 89/100 (fixed
one AI-writing tell — "genuine" — and added one more genuine H2 split, no padding). `_course.md` got a
new `m0` module before `m1`, `lessons: 12` -> `13`.

Both followed the identical pipeline as rev a's `agentic-workflows-with-claude`: draft grounded in
full-course recon -> FORCE-stance self-review against `first-party-specificity` (six clauses; s1 item
5's exemption honored, not skipped) and `rod-register` (banned-vocabulary list checked line by line,
clean on both) -> `content-lint-loop` to the 89 floor -> `ROUTE=... make render-check` against the
real live route, both returning `HTTP 200, real render confirmed` with the correct page `<title>` and
chrome markers -> `make gates` (both required `make social-cards` first; the exact failure mode the
spawn message named as having bitten every stream tonight) -> commit by explicit pathspec -> push.

## 2 — Gating audit, closing confirmation across all three courses

Rev a's audit (all three courses already correct pre-retrofit, only lesson 01 previewed, no existing-
lesson fix owed) still holds. Final cross-check this rev, run AFTER all three commits landed on
`origin/main` (to catch any concurrent sibling-stream disturbance to my own courses, which did not
happen): `grep -l 'isPreview: true' content/courses/<course>/lessons/*.md | wc -l` returns exactly `2`
for all three assigned courses. RULING-072 s2's gating boundary (Week 0 + Week 1 Lesson 1, exactly
two, nothing more) is fully satisfied across my entire chartered scope.

## 3 — Concurrency, observed and handled (worth recording precisely)

This chain worked in a **shared checkout** the whole session — never an isolated worktree — alongside
at least four sibling streams (`course-week-zero-retrofit-a`, `-c`, `-d`, and one additional stream
touching `tools-memory-and-multi-agent-systems` that does not obviously match the `a/c/d` letters,
possibly a fifth parallel seat). `§EXPLICIT-PATHSPEC` (CLAUDE.md §2) was load-bearing, not
theoretical: at the moment of committing course 3, `git diff --cached --name-only` printed 8 files (my
4 plus a sibling stream's 4, both staged simultaneously in the one shared index) — my
`git commit ... -- <my 4 explicit paths>` still produced a commit containing exactly my 4 files
(verified via `git show --stat 7f3763a` immediately after), because the pathspec scopes the commit
regardless of what else is staged. The sibling's own commit landed separately, one commit later in the
same local history, seconds after mine.

The subsequent `git push origin main` was rejected once (`cannot lock ref 'refs/heads/main': is at
82a0430... but expected 662d6b4...`) because the sibling stream pushed first; their push, since it was
built locally on top of my already-committed `7f3763a`, carried my commit to `origin/main` along with
theirs. Verified via `git merge-base --is-ancestor 7f3763a origin/main` -> true, and
`git rev-parse HEAD` / `git rev-parse origin/main` both equal `82a0430` after a plain `git fetch`. No
force-push, no rebase, no destructive act was needed or performed — the reject was a stale local ref
pointer, not a real conflict, and resolved itself once fetched. Recorded because it is a real, live
proof-point of the discipline working under contention, not a hypothetical.

Also recorded from rev a, still true: `roles/BOOT-LITTLE-CLAUDE.md` is absent from disk in this
checkout, covered via `CLAUDE.md` + `BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md` + `TOOL-RUNBOOK.md`, per
the spawn message's own contingency and matching `local-dev-resilience-SOW-1`'s identical finding
earlier tonight.

## 4 — Open item carried to Master, unchanged from rev a

`agentic-workflows-with-claude` is titled "Agentic Coding with Cursor" and its actual lesson content
(01-09) teaches Cursor specifically (Tab, Cmd-K, Agent/Composer, `.cursor/rules`, `.cursorignore`),
not Claude — despite sitting in a Claude-branded course catalog under a slug that reads as
Claude-specific. Recorded, not fixed, per circle-of-control (CLAUDE.md §7): out of RULING-072's scope
(content/gating policy, not a naming/branding ruling) and out of this stream's three-course authority
to unilaterally retitle. Week 0 for that course was written grounded in what it actually teaches
(Cursor), never in what its slug implies. This is a live open item for Master to rule on or dismiss,
not an escalation blocking any of my chartered work.

## 5 — Channel audit

All decisions, findings, and the one open item (s4) are filed in this SOW chain (rev a and this rev),
none left in chat prose only.

## 6 — Chartered scope status

`course-week-zero-retrofit-b`'s charter (batch B, three named courses) is fully discharged:
`agentic-workflows-with-claude` (rev a), `claude-code-for-business` (this rev),
`transformation-tracker-with-claude-code` (this rev). `restaufwand: 0`. This SOW is the chain's
terminal filing at this pause — `status: CLOSEOUT` per the terminal-state rule (CLAUDE.md §5), since
the chartered scope is met and no relieving ruling is needed (the charter itself, RULING-072, defines
"done" and this rev's `done_when` predicate is satisfied and verified above, not merely asserted).

**Resume pointer, if this stream is reactivated:** none expected — scope is closed. If Master finds
the Cursor/Claude framing (s4) warrants a follow-up ruling naming a course-retitling or reframing act,
that would be a new charter, not a reopening of this one.
