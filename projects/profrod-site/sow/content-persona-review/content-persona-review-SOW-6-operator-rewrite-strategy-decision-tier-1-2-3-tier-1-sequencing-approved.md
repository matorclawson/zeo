---
sow: content-persona-review
project: profrod-site
rev: a
n: 6
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 5
status: PROGRESS
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "operator, in-session, 2026-08-21, verbatim: 'we need a strategy for how we will
  rewrite all of them, clearly, we need to improve the time to hook' — asked directly after
  content-persona-review-SOW-5's full corpus sweep and 139-lesson hook-fix triage were relayed;
  Master proposed a tiered strategy rather than a uniform fix-time-to-hook-everywhere pass, because
  SOW-5's own triage (Category B, 48 lessons) already shows a genuine cross-persona tradeoff where
  a hook fix costs another persona's existing pass on nearly a third of the hook-shaped failures"
resolved_by: "org/projects/profrod-site/sow/content-persona-review/content-persona-review-SOW-5-corpus-wide-sweep-complete-140-lessons-synthesis-miscount-caught-hook-triage.md
  section 3's 139-lesson triage (Category A/B/C, 29/48/62) and section 4's full Category-A lesson
  list, both cited by reference and not repeated in full here; content-persona-review-SOW-3's
  gate-model decision (any actual edit still goes through the full existing pipeline) and its
  live-course rewrite-hold decision (RULING-063), both unchanged and restated as still binding;
  RULING-212 section 5's advisory-only fence, unmodified by this SOW"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot
last_head_sow_repo: 4ec06168164bcc733ba059d68a007e4f8b7158ae
last_head_work_repo: f2874364583df7774e0f99269e4e525733d60954
done_when: "satisfied by filing this record. The next act in this chain is Master delegating the
  actual Tier-1 rewrite work (27 lessons, excluding the 2 zeo-itam-autumn-2026 lessons pending
  separate live-course sign-off) to content-author/content-editor streams per the existing
  pipeline, then a second persona-review pass on the same 27 lessons to confirm the fix pattern
  before Tier 2/3 sequencing is proposed."
