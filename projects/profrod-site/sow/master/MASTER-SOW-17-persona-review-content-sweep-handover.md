---
sow: master
n: 17
schema_rev: 17
project: profrod-site
status: HANDOVER
lifecycle: HANDOVER
created: '2026-08-21'
updated: '2026-08-21'
genre: sow
done_when: "N/A — a HANDOVER's done_when is the successor's first act: re-read this file,
  the persona-review skill, RULING-212, and confirm live production state before touching
  any content."
restaufwand: "The entire content sweep named in section 2 is the open item — 11 courses,
  140 lessons, 13 articles, 28 notes, none yet run through persona-review. This SOW does
  not do that work; it scopes and hands it off, per the operator's own explicit
  instruction that a successor session does the execution."
sow_repo: profrodai/org
work_repo: profrod-site
requested_by: "operator, in-session, 2026-08-21: 'now that we have this personas, i want
  that we re-score all our courses and articles and content and if needed do full
  rewrites such that we can target them better. But I will do it with your successor.
  Write the SOW for your successor and file it.'"
branch: main
last_head_work_repo: f287436
last_head_sow_repo: 0e12236
sow_worktree: /Users/rodbot/code/profrodai/org
work_worktree: /Users/rodbot/code/profrodai/profrod-site
standdown_cause: OPERATOR-DIRECTED-HANDOVER
standdown_ground: "operator's own explicit instruction to hand this specific body of work
  to a successor session rather than continue it in this one — not a context-limit
  standdown, a deliberate scope handoff."
next_three_acts:
  - "Read this file to EOF, then `.claude/skills/persona-review/SKILL.md` and
    `org/projects/profrod-site/ruling/RULING-212-persona-lens-content-review-one-skill-
    three-profiles-advisory-only.md` in full — do not start grading content from this
    file's summary of either."
  - "Verify current state for real before assuming anything in section 2's inventory
    still holds: `ls content/courses/`, `find content/articles content/notes -name
    '*.md' | wc -l`, `git log -3` in both repos. Content may have shipped or changed
    since this was written."
  - "Do NOT start with a full sweep. Start with ONE course (recommend `why-agents-fail`
    — see section 4's reasoning) as a proof-of-process pilot, get real persona-review
    output on all its lessons, decide with the operator whether/how to act on
    disagreement before scaling to the other ten courses and 41 articles/notes."
---

<!-- >>> [FROM: master] [TO: successor session, profrod-site] -->

# MASTER SOW-17 — persona-review content sweep: scope, inventory, and the guardrails a rewrite pass needs

## 0 — Why this file exists, and how to use it

The operator wants every course and article on profrod.ai re-scored through the three-persona
system this session built (`RULING-212`, the `persona-review` skill), and full rewrites where a
persona's findings justify one — explicitly requesting a NEW session do the actual work, this
file is the scoping handoff, not the execution. Everything named below is checked against real
disk state as of `profrod-site@f287436` / `org@0e12236`, both pushed to `origin/main` — not
asserted from memory. **Read this whole file before touching any content.**

## 1 — WHAT THE PERSONA SYSTEM ACTUALLY IS (read the real files, this is a pointer)

Three personas, one skill, derived from this corpus's own landed ICP vocabulary (`RULING-201`
s3/s3b's cohort buyer; `RULING-209` s4's Q1×Q4 grid for `skeptical-skimmer` and
`org-embedded-practitioner`) — NOT three pricing tiers, a mistake this session's own Master made
and Sparring corrected before any stream built against it (`RULING-212` s0). Profiles live at
`.claude/skills/persona-review/personas/*.md`. Each grades on checkable pass/fail gates, never a
numeric score — this was tested directly with the operator this session (see section 3) and
confirmed as the right call, not left as an open design question.

**Mechanism, binding, not optional:** each persona pass runs BLIND — a fresh, isolated `Agent`
invocation per persona per piece, seeing only the raw content and its own one persona-profile
file, never another persona's verdict, never `content-lint`'s score. Three personas on one piece
of content means three separate spawns. A single-context "run A then B then C" loop is explicitly
non-compliant even if each step re-reads the file — read `SKILL.md`'s own "How to run a pass"
section for the exact enforcement mechanics before running anything at scale.

**Advisory only, zero gate authority, verified this session** (grepped `.husky/`, `Makefile`,
`package.json` directly — zero hits). This system has never blocked a commit and this SOW does
not authorize wiring it into any gate. Findings are a report a human reads.

## 2 — THE REAL INVENTORY, MEASURED THIS SESSION, NOT ESTIMATED

`ls content/courses/` (excluding `_staging`), lesson counts by direct `ls` on each course's own
`lessons/` directory:

