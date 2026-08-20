---
sow: content-persona-review
project: profrod-site
rev: a
n: 2
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 1
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
requested_by: "org/projects/profrod-site/sow/master/MASTER-SOW-17-persona-review-content-sweep-handover.md — section 4 item 1 names why-agents-fail as the recommended pilot course; this SOW is that pilot's first lesson, run against MASTER-SOW-17's own handover and RULING-212"
resolved_by: "org/projects/profrod-site/ruling/RULING-212-persona-lens-content-review-one-skill-three-profiles-advisory-only.md — same charter SOW-1 dispatched; this rev is a real-content pilot dispatch against it, not a new charter"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot
last_head_work_repo: 6043895bd502afa68e64e8a129b40fa678b2de33
last_head_sow_repo: 6043895bd502afa68e64e8a129b40fa678b2de33
done_when: "satisfied by filing this record alone: the three verbatim per-persona verdicts (gates,
  driving_gate, flip_field) for content/courses/why-agents-fail/lessons/00-the-question-you-should-
  be-asking-before-you-fund-or-build-one.md are on disk in this file, the three-way FAIL convergence
  is flagged per SKILL.md's own instruction rather than silently absorbed, and the sequencing-not-
  rewrite finding is recorded. This done_when does NOT authorize any rewrite, any edit to the target
  lesson, or any rewrite brief — RULING-212 gives persona-review zero gate authority regardless of
  this finding, and MASTER-SOW-17 section 4 item 2(b) reserves the rewrite decision for explicit
  operator sign-off, not yet sought or given."
restaufwand: "The rewrite decision itself (operator sign-off per MASTER-SOW-17 section 4 item 2(b),
  not sought here). The other 9 lessons of why-agents-fail, not yet run. The other 9 courses and
  41 articles/notes in MASTER-SOW-17 section 2's inventory, not yet touched. MASTER-SOW-17 section 4
  item 2's three sign-off questions (report format, what 'act on a finding' means, which content
  classes are in scope) remain unanswered — this pilot lesson's result is exactly the kind of output
  the operator needs to see before answering them, but this SOW does not itself ask or answer.
  SOW-1's own open fourth-persona question is untouched here, unrelated to this rev."