restaufwand: "The 27 non-live Tier-1 lessons not yet rewritten. The 2 live-course Tier-1 lessons
  (zeo-itam-autumn-2026's 02-first-contact.md and 04-the-harness-at-work.md) awaiting separate
  per-lesson operator sign-off under SOW-3's rewrite hold — Tier-1 membership does not exempt
  them. The Tier-1 re-verification persona-review pass, not yet run — blocked on the 27 rewrites
  existing first. Tier 2's 48 per-course briefs, not yet drafted — blocked on Tier 1
  re-verification per the operator's own sequencing decision. Tier 3's 62 lessons and the 20-file
  VERIFY-marker fix, both explicitly named as NOT yet authorized to start under this decision —
  named candidates for a future SOW's sequencing decision only. The 13 articles and 28 notes still
  never run through persona-review at all (inherited restaufwand from SOW-5 and earlier, unchanged
  by this SOW)."
ledger:
  - claim: operators-original-request-and-masters-tiered-counter-proposal-recorded
    state: SHIPPED
    commit: "n/a — an operator decision record, no code or content changed"
    check: "The operator's request, verbatim, this session: 'we need a strategy for how we will
      rewrite all of them, clearly, we need to improve the time to hook.' Read alone this could
      mean a uniform fix-time-to-hook-everywhere pass across all 139 hook-triaged lessons. Master
      did not propose that. Master proposed a THREE-TIER strategy instead, directly because SOW-5's
      own triage already found that 48 of 139 lessons (Category B) carry a genuine cross-persona
      tradeoff where a hook fix costs cohort-buyer's or org-embedded-practitioner's existing pass,
      per that lesson's own flip_field evidence already on record — a uniform pass would either
      ignore that tradeoff (risking a regression on two-thirds of the personas this stream reviews
      for) or stall on judgment calls for all 139 lessons before any fix shipped. The operator was
      given this counter-proposal, not a single option, and chose between explicit sub-options
      recorded in the claims below rather than approving a single undifferentiated plan."
    gate: "operator's own request, this session, quoted verbatim above; Master's tiered
      counter-proposal traced directly to SOW-5's own Category A/B/C triage (section 3) and its
      29/48/62 counts, already filed and verified in that SOW, not re-derived here"
  - claim: three-tier-structure-approved-tier-boundaries-are-sow-5s-category-a-b-c-unchanged
    state: SHIPPED
    commit: "n/a — an operator decision record, no code or content changed"
    check: "Operator approved the three-tier structure as proposed, with tier boundaries identical
      to SOW-5's Category A/B/C (no lesson reclassified, no new triage run this session):

      TIER 1 = SOW-5 Category A, 29 lessons. skeptical-skimmer fails on TIME-TO-HOOK or
      JARGON-ON-FIRST-USE; both cohort-buyer and org-embedded-practitioner already pass; the fix
      has no known cost against the other two personas' current verdicts. FIX PATTERN, uniform
      across all 29: move the concrete scenario/example ahead of any prerequisite callout or
      framing paragraph; define first-use jargon inline rather than deferring to an earlier lesson.
      Full list is SOW-5 section 4, cited by reference, not repeated here.

      TIER 2 = SOW-5 Category B, 48 lessons. A named cross-persona tradeoff exists per that
      lesson's own flip_field evidence; fixing skeptical-skimmer's hook risks costing cohort-buyer's
      or org-embedded-practitioner's existing pass. NOT a template fix — explicitly ruled out as
      one in the ownership decision below.

      TIER 3 = SOW-5 Category C, 62 lessons. The driving gate is not primarily about the hook;
      dominated by SOURCE-TRACEABILITY, the same pattern as the 20-file VERIFY-marker finding
      (SOW-5 section 5). Different edit shape: add attribution/epistemic-status markers, not
      reorder the opening — this is NOT a hook fix and is not treated as one.

      29+48+62=139, matching SOW-5's own triage total exactly (re-confirmed here, not
      re-summed independently this session since SOW-5 already verified it by python3)."
    gate: "operator's own approval, this session, of Master's tier structure as proposed; tier
      counts and boundaries cross-checked against SOW-5 section 3's table (29/48/62, sum 139) and
      section 4's full Category-A list — both read this session, neither re-derived"
  - claim: sequencing-decision-tier-1-first-then-mandatory-reverify-before-tier-2-3-proposed
    state: SHIPPED
    commit: "n/a — an operator decision record, no code or content changed"
    check: "Operator selected: Tier 1 first. Fix all 29 Category-A lessons using the fix pattern
      named above, THEN re-run persona-review (all three personas, blind, same mechanism as every
      prior pass in this chain) on those same 29 lessons to CONFIRM the fix pattern actually flips
      skeptical-skimmer to pass without costing cohort-buyer's or org-embedded-practitioner's
      existing pass. This confirmation is NOT assumed — it is explicitly required before Master
      brings any Tier 2/3 sequencing proposal. This directly extends RULING-212's own calibration
      discipline (a fix is not proven safe until re-tested — the same discipline that originally
      found a 'better' rewrite can flip a pass to a fail, cited in this chain's own calibration run
      at SOW-1) into a live sequencing gate on this strategy: Tier 1 being labeled 'safe to fix now'
      by the triage is a PREDICTION, not a verified outcome, until the re-test lands.

      Explicitly NOT started under this decision: the 20-file VERIFY-marker fix (SOW-5 section 5)
      and any dedicated pass on two-architectures (the corpus's weakest course, 42% ALL-FAIL per
      SOW-5). Both remain named candidates for a future SOW's sequencing decision — this SOW does
      not authorize either to begin."
    gate: "operator's own selection, this session, of the tier-1-first-then-reverify sequencing
      over any alternative (e.g. all three tiers in parallel, or Tier 1 without a re-verification
      gate) — recorded here verbatim in this SOW's body; RULING-212's calibration discipline read
      and cited as the direct precedent for requiring re-verification rather than treating the
      triage's Category-A label as already-proven"
  - claim: tier-2-ownership-model-approved-per-course-brief-not-per-lesson-not-blanket-skeptic-default
    state: SHIPPED
    commit: "n/a — an operator decision record, no code or content changed"
    check: "Operator selected, for Tier 2's 48 lessons: once Tier 1 is proven (per the
      re-verification above), Master will draft a short PER-COURSE case — not per-lesson, 48
      individual sign-offs judged too slow — for which persona that course's actual audience most
      resembles, with a recommendation on whether to keep the current opening (protecting the
      buyer/practitioner pass) or rewrite it (optimizing for skeptical-skimmer's conversion). The
      operator approves or overrides per course, not per lesson.

      This EXPLICITLY REJECTS a 'default to skeptical-skimmer everywhere' rule as a live
      alternative Master raised — every Tier 2 course gets its own reasoned case, not a blanket
      policy favoring one persona's conversion metric over the other two's pass. This is recorded
      as a rejected alternative, not merely an unstated one: the operator was offered the blanket
      rule as an option and chose the per-course-case model instead."
    gate: "operator's own selection, this session, of the per-course-brief model over the
      per-lesson model (48 sign-offs) and over the blanket-skeptical-skimmer-default rule, both
      offered as alternatives — recorded here verbatim; this ownership decision is explicitly
      gated on Tier 1 re-verification landing first, per the sequencing claim above, and is not
      itself authorization to begin drafting any Tier 2 course brief now"
  - claim: live-course-tier-1-membership-does-not-exempt-sow-3-signoff-hold-restated
    state: SHIPPED
    commit: "n/a — a restatement of an unchanged prior decision, no code or content changed"
    check: "2 of the 29 Tier-1 lessons — zeo-itam-autumn-2026's 02-first-contact.md and
      04-the-harness-at-work.md — are in the LIVE course under SOW-3's explicit per-lesson rewrite
      hold (RULING-063), exactly as SOW-5 section 4 already flagged. This SOW records, again, that
      Tier-1 membership does NOT exempt them from that hold: each of the 2 still needs the
      operator's own explicit go-ahead before any edit, separate from and in addition to this SOW's
      general Tier-1 authorization covering the other 27 lessons. This claim changes nothing about
      SOW-3's decision — it restates it so it is not lost in this new strategy decision, per this
      SOW's own restatement instruction."
    gate: "direct re-read of SOW-3 ledger claim
      live-course-zeo-itam-autumn-2026-review-yes-rewrite-hold-for-explicit-signoff and SOW-5
      section 4's own NOTE on the same 2 lessons, both cross-checked this session against the
      Tier-1/Category-A list; zero lessons added to or removed from the live-course hold by this
      SOW"
  - claim: gate-model-unchanged-tier-1-authorizes-starting-work-not-shipping-it
    state: SHIPPED
    commit: "n/a — a restatement of an unchanged prior decision, no code or content changed"
    check: "Per SOW-3, unchanged here: any actual edit to any of the 29 Tier-1 lessons still goes
      through the FULL existing pipeline — draft, adversarial self-review, content-lint-loop to the
      89 floor, make render-check — before it is considered shipped. This SOW authorizes STARTING
      Tier-1 rewrite work on 27 of the 29 lessons (all except the 2 zeo-itam-autumn-2026 lessons
      named above); it does not itself ship anything, and does not touch any content file. git
      status --short in work_worktree at filing time confirms a clean tree."
    gate: "git -C work_worktree status --short run at filing time, confirming zero changes to any
      content/ path; direct re-read of SOW-3's gate-model ledger claim confirming zero modification
      by this SOW"
  - claim: channel-audit-decision-made-durable-not-left-in-session-transcript
    state: SHIPPED
    commit: "n/a — this SOW's own filing is the deliverable this claim records"
    check: "This strategy decision — Master's tiered counter-proposal, the operator's approval of
      the tier structure, the tier-1-first-then-reverify sequencing choice, and the per-course
      Tier-2 ownership model — was made live, in-session, in chat, after SOW-5's corpus sweep and
      triage were relayed. Absent this filing, the decision would exist only in that session's own
      transcript: unreachable by sow-lint --inbox, unreachable by any future stream's boot
      sequence, and lost the moment this session's context expires. This SOW makes the decision
      durable and re-discoverable, consistent with this corpus's own channel-audit discipline
      (RULING-014, 'the corpus is the only channel' — cited here as inherited context, not
      re-derived)."
    gate: "this file's own existence and its filing into
      org/projects/profrod-site/sow/content-persona-review/, confirmed by the commit hash recorded
      at filing time below"
---

# CONTENT-PERSONA-REVIEW SOW-6 — operator's rewrite-strategy decision recorded: three tiers approved, Tier 1 sequencing (fix-then-reverify) approved, Tier 2 per-course ownership model approved

**Created:** 2026-08-21 · **Status:** `PROGRESS` · **Execution model: AGENT** (per this stream's own
spawn instructions; `RULING-206` and its sibling integers are recorded as absent from this corpus's
own binding-ruling set per `RULING-038`'s finding — cited here as inherited context, not re-derived,
not treated as binding authority by this filing).

## 0 — WHAT THIS SOW RECORDS

The operator's rewrite-strategy decision, made in-session today, after seeing `SOW-5`'s full
corpus sweep and hook-fix triage. This is a **decision record**, not new content work and not a
new persona-review pass. `git status --short` in `work_worktree` confirms a clean tree at filing
time — no content file touched by this SOW.

## 1 — THE REQUEST AND WHY A UNIFORM PASS WAS NOT PROPOSED

The operator's request, verbatim: **"we need a strategy for how we will rewrite all of them,
clearly, we need to improve the time to hook."** Read alone, this could mean a single uniform
fix-time-to-hook-everywhere pass across all 139 hook-triaged lessons. Master did not propose that.
`SOW-5`'s own triage already found that **48 of 139 lessons (Category B) carry a genuine
cross-persona tradeoff** where a hook fix costs `cohort-buyer`'s or `org-embedded-practitioner`'s
existing pass, per that lesson's own `flip_field` evidence already on record. A uniform pass would
either ignore that tradeoff — risking a regression on two of the three personas this stream reviews
for — or stall on a judgment call for all 139 lessons before any fix shipped. Master proposed a
**tiered strategy** instead; the operator chose between explicit sub-options, recorded below.

## 2 — THE THREE TIERS (BOUNDARIES = SOW-5's CATEGORY A/B/C, UNCHANGED)

No lesson was reclassified and no new triage was run this session — the tier boundaries are
`SOW-5`'s own Category A/B/C exactly.

**TIER 1 = Category A, 29 lessons.** `skeptical-skimmer` fails on TIME-TO-HOOK or
JARGON-ON-FIRST-USE; both `cohort-buyer` and `org-embedded-practitioner` already pass. **Fix
pattern, uniform across all 29:** move the concrete scenario/example ahead of any prerequisite
callout or framing paragraph; define first-use jargon inline rather than deferring to an earlier
lesson. Full list is `SOW-5` section 4, cited by reference, not repeated here.

**TIER 2 = Category B, 48 lessons.** A named cross-persona tradeoff exists per that lesson's own
`flip_field` evidence; fixing the hook risks costing `cohort-buyer`'s or
`org-embedded-practitioner`'s existing pass. **Not a template fix.**

**TIER 3 = Category C, 62 lessons.** The driving gate is not primarily about the hook; dominated
by SOURCE-TRACEABILITY, the same pattern as the 20-file VERIFY-marker finding (`SOW-5` section 5).
**Different edit shape:** add attribution/epistemic-status markers, not reorder the opening.

29+48+62=139, matching `SOW-5`'s own verified triage total.

## 3 — SEQUENCING DECISION: TIER 1 FIRST, THEN MANDATORY RE-VERIFICATION

Operator selected: **Tier 1 first.** Fix all 29 Category-A lessons using the fix pattern above,
then **re-run persona-review (all three personas, blind, same mechanism) on those same 29
lessons** to confirm the fix pattern actually flips `skeptical-skimmer` to pass without costing
`cohort-buyer`'s or `org-embedded-practitioner`'s existing pass. **This is not assumed — it must be
re-verified**, per `RULING-212`'s own calibration discipline: a fix is not proven until re-tested,
exactly like the calibration run's original finding that a "better" rewrite can flip a pass to a
fail. Only after Tier 1's fix pattern is proven safe by that re-test does Master bring a proposal
for Tier 2 and Tier 3 sequencing.

**Explicitly NOT started under this decision:** the 20-file VERIFY-marker fix, and any dedicated
pass on `two-architectures` (the corpus's weakest course, 42% ALL-FAIL). Both remain named
candidates for a future SOW's sequencing decision — not authorized here.

## 4 — TIER 2 OWNERSHIP: PER-COURSE BRIEF, NOT PER-LESSON, NOT A BLANKET RULE

For the 48 Category-B lessons, once Tier 1 is proven, Master will draft a short **per-course** (not
per-lesson — 48 individual sign-offs judged too slow) case for which persona that course's actual
audience most resembles, with a recommendation on whether to keep the current opening (protecting
the buyer/practitioner pass) or rewrite it (optimizing for `skeptical-skimmer`'s conversion). The
operator approves or overrides per course. **This explicitly rejects a "default to
skeptical-skimmer everywhere" rule** — every Tier 2 course gets its own reasoned case, not a
blanket policy. This ownership model is gated on Tier 1 re-verification landing first; it is not
itself authorization to begin drafting any Tier 2 brief now.

## 5 — LIVE-COURSE REMINDER, RESTATED

2 of the 29 Tier-1 lessons — `zeo-itam-autumn-2026`'s `02-first-contact.md` and
`04-the-harness-at-work.md` — are in the LIVE course under `SOW-3`'s explicit per-lesson rewrite
hold (`RULING-063`). **Tier-1 membership does not exempt them** — each still needs the operator's
own explicit go-ahead before any edit, separate from this SOW's general Tier-1 authorization for
the other 27 lessons.

## 6 — GATE MODEL REMINDER, RESTATED

Per `SOW-3`, unchanged here: any actual edit to any of these 29 lessons still goes through the full
existing pipeline (draft, adversarial self-review, `content-lint-loop` to the 89 floor, `make
render-check`) before it's considered shipped. **This SOW authorizes STARTING Tier-1 rewrite work
on 27 of the 29 lessons** (all except the 2 live-course ones) — it does not itself ship anything.

## 7 — WHAT THIS REV DOES NOT DO

Does not touch any content file — confirmed by `git status --short` in `work_worktree` at filing
time. Does not begin any Tier-1 rewrite itself (that is the next act, delegated to
content-author/content-editor streams). Does not run the Tier-1 re-verification persona-review pass
(blocked on the rewrites existing first). Does not draft any Tier-2 per-course brief (blocked on
Tier-1 re-verification). Does not authorize Tier 3 or the 20-file VERIFY-marker fix to start. Does
not touch the 2 live-course Tier-1 lessons' rewrite-hold status in any way.

## CHANNEL AUDIT

This strategy decision — Master's tiered counter-proposal, the operator's approval of the tier
structure, the tier-1-first-then-reverify sequencing choice, and the per-course Tier-2 ownership
model — was made live, in-session, in chat, after `SOW-5`'s corpus sweep and triage were relayed.
Absent this filing, the decision would exist only in that session's own transcript — unreachable by
`sow-lint --inbox`, unreachable by any future stream's boot sequence, and lost the moment this
session's context expires. This SOW makes the decision durable and re-discoverable, consistent with
this corpus's own channel-audit discipline (`RULING-014`, "the corpus is the only channel" — cited
here as inherited context, not re-derived).

**Blocks this rev:** none — all seven ledger claims above are `SHIPPED`. The next act in this
chain is Master delegating the actual Tier-1 rewrite work (27 lessons, excluding the 2
`zeo-itam-autumn-2026` lessons pending separate live-course sign-off) to content-author/
content-editor streams per the existing pipeline, then a second persona-review pass on the same 27
lessons to confirm the fix pattern before Tier 2/3 sequencing is proposed.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
