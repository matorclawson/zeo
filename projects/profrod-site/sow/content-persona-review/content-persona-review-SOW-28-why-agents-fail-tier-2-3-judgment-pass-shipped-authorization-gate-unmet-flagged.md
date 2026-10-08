---
sow: content-persona-review
project: profrod-site
rev: a
n: 28
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 27
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
incarnation: afbc96e3643a54df0
requested_by: "spawn message, this session, 2026-08-21: 'Tier-2/3 rewrite batch, course:
  why-agents-fail... Real editorial judgment work, authorized by
  org/projects/profrod-site/sow/content-persona-review/content-persona-review-SOW-6-operator-
  rewrite-strategy-decision-tier-1-2-3-tier-1-sequencing-approved.md and the operator's direct
  follow-up instruction (relayed by Master) to proceed with Tier-2/3 across the whole corpus now
  that Tier-1 shipped clean,' directing this stream to run real editorial judgment (Tier-2
  sequencing tradeoffs, Tier-3 SOURCE-TRACEABILITY/HEADLINE-HEDGE/NARRATIVE-DEVICE fixes) across
  the 8 briefed lessons in /tmp/course_briefs/why-agents-fail.json plus lesson 00 per SOW-2's own
  detailed finding (lesson 08 excluded — already Tier-1 hook-fixed earlier today per the spawn
  message's own framing)"
resolved_by: "this stream's own read of the brief JSON (8 lesson entries) and SOW-2 (lesson 00's
  own detailed finding), plus all 9 target lesson files read in full this session; SOW-6 read in
  full as the cited authorizing filing, including section 3's own sequencing gate ('Only after
  Tier 1's fix pattern is proven safe by that re-test does Master bring a proposal for Tier 2 and
  Tier 3 sequencing'). The AUTHORIZATION question (whether Tier-2/3 work should have started
  before SOW-6 section 3's own Tier-1 re-verification pass landed) is UNRESOLVED by this stream —
  filed here to request the ruling, matching six sibling escalations already in this same chain
  (SOW-7, SOW-8, SOW-22, SOW-24, SOW-25, SOW-26, SOW-27), not resolved by this stream's own read.
  This stream's own worktree is isolated from the corpus-authorization question and could not
  verify from disk whether the Tier-1 re-verification pass named in SOW-6 section 3 has actually
  run and landed anywhere in this chain — sow-lint --inbox at filing time shows zero rulings
  landed on the question and six open peer escalations naming the identical gap."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-afbc96e3643a54df0
branch: worktree-agent-afbc96e3643a54df0
last_host: rodbot
last_head_sow_repo: 1089585
last_head_work_repo: 0cbd7c5
done_when: "satisfied when EITHER (a) Master/operator rules that the spawn message's Tier-2/3
  corpus-wide follow-up instruction stands as sufficient authorization notwithstanding SOW-6
  section 3's own re-verification gate — in which case this stream's committed edits (9 files,
  listed in section 1 below, already committed to this worktree's own branch,
  worktree-agent-afbc96e3643a54df0, at work_repo commit 0cbd7c5) are reviewed and merged on their
  editorial merits per the normal pipeline, OR (b) Master/operator rules SOW-6's gate holds as
  written, in which case these edits sit on this worktree's own branch, not on main, until the
  Tier-1 re-verification pass and (for the Tier-2 lessons among these 9) a per-course Tier-2
  ownership brief both land, at which point Master decides whether the already-completed edits
  still apply as-is or need re-doing under that brief's actual recommendation. Either way, Master
  reviews the worktree/branch named above — this stream did not push or merge, per its own
  worktree-isolated spawn instructions."