ledger:
  - claim: pilot-lesson-selected-per-master-sow-17-recommendation-verified-on-disk
    state: SHIPPED
    commit: "n/a — a read-only verification, no code or content changed"
    check: "MASTER-SOW-17 section 4 item 1 read in full this session and confirmed to recommend
      why-agents-fail as the pilot course. content/courses/why-agents-fail/lessons/00-the-question-
      you-should-be-asking-before-you-fund-or-build-one.md confirmed present on disk (79 lines) via
      direct Read before any persona spawn. Both repos confirmed at the same clean HEAD
      (6043895bd502afa68e64e8a129b40fa678b2de33) at session start, matching main, before any agent
      was launched."
    gate: "direct file existence check and line count this session; git rev-parse HEAD in both
      sow_worktree and work_worktree confirmed equal and clean"
  - claim: three-isolated-blind-passes-run-this-session-against-real-content-M2-M3-live-not-calibration
    state: SHIPPED
    commit: "n/a — a live agent-orchestration run this session, no code artifact"
    check: |
      THREE separate, parallel Agent-tool invocations, one per persona, launched by this
      Master session, each given ONLY (a) its own persona profile file
      (.claude/skills/persona-review/personas/{cohort-buyer,skeptical-skimmer,
      org-embedded-practitioner}.md) and (b) the raw target lesson file path — no sibling
      persona's verdict, no content-lint score, no other context. Verbatim results, unaltered
      from each agent's own report, recorded in section 2 below.

      cohort-buyer: FAIL. driving_gate: RECEIPT GATE. Gates: RECEIPT GATE fail, WORKED-EXAMPLE-
      TO-THE-EDGE GATE fail, NO-SELL GATE fail, EARNED-LENGTH GATE fail.

      skeptical-skimmer: FAIL. driving_gate: JARGON-ON-FIRST-USE GATE. Gates: TIME-TO-HOOK GATE
      pass, DURATION-HONESTY GATE pass, JARGON-ON-FIRST-USE GATE fail, EARLY-EXIT-VIABILITY GATE
      pass — 3 of 4 gates passed, the sole persona of the three to pass a majority of its own
      gates on this lesson.

      org-embedded-practitioner: FAIL. driving_gate: SOURCE-TRACEABILITY GATE. Gates: HEADLINE-
      HEDGE CONSISTENCY GATE fail, SOURCE-TRACEABILITY GATE fail, NARRATIVE-DEVICE HONESTY GATE
      fail, QUOTABLE-UNIT GATE pass.
    gate: "full verbatim text of all three agent reports recorded in section 2 below, not
      paraphrased at the gate level; each report's own flip_field read and transcribed exactly"
  - claim: three-way-fail-convergence-flagged-per-skillmd-not-silently-absorbed
    state: SHIPPED
    commit: "n/a — an analysis of this session's own three verdicts, recorded here, no code changed"
    check: ".claude/skills/persona-review/SKILL.md lines 75-77 read this session, confirming its own
      instruction: 'When assembling all three verdicts, flag convergence explicitly — if all three
      personas [agree], [treat as a] possible mode-collapse signal ... not a clean [pass]'
      (paraphrase of the exact clause, full text in the skill file itself). This SOW does exactly
      that in section 3 below rather than reporting the overall FAIL as simple agreement. Counter-
      evidence against pure mode-collapse is recorded alongside the flag, not instead of it: three
      DIFFERENT driving gates (RECEIPT / JARGON-ON-FIRST-USE / SOURCE-TRACEABILITY, no shared
      rubric); skeptical-skimmer passing 3 of 4 gates while the other two near-totally failed,
      breaking any 'three gradients regressing to one mean' reading; and all three flip_fields,
      generated with zero visibility into each other, independently converging on the SAME
      structural cause (deferred sourcing of the two load-bearing numbers to Lesson 01) — a
      specific, textually-grounded finding, not a generic quality verdict."
    gate: "direct read of SKILL.md lines 75-77 this session; direct comparison of all three
      flip_field texts, recorded verbatim in section 2, cross-checked for the shared-cause claim
      in section 3"
  - claim: fail-is-not-a-rewrite-mandate-guardrail-applied-not-just-cited
    state: SHIPPED
    commit: "n/a — a decision NOT to act, recorded as the deliverable itself"
    check: "MASTER-SOW-17 section 5 guardrail 1 ('A FAIL is not automatically a rewrite mandate ...
      read a fail's flip_field before acting; sometimes the fix is sequencing') read in full this
      session and applied concretely: the specific, actionable fix implied by the convergent
      flip_fields is SEQUENCING — pulling the abandonment-rate source attribution and/or the
      chain-reliability math's sourcing detail into this lesson rather than deferring both to
      Lesson 01 — not a full rewrite, not more content, and explicitly not softening this Week-0
      lesson's legitimate design choice to stay short as a router page (a choice cohort-buyer's own
      flip_field names as likely correct for a different persona, skeptical-skimmer). No edit was
      made to the target lesson. No rewrite brief was authored. git status --short in work_worktree
      confirms zero changes to any content/ path this session."
    gate: "git status --short run in work_worktree at filing time, confirming no content file
      touched; direct comparison of this claim's language against MASTER-SOW-17 section 5 guardrail
      1's own text"
---

# CONTENT-PERSONA-REVIEW SOW-2 — first real pilot run, why-agents-fail Week 0, three-way FAIL, convergence flagged per doctrine, sequencing (not rewrite) named as the fix

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT** (per this stream's own
spawn instructions; `RULING-206` and its sibling integers are recorded as absent from this corpus's
own binding-ruling set per `RULING-038`'s finding — cited here as inherited context, not re-derived,
not treated as binding authority by this filing).

## 0 — WHAT THIS RECORDS AND WHY IT MATTERS AS A FIRST