| Course | Lessons | Genre (RULING-073) | Notes |
|---|---|---|---|
| `agentic-coding-with-cursor` | 11 | TOOL | |
| `claude-code-for-business` | 12 | OUTCOME (candidate, per RULING-073 s1a — unconfirmed) | |
| `langgraph-agent-orchestration` | 9 | TOOL | includes Week 0 |
| `nebius-token-factory-in-production` | 4 | TOOL | shipped THIS session, `relationship: friend` |
| `nvidia-nim-in-production` | 6 | TOOL | includes Week 0, RULING-067/A1 fact-only lessons |
| `tools-memory-and-multi-agent-systems` | 34 | METHOD | largest course by far |
| `transformation-tracker-with-claude-code` | 13 | OUTCOME | |
| `two-architectures` | 12 | METHOD | |
| `voice-agents-not-chatbots` | 11 | METHOD | |
| `why-agents-fail` | 10 | METHOD | |
| `zeo-itam-autumn-2026` | 18 | SERIAL | live, growing — see section 5 caution |

**Total: 11 courses, 140 lesson files.** Plus `find content/articles -name '*.md' | wc -l` → **13**,
`find content/notes -name '*.md' | wc -l` → **28**. Grand total surface: **181 content files.**

**This is not a one-session job.** At roughly 3 isolated agent spawns per piece (one per persona)
plus assembly, 181 files is 543+ agent invocations minimum for a full first pass, before any
rewrite work. Section 4 names a phased approach; do not attempt the whole corpus in one sweep.

## 3 — WHAT WAS ALREADY TESTED THIS SESSION (real precedent, don't re-derive)

1. **Calibration run** (`org/projects/profrod-site/sow/content-persona-review/
   content-persona-review-SOW-1-...md`): ran all three personas against a real, on-disk
   before/after pair (`content/courses/zeo-itam-autumn-2026/lessons/01-03`, pre/post commit
   `cc99801`). Found genuine disagreement, not manufactured consensus — the
   org-embedded-practitioner persona flipped PASS→FAIL on the "improved" rewrite specifically
   because a new narrative framing tripped its NARRATIVE-DEVICE-HONESTY gate. This is the proof
   the system produces real signal; re-read that SOW before assuming the system works, don't just
   take this line on faith either.

2. **A live, real run against `nebius-token-factory-in-production`'s Week 0 lesson**, this
   session, requested by the operator directly: three isolated agents, genuine three-way split —
   Cohort Buyer FAIL (NO-SELL, EARNED-LENGTH), Skeptical Skimmer FAIL (TIME-TO-HOOK,
   DURATION-HONESTY, JARGON, EARLY-EXIT), Org-Embedded Practitioner PASS (all four gates). Zero
   gate-level convergence across all three personas — per the system's own design, that absence
   of convergence is the signal to trust the result, not suspect it. The actionable finding: the
   lesson is governance-first, finding-second in its ordering; all three personas' own flip-fields
   independently pointed at the SAME fix (lead with the concrete catch, follow with the disclosure
   framing) from three different angles. **This lesson was NOT rewritten this session** — the
   operator asked about scoring methodology next, not the rewrite itself. It's sitting there as a
   real, already-diagnosed first candidate if your pilot wants a known example rather than a cold
   start.

3. **Pass/fail vs. a normalized score, decided directly with the operator, this session**: pass/
   fail per gate is confirmed correct, deliberately NOT averaged into a score. Reasoning (repeat
   it to yourself before a future operator or stream asks to add scoring): averaging would hide
   the disagreement that IS the finding (a blended "50%" describes no real reader), the gates are
   not measuring one shared latent quality the way `content-lint`'s dimensions are, and a score
   would quietly reopen the mode-collapse risk `RULING-212` M3 exists to guard against (a score
   near the middle looks like mild consensus; you can't tell if three personas giving 6/7/6 is
   real agreement or three gradients regressing to a mean). If within-persona severity is ever
   wanted, it's a GATE COUNT ("failed 3 of 4"), never a cross-persona normalized average.

## 4 — RECOMMENDED PHASING (a proposal, not a ruling — the operator and successor decide together)

**Do not run all 181 files before the operator has seen ONE course's worth of real output and
decided how they want to act on it.** Concretely:

1. **Pilot on one course first.** `why-agents-fail` (10 lessons, METHOD genre, one of the site's
   oldest and most foundational courses, no Week 0/genre-taxonomy loose ends to confuse the
   pilot) is a clean candidate — small enough to run and read in full in one sitting, old enough
   that a real gap is plausible, not so large it drowns the operator in output before they've
   decided how they want findings presented. `nebius-token-factory-in-production`'s Week 0 lesson
   (already run, already disagreeing) is a second, even cheaper option if the operator wants to
   act on a result that already exists rather than generate a new one.