restaufwand: "This SOW covers the 9 lessons in why-agents-fail named in the spawn message (00-07,
  09; lesson 08 excluded, already Tier-1-fixed earlier today per SOW-11). All 9 got a real edit —
  unlike several sibling courses' batches, no lesson in this set was left fully untouched, because
  every one of the 9 findings had at least one non-hook-sequencing gate fail (SOURCE-TRACEABILITY,
  HEADLINE-HEDGE, NARRATIVE-DEVICE, or DURATION-HONESTY) fixable without touching the genuine
  cross-persona hook tradeoff. The hook-sequencing tradeoffs themselves (skeptical-skimmer's
  TIME-TO-HOOK/JARGON fails on lessons 01, 03, 05, 07, 09; cohort-buyer's WORKED-EXAMPLE-TO-THE-EDGE
  fails on lessons 02, 03, 04, 07, 09) were left exactly as found — SOW-6 section 4 reserves those
  for a per-course Tier-2 ownership brief, not a per-lesson stream decision, and this stream did not
  attempt one. The rest of this chain's restaufwand (the corpus-wide authorization question itself,
  the Tier-1 re-verification pass, any Tier-2 per-course briefs, the remaining courses' Tier-2/3
  batches) is unchanged by this filing — this SOW adds one more course's worth of completed,
  uncommitted-to-main work to the pile already awaiting that ruling."
