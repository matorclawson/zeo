---
sow: content-persona-review
project: profrod-site
rev: a
n: 44
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 43
status: RULING-REQUESTED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "SOW-34 section 4 item 5's own restated priority: articles (13) and notes (28) are
  persona-reviewed with zero rewrite work started — the corpus's last untouched content class.
  Before dispatching any rewrite work on this class, Master ran the same Category A/B/C triage
  SOW-5 ran on lessons (the basis for SOW-6's own tiered strategy) against the already-durable
  raw persona-review data, to check whether that same tiered strategy transfers cleanly or needs
  its own operator decision — per this session's own standing discipline against silently
  inferring that a decision made for one content class extends to another."
resolved_by: "UNRESOLVED — filed to bring a real, computed finding to the operator before
  dispatching any rewrite work on this class, rather than assuming SOW-6's lesson-strategy
  applies unchanged."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_work_repo: 54f77bf
last_head_sow_repo: b39bf80
done_when: "satisfied when the operator (or Master, if this is judged a structural/mechanical
  call rather than a fresh editorial one) rules on the fork named in section 2 below, filed as
  its own subsequent SOW citing this one."
restaufwand: "Any actual rewrite work on articles/notes, entirely unstarted, blocked on this
  scoping question. The raw persona-review data itself needed no regeneration — already durable
  at org/projects/profrod-site/sow/content-persona-review/data/articles-notes-persona-review-
  raw-2026-08-21.json, confirmed present and valid this session (again)."
ledger:
  - claim: triage-computed-directly-from-raw-json-not-narrated-cross-checked-against-sow-34s-table
    state: SHIPPED
    commit: "n/a — an analysis record, no code or content changed"
    check: "A python3 script applied SOW-5's own Category A/B/C classification logic (A: skeptical-
      skimmer fails on TIME-TO-HOOK/JARGON-ON-FIRST-USE, both other personas already pass; B: 2+
      personas fail, a genuine cross-persona tradeoff; C: exactly 1 persona fails, not hook-shaped)
      directly against the raw JSON's 41 per-piece finding blocks (13 articles + 28 notes).
      Result: articles = 2 Category A, 11 Category B, 0 Category C. notes = 0 Category A, 26
      Category B, 2 Category C. A second, independent tally (ALL-PASS/ALL-FAIL/SPLIT convergence,
      the simpler classification already used in SOW-34's own table) was computed from the same
      raw data as a cross-check: articles 6 SPLIT/7 ALL-FAIL, notes 15 SPLIT/13 ALL-FAIL — an
      EXACT match to SOW-34 section 1's own convergence table, confirming both this session's
      re-read of the raw data and SOW-34's own prior claim are sound."
    gate: "python3 script run this session against
      org/projects/profrod-site/sow/content-persona-review/data/articles-notes-persona-review-
      raw-2026-08-21.json (confirmed present, valid JSON), output captured; second independent
      tally cross-checked against SOW-34 section 1's own table, exact match on all 4 numbers"
  - claim: the-finding-is-structurally-different-from-the-lesson-corpus-not-a-minor-variance
    state: SHIPPED
    commit: "n/a — the substantive finding this SOW exists to surface"
    check: "SOW-5's lesson triage found 29/140 (21%) as safe Category-A Tier-1 fixes — a large
      enough first tranche to justify SOW-6's entire tiered sequencing strategy (ship the safe
      29 first, mandatory re-verify, THEN tackle the harder 110). Articles/notes triage finds
      2/41 (5%) as Category A, with 0 of the 28 notes qualifying at all. The lesson-corpus
      strategy's core value proposition — a large, safe, mechanical first tranche that ships fast
      and de-risks the harder tranche's sequencing — barely exists for this content class. Nearly
      everything here (37 of 41 pieces, 90%) needs real editorial judgment from the first edit,
      not a mechanical hook reorder."
    gate: "direct comparison of this session's own computed 2/41 (5%) Category-A fraction against
      SOW-5 section 3's own recorded 29/140 (21%) fraction for lessons, both read/computed this
      session"
