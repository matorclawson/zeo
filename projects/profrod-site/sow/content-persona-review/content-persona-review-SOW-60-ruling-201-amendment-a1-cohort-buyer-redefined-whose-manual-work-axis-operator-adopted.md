---
sow: content-persona-review
project: profrod-site
rev: a
n: 60
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 59
status: SHIPPED
lifecycle: WORK
issue_first: false
requested_by: "the operator, live in this session, unprompted by any prior work item: 'i keep
  wondering about really who is our buyer and target user' -- naming a direct reaction to Skool-
  style community register ('the icks... grifting and praying on well-intended but naive
  individuals'), a contrasting positive reaction to the Maven course pages sent earlier, and his
  own candidate reasoning that budget availability, urgency, and transformation may be the real
  filter rather than a job title or company size. Asked directly whether the buyer is 'startupers,
  developers who are business minded.'"
resolved_by: "operator: chose 'adopt the whose-manual-work axis (Sparring's recommendation)' via
  AskUserQuestion, after Master relayed Sparring's independent re-examination
  (SPARRING-RESPONSE-COHORT-ICP-REEXAMINATION-2026-08-21.md) in full, including the uncomfortable
  finding that RULING-201 s3 had silently reversed the operator's own 2026-08-05 exclusion of
  consultants/agencies without ever arguing the reversal. Implemented as RULING-201 Amendment A1,
  landed org@625e97f; the one dependent persona file updated to match, landed profrod-site@636f9d8."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_work_repo: 636f9d8
last_head_sow_repo: 625e97f
standdown_cause: N/A
standdown_ground: "Not a handover -- normal work filing, closing this session's cohort-ICP
  re-examination thread."
done_when: "satisfied by this filing's own record: RULING-201 Amendment A1 landed and pushed to
  origin/main; the rigor-checker persona file (the one skill-level artifact that quoted RULING-201
  s3's now-superseded illustration list verbatim) updated and pushed to match; both re-verified by
  direct re-fetch against origin/main, not trusted from push output alone."
restaufwand: "RULING-201 A1.7 names two real open items, explicitly not ruled by this amendment:
  (1) the shipped ICP_IDS enum's 'early' (career-changer) value is used by 0 of 11 shipped courses
  -- either the catalogue owes that reader a course or the enum owes an honest retirement; (2) the
  shipped catalogue is genuinely bimodal (tasks:[code] on 6 of 11 courses vs. business-outcome
  courses for non-programmers on the rest) -- a real product-layer question the operator's own
  question surfaced but this amendment does not resolve, since it lives one layer below ICP
  definition. Per Sparring's own attestation limit, EVERY ICP position in this amendment,
  including its own recommended axis, is a prior with zero real enrollment/conversion data behind
  it (students: 0 on all 11 courses) -- it should be held as the operator's best current
  hypothesis, not a settled fact, until RULING-209 Q8's free-text field or real registrations
  provide a first real signal."
ledger:
  - claim: sparring-found-a-silent-reversal-of-a-landed-operator-decision-not-just-a-recalibration-question
    state: SHIPPED
    commit: "org@376ad63 (SPARRING-RESPONSE-COHORT-ICP-REEXAMINATION-2026-08-21.md)"
    check: "Convened a fresh Sparring round with the operator's verbatim question and reasoning,
      explicitly asked for an independent read rather than a validation of Master's own framing.
      Sparring walked the citation chain from BUILD-SOW-16/18 (2026-08-05, the operator's original
      exclusion of consultants/agencies, recorded in two independent SOWs) through the F3 relay
      (2026-08-06, flagging an unresolved collision) to RULING-201 s3/s3b (2026-08-16/18, which
      listed the excluded profiles as the buyer and asserted 'they never did [conflict]'),
      verified against the actual bytes of each cited document rather than accepted at face value.
      Found the reconciliation cited the wrong document as the source of the exclusion (BUILD-SOW-
      20 cites the 2026-08-05 decision; it does not own it), meaning RULING-201 reversed a real
      operator decision without ever arguing the reversal on its merits -- a finding neither
      Master's framing nor the operator's own question had anticipated."
    gate: "direct read of SPARRING-RESPONSE-COHORT-ICP-REEXAMINATION-2026-08-21.md in full by
      Master before relaying any of it to the operator; Sparring's own attestation section names
      exactly which documents were read to EOF and which frontmatter/bytes were machine-extracted
      versus eyeballed"
  - claim: operator-presented-the-uncomfortable-finding-directly-not-softened
    state: SHIPPED
    commit: "n/a -- an AskUserQuestion interaction, this session"
    check: "Relayed Sparring's finding to the operator without softening it -- that his own earlier
      decision had been silently overridden, and that his current 'icks' independently re-derive
      an instinct he already held and had already ruled on once. Presented the proposed axis
      (whose manual work is removed) with a full draft of what it would concretely change,
      including the two exclusions it would restore, rather than a vague description."
    gate: "the operator's own selection, recorded verbatim in RULING-201 A1's own ground section"
  - claim: ruling-201-amendment-a1-landed-and-dependent-artifact-updated-not-left-stale
    state: SHIPPED
    commit: "org@625e97f (RULING-201 Amendment A1, using Sparring's own drafted A1.1-A1.7
      language), profrod-site@636f9d8 (rigor-checker.md persona file rewritten to match -- it had
      quoted RULING-201 s3's now-superseded illustration list verbatim, including 'the boutique-
      agency owner,' a profile the amendment explicitly excludes)"
    check: "Checked the corpus for other artifacts derived from RULING-201 s3 rather than assuming
      only the ruling itself needed updating -- found and fixed the one persona file that would
      otherwise have gone stale by its own stated re-read discipline (its status_header commits to
      re-reading RULING-201 if that ruling's updated: date moves past the header's own date, which
      it did). Confirmed via grep that no other file in the repo still quoted the withdrawn
      illustration list. RULING-201 A1.7 explicitly did NOT alter the shipped ICP_IDS enum or
      RULING-209's Q1 registration question -- verified this was the correct scope (Q1 routes the
      whole free catalogue, not a cohort gate) rather than an oversight, per Sparring's own
      explicit reasoning in the filed response."
    gate: "grep across profrod-site for stale references to the withdrawn illustration list after
      the edit; python3 yaml.safe_load re-parse of RULING-201's frontmatter after the edit; git
      fetch + git log origin/main -1 + git rev-list --left-right --count in both repos after each
      push, this session"
---

# CONTENT-PERSONA-REVIEW SOW-60 — RULING-201 Amendment A1: the cohort buyer is redefined by whose manual work is removed, not a spend threshold or a job title; the operator's own 2026-08-05 exclusion, silently reversed, is restored on stated doctrine

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT** · **MASTER seat, direct act, Sparring convened for independent re-examination.**

## 0 — WHAT HAPPENED, IN ORDER

1. The operator asked, unprompted by any open work item, who the cohort buyer actually is —
   naming a direct emotional reaction to Skool-style community marketing ("the icks... grifting
   and praying on well-intended but naive individuals"), a contrasting positive reaction to the
   Maven course pages he'd sent earlier this session, and his own candidate reasoning ("budget
   availability, urgency, and transformation," not job title) with a direct question: "are we
   rather targeting startupers? developers who are business minded?"
2. Rather than answering from memory or from `RULING-201`'s text alone, convened a fresh Sparring
   round — explicitly asked for an independent read that might reject Master's own framing of the
   question, and grounded it in the actual course content and the actual ruling chain rather than
   in the operator's message alone.
3. Sparring's round surfaced something neither Master nor the operator had asked about: `RULING-201`
   s3 (2026-08-16/18) had silently reversed a real operator decision from 2026-08-05 that
   explicitly excluded consultants and the agency-reseller model from the cohort ICP, and the
   ruling's own reconciliation note ("they never did [conflict]") was not supportable against the
   cited document's own text. Sparring also found the operator's own "icks" today were an
   independent re-derivation of that same 2026-08-05 instinct, not a new doubt.
4. Sparring proposed a concrete replacement axis — "the buyer's own recurring manual work is the
   thing being removed" — checked against the operator's actual course catalogue (machine-extracted
   `icp:`/`tasks:` frontmatter across all 11 shipped courses, not assumed), which refuted the
   operator's own candidate answer ("business-minded developers") on the property's own shipped
   bytes: 0 of 11 courses carry the career-changer ICP tag, and the flagship course's own
   prerequisites explicitly refuse the developer framing.
5. Master relayed all of this to the operator directly and without softening — including the
   uncomfortable part (his own earlier decision had been overridden without argument) — with a
   concrete draft of what adopting the proposed axis would change. **The operator chose to adopt
   it.**
6. Implemented as `RULING-201` Amendment A1, using Sparring's own drafted language. Checked the
   corpus for dependent artifacts rather than assuming only the ruling needed updating — found and
   fixed one persona file (`rigor-checker.md`) that would otherwise have gone stale by its own
   stated re-read discipline.
7. Both changes landed, pushed, and re-verified against `origin/main` by direct re-fetch in both
   repos.

## 1 — WHAT IS DONE

- `org@625e97f`: `RULING-201` Amendment A1 — the cohort buyer's defining property is now "whose
  own recurring manual work is removed," with the ~5k threshold retained as a necessary condition
  and job titles demoted to non-binding illustrations; the reseller/agency model and the
  career-transformation buyer excluded on stated doctrine; the record corrected on the 2026-08-05
  reversal; `RULING-209`'s shipped ICP enum and Q1 explicitly untouched.
- `profrod-site@636f9d8`: `.claude/skills/persona-review/personas/rigor-checker.md` — "Who this
  is" section rewritten to match the amended definition; the `formerly`/`derived_from`/
  `status_header` frontmatter fields updated for accuracy.

## 2 — WHAT IS NOT DONE, AND WHOSE ACT IT IS

Two real, named items from `RULING-201` A1.7, explicitly not resolved by this amendment:
1. The shipped `ICP_IDS` enum's `early` (career-changer) value has zero supporting courses (0 of
   11) — either the catalogue owes that reader a course or the enum owes an honest retirement.
