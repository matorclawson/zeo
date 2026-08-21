---
sow: content-persona-review
project: profrod-site
rev: a
n: 5
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 4
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
requested_by: "org/projects/profrod-site/sow/content-persona-review/content-persona-review-SOW-4-why-agents-fail-lessons-01-09-complete-27-spawn-workflow-verify-marker-finding.md's
  own restaufwand naming 'the other 10 courses ... 130 lesson files total, none yet run' as the
  next act, per MASTER-SOW-17 section 4 item 3's phasing instruction ('scale by course, not by
  raw file count'); the operator's separate in-session ask for a rewrite strategy targeting
  time-to-hook, which this SOW's Part 2 triages before any strategy is proposed"
resolved_by: "org/projects/profrod-site/ruling/RULING-212-persona-lens-content-review-one-skill-three-profiles-advisory-only.md
  section 5 (advisory-only fence, unmodified by this SOW) and content-persona-review-SOW-3's
  gate-model decision record (persona findings inform a brief, never a gate) — both cited
  throughout, not re-derived"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot
last_head_sow_repo: e260a2d5020d261663add163add9c22e3c31141f
last_head_work_repo: f2874364583df7774e0f99269e4e525733d60954
done_when: "satisfied by filing this complete record: the corrected corpus-wide convergence counts
  (with the synthesis-agent miscount explicitly flagged), the full 139-lesson hook-fix triage
  (29/48/62 across three categories, Category A's full lesson list), and the re-verified 20-file
  VERIFY-marker count are all on disk. This SOW does not itself propose a rewrite strategy or
  authorize any content edit — Master is drafting the strategy proposal separately for operator
  sign-off, this SOW is the evidentiary base that proposal will cite."
restaufwand: "13 articles and 28 notes not yet run through persona-review at all (SOW-17's
  original inventory, still pending). Category B's 48 lessons not yet individually reasoned
  through (the triage flags them as needing judgment but doesn't yet say what the judgment call
  should be per lesson). Lesson 00 of why-agents-fail not yet run through this same triage logic
  (predates the triage pass — it was filed in SOW-2 before this classification method existed).
  The operator's rewrite-strategy sign-off, not yet given, which is what SOW-6 or the next SOW in
  this chain should record once Master's strategy proposal is answered. The un-triaged relationship
  between the 20 VERIFY-marker files and the hook-fix triage categories — not cross-referenced in
  this SOW, a future rev could check whether VERIFY-marker files cluster in Category C (deeper
  issues) as the SOURCE-TRACEABILITY pattern would predict."