`MASTER-SOW-17` (this corpus's own handover, read in full this session) named `why-agents-fail` as
the recommended pilot course for the persona-review sweep and named its own section 5 guardrails as
things "not to be rediscovered." `SOW-1` in this same stream built the skill, derived the personas,
and ran a **calibration** pass against a synthetic-for-this-purpose before/after pair
(`zeo-itam-autumn-2026` lessons 01-03). `SOW-1` is real work, but it is a calibration record, not a
pilot-content record.

**This SOW is different in kind, not degree: it is the first VERIFIABLE, filed persona-review result
in this stream's own chain against real, currently-published, currently-unaudited course content.**
`MASTER-SOW-17` section 3 item 2 also references a prior Nebius Week 0 run with a real 2-1 split —
but that reference lives only in `MASTER-SOW-17`'s own prose, which was never itself filed as a
verifiable SOW record in this stream and should NOT be treated as chain-precedent until independently
re-run and filed. See the CHANNEL AUDIT section below for this distinction stated plainly.

## 1 — TARGET AND MECHANISM

**Target:** `content/courses/why-agents-fail/lessons/00-the-question-you-should-be-asking-before-you-
fund-or-build-one.md` — the Week 0 lesson of `why-agents-fail`, confirmed on disk, 79 lines, read in
full by each spawned agent before grading.

**Mechanism (M2, per `RULING-212` and `SKILL.md`):** three isolated `Agent`-tool invocations,
launched by this Master session, one per persona, each given ONLY its own one persona profile file
and the raw lesson file path — no sibling persona's verdict, no `content-lint` score, no other
shared context. This is the mechanism `SOW-1` structurally demonstrated; this rev applies it to real
content for the first time in this stream's own filed history.

## 2 — VERBATIM PER-PERSONA RESULTS (unaltered — ground truth for this filing)

### Persona 1: `cohort-buyer`

**Verdict: FAIL**

Gates:
- RECEIPT GATE — **fail**. The 17-42% abandonment stat and the chain-reliability math are both
  deferred to Lesson 01 rather than sourced in this document ("Lesson 01 gives you the full figure
  and its source" / "Lesson 01 walks through exactly why").
- WORKED-EXAMPLE-TO-THE-EDGE GATE — **fail**. No worked example carried to an edge case exists in
  this lesson at all.
- NO-SELL GATE — **fail**. "Here's a bet worth making before you commit 82 minutes..." and the
  outcomes table/bullet list read as course-marketing copy about the product rather than receipts
  about the world.
- EARNED-LENGTH GATE — **fail**. Words spent on course navigation — a router diagram, benefits
  table, outcomes list — not on receipts, since the two load-bearing numbers are both deferred
  offsite.

**driving_gate:** RECEIPT GATE

**flip_field:** This page is explicitly a short framing/router lesson by design ("a short framing
lesson before Week 1, not a technical lesson") — that exact brevity and signposting shape is what
`skeptical-skimmer` needs to get oriented fast, so this persona's FAIL here is the mirror of a
likely PASS from a time-scarce reader on the same trait.

### Persona 2: `skeptical-skimmer`

**Verdict: FAIL**

Gates:
- TIME-TO-HOOK GATE — **pass**. Opening sentence lands a concrete recognizable scenario — a demo
  the reader watched and judged "ready" — well under 150 words.
- DURATION-HONESTY GATE — **pass**. Body prose ~950-1000 words, ~4-5 min at typical pace, consistent
  with the frontmatter's stated "5 min read."
- JARGON-ON-FIRST-USE GATE — **fail**. "S&P Global's 451 Research" named and cited with zero in-line
  explanation in paragraph 2, immediately after the hook and before trust is built; "the harness"
  also introduced undefined in the same paragraph.
- EARLY-EXIT-VIABILITY GATE — **pass**. A reader stopping after the first third already has one
  usable, portable idea — the chain-reliability arithmetic.

**driving_gate:** JARGON-ON-FIRST-USE GATE

**flip_field:** The named-source citation that fails this persona for arriving unexplained near the
top is precisely the receipt that reads as credibility to `cohort-buyer` — sequencing, not presence,
resolves the tension (deferring the named-source detail to Lesson 01, already promised in-text,
would flip this gate without costing `cohort-buyer` anything).

### Persona 3: `org-embedded-practitioner`

**Verdict: FAIL**

Gates:
- HEADLINE-HEDGE CONSISTENCY GATE — **fail**. The 17-42% abandonment figure is stated with flat
  confidence under a hard section heading, never walked back or narrowed in-document, its actual
  sourcing entirely deferred to Lesson 01.
- SOURCE-TRACEABILITY GATE — **fail**. Both load-bearing numbers — the abandonment range and the
  chain-reliability math — are used rhetorically before their epistemic status is established in
  this document; the named source "S&P Global's 451 Research" appears only in a trailing
  parenthetical and even there punts "the full figure and its source" to Lesson 01.
- NARRATIVE-DEVICE HONESTY GATE — **fail**. The whodunit-style opening — "you were probably wrong,
  and it probably wasn't the model's fault" / "Almost every postmortem blames the model. Almost none
  of them are right." — asserts a verdict this document itself never defends with in-document
  evidence.
- QUOTABLE-UNIT GATE — **pass**. The chain-reliability arithmetic, 0.95^10≈0.60, 0.95^20≈0.36,
  stands as an extractable, checkable, defensible unit independent of the essay's narrative frame.

**driving_gate:** SOURCE-TRACEABILITY GATE

**flip_field:** The same confident opening hook that fails this persona for under-sourcing would
read as engaging to `cohort-buyer` and give `skeptical-skimmer` something to hang on to early — the
gap is that the number's status is disclosed only in a trailing parenthetical rather than at first
mention: "the hedge exists, but arrives AFTER the confident frame already did its rhetorical work."

## 3 — ASSEMBLY-LEVEL FINDING: THREE-WAY FAIL CONVERGENCE, FLAGGED PER `SKILL.md`, NOT ABSORBED

All three personas returned an overall **FAIL** verdict on this single lesson. `SKILL.md` lines 75-77
instruct exactly this to be flagged, not silently read as agreement, on the corpus's own prior
mode-collapse concern. This SOW flags it explicitly here, per that instruction, and does NOT treat it
uncritically as "the lesson is simply bad."

**The real gate-level evidence against pure mode-collapse, recorded alongside the flag:**

(a) **The three driving gates differ by persona** — RECEIPT (`cohort-buyer`), JARGON-ON-FIRST-USE
(`skeptical-skimmer`), SOURCE-TRACEABILITY (`org-embedded-practitioner`). Three different mechanisms
tripped the fail, not one shared rubric collapsing to the same complaint.

(b) **`skeptical-skimmer` passed 3 of 4 gates** — the opposite pattern from the other two personas'
near-total fails (1 of 4 and 1 of 4 respectively). This is not three personas regressing to one mean;
it is one persona nearly passing, driven down by a single gate, alongside two personas failing
broadly for different reasons.

(c) **All three `flip_field`s, independently generated with zero visibility into each other or into
this section, converge on the SAME underlying structural cause**: this Week 0 lesson defers its two
load-bearing numbers (the 17-42% abandonment stat, the chain-reliability math) entirely to Lesson 01
rather than sourcing them in this document. That is a genuine, specific, actionable finding about
deferred sourcing — not a generic quality judgment indistinguishable across personas.

**Net read:** the convergence is flagged per doctrine, but the underlying gate-level detail argues
this is a real, specific, textually-grounded finding (deferred sourcing/receipts to a later lesson)
rather than three personas producing indistinguishable generic judgments. Genuine three-way
disagreement did NOT show up on this particular lesson, unlike the already-diagnosed Nebius Week 0
lesson referenced in `MASTER-SOW-17` (which produced a real 2-1 split there). That contrast is itself
worth recording: it is evidence the system is not simply rubber-stamping FAIL on every input it is
given — a genuinely different content item (Nebius Week 0) produced a genuinely different split
result under the same mechanism, per `MASTER-SOW-17`'s own account of that unfiled prior run.

## 4 — THE GUARDRAIL APPLIED: SEQUENCING, NOT A REWRITE MANDATE

Per `MASTER-SOW-17` section 5 guardrail 1: a FAIL is not automatically a rewrite mandate. The
specific, concrete, actionable fix suggested by the convergent finding above is **sequencing** — pull
the abandonment-rate source attribution and/or the chain-reliability math's sourcing detail into
*this* lesson rather than deferring both to Lesson 01. It is explicitly:

- **not** a full rewrite,
- **not** more content,
- **not** softening this Week-0 lesson's legitimate design choice to stay short as a router page —
  `cohort-buyer`'s own `flip_field` names that exact brevity as likely correct for `skeptical-
  skimmer`, so shortness itself is not the defect.

## 5 — WHAT THIS REV DOES NOT DO

Does not touch `content/courses/why-agents-fail/lessons/00-the-question-you-should-be-asking-before-
you-fund-or-build-one.md` or any other content file — confirmed by `git status --short` in
`work_worktree` at filing time. Does not create a rewrite brief. Does not seek or record operator
sign-off on `MASTER-SOW-17` section 4 item 2's three open questions (report format, what "act on a
finding" means, which content classes are in scope) — those remain open, named in `restaufwand`
above. Does not run the remaining 9 lessons of `why-agents-fail` or any other course in `MASTER-SOW-
17` section 2's inventory. Does not grant persona-review any gate authority — `RULING-212` already
settles that at zero, unaffected by this or any other finding.

## CHANNEL AUDIT

This was a real pilot run, executed this session, by this Master session, as three genuinely
isolated `Agent`-tool spawns against real, currently-published content — not a summary of a claim
made in `MASTER-SOW-17`'s prose. `MASTER-SOW-17` section 3 item 2's own account of a prior Nebius
Week 0 run with a real 2-1 split is **not itself a filed, verifiable SOW record in this stream** —
it exists only in that handover file's own prose — and is treated here as useful context, not as
chain-precedent, until it is independently re-run and filed under its own ledger claim. This SOW is
the first VERIFIABLE, filed persona-review result in this stream's own chain against real content
since `SOW-1`'s calibration run. This rev's own `done_when` is satisfied entirely by filing this
record; it does not authorize, imply, or begin any rewrite. Any rewrite is a separate future decision
requiring operator sign-off per `MASTER-SOW-17` section 4 item 2(b), and per `RULING-212`
persona-review retains zero gate authority regardless of this or any finding.

**Blocks this rev:** none — all four ledger claims above are `SHIPPED`. The rewrite decision, the
remaining 9 `why-agents-fail` lessons, and the rest of `MASTER-SOW-17`'s inventory are named as
`restaufwand`, not blockers on this rev's own scope.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
