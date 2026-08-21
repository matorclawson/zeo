---
sow: content-persona-review
project: profrod-site
rev: a
n: 37
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 36
status: RULING-REQUESTED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "RULING-214's own conformance clause and SOW-6 section 4: Master drafts a short,
  reasoned per-course case for which persona a course's real audience most resembles, with an
  explicit operator approve/override step per course — not a blanket rule. This SOW is that
  draft, for the 3 courses whose Tier-2/3 work is currently blocked
  (agentic-coding-with-cursor, claude-code-for-business, two-architectures). Drafted by Master
  directly (not delegated to a stream) because SOW-6 section 4 reserves this specific call to
  Master + operator, not to a stream's own read."
resolved_by: "UNRESOLVED — awaiting operator approval or override per course, per SOW-6's own
  per-course (not blanket) ownership model. Nothing in this SOW authorizes any Tier-2/3 edit by
  itself; per RULING-214's conformance clause, edits on these 3 courses also still require the
  Tier-1 re-verification pass (dispatched, separate SOW pending) to land."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_work_repo: 9b08b26
last_head_sow_repo: eba496d
done_when: "satisfied when the operator approves or overrides each of the 3 per-course leans
  below, filed as its own subsequent SOW citing this one, per this chain's own channel-audit
  discipline (a decision only in a session transcript does not exist for a future stream's boot
  sequence)."
restaufwand: "Operator approval/override per course, not yet given. The actual Tier-2/3 rewrite
  work on all 3 courses (32 lessons total), unstarted, additionally blocked on the Tier-1
  re-verification pass per RULING-214. Corpus-wide Tier-2 backlog beyond these 3 courses and the
  full Tier-3 backlog remain out of this SOW's scope, unchanged from SOW-6/SOW-21."
ledger:
  - claim: per-lesson-persona-tally-computed-from-raw-brief-json-not-narrated-from-memory
    state: SHIPPED
    commit: "n/a — an analysis record, no code or content changed"
    check: "/tmp/course_briefs/{agentic-coding-with-cursor,claude-code-for-business,
      two-architectures}.json (all 3 confirmed present this session, no regeneration needed)
      were read in full and parsed with python3 to tally each persona's pass/fail count per
      course, rather than characterized narratively. Results:
      agentic-coding-with-cursor (9 lessons) — cohort-buyer 0 pass / 9 fail; skeptical-skimmer
      2 pass / 7 fail; org-embedded-practitioner 9 pass / 0 fail.
      claude-code-for-business (12 lessons) — cohort-buyer 1 pass / 11 fail; skeptical-skimmer
      6 pass / 6 fail; org-embedded-practitioner 7 pass / 5 fail.
      two-architectures (11 lessons) — cohort-buyer 4 pass / 7 fail; skeptical-skimmer 1 pass /
      10 fail; org-embedded-practitioner 3 pass / 8 fail.
      Each course's own _course.md frontmatter (icp:, level:, genre: fields) was also read this
      session to ground the ownership lean in the course's own declared audience, not persona
      pass-rates alone."
    gate: "python3 tally script run against the raw JSON this session, output reproduced above;
      direct read of each course's _course.md frontmatter this session"
---

# CONTENT-PERSONA-REVIEW SOW-37 — per-course Tier-2 ownership briefs: agentic-coding-with-cursor, claude-code-for-business, two-architectures

**Created:** 2026-08-21 · **Status:** `RULING-REQUESTED` · **Execution model: AGENT**

## 0 — WHAT THIS SOW IS AND IS NOT

Per `SOW-6` section 4 and `RULING-214`'s conformance clause, this is Master's reasoned,
per-course case for which persona each of the 3 currently-blocked courses' real audience most
resembles — drafted directly by Master, not a stream, because this specific call is reserved.
This is a **recommendation awaiting operator approval or override**, not an authorization. Per
`SOW-6` section 4, the operator explicitly rejected a blanket "default to skeptical-skimmer
everywhere" rule in favor of exactly this per-course model — each course below gets its own case,
not a shared template.