---

# CONTENT-PERSONA-REVIEW SOW-44 — articles/notes triage computed: the lesson-corpus tiered strategy barely applies here

**Created:** 2026-08-21 · **Status:** `RULING-REQUESTED` · **Execution model: AGENT** · **MASTER seat.**

## 0 — WHY THIS SOW EXISTS INSTEAD OF DISPATCHING REWRITE WORK DIRECTLY

`SOW-34` named articles (13) and notes (28) as the corpus's last untouched content class, already
persona-reviewed. Before dispatching any rewrite work, Master ran the same triage logic `SOW-5`
used to justify `SOW-6`'s own tiered strategy — because assuming that strategy transfers unchanged
to a different content class, without checking, would be exactly the kind of silent inference this
session has repeatedly corrected for elsewhere (the SOW-6 re-verification gate, the per-course
ownership model).

## 1 — THE FINDING: THIS CONTENT CLASS DOES NOT LOOK LIKE THE LESSON CORPUS

| | Category A (safe Tier-1) | Category B (real tradeoff) | Category C (non-hook) |
|---|---|---|---|
| **Lessons** (SOW-5, 140 total) | 29 (21%) | 48 (34%) | 62 (44%) |
| **Articles** (13 total) | 2 (15%) | 11 (85%) | 0 |
| **Notes** (28 total) | 0 (0%) | 26 (93%) | 2 (7%) |

The lesson corpus had a large enough safe-fix tranche (21%) to justify shipping it first, mandatorily
re-verifying it, and only then tackling harder tiers — the entire structure `SOW-6` built. Articles
and notes do not have that tranche. 90% of the 41 pieces (37 of 41) need real editorial judgment
from the very first edit. Running `SOW-6`'s exact sequencing here would mean either (a) treating 2
articles as a token "Tier 1" that doesn't meaningfully de-risk anything, or (b) skipping straight to
per-piece judgment calls for nearly everything, which is a different operating mode than the one
`SOW-6` was built to authorize.

## 2 — THE FORK

**Option A.** Apply `SOW-6`'s exact structure anyway: fix the 2 Category-A articles first (small,
low-value but consistent with precedent), re-verify, then treat the remaining 39 as one large
Tier-2/3-equivalent batch needing per-piece judgment — the same operating mode already proven this
session on the 3 previously-blocked courses.

**Option B.** Skip the token Tier-1 step for this content class (it doesn't do the risk-reduction
work it did for lessons) and go straight to per-piece editorial judgment on all 41, using the
compare-and-vote tool (`SOW-40`, now live) for any piece where a real cross-persona tradeoff
surfaces — which, per this triage, is nearly every piece.

**Option C.** Treat articles and notes as needing their own, freshly-reasoned strategy decision
(their own SOW-6-equivalent) rather than either directly reusing or directly skipping the lesson
corpus's structure — e.g., because articles and notes may serve a different mix of reader personas
than lessons do (a hypothesis this SOW does not test), which could change the ownership-brief logic
`SOW-37` used for courses.

## 3 — LEAN

Lean is **toward Option B** — the data does not support treating a 2-piece Category A as a
meaningful first tranche, and the compare-and-vote tool now exists specifically to handle the
per-piece tradeoff volume this triage shows is the real shape of this content class. But this is a
strategy call with real downstream consequences (all future articles/notes streams' authorization
depends on it), matching the kind of decision `SOW-6` itself was filed to make explicitly rather
than assumed — this SOW does not decide it unilaterally.

## CHANNEL AUDIT

The triage numbers are computed directly from already-durable raw data, cross-checked against
`SOW-34`'s own independently-filed convergence table with an exact match on all 4 figures — not
narrated from memory or assumed transferable from the lesson corpus without checking.

**Blocks this rev:** the fork above. Next act: operator or Master rules on which option to take,
filed as a subsequent SOW citing this one, before any articles/notes rewrite work is dispatched.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model, MASTER seat.
