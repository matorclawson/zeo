---
sow: content-persona-review
project: profrod-site
rev: a
n: 39
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 38
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "content-persona-review-SOW-38's own RULING REQUESTED section: 'does CONFIRMED SAFE
  corpus-wide, as RULING-214's conformance clause requires before Tier-2/3 proceeds, mean (a) all
  29 Tier-1 lessons need to individually confirm before ANY Tier-2/3 course starts, or (b) each
  Tier-2/3 course's own gate is scoped only to that course's own Tier-1 lessons.' SOW-38 named
  the fork and did not guess; this SOW rules on it directly, as a scoping/structural reading of
  SOW-6's and RULING-214's own already-binding text, not a new editorial-judgment call requiring
  fresh operator input."
resolved_by: "Master's own ruling, this session: reading (b). SOW-6 section 4 is a per-course
  model throughout ('Master will draft a short per-course case... The operator approves or
  overrides per course' — explicitly NOT a blanket, corpus-wide mechanism). RULING-214's
  conformance clause binds 'that course's own per-course brief' and reads naturally as scoped the
  same way. Treating one course's unconfirmed Tier-1 lesson as fencing every other course would
  import a blanket-gate reading SOW-6 explicitly rejected in the opposite direction (the operator
  rejected a blanket skeptical-skimmer-default rule; a blanket confirmation-gate would be the same
  design mistake applied to the blocking side instead of the authorizing side). This ruling does
  not reopen or soften SOW-38's own finding — it answers only which courses that finding fences."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_work_repo: 9b08b26
last_head_sow_repo: 226441b
done_when: "satisfied by filing this record. It determines which of the 3 blocked courses may
  proceed and which remains fenced, but does not itself authorize any edit — RULING-214's other
  precondition (that course's own per-course brief, SOW-37, operator-approved) still gates
  separately."
restaufwand: "two-architectures/07-the-cost-of-stochastic-planning.md itself: not fixed by this
  SOW. Its skeptical-skimmer TIME-TO-HOOK fail (SOW-38's own finding: the CrowdStrike/ClawHub cold
  open reads as an abstract third-party statistic, not a human-scale scenario, plus a stated
  Lesson-06 prerequisite) needs its own second-look fix before this course's Tier-1 set is fully
  confirmed and RULING-214's conformance clause fully clears for it. The 2 nebius lessons that
  never received their original Tier-1 fix (SOW-38's coverage-gap finding) — separate restaufwand,
  a different course (nebius-token-factory-in-production), not currently one of the 3 blocked
  Tier-2/3 courses but worth closing before that course's own eventual Tier-2/3 sequencing. The 2
  genuine cross-persona regressions SOW-38 flagged (tools-memory-and-multi-agent-systems/04,
  transformation-tracker-with-claude-code/09) — separate judgment-call work, not blocking either of
  the 2 cleared courses below since neither lesson is in agentic-coding-with-cursor's or
  claude-code-for-business's own Tier-1 set."
ledger:
  - claim: gate-read-as-per-course-scoped-not-corpus-wide-blanket
    state: SHIPPED
    commit: "n/a — a ruling on an already-filed open question, no code or content changed"
    check: "SOW-6 section 4, re-read this session: 'once Tier 1 is proven, Master will draft a
      short PER-COURSE case... The operator approves or overrides per course, not per lesson' and
      explicitly, as a REJECTED alternative: 'a default to skeptical-skimmer everywhere rule.'
      RULING-214's own conformance clause (re-read this session) binds 'that specific course's
      per-course Tier-2 ownership brief.' Both instruments are written per-course throughout, with
      the operator having already declined a corpus-wide blanket mechanism once, in the opposite
      direction (authorizing everywhere by default). Reading SOW-38's open fork as (a) — one
      course's unconfirmed lesson fences every course — would introduce a corpus-wide blanket
      mechanism on the BLOCKING side that the operator never approved and that contradicts the
      per-course design chosen everywhere else in this chain. Reading (b) is ruled correct: each
      course's RULING-214 gate is scoped to that course's own Tier-1 lessons."
    gate: "direct re-read of SOW-6 section 4 and RULING-214's conformance clause, this session,
      both already-landed and binding; SOW-38's own fork-naming section, read in full, confirming
      it did not itself decide between (a) and (b)"
  - claim: agentic-coding-with-cursor-clears-both-gates-two-architectures-does-not
    state: SHIPPED
    commit: "n/a — a status determination, no code or content changed"
    check: "agentic-coding-with-cursor's Tier-1 set is exactly 2 lessons (06, 08, per SOW-5
      section 4), and SOW-38's own 16-lesson CONFIRMED SAFE list includes both by name. Its
      SOW-37 per-course brief (this session, RULING-REQUESTED at filing, operator-approved this
      session per the operator's own selection: 'favor cohort-buyer at the margin'). Both
      RULING-214 preconditions — re-verification (this course's own Tier-1 set fully confirmed)
      and per-course brief (operator-approved) — are now met for agentic-coding-with-cursor.
      claude-code-for-business has ZERO Tier-1 lessons (not a Category-A course per SOW-5 at all,
      confirmed by grep of SOW-5 section 4 finding no claude-code-for-business entry), so SOW-38's
      finding cannot fence it under either reading (a) or (b) — its own SOW-37 brief (operator-
      approved: 'prioritize cohort-buyer's receipt gate') is its only remaining RULING-214
      precondition, and that is now also met. two-architectures's sole Tier-1 lesson (07) is in
      SOW-38's 9-lesson not-flipped set — its own RULING-214 re-verification precondition remains
      UNMET regardless of its SOW-37 brief already being operator-approved ('fix shared baseline
      failures first'). Both preconditions must clear per course; two-architectures has one of two
      met, not both."
    gate: "direct cross-check of SOW-5 section 4 (Tier-1 lesson counts per course: 2 for
      agentic-coding-with-cursor, 0 for claude-code-for-business, 1 for two-architectures) against
      SOW-38's own 16-confirmed and 13-not-confirmed lists, this session; direct record of the
      operator's own 3 per-course selections, given this session via structured question, cross-
      checked against SOW-37's own 3 named leans for exact match"
---

# CONTENT-PERSONA-REVIEW SOW-39 — the RULING-214 gate is scoped per course: agentic-coding-with-cursor and claude-code-for-business clear, two-architectures does not yet

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT** · **MASTER seat.**

## 0 — THE FORK, AND WHY THIS IS A SCOPING RULING, NOT A NEW EDITORIAL CALL

`SOW-38` found the Tier-1 re-verification pass did not confirm clean corpus-wide (16/29 confirmed,
13/29 not) and, correctly, did not guess whether that finding fences one course or all three
currently-blocked courses — it named the fork and stopped. This SOW answers that fork by reading
`SOW-6` and `RULING-214`'s own already-binding text, which is a structural/interpretive act
Master is positioned to make directly, not a fresh editorial-judgment call requiring new operator
input (unlike `SOW-37`'s per-course ownership leans, which were a different kind of question and
were correctly routed to the operator).

## 1 — THE RULING: PER-COURSE, NOT CORPUS-WIDE

Both `SOW-6` section 4 and `RULING-214`'s conformance clause are written per-course throughout.
`SOW-6` explicitly records the operator REJECTING a blanket rule once already — "a default to
skeptical-skimmer everywhere" — in favor of a per-course model. Reading `SOW-38`'s open fork as
"one course's unconfirmed lesson fences every course" would import a different blanket mechanism
on the *blocking* side that was never proposed to or approved by the operator, and it would
contradict the per-course design used everywhere else in this exact gate. **Ruling: each course's
`RULING-214` gate is scoped to that course's own Tier-1 lesson set.**

## 2 — WHAT THIS MEANS FOR THE 3 COURSES, RIGHT NOW

- **`agentic-coding-with-cursor`**: both Tier-1 lessons (06, 08) are in `SOW-38`'s CONFIRMED SAFE
  list. Its `SOW-37` per-course brief was operator-approved this session ("favor cohort-buyer at
  the margin"). **Both `RULING-214` preconditions are met. This course's Tier-2/3 pipeline may
  resume.**
- **`claude-code-for-business`**: zero Tier-1 lessons (not a Category-A course at all per `SOW-5`
  section 4) — `SOW-38`'s finding cannot fence it under any reading of the fork. Its `SOW-37`
  brief was operator-approved this session ("prioritize cohort-buyer's receipt gate"). **Both
  preconditions are met. This course's Tier-2/3 pipeline may resume.**
- **`two-architectures`**: its one and only Tier-1 lesson (`07-the-cost-of-stochastic-
  planning.md`) is in `SOW-38`'s 9-lesson not-flipped set — skeptical-skimmer still fails
  TIME-TO-HOOK post-fix. Its `SOW-37` brief was ALSO operator-approved this session ("fix shared
  baseline failures first") — but that is only one of `RULING-214`'s two preconditions.
  **The re-verification precondition remains unmet for this course specifically. Its Tier-2/3
  pipeline does NOT yet resume**, even though its ownership brief already cleared.

## 3 — WHAT THE OPERATOR SHOULD KNOW

The operator approved all 3 `SOW-37` leans this session, including `two-architectures`'s. That
approval stands and is not reopened by this SOW. But `two-architectures` cannot proceed yet on
that approval alone — `RULING-214` requires both gates, and lesson `07`'s own hook-fix needs a
second look first (per `SOW-38`'s own finding: the CrowdStrike/ClawHub cold open reads as an
abstract industry statistic rather than a human-scale scenario, and the lesson carries a stated
Lesson-06 prerequisite that may itself be structurally in tension with a fast-hook fix). This is
new, follow-on work, not yet dispatched — named here so it is not lost, not silently assumed
solved by the ownership-brief approval already given.

## CHANNEL AUDIT

This ruling resolves `SOW-38`'s own explicitly-named open question using only already-landed,
binding text (`SOW-6`, `RULING-214`) — no new operator input was required or sought for the
scoping question itself, consistent with `SOW-38`'s own framing that this is a structural reading,
not a fresh editorial judgment call.

**Blocks this rev:** none. Next acts: `agentic-coding-with-cursor` and `claude-code-for-business`
Tier-2/3 pipelines may be dispatched now; `two-architectures/07`'s hook-fix needs a second-look fix
(separate, subsequent work) before that course's own gate fully clears.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model, MASTER seat.