2. **After the pilot, get explicit operator sign-off on**: (a) the REPORT FORMAT they want at
   scale (the table format used this session, or something else — ask, don't assume), (b) what
   "act on a finding" means concretely (a full rewrite every time a persona fails, a lighter
   sequencing/structural fix like the Week 0 lesson's own flip-field suggests, or a
   case-by-case judgment call), (c) whether every one of 181 files genuinely needs this or
   whether some class of content (e.g. `content/notes/`, which per this repo's own conventions
   are lighter-weight than lessons) is out of scope.
3. **Scale by course, not by raw file count**, once the pilot's format is confirmed — same
   reasoning `RULING-065`'s original course-migration charter used (prove the pipeline on a small
   batch before committing to the full corpus).
4. **Any full rewrite still goes through the FULL existing pipeline** — draft, adversarial
   self-review, `content-lint-loop` to the 89 floor, `make render-check` — persona-review findings
   are an INPUT to a rewrite brief, never a replacement for the pipeline that already ships
   content on this site. Do not let "the persona said fail" become a new, parallel publish gate;
   `RULING-212`'s own advisory-only fence is explicit that this must never happen.

## 5 — GUARDRAILS AND CAUTIONS, NAMED SO THEY ARE NOT REDISCOVERED

1. **A FAIL is not automatically a rewrite mandate.** The calibration run's own finding proves a
   "better" rewrite can flip a persona from PASS to FAIL — length and rigor that satisfies one
   audience can cost another. Read a fail's `flip_field` before acting; sometimes the fix is
   sequencing (as with the Nebius Week 0 lesson), sometimes it's a genuine content gap, and
   sometimes the FAIL is honest and correct because the piece was never meant to serve that
   persona (a deep METHOD-genre lesson failing `skeptical-skimmer`'s early-exit gate may be
   entirely fine if the course's own audience skews toward `cohort-buyer`/`org-embedded-
   practitioner` already).
2. **`zeo-itam-autumn-2026` is LIVE and GROWING** (RULING-063, a SERIAL-genre course, new
   material lands most weeks). Running persona-review against it is fine; treating a finding on
   an already-shipped, already-taught class session as something to silently rewrite is NOT — that
   course's own append-don't-revert discipline for shipped-live-class material likely applies.
   Check with the operator before rewriting anything already delivered in a live class session.
3. **`RULING-211`'s stranger test applies to any vendor-subject course** touched in this sweep
   (`nvidia-nim-in-production`, `nebius-token-factory-in-production`, and possibly others) — a
   persona-driven rewrite must not accidentally soften a vendor's own named limits in the name of
   "reading better" to one persona. No softer bar for friends, restated here because it's exactly
   the kind of thing a rewrite pass could accidentally erode.
4. **Genre assignment is still incomplete** per `RULING-073`'s own s1a — only
   `agentic-coding-with-cursor` has a confirmed `genre:` field from this session's work; the
   `claude-code-for-business` OUTCOME-vs-TOOL question and the rest of the catalogue's genre tags
   were never finished. A persona-review sweep is a natural moment to also close that gap (a
   course's likely-tier/audience read from persona findings might even inform the genre call) but
   this SOW does not mandate combining the two — the successor's own judgment call, named as an
   option, not an instruction.
5. **Board hygiene**: check `sow-lint --triage .` at the start of your session regardless of this
   file's own claims — state can move between this handover being written and your first read of
   it. Multiple other streams may still be active in this corpus (see section 6).

## 6 — OTHER LIVE THREADS IN THE CORPUS, UNRELATED TO THIS HANDOVER, NAMED SO YOU DON'T MISS THEM

- **Sparring** (`profrodsparring` session, reachable via `SendMessage`) reviewed and shaped both
  `RULING-211` and `RULING-212` this session and has a standing offer for a second round once the
  course charter and persona-derivation work were drafted — that second round already happened
  informally in this session's own back-and-forth, but a fresh session may want to loop Sparring
  in again before a full 181-file sweep, given the scale.
- **RULING-210** reconciled `RULING-209`'s navigation/enrolment charter against the operator's own
  direct Cursor-authored work on `/school` and `/enroll` — unrelated to this content sweep, named
  only so it isn't mistaken for still-open work if you see `RULING-209` referenced anywhere.
- **A known tool gap**: `sow-lint`'s `resolved_by` check does not correctly parse a comma-separated
  multi-ruling citation (confirmed this session, reported to `zero-employee-c9`, root-caused to
  `_resolved_by_cites` in `core.py`, a fix is drafted but deliberately not landed yet due to a
  concurrent edit to the same file). Workaround: one intake resolves to one primary ruling; a
  sibling ruling cites the primary in its own `requested_by` instead of duplicating the intake
  citation. Use this pattern if this sweep's own work forks into multiple rulings from one ask.

## CHANNEL AUDIT

Every claim above is checked against real disk state, real command output, or a real filed SOW/
ruling this session — the inventory counts, the calibration run's findings, the live Nebius
Week 0 result, and the pass/fail-vs-score decision are not summarized from memory alone. Nothing
here is left only in this session's own chat transcript for a resuming Claude to rediscover.

— PROFROD Master, 2026-08-21, at the operator's direct instruction to hand this work to a
successor session.