The operator's own funnel math (relayed in `SOW-34` section 0, verbatim): free member -> paid
member -> cohort buyer, roughly 10% conversion at each step, so a cohort buyer is roughly the
rarest ~1% survivor and "should be weighted accordingly when a real tradeoff exists." This is
applied below as a WEIGHT on a genuine tie or near-tie, not as a rule that cohort-buyer
automatically wins — several of the raw tallies below are not close, and treating rarity as an
automatic trump card would ignore what each course's own `_course.md` says it is actually for.

## 1 — AGENTIC-CODING-WITH-CURSOR (9 briefed lessons)

**Raw tally:** `cohort-buyer` 0 pass / 9 fail. `skeptical-skimmer` 2 pass / 7 fail.
`org-embedded-practitioner` 9 pass / 0 fail — clean sweep.

**Course's own declared audience** (`_course.md`): `icp: [independent, founder, org]`, Beginner,
genre `"tool"` — "for developers who already read and write code," built around Cursor's actual
mechanism, "worked demos run against small, throwaway real repos." This is a practitioner-facing
skill course, not a funnel-top trust-building piece — its own `capability` line is "Review a
Cursor agent edit the way you would a teammate's pull request," addressed to someone already
doing the work.

**Lean: `org-embedded-practitioner` is this course's real audience; do not chase
`skeptical-skimmer`'s hook gate at `cohort-buyer`'s further expense.** `org-embedded-practitioner`
already passes 9/9 — that persona's QUOTABLE-UNIT gate (an extractable, defensible operational
rule a reader could cite in a meeting) is exactly what this course is built to deliver, and it is
already landing clean. The real live tension is `skeptical-skimmer` (wants a fast, light,
scenario-first hook) against `cohort-buyer` (wants named receipts and worked density up front) —
and per lesson `01`'s own `flip_field` evidence (read in full this session), these two personas'
wants are *structurally opposed* for this specific course: skeptical-skimmer wants light and
fast, cohort-buyer wants dense and sourced, and the same rewrite that would satisfy one costs the
other. Given `cohort-buyer` is currently losing worse (0/9 vs. skeptical-skimmer's 2/9) and is the
operator's own named rare-and-valuable persona, and given this is explicitly a skills/tool course
rather than a conversion-funnel-top course, the recommended fix shape is: keep the practitioner
register (`org-embedded-practitioner`'s pass is not at risk either way), and where the
`skeptical-skimmer`/`cohort-buyer` tension is real and irreducible per-lesson, favor closing
`cohort-buyer`'s RECEIPT GATE gap (add the named incident/worked example lesson `01`'s own
`flip_field` describes) over chasing `skeptical-skimmer`'s TIME-TO-HOOK gate, because the rare
cohort-buyer is the persona this course can most plausibly still reach (it already has some
receipts to build from) and the funnel weighting favors protecting that reader over further
optimizing a browsing persona this course was never primarily positioned for.

## 2 — CLAUDE-CODE-FOR-BUSINESS (12 briefed lessons)

**Raw tally:** `cohort-buyer` 1 pass / 11 fail — the worst cohort-buyer result of the 3 courses.
`skeptical-skimmer` 6 pass / 6 fail — an even split. `org-embedded-practitioner` 7 pass / 5 fail.

**Course's own declared audience** (`_course.md`): same `icp: [independent, founder, org]`,
Beginner, genre `"outcome"` — "handing it a real task on your desk and getting back work you can
actually check," explicitly for readers who need to "tell the difference between a demo that
impresses and a workflow that survives a real Tuesday," including "GDPR and EU AI Act basics to
use it on company data without guessing." This course is the most receipt-dependent of the 3 by
its own design — it exists to prove real, checkable business outcomes, not just teach a
mechanism.

**Lean: `cohort-buyer` is the persona most worth protecting here, and its 1/12 pass rate is the
sharpest gap in the whole 3-course batch.** This is not a close call decided by the funnel
weight — the course's own stated purpose (evidence you can check, compliance basics, "a workflow
that survives a real Tuesday") is cohort-buyer's RECEIPT GATE by name. A business-outcomes course
that fails RECEIPT GATE on 11 of 12 lessons is failing at its own stated job, independent of any
persona-weighting argument. `skeptical-skimmer`'s even 6/6 split suggests the hook problem is real
but only in half the lessons, and `org-embedded-practitioner`'s 7/5 pass is already reasonably
healthy. Recommended fix shape: prioritize closing `cohort-buyer`'s RECEIPT GATE fails first
(named sources, real reconciliation numbers, dated compliance citations) even where doing so risks
a `skeptical-skimmer` hook cost, because this course's entire premise is "checkable," and a
funnel-top skimmer who bounces from a slower opening is a smaller loss than a serious buyer who
reads dense, unsourced business claims and doesn't trust them enough to pay.

## 3 — TWO-ARCHITECTURES (11 briefed lessons)

**Raw tally:** `cohort-buyer` 4 pass / 7 fail. `skeptical-skimmer` 1 pass / 10 fail — the worst
result for any persona in any of the 3 courses. `org-embedded-practitioner` 3 pass / 8 fail.

**Course's own declared audience** (`_course.md`): `icp: [founder, org]` (narrower than the other
two — no `independent`), Intermediate (the only Intermediate course of the 3), genre `"method"` —
"the synthesis neither course taught on its own," citing Gartner's 40% enterprise-agent
cancellation stat as its own hook. This is the corpus's weakest course overall — `SOW-5` already
flagged it at 42% ALL-FAIL before any Tier-1 work, and this tally confirms it: every persona is
failing more than passing.