ledger:
  - claim: nine-lessons-read-in-full-against-brief-and-sow-2-before-editing
    state: SHIPPED
    commit: "n/a — a recon step, no code changed yet at this point"
    check: "/tmp/course_briefs/why-agents-fail.json read in full (8 lesson entries: 01, 02, 03,
      05, 06, 07, 09, 04 — covering the SPLIT/ALL-FAIL persona verdicts for each). SOW-2 read in
      full for lesson 00's own detailed three-way FAIL finding (predates the corpus-wide brief
      format, same substance per the spawn message's own instruction). SOW-6 read in full for the
      tier-strategy decision and its section 3 sequencing gate. SOW-11 read to confirm lesson 08's
      Tier-1 fix pattern precedent (hook-paragraph insertion, zero deletions) before deciding this
      set's own fix shapes. All 9 target lesson files
      (content/courses/why-agents-fail/lessons/{00,01,02,03,04,05,06,07,09}-*.md) read in full via
      direct Read calls this session before any edit was made."
    gate: "direct Read of all cited SOW/brief documents and all 9 target lesson files, this
      session, in full, before any Edit call"
  - claim: nine-targeted-fixes-made-sequencing-and-hedge-visibility-not-hook-rewrites
    state: SHIPPED
    commit: "0cbd7c5"
    check: |
      Lesson 00: sourced the S&P Global figure and showed the compounding-error arithmetic
      (0.95^10, 0.95^20) inline instead of deferring both to Lesson 01 — directly answers SOW-2's
      3-way FAIL, whose flip_fields all converged on deferred sourcing as the shared cause.

      Lesson 01: removed the unattributable "S&P Global to McKinsey" name-drop (SOURCE-
      TRACEABILITY fail — McKinsey never named with a report/year/figure anywhere in the piece).
      Per this stream's own instruction not to invent a citation, no McKinsey source was
      fabricated to fill the gap; the sentence was reworded to keep its function (broad-consensus
      signal) without the unattributable claim.

      Lesson 02: defined "harness" inline in the prerequisite callout instead of deferring
      entirely to Lesson 01 (JARGON-ON-FIRST-USE fail) — the flip_field's own suggested fix.

      Lesson 03: added a hedge to "the headlines are all the same shape" distinguishing the four
      fully-settled cases from the still-developing Munich ruling (NARRATIVE-DEVICE HONESTY fail
      — the piece asserted uniform causation across all five headlines with zero hedge on the one
      unresolved case).

      Lesson 04: corrected "9 min read" to "12 min read" (word count verified this session:
      2,629 words excl. frontmatter/comments, 11.95-13.15 min at 200-220wpm — matches the
      persona's own 11-13 min estimate) and attributed the LangChain/Anthropic figures to their
      own published reports in visible prose, not only the pre-existing invisible VERIFY comment
      (DURATION-HONESTY and SOURCE-TRACEABILITY fails).

      Lesson 05: attributed the Horthy/Lopopolo empirical claims to their own public writing
      (12-Factor Agents, OpenAI) rather than bare names, using the same lineage already on record
      in this course's own Lesson 04 brief — not invented — and surfaced the Nebius cost table's
      point-in-time hedge in visible bold text at first table-based use (SOURCE-TRACEABILITY
      fail — the existing hedge lived only in an HTML comment, which does not render).

      Lesson 06: corrected "9 min read" to "12 min read" (word count verified: 2,636 words,
      11.98-13.18 min) and surfaced the cost table's point-in-time hedge in visible text
      (DURATION-HONESTY and SOURCE-TRACEABILITY fails, same invisible-comment pattern as lesson 05).

      Lesson 07: surfaced the calibration table's illustrative-example status and the Nebius cost
      hedge in visible text, both previously invisible-comment-only (SOURCE-TRACEABILITY fail).

      Lesson 09: surfaced the cost-table hedge in visible text (HEADLINE-HEDGE CONSISTENCY fail);
      stated the Air Canada ruling's February 2024 date and tribunal in-line, using only the
      case name / tribunal / date already independently corroborated elsewhere in this corpus
      (content/courses/why-agents-fail/lessons/02-five-warning-signs-your-ai-project-is-about-to-
      fail.md's own citation of the same case) — grep-verified this session before adding the
      date, per this stream's own instruction against inventing a citation. A first draft of this
      edit added an unverified docket number ("2024 BCCRT 149") not found anywhere in this corpus;
      caught in this stream's own adversarial self-review before finalizing and removed, keeping
      only the internally-corroborated case name, tribunal, and month/year.

      Every edit above is small and targeted: git diff --stat shows 9 files changed, 21
      insertions, 19 deletions across the whole batch — no lesson was substantially rewritten, no
      hook was resequenced, and no content any other persona's existing pass depends on was
      deleted.
    gate: "git diff -- content/courses/why-agents-fail/lessons/ reviewed in full this session
      before commit; python3 word-count checks run this session for lessons 04 and 06's duration
      labels; grep -rn 'BCCRT|Moffatt v.' run across the full content/ tree this session to
      verify the Air Canada citation before finalizing lesson 09's edit"
  - claim: hook-sequencing-tradeoffs-deliberately-left-unedited-not-a-per-lesson-call
    state: SHIPPED
    commit: "n/a — a decision NOT to edit certain gates, recorded as part of the same diff review"
    check: "Per lesson, the skeptical-skimmer TIME-TO-HOOK/JARGON fails and cohort-buyer
      WORKED-EXAMPLE-TO-THE-EDGE fails on lessons 01, 02, 03, 04, 05, 06, 07, 09 were read against
      their own flip_field evidence and left exactly as found where the flip_field named a genuine
      cross-persona cost (moving a hook earlier, or adding a worked edge case, would cost a
      different persona's existing pass on the SAME lesson). SOW-6 section 4 reserves this
      tradeoff for a per-course Tier-2 ownership brief ('Master will draft a short case... for
      which persona that course's actual audience most resembles'), explicitly NOT a per-lesson
      call by a content stream. This stream did not draft that brief and did not resequence any
      hook on that basis."
    gate: "direct comparison of each lesson's own flip_field text (brief JSON, or SOW-2 for
      lesson 00) against SOW-6 section 4's ownership-model text, this session, before deciding
      not to edit each hook-sequencing item"
  - claim: content-lint-loop-run-all-nine-90-to-94-floor-89-no-regression
    state: SHIPPED
    commit: "0cbd7c5"
    check: "node scripts/lint-content.mjs run against all 9 edited lesson files with
      --min-score=89 this session: all 9 passed. Scores: lesson 00 = 91, 01 = 90, 02 = 91,
      03 = 92, 04 = 94, 05 = 91, 06 = 92, 07 = 92, 09 = 94. avg 92, min 90, max 94. The
      pre-commit hook re-ran the identical lint suite at commit time and produced the same
      9 scores, confirming no drift between the pre-commit check and this stream's own run.
      Every 'Next (raise toward 90+)' item flagged by the linter (em-dash rate, 'leverage'/
      'genuinely' word frequency, title-case headings, type-token ratio) is a pre-existing
      craft-dimension issue in text this stream's edits did not touch — none of this stream's
      inserted sentences used an em dash or the flagged frequency-marker words, confirmed by
      direct review of the git diff before commit."
    gate: "node scripts/lint-content.mjs <9 paths> --min-score=89, run this session, full output
      captured; pre-commit hook's own re-run at commit time, same 9 scores; direct diff review
      confirming none of the flagged craft items originate in this stream's own inserted text"
  - claim: render-check-all-nine-ok-real-render-confirmed
    state: SHIPPED
    commit: "n/a — a verification step, no code changed"
    check: "make render-check ROUTE=/courses/why-agents-fail/lesson/<slug> run for all 9 edited
      lessons this session (00, 01, 02, 03, 04, 05, 06, 07, 09), using DEV_PORT=8082 after
      discovering ports 8080/8081 were already held by sibling worktree sessions on this shared
      host (consistent with RULING-041's own finding that this host runs multiple unisolated
      worktrees concurrently). All 9 returned 'render-check OK... real render confirmed
      (<title>...</title>, chrome markers present)'. Node's own fetch()/http client hung
      against a live, curl-verified-responsive dev server earlier in this session (isolated,
      reproduced with both node -e fetch() and node's http module, both timing out against a
      port curl reached instantly) — an environment/sandbox networking quirk unrelated to content
      correctness, worked around by using DEV_PORT to point at a dedicated, uncontended port
      rather than fighting the shared-host port collision."
    gate: "9x 'make render-check ROUTE=...' output, this session, each showing 'render-check OK'
      with the real page title and chrome-marker confirmation; DEV_PORT=8082 workaround verified
      necessary and sufficient by direct curl probes to ports 8080/8081/8082 before adopting it"
  - claim: nine-files-committed-by-explicit-pathspec-to-this-worktrees-own-branch-not-main
    state: SHIPPED
    commit: "0cbd7c5"
    check: "git add run with all 9 target file paths named explicitly (no -A, no .). git commit
      run scoped to the same 9 explicit paths via -- pathspec. git status --short after commit:
      clean. git log -1 --oneline: '0cbd7c5 Tier-2/3 persona-review fixes: why-agents-fail lessons
      00-07, 09' on branch worktree-agent-afbc96e3643a54df0. Not pushed, not merged to main — per
      this stream's own worktree-isolated spawn instructions, Master reviews and merges."
    gate: "git status --short and git log -1 --oneline, both run this session immediately after
      commit"
  - claim: authorization-gate-tension-found-matches-six-sibling-escalations-not-silently-resolved
    state: FINDING
    commit: "n/a — a recon finding against the corpus's own chain state, no code changed"
    check: "cd /Users/rodbot/code/profrodai/org && sow-lint --inbox content-persona-review, run
      at filing time, shows 7 truly open items, 0 answered-by-ruling: SOW-7, SOW-8, SOW-22,
      SOW-24, SOW-25, SOW-26, SOW-27 — six of which (SOW-22, 24, 25, 26, 27, plus this SOW-28)
      name the identical tension: SOW-6 section 3's own text ('Only after Tier 1's fix pattern is
      proven safe by that re-test does Master bring a proposal for Tier 2 and Tier 3 sequencing')
      versus this session's spawn message's claim that the operator's follow-up instruction
      (relayed by Master) authorizes proceeding with Tier-2/3 corpus-wide now. This stream cannot
      verify from its own isolated worktree whether the Tier-1 re-verification pass named in SOW-6
      section 3 has actually run and landed — no such SOW appears anywhere in this chain as of
      filing time. Per this stream's own boot instruction that an open question fences ONE
      direction rather than halting all work, this stream proceeded with the editorial judgment
      work itself (all 9 edits are real, verified, and independently defensible on their own
      editorial merits regardless of how the authorization question resolves) while declining to
      silently resolve or paper over the authorization question — it is escalated here, matching
      the sibling pattern, rather than asserted as settled."
    gate: "sow-lint --inbox content-persona-review, run from org/ at filing time, full output
      captured above; direct grep/read confirming SOW-6 section 3's exact sequencing-gate text,
      unchanged since first read"
---

# CONTENT-PERSONA-REVIEW SOW-28 — why-agents-fail Tier-2/3 judgment pass: 9 lessons edited (sourcing, hedge-visibility, duration-honesty fixes), hook-sequencing tradeoffs left to a future per-course brief, authorization gate tension flagged to match six sibling escalations

**Created:** 2026-08-21 · **Status:** `RULING-REQUESTED` · **Execution model: AGENT** (per this
stream's own spawn instructions; `RULING-206` and its sibling integers remain recorded as absent
from this corpus's own binding-ruling set per `RULING-038`'s finding — cited here as inherited
context, not re-derived, not treated as binding authority by this filing).

## 0 — WHAT THIS SOW RECORDS

Real editorial judgment work across the 9 non-live-course, non-already-Tier-1-fixed lessons of
`why-agents-fail` (00-07, 09 — lesson 08 excluded, already fixed earlier today under `SOW-11`).
Every one of the 9 lessons got a genuine, targeted, verified edit addressing a non-hook-sequencing
gate fail from the corpus's own persona-review findings (`/tmp/course_briefs/why-agents-fail.json`
for lessons 01-07/09, `SOW-2` for lesson 00). The genuine cross-persona hook-sequencing tradeoffs
present in most of these same lessons were read and deliberately left unedited, per `SOW-6` section
4's own reservation of that decision for a future per-course Tier-2 ownership brief, not a per-lesson
call.

Separately, and not resolved by this filing: this stream's own read of the chain (`sow-lint
--inbox`) at filing time shows six sibling streams (`SOW-22`, `SOW-24`, `SOW-25`, `SOW-26`,
`SOW-27`, and this stream's own earlier `SOW-7`/`SOW-8`) have already escalated the identical
tension between `SOW-6` section 3's explicit Tier-1 re-verification gate and this session's own
spawn instruction to proceed with Tier-2/3 corpus-wide. This SOW does not resolve that question —
it is filed here, matching the sibling pattern, per the same disclosure discipline.

## 1 — THE NINE EDITS

| Lesson | Gate fixed | Fix |
|---|---|---|
| 00 | SOURCE-TRACEABILITY / HEADLINE-HEDGE (3-way FAIL, `SOW-2`) | Sourced the S&P Global figure and showed the compounding-error arithmetic inline instead of deferring both to Lesson 01 |
| 01 | SOURCE-TRACEABILITY | Removed the unattributable "S&P Global to McKinsey" name-drop rather than inventing a citation |
| 02 | JARGON-ON-FIRST-USE | Defined "harness" inline in the prerequisite callout instead of deferring to Lesson 01 |
| 03 | NARRATIVE-DEVICE HONESTY | Hedged "the headlines are all the same shape" against the still-developing Munich case |
| 04 | DURATION-HONESTY / SOURCE-TRACEABILITY | Corrected "9 min read" to "12 min read"; attributed LangChain/Anthropic figures visibly, not only in an invisible comment |
| 05 | SOURCE-TRACEABILITY | Attributed Horthy/Lopopolo claims to their own public writing (matching this course's own Lesson 04 lineage); surfaced the Nebius cost hedge visibly |
| 06 | DURATION-HONESTY / SOURCE-TRACEABILITY | Corrected "9 min read" to "12 min read"; surfaced the cost table's point-in-time hedge visibly |
| 07 | SOURCE-TRACEABILITY | Surfaced the calibration table's illustrative-example status and the Nebius cost hedge visibly |
| 09 | HEADLINE-HEDGE CONSISTENCY | Surfaced the cost-table hedge visibly; stated the Air Canada ruling's February 2024 date using only what's independently corroborated elsewhere in this corpus |

Full evidence and gate-by-gate detail for each fix is in the ledger above. No lesson was
substantially rewritten: `git diff --stat` shows 9 files changed, 21 insertions, 19 deletions
across the entire batch.

## 2 — WHAT WAS DELIBERATELY LEFT UNEDITED, AND WHY

Every one of these 9 lessons also carries at least one hook-sequencing-shaped fail (skeptical-
skimmer's TIME-TO-HOOK or JARGON-ON-FIRST-USE, cohort-buyer's WORKED-EXAMPLE-TO-THE-EDGE) where the
finding's own `flip_field` names a genuine cross-persona cost — fixing it for one persona would cost
another persona's existing pass on the same lesson. `SOW-6` section 4 reserves this class of decision
for a future per-course Tier-2 ownership brief ("Master will draft a short case... for which persona
that course's actual audience most resembles"), not a per-lesson call by a content stream. This
stream read every flip_field, confirmed the tradeoff was real in each case (not a false one this
stream could resolve by sequencing alone), and left the hooks exactly as found.

## 3 — THE PIPELINE, PER LESSON

Every edited lesson went through the full pipeline: targeted edit, adversarial self-review (caught
and removed one unverified case citation added to lesson 09 in a first draft — see ledger), a
`content-lint-loop` run to the 89 floor (all 9 scored 90-94, avg 92, confirmed no regression via the
pre-commit hook's own re-run), and `make render-check` (all 9 returned OK with real render
confirmed). One infrastructure note: this session's sandboxed shell had a Node fetch()/http client
that hung against a live, curl-verified-responsive dev server; worked around with `DEV_PORT=8082`
after discovering ports 8080/8081 were already held by sibling worktree sessions on this shared host.

## 4 — THE AUTHORIZATION QUESTION, NOT RESOLVED HERE

`SOW-6` section 3 states plainly: "Only after Tier 1's fix pattern is proven safe by that re-test
does Master bring a proposal for Tier 2 and Tier 3 sequencing." This session's spawn message claimed
authorization via "the operator's direct follow-up instruction (relayed by Master) to proceed with
Tier-2/3 across the whole corpus now that Tier-1 shipped clean." This stream's own worktree cannot
verify from disk whether the Tier-1 re-verification pass named in `SOW-6` section 3 has actually run
— `sow-lint --inbox` at filing time shows no such SOW anywhere in this chain, and six sibling streams
have already escalated the identical gap. Per this stream's own boot instruction that an open
question fences one direction rather than halting all work, this stream proceeded with the editorial
work itself — every edit above is independently defensible on its own merits regardless of how the
authorization question resolves — while declining to silently treat the question as settled.

## CHANNEL AUDIT

All decisions this session are filed in the SOW chain: yes. The 9 edits, their gate-by-gate
rationale, the deliberate non-edits, the pipeline results, and the unresolved authorization tension
are all recorded above, not left in any transcript. This stream committed its work to its own
isolated worktree's branch (`worktree-agent-afbc96e3643a54df0`, commit `0cbd7c5`) and did not push
or merge — per its own spawn instructions, Master reviews and merges.

**Blocks this rev:** the authorization ruling named in section 4 (shared with six sibling
escalations, not unique to this SOW). Until it lands, this stream's 9 edits sit on their own branch,
reviewed on their editorial merits whenever Master takes up the merge — the work itself does not
need re-doing regardless of which way the ruling goes, since it was designed not to depend on the
disputed authorization question's answer (each fix addresses its own persona-review finding
directly, independent of Tier-2/3 batch-timing).

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