2. The catalogue itself is genuinely bimodal (business-outcome courses for non-programmers
   alongside agent-engineering courses for people who ship systems) — a real product-layer
   question the operator's own question surfaced, one layer below where this amendment operates.

Per Sparring's own attestation limit, restated here rather than left only in the Sparring filing:
**every ICP position in this amendment, including its own recommended axis, is a prior with zero
real enrollment or conversion data behind it** (`students: 0` on all 11 courses). It should be held
as the operator's best current hypothesis, not a settled fact, until real registrations or
`RULING-209` Q8's free-text field provide a first genuine signal.

## CHANNEL AUDIT

Every claim checked against real files this session: the citation chain from `BUILD-SOW-16`/`-18`
through the F3 relay to `RULING-201` s3/s3b was walked to bytes by Sparring, not assumed; the
course catalogue's `icp:`/`tasks:` frontmatter was machine-extracted across all 11 shipped courses,
not eyeballed; a grep confirmed no other file in the repo still carried the withdrawn illustration
list after the persona-file fix; both pushes re-verified against `origin/main` by direct re-fetch.
The uncomfortable finding (a silent reversal of the operator's own earlier decision) is preserved
and relayed to the operator directly, not smoothed into "RULING-201 needed recalibrating."

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model, MASTER seat.