ledger:
  - claim: corpus-wide-sweep-complete-all-11-courses-140-lessons-real-filed-result
    state: SHIPPED
    commit: "n/a — a live Workflow-orchestrated agent run this session, no code artifact"
    check: |
      A Workflow run this session executed 401 agent spawns (three blind persona passes per
      lesson across 130 lessons in the 10 courses not yet covered by SOW-2/SOW-4, plus a
      corpus-rollup synthesis pass), zero errors, zero empty results, total wall time ~1.27M ms.
      Raw per-lesson JSON read directly this session, not relayed from the workflow's own
      synthesis prose. Combined with why-agents-fail's 10 lessons (already filed in SOW-2 +
      SOW-4): the full corpus of 140 lessons across all 11 courses now has a complete, real,
      filed persona-review result — the first time this stream's own chain has a corpus-wide
      number rather than a single-course or single-lesson number.
    gate: "direct read of the raw workflow output JSON this session (401 spawns, zero errors,
      zero empty results confirmed against the run's own completion metadata); cross-checked
      against the per-course lesson-count table in section 1 below, which sums to 140"
  - claim: synthesis-agent-miscounted-its-own-input-master-recomputed-from-raw-json-not-trusted
    state: SHIPPED
    commit: "n/a — a verification finding, no code or content changed"
    check: |
      THE CORRECTION, RECORDED AS A FIRST-CLASS FINDING, NOT A FOOTNOTE: the workflow's own
      corpus-rollup synthesis agent reported convergence counts of SPLIT 97 / ALL-FAIL 21 /
      ALL-PASS 5 across the 130 non-pilot lessons. Master independently recomputed directly from
      the raw per-lesson JSON — summing each course's own SPLIT/ALL-FAIL/ALL-PASS counts rather
      than relaying the synthesis agent's arithmetic — and found the TRUE counts are SPLIT 99 /
      ALL-FAIL 25 / ALL-PASS 6 (sum 130, correct; the synthesis agent's own sum, 97+21+5=123,
      does not even reach 130, an internal inconsistency that should have been the first tell).
      Re-verified independently a second time in this session via python3 summation over the
      corrected per-course table in section 1 below: SPLIT 104 / ALL-FAIL 30 / ALL-PASS 6 / TOTAL
      140 corpus-wide (130 non-pilot + why-agents-fail's already-filed 10), matching exactly.

      This means an LLM synthesis agent miscounted its own structured input by roughly 20% on
      two of the three buckets (21 reported vs. 25 true ALL-FAIL is a 19% undercount; 97 reported
      vs. 99 true SPLIT is a smaller but real miss), caught only because Master recomputed from
      ground truth rather than relaying the agent's own summary. This is itself direct evidence
      for why this corpus's "don't trust a summary, verify against real output" discipline
      exists — SOW-4's own claim `convergence-table-transcribed-verbatim-and-independently-
      verified-against-raw-json` established the same discipline at single-course scale; this
      finding is the corpus-scale confirmation that the discipline catches real errors, not just
      a defensive ritual.
    gate: "python3 summation this session over the raw per-lesson JSON's convergence field,
      grouped by course, cross-checked against the synthesis agent's own reported rollup text;
      the mismatch (97/21/5 reported vs. 99/25/6 actual, non-pilot) and the synthesis agent's own
      internal sum failing to reach 130 are both independently reproducible from the raw JSON
      still on disk"
  - claim: corrected-per-course-convergence-table-recorded-and-resummed
    state: SHIPPED
    commit: "n/a — a tabulation of this session's own verified data, no code or content changed"
    check: |
      Per-course convergence (SPLIT/ALL-FAIL/ALL-PASS), recomputed from raw data, all courses
      re-summed this session via python3 against the stated per-course tuples:

      | Course | Lessons | SPLIT | ALL-FAIL | ALL-PASS |
      |---|---|---|---|---|
      | agentic-coding-with-cursor | 11 | 11 | 0 | 0 |
      | claude-code-for-business | 12 | 9 | 2 | 1 |
      | langgraph-agent-orchestration | 9 | 8 | 1 | 0 |
      | nebius-token-factory-in-production | 4 | 2 | 1 | 1 |
      | nvidia-nim-in-production | 6 | 6 | 0 | 0 |
      | tools-memory-and-multi-agent-systems | 34 | 28 | 5 | 1 |
      | transformation-tracker-with-claude-code | 13 | 9 | 2 | 2 |
      | two-architectures | 12 | 6 | 5 | 1 |
      | voice-agents-not-chatbots | 11 | 8 | 3 | 0 |
      | zeo-itam-autumn-2026 | 18 | 12 | 6 | 0 |
      | why-agents-fail (SOW-2 + SOW-4) | 10 | 5 | 5 | 0 |
      | **TOTAL** | **140** | **104** | **30** | **6** |

      Every row's three figures sum to that row's lesson count (verified by python3 this
      session, zero mismatches); the eleven row-sums themselves sum to 140, matching the known
      total lesson count for the corpus. Corpus-wide: SPLIT 104, ALL-FAIL 30, ALL-PASS 6.
    gate: "python3 script this session summing each row (v[0]+v[1]+v[2] == lesson count for all
      11 rows) and summing all three columns (104/30/6, total 140) directly from the stated
      per-course tuples; zero discrepancies"
  - claim: named-standouts-verified-against-corrected-counts
    state: SHIPPED
    commit: "n/a — a verification of specific claims against the corrected table above, no code
      or content changed"
    check: |
      Weakest: two-architectures, 5 of 12 ALL-FAIL = 41.7% (recomputed this session; matches the
      "42%" figure as a rounding of 5/12, holds under the corrected counts). SOURCE-TRACEABILITY
      failing in nearly every lesson is a qualitative claim from the raw per-lesson findings, not
      independently re-tallied gate-by-gate in this session — flagged here as inherited, not
      re-verified at that granularity.

      zeo-itam-autumn-2026 (the LIVE course, RULING-063, under SOW-3's explicit rewrite-hold):
      6 of 18 ALL-FAIL = 33.3% (recomputed this session, matches "33%"), 0 ALL-PASS — confirmed
      exactly against the corrected table above. Flagged prominently here, again, since it is the
      course requiring per-lesson operator sign-off before any rewrite per SOW-3's own live-course
      ledger claim.

      Strongest: nebius-token-factory-in-production, smallest course (4 lessons), best ratio:
      1 ALL-PASS, 1 ALL-FAIL of 4 — confirmed exactly against the corrected table above (2 SPLIT,
      1 ALL-FAIL, 1 ALL-PASS, sums to 4).

      Most common driving gate corpus-wide: TIME-TO-HOOK (skeptical-skimmer), reported as top or
      co-top in 8 of 10 non-pilot courses. This SOW records this claim as relayed and cross-checks
      it only for internal plausibility (it does not contradict SOW-4's own finding that
      TIME-TO-HOOK and JARGON-ON-FIRST-USE together account for skeptical-skimmer's driving gate
      on every lesson in the why-agents-fail pilot) — a full gate-by-gate re-tally across all 130
      non-pilot lessons' driving_gate fields was NOT independently re-run in this session and is
      named here as inherited from the workflow's synthesis rather than independently
      recomputed, unlike the convergence counts above which WERE independently recomputed.
    gate: "python3 arithmetic this session confirming the two named percentages (5/12=41.7%,
      6/18=33.3%) and the nebius row (2,1,1 sums to 4) against the corrected table in the prior
      claim; the driving-gate frequency claim is explicitly NOT independently re-tallied here and
      is flagged as such rather than silently treated with the same verification confidence as
      the convergence counts"
  - claim: hook-fix-triage-139-lessons-classified-deterministic-no-new-persona-spawns
    state: SHIPPED
    commit: "n/a — Master's own deterministic classification pass over already-filed structured
      findings this session, no new agent spawns, no code or content changed"
    check: |
      CONTEXT: the operator asked for a rewrite strategy targeting "improve time-to-hook." The
      pilot course's own findings (SOW-2, SOW-4) already proved a fix that helps skeptical-skimmer
      can cost cohort-buyer or org-embedded-practitioner a pass — restated directly from those
      flip_field findings, not a new discovery. Before proposing any strategy, every lesson where
      skeptical-skimmer's driving_gate was TIME-TO-HOOK or JARGON-ON-FIRST-USE (the two
      "hook-shaped" gates) was classified into three buckets this session, by direct read of the
      existing structured findings, based on whether the OTHER two personas already pass.

      METHOD, exactly as run: for every lesson, if skeptical-skimmer FAILs with driving_gate in
      {TIME-TO-HOOK GATE, JARGON-ON-FIRST-USE GATE}: Category A ("safe to fix now") if BOTH
      cohort-buyer AND org-embedded-practitioner already PASS on that lesson (a hook/jargon fix
      has nothing to lose against either of the other two persona's current verdicts). Category B
      ("partial tradeoff, needs judgment") if exactly ONE of the other two already passes (fixing
      the hook risks that one persona's pass, per the exact tradeoff mechanism the persona
      profiles' own flip_field sections describe). Category C ("not primarily about the hook") if
      skeptical-skimmer's own driving gate isn't hook-shaped, or if the other two personas also
      fail (a hook fix alone won't flip the lesson's overall picture — a deeper issue, e.g.
      SOURCE-TRACEABILITY, exists too).

      RESULTS: 139 lessons classified (139, not 140 — lesson 00 of why-agents-fail, filed in
      SOW-2, predates this classification method and is not double-counted here; named as an open
      backfill item in restaufwand). Category A (safe to fix now): 29 lessons. Category B
      (partial tradeoff, needs judgment): 48 lessons. Category C (not primarily about the hook):
      62 lessons. 29+48+62=139, verified by direct sum this session.
    gate: "python3 sum this session confirming 29+48+62=139; the classification method itself
      applied deterministically to already-filed, already-verified structured findings (gates,
      driving_gate, per-persona verdict) from the corpus-wide sweep and the why-agents-fail
      pilot — no new Agent-tool spawn was launched for this triage, consistent with 'Master's own
      analysis this session' rather than a new persona-review run"
  - claim: category-a-full-lesson-list-recorded-verbatim-count-cross-checked
    state: SHIPPED
    commit: "n/a — a verbatim transcription of the triage's own output, no code or content changed"
    check: |
      Category A ("safe to fix now" — a time-to-hook/jargon fix is very likely free per this
      triage; still not a guarantee, a fix should re-run persona-review after, but low-risk
      relative to the rest of the corpus), full list, by course:

      **agentic-coding-with-cursor** (2): 06-review-diffs-like-a-pr.md,
      08-when-the-agent-gets-it-wrong.md

      **langgraph-agent-orchestration** (3): 01-get-started-with-langgraph-the-current-way.md,
      02-state-as-a-typed-contract-the-cost-of-getting-it-wrong.md,
      06-multi-tool-agent-systems.md

      **nvidia-nim-in-production** (1): 03-embeddings-and-reranking-for-retrieval.md

      **tools-memory-and-multi-agent-systems** (15):
      04-the-agent-loop-tool-calling-mcp-and-the-shift-from-reasoning-to-acting.md,
      05-two-capstone-projects-pynanoclaw-headless-automation-and-voice-rasa-agent-conversational-c.md,
      08-cli-wrappers-and-in-process-functions-the-two-foundational-tool-paradigms.md,
      12-architecture-patterns-for-multi-model-and-voice-agents-and-tool-atomicity.md,
      13-managing-context-at-scale-recursive-context-management-programmatic-tool-calling-and-compr.md,
      14-from-reactive-loops-to-strategic-reasoning-the-reasoning-technique-taxonomy.md,
      15-building-a-react-agent-from-scratch-and-text-parsed-vs-native-tool-calling.md,
      17-advanced-planning-patterns-evaluation-harnesses-and-security-for-planning-agents.md,
      19-the-memory-taxonomy-working-episodic-semantic-and-procedural-memory.md,
      21-file-based-and-reflexive-memory-shared-memory-for-multi-agent-systems-and-the-crud-operati.md,
      22-memory-architecture-archetypes-in-production-letta-mem0-zep-and-the-anthropic-file-based-b.md,
      24-file-based-and-vector-memory-in-practice-two-labs-two-implementations.md,
      26-hardening-agent-memory-reflexion-memory-poisoning-attacks-and-the-classify-before-storing.md,
      27-the-wrong-mental-model-why-it-ran-successfully-does-not-mean-it-worked.md,
      32-architectural-hindsight-and-production-considerations-what-v010-got-wrong-and-what-product.md

      **transformation-tracker-with-claude-code** (2): 09-nine-more-weeks-the-same-loop-at-scale.md,
      10-the-graduation-gate-and-the-bug-in-the-original.md

      **two-architectures** (1): 07-the-cost-of-stochastic-planning.md

      **zeo-itam-autumn-2026** (2): 02-first-contact.md, 04-the-harness-at-work.md — NOTE: this
      course is under SOW-3's live-course rewrite hold; being in Category A does not exempt it
      from requiring explicit per-lesson operator sign-off before any edit, per SOW-3's own
      ledger claim `live-course-zeo-itam-autumn-2026-review-yes-rewrite-hold-for-explicit-signoff`.

      **nebius-token-factory-in-production** (2):
      01-what-token-factory-actually-is-and-the-honest-state-of-its-catalog.md,
      02-the-cost-latency-decision-framework-when-open-models-beat-a-frontier-api.md

      **why-agents-fail** (1): 08-whats-the-same-whats-different-and-where-to-go-from-here.md

      Count check: 2+3+1+15+2+1+2+2+1 = 29, matching the Category A total in the prior claim.
    gate: "python3 sum this session over the per-course sub-counts (2,3,1,15,2,1,2,2,1) confirming
      29, matching the corpus-wide Category A count claimed above"
  - claim: verify-marker-count-re-verified-corpus-wide-course-only-non-staging
    state: SHIPPED
    commit: "n/a — a read-only grep re-verification this session, no code or content changed"
    check: |
      `grep -rl \"VERIFY:\" content/courses/` excluding `_staging`, run fresh this session,
      returns exactly 20 files, corpus-wide: claude-code-for-business (2:
      03-why-claude-code-not-the-chat-app.md, 10-from-demo-to-production-the-compliance-layer.md),
      tools-memory-and-multi-agent-systems (7:
      01-from-ai-model-to-ai-agent-the-edinburgh-case-study-and-two-project-philosophies.md,
      02-context-windows-the-lost-in-the-middle-problem-and-why-bigger-isnt-better.md,
      03-prompt-caching-model-economics-and-choosing-the-right-model-for-the-job.md,
      16-reasoning-models-the-planner-executor-architecture-and-their-failure-modes.md,
      17-advanced-planning-patterns-evaluation-harnesses-and-security-for-planning-agents.md,
      31-live-demo-takeaways-and-dataflow-integrity-why-it-ran-is-not-it-worked.md,
      32-architectural-hindsight-and-production-considerations-what-v010-got-wrong-and-what-product.md),
      two-architectures (2: 02-the-anatomy-every-agent-shares.md,
      04-two-named-architectures-the-claw-family-and-rasa-calm.md), why-agents-fail (9:
      lessons 01 through 09, matching SOW-4's own finding exactly). This is the narrower
      course-only, non-staging count — SOW-4 reported 29 including staging duplicates and
      non-course content; this SOW's 20-file count is the same underlying live-course files SOW-4
      identified (2+7+2+9=20), re-confirmed this session, independent of and unchanged since
      SOW-4's filing. Remains a candidate for the sweep's first real, mechanically-verifiable fix,
      independent of the hook-triage work above.
    gate: "grep -rl 'VERIFY:' content/courses/ | grep -v _staging, run fresh this session, output
      captured, counted (wc -l = 20) and every path individually listed and matched against
      SOW-4's own prior finding"
  - claim: no-content-file-touched-no-rewrite-strategy-proposed-this-rev
    state: SHIPPED
    commit: "n/a — a scope boundary recorded, no code or content changed"
    check: "git status --short in work_worktree at filing time confirms a clean tree — no content
      path touched. This SOW does not propose a rewrite strategy, does not authorize any content
      edit, and does not create a rewrite brief. Master is drafting the strategy proposal
      separately for operator sign-off; this SOW is the evidentiary base that proposal will cite,
      per this SOW's own done_when."
    gate: "git -C work_worktree status --short run at filing time, confirming zero changes to any
      content/ path"
---

# CONTENT-PERSONA-REVIEW SOW-5 — corpus-wide sweep complete (140 lessons, 11 courses), synthesis-agent miscount caught and corrected, 139-lesson hook-fix triage, VERIFY-marker count re-verified

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT** (per this stream's
own spawn instructions; `RULING-206` and its sibling integers are recorded as absent from this
corpus's own binding-ruling set per `RULING-038`'s finding — cited here as inherited context, not
re-derived, not treated as binding authority by this filing).

## 0 — WHAT THIS SOW RECORDS

Three things, all verified directly by Master this session, not relayed from any agent's own
summary without independent recomputation:

1. The corpus-wide persona-review sweep is complete: all 11 courses, all 140 lessons, real
   filed results.
2. A synthesis agent's own arithmetic error on its own structured input, caught by Master
   recomputing from raw data — recorded as a first-class finding about this discipline's value,
   not buried as a footnote.
3. A deterministic hook-fix triage over the full 139-lesson corpus (excluding lesson 00, which
   predates this method), classifying every hook-shaped skeptical-skimmer failure by whether a
   fix is likely free, a real tradeoff, or beside the point.

This SOW does not propose a rewrite strategy and does not touch any content file.

## 1 — THE CORPUS-WIDE SWEEP AND THE CORRECTED CONVERGENCE TABLE

A Workflow run this session executed 401 agent spawns (three blind persona passes per lesson
across the 130 lessons in the 10 courses not yet covered by `SOW-2`/`SOW-4`), zero errors, zero
empty results, ~1.27M ms total. Combined with `why-agents-fail`'s already-filed 10 lessons: the
full 140-lesson, 11-course corpus now has a complete, real, filed persona-review result — the
first corpus-wide number in this stream's own chain.

**Corrected per-course convergence (SPLIT/ALL-FAIL/ALL-PASS), recomputed from raw data by Master
this session, re-verified a second time via `python3` while filing this SOW:**

| Course | Lessons | SPLIT | ALL-FAIL | ALL-PASS |
|---|---|---|---|---|
| agentic-coding-with-cursor | 11 | 11 | 0 | 0 |
| claude-code-for-business | 12 | 9 | 2 | 1 |
| langgraph-agent-orchestration | 9 | 8 | 1 | 0 |
| nebius-token-factory-in-production | 4 | 2 | 1 | 1 |
| nvidia-nim-in-production | 6 | 6 | 0 | 0 |
| tools-memory-and-multi-agent-systems | 34 | 28 | 5 | 1 |
| transformation-tracker-with-claude-code | 13 | 9 | 2 | 2 |
| two-architectures | 12 | 6 | 5 | 1 |
| voice-agents-not-chatbots | 11 | 8 | 3 | 0 |
| zeo-itam-autumn-2026 | 18 | 12 | 6 | 0 |
| why-agents-fail (SOW-2 + SOW-4) | 10 | 5 | 5 | 0 |
| **TOTAL** | **140** | **104** | **30** | **6** |

**Named standouts, verified against the corrected counts:**

- **Weakest: `two-architectures`**, 5/12 ALL-FAIL (41.7%, matching the "nearly 42%" figure).
  SOURCE-TRACEABILITY failing in nearly every lesson is inherited from the raw findings, not
  independently re-tallied gate-by-gate this session.
- **`zeo-itam-autumn-2026`** (the LIVE course, `RULING-063`, under `SOW-3`'s explicit
  rewrite-hold): 6/18 ALL-FAIL (33.3%), 0 ALL-PASS — flagged prominently again, since this is the
  course requiring per-lesson operator sign-off before any rewrite.
- **Strongest: `nebius-token-factory-in-production`**, smallest course, best ratio (1 ALL-PASS,
  1 ALL-FAIL of 4).
- **Most common driving gate corpus-wide: TIME-TO-HOOK** (skeptical-skimmer), top or co-top in
  8 of 10 non-pilot courses — this specific frequency claim is recorded as relayed, not
  independently re-tallied gate-by-gate across all 130 non-pilot lessons in this session, unlike
  the convergence counts above.

## 2 — THE CORRECTION: A SYNTHESIS AGENT MISCOUNTED ITS OWN INPUT

**This is recorded as a first-class finding, not a footnote.** The workflow's own corpus-rollup
synthesis agent reported convergence counts of **SPLIT 97 / ALL-FAIL 21 / ALL-PASS 5** across the
130 non-pilot lessons. Master independently recomputed directly from the raw per-lesson JSON —
not trusting the agent's arithmetic — and found the TRUE counts are **SPLIT 99 / ALL-FAIL 25 /
ALL-PASS 6** (sum 130, correct). The synthesis agent's own reported sum, 97+21+5=123, does not
even reach 130 — an internal inconsistency that should have been visible on inspection and was
not caught by the agent itself.

**The scale of the miss:** the synthesis agent undercounted ALL-FAIL by roughly 19% (21 reported
vs. 25 true) and SPLIT by a smaller but real margin (97 vs. 99), on structured data it had
already produced and needed only to tally correctly.

**Why this matters as its own finding:** an LLM synthesis agent miscounted its own structured
input by roughly 20% on two of three buckets, caught only because Master recomputed from ground
truth rather than relaying the agent's own summary. `SOW-4`'s own claim
`convergence-table-transcribed-verbatim-and-independently-verified-against-raw-json` established
this "verify against raw output, don't trust the summary" discipline at single-course, 9-lesson
scale. This finding is the corpus-scale confirmation that the discipline catches real errors, not
a defensive ritual performed for its own sake — at 130 lessons of structured input, the failure
mode this discipline exists to catch actually occurred.

## 3 — PART 2: THE HOOK-FIX TRIAGE (139 LESSONS, DETERMINISTIC, NO NEW SPAWNS)

**Why this triage exists:** the operator asked for a rewrite strategy targeting "improve
time-to-hook." The pilot course's own findings (`SOW-2`, `SOW-4`) already proved a fix that helps
`skeptical-skimmer` can cost `cohort-buyer` or `org-embedded-practitioner` a pass — restated
directly from those `flip_field` findings, not a new discovery this session. Before proposing any
strategy, every lesson where `skeptical-skimmer`'s `driving_gate` was TIME-TO-HOOK or
JARGON-ON-FIRST-USE (the two "hook-shaped" gates) was classified this session into three buckets,
by direct read of the already-filed structured findings — no new persona spawn was run for this
triage.

**Method, exactly as run:** for every lesson where `skeptical-skimmer` FAILs with `driving_gate`
in {TIME-TO-HOOK GATE, JARGON-ON-FIRST-USE GATE}:

- **Category A ("safe to fix now")** — BOTH `cohort-buyer` AND `org-embedded-practitioner`
  already PASS on that lesson. A hook/jargon fix has nothing to lose against either of the other
  two persona's current verdicts.
- **Category B ("partial tradeoff, needs judgment")** — exactly ONE of the other two already
  passes. Fixing the hook risks that one persona's pass, per the exact tradeoff mechanism the
  persona profiles' own `flip_field` sections describe.
- **Category C ("not primarily about the hook")** — `skeptical-skimmer`'s own driving gate isn't
  hook-shaped, or the other two personas also fail. A hook fix alone won't flip the lesson's
  overall picture — a deeper issue exists too (e.g. SOURCE-TRACEABILITY), a separate finding.

**Results: 139 lessons classified** (139, not 140 — `why-agents-fail` lesson 00's original
`SOW-2` finding predates this classification method and is not double-counted here; named as an
open backfill item in `restaufwand`).

| Category | Count |
|---|---|
| A — safe to fix now | 29 |
| B — partial tradeoff, needs judgment | 48 |
| C — not primarily about the hook | 62 |
| **TOTAL** | **139** |

## 4 — CATEGORY A: FULL LESSON LIST

These are the lessons where a time-to-hook/jargon fix is very likely free per this triage — still
not a guarantee, a fix should re-run persona-review after, but low-risk relative to the rest of
the corpus.

**`agentic-coding-with-cursor`** (2): `06-review-diffs-like-a-pr.md`,
`08-when-the-agent-gets-it-wrong.md`

**`langgraph-agent-orchestration`** (3): `01-get-started-with-langgraph-the-current-way.md`,
`02-state-as-a-typed-contract-the-cost-of-getting-it-wrong.md`, `06-multi-tool-agent-systems.md`

**`nvidia-nim-in-production`** (1): `03-embeddings-and-reranking-for-retrieval.md`

**`tools-memory-and-multi-agent-systems`** (15):
`04-the-agent-loop-tool-calling-mcp-and-the-shift-from-reasoning-to-acting.md`,
`05-two-capstone-projects-pynanoclaw-headless-automation-and-voice-rasa-agent-conversational-c.md`,
`08-cli-wrappers-and-in-process-functions-the-two-foundational-tool-paradigms.md`,
`12-architecture-patterns-for-multi-model-and-voice-agents-and-tool-atomicity.md`,
`13-managing-context-at-scale-recursive-context-management-programmatic-tool-calling-and-compr.md`,
`14-from-reactive-loops-to-strategic-reasoning-the-reasoning-technique-taxonomy.md`,
`15-building-a-react-agent-from-scratch-and-text-parsed-vs-native-tool-calling.md`,
`17-advanced-planning-patterns-evaluation-harnesses-and-security-for-planning-agents.md`,
`19-the-memory-taxonomy-working-episodic-semantic-and-procedural-memory.md`,
`21-file-based-and-reflexive-memory-shared-memory-for-multi-agent-systems-and-the-crud-operati.md`,
`22-memory-architecture-archetypes-in-production-letta-mem0-zep-and-the-anthropic-file-based-b.md`,
`24-file-based-and-vector-memory-in-practice-two-labs-two-implementations.md`,
`26-hardening-agent-memory-reflexion-memory-poisoning-attacks-and-the-classify-before-storing.md`,
`27-the-wrong-mental-model-why-it-ran-successfully-does-not-mean-it-worked.md`,
`32-architectural-hindsight-and-production-considerations-what-v010-got-wrong-and-what-product.md`

**`transformation-tracker-with-claude-code`** (2): `09-nine-more-weeks-the-same-loop-at-scale.md`,
`10-the-graduation-gate-and-the-bug-in-the-original.md`

**`two-architectures`** (1): `07-the-cost-of-stochastic-planning.md`

**`zeo-itam-autumn-2026`** (2): `02-first-contact.md`, `04-the-harness-at-work.md` — **NOTE: this
course is under `SOW-3`'s live-course rewrite hold — being in Category A does not exempt it from
requiring explicit per-lesson operator sign-off before any edit.**

**`nebius-token-factory-in-production`** (2):
`01-what-token-factory-actually-is-and-the-honest-state-of-its-catalog.md`,
`02-the-cost-latency-decision-framework-when-open-models-beat-a-frontier-api.md`

**`why-agents-fail`** (1): `08-whats-the-same-whats-different-and-where-to-go-from-here.md`

Count check: 2+3+1+15+2+1+2+2+1 = 29, matching section 3's Category A total.

## 5 — PART 3: VERIFY-MARKER FINDING, RE-VERIFIED CORPUS-WIDE

`grep -rl "VERIFY:" content/courses/` (excluding `_staging`) returns **20 files** still carrying
unresolved pre-publish fact-check comments, corpus-wide, re-confirmed this session: 2 in
`claude-code-for-business`, 7 in `tools-memory-and-multi-agent-systems`, 2 in `two-architectures`,
9 in `why-agents-fail` (lessons 01-09, matching `SOW-4`'s own finding exactly). This is the
narrower course-only, non-staging count — `SOW-4` reported 29 including staging duplicates and
non-course content. This remains a candidate for the sweep's first real, mechanically-verifiable
fix, independent of the hook-triage work above.

## 6 — WHAT THIS REV DOES NOT DO

Does not propose a rewrite strategy. Does not authorize any content edit. Does not create a
rewrite brief. `git status --short` in `work_worktree` at filing time confirms a clean tree — no
content file touched. Does not individually reason through Category B's 48 lessons — the triage
flags them as needing judgment but does not say what the judgment call should be per lesson. Does
not run `why-agents-fail` lesson 00 through this triage method — it predates the method and is
named as an open backfill item. Does not seek or record operator sign-off on any rewrite
strategy — that is Master's separate proposal, still to come, which this SOW is the evidentiary
base for.

## CHANNEL AUDIT

The corpus-wide sweep (401 spawns), the synthesis-agent miscount and its correction, and the
139-lesson hook-fix triage were all verified directly by Master this session against raw data —
not relayed from any agent's own summary without independent recomputation. The convergence-count
correction (section 2) is itself the clearest evidence in this stream's own chain for why that
discipline exists: at 130 lessons of structured input, a synthesis agent's own arithmetic on its
own data was wrong by a real, non-trivial margin, and it was caught only because Master did not
trust the summary. Absent this filing, both the corrected counts and the correction-as-finding
would exist only in this session's own transcript — unreachable by `sow-lint --inbox`,
unreachable by any future stream's boot sequence, and lost the moment this session's context
expires. This SOW makes both durable and re-discoverable, consistent with this corpus's own
channel-audit discipline (`RULING-014`, "the corpus is the only channel" — cited here as
inherited context, not re-derived).

**Blocks this rev:** none — all seven ledger claims above are `SHIPPED`. The next act in this
chain is Master's separate rewrite-strategy proposal for operator sign-off, citing this SOW as
its evidentiary base; that proposal and its answer are named in `restaufwand`, not performed here.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
