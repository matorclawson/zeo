---
sow: content-persona-review
project: profrod-site
rev: a
n: 3
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 2
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
requested_by: "operator, in-session, 2026-08-21, verbatim: 'we need to rewrite all content based
  on the feedback of our personas while scoring high on seo and similar' — disambiguated via a
  structured question this session asked after relaying content-persona-review-SOW-2's pilot
  result, per MASTER-SOW-17 section 4 item 2's own named sign-off requirement"
resolved_by: "org/projects/profrod-site/sow/master/MASTER-SOW-17-persona-review-content-sweep-handover.md
  section 4 item 2 (the three sign-off questions) and section 5 guardrails 1 and 2, and
  org/projects/profrod-site/ruling/RULING-212-persona-lens-content-review-one-skill-three-profiles-advisory-only.md
  section 5 (advisory-only fence, unmodified by this SOW) — all cited throughout, not re-derived"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot
last_head_sow_repo: 84f1fc394a2e20f8b23ac28a4472c02a69aa7e1a
last_head_work_repo: f2874364583df7774e0f99269e4e525733d60954
done_when: "satisfied by filing this record — the three MASTER-SOW-17 section 4 item 2 sign-off
  questions are now answered and cited, on the record, before any further persona-review spawn or
  rewrite stream begins. This SOW does not itself run any persona-review pass or any rewrite; it
  is the operator-decision record MASTER-SOW-17 was blocked on. The next act in this chain is
  resuming the persona-review sweep at scale (course by course, per MASTER-SOW-17 section 4 item
  3's own phasing instruction — 'scale by course, not by raw file count'), starting with the
  remaining 9 lessons of why-agents-fail (the pilot course), then proceeding to the other 10
  courses, 13 articles, and 28 notes, all under the scope/live-course/gate-model terms this SOW
  records."
restaufwand: "The remaining 9 why-agents-fail lessons (00 already piloted in SOW-2). The other 10
  courses (140 - 10 = 130 remaining lesson files across them, per MASTER-SOW-17 section 2's own
  inventory table). 13 articles. 28 notes. None of these have been run yet. The rewrite-selection
  judgment call itself — which fails are 'real and actionable' per operator scope choice 1 — for
  every piece once its persona-review is complete; this SOW records the DECISION RULE, not any
  per-piece application of it. Confirming with the operator, before any zeo-itam-autumn-2026
  lesson rewrite specifically, which lessons in that course (if any) are not-yet-taught vs.
  already-shipped — that fact is not yet established on record anywhere in this chain and is a
  precondition this SOW names but does not resolve."
ledger:
  - claim: scope-decision-review-first-rewrite-selectively-recorded
    state: SHIPPED
    commit: "n/a — an operator decision record, no code or content changed"
    check: "Operator selected, explicitly, Master's own recommended option: run persona-review
      across the full 181-file corpus first; rewrite only pieces where a persona finding is real
      and actionable, NOT every piece unconditionally. This follows MASTER-SOW-17 section 5
      guardrail 1 directly ('A FAIL is not automatically a rewrite mandate ... read a fail's
      flip_field before acting; sometimes the fix is sequencing') and content-persona-review-SOW-2's
      own finding (three-way FAIL convergence on why-agents-fail Week 0 was diagnosed there as a
      SEQUENCING fix, not a rewrite mandate — SOW-2 section 4). The operator's request ('rewrite
      all content based on the feedback of our personas') is on record as the request; this
      claim records that the operator, on disambiguation, chose selective/judged rewriting over
      unconditional rewriting of all 181 files."
    gate: "operator's own selection, this session, of Master's structured option 1 of 3, recorded
      here verbatim in this SOW's body section 1"
  - claim: live-course-zeo-itam-autumn-2026-review-yes-rewrite-hold-for-explicit-signoff
    state: SHIPPED
    commit: "n/a — an operator decision record, no code or content changed"
    check: "Operator selected: persona-review RUNS on zeo-itam-autumn-2026's lessons same as any
      other course in the sweep (no exemption from review). But NO already-taught, already-shipped
      class material in that course gets rewritten without the operator's explicit per-piece
      sign-off first. This directly implements MASTER-SOW-17 section 5 guardrail 2 ('zeo-itam-
      autumn-2026 is LIVE and GROWING (RULING-063, a SERIAL-genre course, new material lands most
      weeks) ... treating a finding on an already-shipped, already-taught class session as
      something to silently rewrite is NOT [fine] ... Check with the operator before rewriting
      anything already delivered in a live class session') and RULING-063's own live/growing
      status for this course, both read this session. New or not-yet-taught lessons in that
      course, if any exist, may be rewritten under the normal process (scope claim above) without
      this extra hold — that carve-out is the operator's own explicit third clause, not an
      inference by this SOW."
    gate: "operator's own selection, this session, of Master's structured option 2 of 3, recorded
      here verbatim in this SOW's body section 2; RULING-063 read this session confirming the
      course's live/growing status; MASTER-SOW-17 section 5 guardrail 2 read in full this session"
  - claim: gate-model-persona-findings-inform-brief-content-lint-89-floor-stays-only-gate
    state: SHIPPED
    commit: "n/a — an operator decision record, no code or content changed"
    check: "Operator selected: persona findings inform the rewrite BRIEF; content-lint's 89 floor
      stays the only gate. This EXPLICITLY REJECTS adding persona pass/fail as any kind of second
      scoring target or gate. Any rewrite this sweep produces still goes through the full existing
      pipeline unchanged: draft, adversarial self-review, content-lint-loop to the 89 floor, make
      render-check — per MASTER-SOW-17 section 4 item 4's own instruction ('Any full rewrite still
      goes through the FULL existing pipeline ... persona-review findings are an INPUT to a
      rewrite brief, never a replacement for the pipeline'). RULING-212 section 5 read in full
      this session and confirmed still in force, UNMODIFIED by this operator instruction: 'Does
      not change content-lint's existing scoring mechanics, dimensions, or 89-point floor in any
      way. Does not grant this system any gate/exit-code authority now or by default in the
      future — a future ruling would be needed to change that.' THIS SOW DOES NOT AUTHORIZE ANY
      NEW RULING, DOES NOT CHANGE RULING-212, AND DOES NOT WIRE PERSONA-REVIEW INTO ANY GATE. Any
      future stream reading 'the operator said rewrite based on persona feedback' as implicit
      gate authority is reading against this SOW's own ledger entry, filed explicitly to foreclose
      that reading."
    gate: "operator's own selection, this session, of Master's structured option 3 of 3, recorded
      here verbatim in this SOW's body section 3; RULING-212 section 5 read in full this session,
      confirmed unmodified; grep for any persona-review token in .husky/, Makefile, scripts/,
      package.json is inherited unchanged from SOW-1's own zero-gate-authority test (claim 5,
      SOW-1) and re-affirmed by direct re-read of RULING-212 s5's own text this session, not
      re-run mechanically in this SOW since no code path changed"
  - claim: seo-scoring-confirmed-as-existing-content-lint-dimension-no-new-mechanism
    state: SHIPPED
    commit: "n/a — a clarifying decision record, no code or content changed"
    check: "The operator's request explicitly said 'scoring high on seo and similar.' This SOW
      records that SEO scoring is the EXISTING content-lint dimension covered by the seo-craft
      skill and content-lint-loop's own scoring mechanics — this SOW creates NO new SEO mechanism.
      It confirms the existing seo-craft + content-lint-loop pipeline is what 'scoring high on
      seo' refers to, and that pipeline continues to be used exactly as it already is, per
      content-persona-review-SOW-1 and SOW-2 precedent (neither modified content-lint in any way,
      confirmed by diff in both) and per RULING-212 section 5's own text, quoted in the claim
      above: 'does not change content-lint's existing scoring mechanics, dimensions, or 89-point
      floor in any way.'"
    gate: "direct re-read of RULING-212 section 5 this session; cross-check against SOW-1 ledger
      claim 5 (zero-gate-authority-confirmed-by-direct-test-not-assumed) and SOW-2's own
      unmodified-content-lint confirmation, both already on record in this chain"
  - claim: channel-audit-decision-made-durable-not-left-in-session-transcript
    state: SHIPPED
    commit: "n/a — this SOW's own filing is the deliverable this claim records"
    check: "This decision was relayed to the operator via chat (Master's own summary of SOW-2's
      pilot result) and the operator's scope/live-course/gate-model choices were captured via a
      structured question in that same session. Absent this SOW, that decision would exist only
      in that session's own transcript — unreachable by sow-lint, unreachable by any future
      stream's inbox check, and lost the moment that session's context expires. This SOW is what
      makes the decision durable and re-discoverable, consistent with this corpus's own
      channel-audit discipline (MASTER-SOW-17's own CHANNEL AUDIT section; RULING-014, 'the corpus
      is the only channel')."
    gate: "this file's own existence and its filing into org/projects/profrod-site/sow/content-persona-review/,
      confirmed by the commit hash recorded at filing time below"
---

# CONTENT-PERSONA-REVIEW SOW-3 — operator sign-off recorded: scope, live-course handling, and gate model, all three MASTER-SOW-17 section 4 item 2 questions answered

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT** (per this stream's own
spawn instructions; `RULING-206` and its sibling integers are recorded as absent from this corpus's
own binding-ruling set per `RULING-038`'s finding — cited here as inherited context, not re-derived,
not treated as binding authority by this filing).

## 0 — WHAT THIS SOW IS AND IS NOT

This SOW records an **operator decision**, not new content work. `MASTER-SOW-17` section 4 item 2
named three questions that needed explicit operator sign-off before scaling the persona-review
pilot (which `content-persona-review-SOW-2` completed — one lesson, `why-agents-fail` Week 0) to
the full 181-file corpus named in `MASTER-SOW-17` section 2's inventory. The operator answered
directly, in-session, today, via a structured question this session asked after relaying `SOW-2`'s
pilot result. **This SOW records the operator's answers as the actual ledger claims of this SOW —
this is a decision-record, not a finding this seat derived alone.**

This SOW does **not** touch any content file, does **not** run any persona-review pass, and does
**not** create any rewrite brief. `git status --short` confirms a clean tree in `work_worktree` at
filing time — no content changed.

## 1 — THE OPERATOR'S REQUEST, VERBATIM, AND THE DISAMBIGUATION

The operator's request, verbatim: **"we need to rewrite all content based on the feedback of our
personas while scoring high on seo and similar."** Read alone, this could mean unconditional
rewriting of all 181 files. `MASTER-SOW-17` section 4 item 2 named three axes this needed
disambiguating along before any sweep-at-scale could begin responsibly. This session asked the
operator a structured question along those three axes; the operator selected, explicitly, **all
three of Master's own recommended options** — not a novel fourth answer, not a partial answer.

## 2 — THE THREE ANSWERS, RECORDED

**(1) SCOPE — "Review first, rewrite selectively."** Run persona-review across the full 181-file
corpus first. Rewrite only pieces where a persona finding is real and actionable, **not** every
piece unconditionally. This directly follows `MASTER-SOW-17` section 5 guardrail 1 (a FAIL is not
an automatic rewrite mandate) and `SOW-2`'s own finding: the three-way FAIL convergence on
`why-agents-fail` Week 0 was diagnosed as a **sequencing** fix, not a rewrite mandate.

**(2) LIVE COURSE (`zeo-itam-autumn-2026`) — "Review it, but hold rewrites for explicit
sign-off."** Persona-review runs on this course's lessons same as any other course in the sweep —
no review exemption. But no already-taught, already-shipped class material gets rewritten without
the operator's explicit per-piece sign-off first, per `MASTER-SOW-17` section 5 guardrail 2 and
`RULING-063`'s live/growing status for this SERIAL-genre course. New or not-yet-taught lessons in
that course, if any exist, may be rewritten under the normal process (answer 1, above) without
this extra hold — that carve-out is the operator's own explicit third clause.

**(3) GATE MODEL — "Persona findings inform the brief; content-lint's 89 floor stays the only
gate."** This explicitly **rejects** adding persona pass/fail as any kind of second scoring target
or gate. Any rewrite this sweep produces still goes through the full existing pipeline unchanged:
draft, adversarial self-review, `content-lint-loop` to the 89 floor, `make render-check`.
Persona-review findings are an input to the rewrite **brief** only.

**This is `RULING-212`'s own advisory-only fence (section 5), confirmed still in force — not
modified, not loosened, by this operator instruction.** `RULING-212` s5, read in full this
session: *"Does not change `content-lint`'s existing scoring mechanics, dimensions, or 89-point
floor in any way. Does not grant this system any gate/exit-code authority now or by default in
the future — a future ruling would be needed to change that."* **This operator request does NOT
authorize any new ruling, does NOT change `RULING-212`, and does NOT wire persona-review into any
gate.** If a future stream is ever tempted to treat "operator said rewrite based on persona
feedback" as implicit gate authority, this SOW's own ledger entry (claim
`gate-model-persona-findings-inform-brief-content-lint-89-floor-stays-only-gate`) is the citation
that forecloses that reading.

## 3 — "SCORING HIGH ON SEO AND SIMILAR" — NO NEW MECHANISM

The operator's request explicitly said "scoring high on seo and similar." **SEO scoring is the
existing `content-lint` dimension**, covered by the `seo-craft` skill and `content-lint-loop`'s
own scoring mechanics. This SOW does not create any new SEO mechanism — it confirms the existing
`seo-craft` + `content-lint-loop` pipeline is what "scoring high on seo" refers to, and that
pipeline continues to be used exactly as it already is, per `SOW-1`/`SOW-2` precedent (neither
modified `content-lint` in any way) and per `RULING-212` section 5's own text quoted above.

## 4 — WHAT THIS SOW DOES NOT DO

Does not run any persona-review pass. Does not touch any content file — `git status --short`
confirms a clean tree in `work_worktree`. Does not create any rewrite brief. Does not resolve
which `zeo-itam-autumn-2026` lessons (if any) are not-yet-taught vs. already-shipped — that fact
is named in `restaufwand` as an open precondition, not established here. Does not authorize any
new ruling, does not amend `RULING-212`, does not grant persona-review any gate/exit-code
authority — `RULING-212` section 5 already settles that at zero, unaffected by this or any future
operator instruction short of a ruling that clears the bar `RULING-212` s5 itself names
(`RULING-057`-equivalent, WARN-first, A/A-diagnosed, at minimum).

## CHANNEL AUDIT

This decision was relayed to the operator via chat — Master's own summary of `SOW-2`'s pilot
result — and the operator's scope/live-course/gate-model choices were captured via a structured
question in that same session. Absent this filing, that decision would exist only in that
session's own transcript: unreachable by `sow-lint --inbox`, unreachable by any future stream's
boot sequence, and lost the moment that session's context expired. **This SOW is what makes that
decision durable and re-discoverable**, consistent with this corpus's own channel-audit
discipline (`MASTER-SOW-17`'s own CHANNEL AUDIT section; `RULING-014`, "the corpus is the only
channel" — cited here as inherited context, not re-derived).

**Blocks this rev:** none — all five ledger claims above are `SHIPPED`. The next act in this
chain is resuming the persona-review sweep at scale, course by course, starting with the
remaining 9 `why-agents-fail` lessons, under the scope/live-course/gate-model terms this SOW
records. That work, and the not-yet-taught-vs-shipped confirmation for `zeo-itam-autumn-2026`, are
named in `restaufwand`, not performed here.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