**Lean: this is not a genuine two-persona tradeoff to arbitrate — it is a course failing broadly,
and the ownership call should not be "which persona wins" but "fix the shared failures first."**
Unlike the other two courses, no persona here is close to a clean pass the other two would need
to be weighed against — `org-embedded-practitioner` (3/11) and `skeptical-skimmer` (1/11) are both
badly failing alongside `cohort-buyer` (4/11, relatively the least broken). Applying a
persona-ownership weighting to a course this broadly failing risks optimizing for one reader at
the expense of two others who are *already* mostly failing, which is a worse trade than on the
other two courses where one persona was already healthy. Recommended shape: treat this course as
needing genuine SOURCE-TRACEABILITY and structural remediation across all three gates before any
persona-preference tradeoff is even the right frame — and if a real per-lesson tradeoff still
surfaces after that baseline work, lean `cohort-buyer` only as the tie-break (per the funnel
weighting, and because it's already relatively the healthiest of the three here), not as a
first-order strategy for the whole course.

## 4 — WHAT THIS SOW DOES NOT DECIDE

Does not authorize any edit. Does not override `SOW-6`'s own per-course model with a blanket
rule — the 3 leans above differ from each other (protect the already-passing persona and favor
the rare one on the margin for `agentic-coding-with-cursor`; prioritize the badly-failing rare
persona because the course's own purpose demands it for `claude-code-for-business`; fix the
shared baseline before any persona tradeoff for `two-architectures`) precisely because each
course's own evidence pointed differently, not because a rule was applied uniformly. Does not
touch the Tier-1 re-verification pass, dispatched separately and still pending.

## CHANNEL AUDIT

Every tally above is reproducible from the raw brief JSON, not asserted from memory or from a
prior session's own summary — computed fresh, this session, with the script and output preserved
in this session's own record. Each course's own `_course.md` was read directly rather than
inferred from its lesson content alone.

**Blocks this rev:** operator approval or override, per course, per `SOW-6`'s own model. Next
act: operator reviews the 3 leans above; a subsequent SOW records the operator's actual
per-course ruling, citing this one.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model, MASTER seat.
