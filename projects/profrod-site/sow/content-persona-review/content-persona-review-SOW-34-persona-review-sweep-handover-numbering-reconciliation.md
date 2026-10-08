---
sow: content-persona-review
project: profrod-site
rev: a
n: 34
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 33
status: HANDOVER
lifecycle: HANDOVER
issue_first: false
requested_by: "this stream's own Master (context running low, ~53% used at handoff time),
  in-session, 2026-08-21: file a HANDOVER SOW recording the session's real work, its real
  open items, and reconcile a second occurrence of the SOW-16 numbering-collision root
  cause before handing the chain to a successor Master session."
resolved_by: "self — this filing IS the handover and the reconciliation; nothing here
  requires a ruling to close, per MASTER-SOW-17's own precedent that a HANDOVER's
  done_when is the successor's first act, not a resolution this session can complete"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_work_repo: 9b08b26
last_head_sow_repo: 9e43415
standdown_cause: OPERATOR-DIRECTED-HANDOVER
standdown_ground: "Master's own context budget (~53% used) crossed the threshold for a
  clean handoff rather than risking a degraded continuation; the operator's own broader
  instruction (Tier-2/3 corpus-wide) is still active and unfinished, this is a
  context-limit standoff, not a scope-complete handoff like MASTER-SOW-17's."
done_when: "satisfied by filing this record. This is a context-handoff, not a completed
  body of work — the successor's own first act is reading this file to EOF and
  re-verifying its claims against live disk/git state before proceeding, per this corpus's
  own doctrine that a resuming session trusts the tool over any prior session's own
  summary, including this one."
restaufwand: "See section 4 below (WHAT IS NOT DONE) in full — the missing SOW-6
  Tier-1 re-verification prerequisite, three courses' entire Tier-2/3 batches
  (agentic-coding-with-cursor, claude-code-for-business, two-architectures), the
  compare-and-vote tool the operator explicitly asked for and which has not been built,
  all 13 articles and 28 notes (persona-reviewed, zero rewrite work started), the standing
  org/ isolation gap, and the render-check shared-port issue. None of this is closed by
  this filing; this filing only records and hands it off."
ledger:
  - claim: numbering-collision-diagnosed-and-scoped
    state: SHIPPED
    commit: "n/a — read-only diagnosis, this session"
    check: "Direct `command ls` of projects/profrod-site/sow/content-persona-review/
      confirmed a THREE-WAY collision at n:22 (nebius-lesson-03, two-architectures, and
      langgraph all claiming n:22 — one more file than the two the handover instruction
      named, found by reading disk rather than trusting the instruction's own enumeration,
      per this corpus's own 'the tool reads disk' doctrine) and a TWO-way collision at
      n:25 (claude-code-for-business and tools-memory-and-multi-agent-systems). All five
      files' actual content was read in full or in relevant part and confirmed as real,
      distinct, non-duplicated work — the collision is purely a numbering artifact from
      concurrent filing into the shared, non-worktree-isolated org/ corpus directory, the
      identical root cause SOW-16 already diagnosed and fixed once this session at smaller
      scale (n:11 and n:12 collisions then; n:22 and n:25 collisions now, recurring at
      wider scale with 11 concurrent streams instead of 9)."
    gate: "direct `command ls` + `git log --oneline --reverse` on the chain directory,
      this session; full or partial read of all five colliding files' frontmatter and,
      where renumbered, full-file read"
  - claim: landing-order-established-by-real-commit-timestamps
    state: SHIPPED
    commit: "n/a — analysis, this session"
    check: "`git show -s --format='%H %ci %s'` run against each colliding commit. n:22
      trio, earliest to latest: nebius-lesson-03 (88e1c5a, 02:55:21 +0100) stays n:22 as
      the legitimate original; two-architectures (724a4d4, 02:56:58 +0100) renumbered to
      n:31; langgraph (1089585, 03:01:54 +0100) renumbered to n:33. n:25 pair:
      claude-code-for-business (b322bd2, 02:57:04 +0100) stays n:25 as the legitimate
      original; tools-memory-and-multi-agent-systems (b01804c, 02:57:53 +0100) renumbered
      to n:32. The task instruction anticipated 'n:32 and n:33' as the two new slots for
      a two-file rename; disk showed three files genuinely needed new slots (the
      three-way n:22 collision, not two-way), so the actual assignment used three fresh
      slots (n:31, n:32, n:33) rather than two, with this handover SOW itself taking
      n:34 — the free-slot count was verified fresh against `command ls` output at
      reconciliation time exactly as instructed, not assumed from the task text's own
      pre-guess."
    gate: "`git show -s --format` on all five commits, this session, timestamps
      recorded above and cross-checked against each file's own git log entry"
  - claim: three-files-renumbered-cleanly-no-content-lost
    state: SHIPPED
    commit: "this commit"
    check: "content-persona-review-SOW-22-two-architectures-...-escalated.md renamed to
      content-persona-review-SOW-31-two-architectures-...-escalated.md (n:22->31,
      supersedes:21->30). content-persona-review-SOW-25-tools-memory-...-escalated.md
      renamed to content-persona-review-SOW-32-tools-memory-...-escalated.md (n:25->32,
      supersedes:24->31). content-persona-review-SOW-22-langgraph-...-shared-port.md
      renamed to content-persona-review-SOW-33-langgraph-...-shared-port.md (n:22->33,
      supersedes:21->32). All three renames done via `git mv` (preserving rename
      detection in history). Each file's substantive content (findings, ledger entries,
      per-lesson reasoning, evidence) is byte-identical to its original filing except for
      the frontmatter n:/supersedes: fields and one added renumbered_note field, per this
      corpus's own no-historical-mutation discipline. One additional pre-existing defect
      was found and corrected during this reconciliation, same class as SOW-16's own
      precedent (its nvidia-nim file's invalid lifecycle:WORK-RECORD): the langgraph
      file's original lifecycle:PROGRESS is not a valid enum value per sow-lint doctor's
      own reported set (DESIGN-MEMO/HANDOVER/SELF-CORRECTION/ESCALATION/DECISION-RECORD/
      CLOSEOUT-RECORD/RECON) and was corrected to CLOSEOUT-RECORD, disclosed in that
      file's own renumbered_note, not silently fixed. `sow-lint doctor` run against all
      three renumbered files this session: all three now report SOW READY with zero
      errors (the langgraph file failed once on the lifecycle defect before that fix,
      re-run clean after)."
    gate: "direct sow-lint doctor run against all three renumbered files, this session,
      output captured; `git status --short` confirming clean rename detection; diff
      review confirming only frontmatter fields changed in each"
  - claim: n23-gap-observed-not-touched-out-of-scope
    state: FINDING
    commit: "n/a — observation only, no action taken"
    check: "The post-reconciliation sequence (1-22, 24-33) has a gap at n:23. Read of
      content-persona-review-SOW-24's own frontmatter confirms this is a PRE-EXISTING,
      already-self-resolved gap from earlier in this same session (SOW-24's own text:
      'This filing takes n:24 instead of colliding' — a stream avoided an n:23 collision
      by self-numbering to n:24, independent of and unrelated to the n:22/n:25
      collisions this SOW was asked to reconcile). Left untouched: the handover
      instruction scoped this reconciliation to exactly the n:22 and n:25 collisions,
      and this corpus's own doctrine is to not silently decide something outside a
      filing's own scope. Named here so a successor does not mistake the n:23 gap for
      an unreconciled defect."
    gate: "grep of SOW-24's own frontmatter/prose this session, confirming the gap is
      self-explained and predates this reconciliation"
  - claim: articles-notes-raw-data-already-durable-verified-not-re-copied
    state: SHIPPED
    commit: "pre-existing at reconciliation time"
    check: "projects/profrod-site/sow/content-persona-review/data/
      articles-notes-persona-review-raw-2026-08-21.json exists on disk (723K, matching
      the handover instruction's own '723KB of raw JSON' description), and parses as
      valid JSON with the expected Workflow-output shape (keys: summary, agentCount,
      logs, result, workflowProgress, totalTokens, totalToolCalls; summary field opens
      'Run 3 blind persona passes on all 13 articles and 28 notes, flag convergence,
      synthesize...', matching the convergence table transcribed into this SOW's own
      body below). This was already copied into the durable corpus location before this
      stream's session began (file timestamp 21 Aug 12:18, predating this reconciliation
      work) — verified present and well-formed rather than re-copied or asserted from
      the handover instruction's own claim alone."
    gate: "direct file read + python3 json.load validation, this session, output
      captured above"
mitigation_for_future_sessions: "Unchanged from SOW-16's own three named options — this
  reconciliation is the SECOND time the same root cause (org/ has no per-seat isolation
  for concurrent zeo-stream SOW filings, unlike profrod-site's real git-worktree
  isolation) has produced a real numbering collision, now at larger scale (11 concurrent
  streams vs. 9). Naming the recurrence, not deciding a fix: (a) reserve numbers before
  dispatch, (b) collect stream results and have Master file sequentially, or (c) push for
  real worktree-style isolation on the sow_repo. A third occurrence at even larger
  concurrent-dispatch scale should be treated as evidence the ad hoc post-hoc
  reconciliation pattern itself is the wrong long-term answer, not just repeated again."
---

# content-persona-review SOW-34 — session handover: persona-review corpus sweep, numbering collision reconciled a second time

**Created:** 2026-08-21 · **Status:** `HANDOVER` · **Execution model: AGENT**

## 0 — Why this file exists, and how to use it

This session's Master is handing off to a successor Master session with context running low
(~53% used). This is a HANDOVER, not a work-record — its `done_when` is the successor's own
first act (re-reading this file and re-verifying every claim against live disk/git state), not
a completed deliverable, per `MASTER-SOW-17`'s own precedent as the exact prior handover in this
same chain. Part of this filing is also a real, mechanical reconciliation: a second occurrence
of the exact numbering collision `SOW-16` already diagnosed and fixed once this session, now
recurring at larger scale under an 11-stream concurrent dispatch instead of 9. That
reconciliation is recorded in the ledger above (real commits, real `sow-lint doctor` output, real
timestamps) and is not narrative — it is checkable the same way `SOW-16` itself is checkable.

## 1 — SESSION SUMMARY: what actually happened, in order

1. Ran the mandated first-act triage, read the full handover chain (`MASTER-SOW-17`,
   `RULING-212`, the `persona-review` skill, the three persona profiles) before touching
   anything.
2. Piloted `persona-review` on `why-agents-fail` lesson 00 (`SOW-2`), then completed the full
   course (`SOW-4`), then the full 140-lesson corpus via Workflow orchestration (`SOW-5`) —
   corrected a real synthesis-agent miscount in the process (documented in `SOW-5` as a
   first-class finding about not trusting agent-generated summaries of agent-generated data).
3. Operator approved a tiered rewrite strategy (`SOW-6`): Tier 1 (mechanical hook/jargon fixes,
   safe — both other personas already pass), Tier 2 (real cross-persona tradeoff, needs a
   reasoned per-course call), Tier 3 (mostly SOURCE-TRACEABILITY/sourcing gaps).
4. Shipped all 29 Tier-1 lessons across 9 courses (`SOW-9` through `SOW-19`, plus `SOW-21`) via
   concurrent worktree-isolated zeo-stream dispatch. Discovered and reconciled a numbering
   collision from that same concurrency (`SOW-16`) — the corpus repo (`org/`) has NO per-seat
   isolation, unlike the content repo (`profrod-site`), which DOES get real git-worktree
   isolation per dispatched stream. This is a STANDING INFRASTRUCTURE GAP, not fixed this
   session, only worked around by post-hoc reconciliation each time it recurs (it recurred
   again this session, see this SOW's own ledger above).
5. Discovered and corrected a real error in Master's own process: reported the
   `nebius-token-factory-in-production` course as "missing from origin/main" based on one stale
   worktree's own local finding, without checking `origin/main` directly. Corrected on the
   record (`SOW-18`) once caught. Lesson: always verify a stream's worktree-scoped finding
   against the actual shared branch before relaying it as fact.
6. Operator gave a broad instruction to proceed with Tier-2/3 across the whole corpus. Master
   dispatched 11 concurrent zeo-stream agents (one per remaining course) before the prerequisite
   `SOW-6` itself required — a Tier-1 re-verification persona-review pass, and a per-course
   Tier-2 "which persona does this course serve" ownership brief — had actually been done.
   Multiple streams (8 of 11) independently caught this gap and correctly refused to make the
   reserved editorial call unilaterally, escalating instead (`SOW-24`, and the files now at
   `SOW-31`/`SOW-32` after this reconciliation, `SOW-26` through `SOW-30`, and the original
   `agentic-coding-with-cursor` stream). This is a REAL, STILL-OPEN gap — the missing
   prerequisite has STILL not been done as of this handover.
7. Operator answered the "who wins a Tier-2 tradeoff" question directly, with new information
   not previously in any SOW: the site's funnel is free member -> paid monthly member -> cohort,
   with roughly 10% conversion at each step, meaning a cohort buyer is roughly the rarest 1%
   survivor of that funnel and should be weighted accordingly when a real tradeoff exists. The
   operator ALSO asked for a small compare-and-vote tool: a bare-bones app (no fancy layout, 2-3
   columns) to view different Tier-2 rewrite candidates for the same lesson side by side and vote
   which reads better, rather than trusting one agent's or Master's own unilateral read. THIS
   TOOL HAS NOT BEEN BUILT YET — it is the most concrete unstarted deliverable from this session.
8. Meanwhile, of the 11 dispatched Tier-2/3 streams, most did real, defensible, narrowly-scoped
   SOURCE-TRACEABILITY/precision work anyway (naming real sources instead of vague ones, hedging
   unsourced claims, fixing self-caught overclaims — two separate streams caught and removed
   their OWN fabricated details, an invented docket number and an overclaimed
   verification-sweep scope, during their own adversarial self-review before shipping) while
   ALSO correctly declining the riskier hook/sequencing tradeoffs and flagging the authorization
   gap. Master reviewed every single diff personally before merging (not trusting stream
   self-reports), verified content-lint scores independently, and merged 8 of the 11 batches to
   `origin/main` via the full rebase-gate-merge-gate-push ritual: transformation-tracker (5
   lessons), tools-memory-and-multi-agent-systems (17 lessons), zeo-itam-autumn-2026 (11 of 16
   lessons, LIVE course, sourcing-only edits per the live-course guardrail, verified zero
   pedagogical/checkpoint/exercise content touched), voice-agents-not-chatbots (6 of 11),
   nvidia-nim-in-production (3 lessons, `RULING-211` vendor-honesty stranger test explicitly
   re-verified), langgraph-agent-orchestration (4 lessons), why-agents-fail (9 lessons), and
   nebius-token-factory-in-production lesson 03 (needed zero edits, already ALL-PASS, correctly
   left untouched).
9. Also discovered and fixed, mid-session: agent worktrees (`.claude/worktrees/**`) were
   unignored in `profrod-site`'s `eslint.config.mjs`, causing the pre-push lint gate to fail on
   scratch files from concurrent sibling worktrees rather than actual content changes — fixed
   and pushed as its own commit (part of the two-architectures Tier-1 merge sequence, first
   commit of the session's merge chain).
10. Ran a full persona-review sweep on all 13 articles and 28 notes (41 files, zero prior
    review) via Workflow — completed, but the raw result was ONLY in session-scratch
    (`/private/tmp/...`), never filed. The raw JSON is now durable at
    `org/projects/profrod-site/sow/content-persona-review/data/
    articles-notes-persona-review-raw-2026-08-21.json` (723K, verified valid JSON this session,
    see this SOW's own ledger above), since leaving it in session-scratch would have made it
    unreachable by a successor. Convergence: articles 7 ALL-FAIL / 6 SPLIT (0 ALL-PASS); notes
    13 ALL-FAIL / 15 SPLIT (0 ALL-PASS). Full per-piece convergence table, both lists, path +
    convergence, so a successor doesn't have to re-parse 723KB of raw JSON to know what's what:

    **ARTICLES:**

    | Convergence | Path |
    |---|---|
    | SPLIT | content/articles/build-a-working-agent-with-sovereign-agent.md |
    | SPLIT | content/articles/build-your-first-zeocore-tool.md |
    | SPLIT | content/articles/claude-code-permissions-are-your-org-chart.md |
    | ALL-FAIL | content/articles/clean-a-messy-customer-list-with-claude-code.md |
    | SPLIT | content/articles/govern-a-multi-agent-project-with-zero-employee.md |
    | ALL-FAIL | content/articles/the-content-kit.md |
    | ALL-FAIL | content/articles/unverified-output-has-a-negative-margin.md |
    | ALL-FAIL | content/articles/what-claude-code-actually-costs.md |
    | ALL-FAIL | content/articles/what-claude-code-changes.md |
    | ALL-FAIL | content/articles/what-is-a-zero-employee-organization.md |
    | ALL-FAIL | content/articles/when-to-let-an-agent-run-unsupervised.md |
    | SPLIT | content/articles/why-ai-agents-dont-dissolve-the-firm.md |
    | SPLIT | content/articles/your-chat-history-is-not-a-system-of-record.md |

    **NOTES:**

    | Convergence | Path |
    |---|---|
    | ALL-FAIL | content/notes/a-different-model-has-different-blind-spots.md |
    | SPLIT | content/notes/a-second-claude-reviews-better.md |
    | ALL-FAIL | content/notes/agent-teams-cost-seven-times-more.md |
    | ALL-FAIL | content/notes/ask-side-questions-for-free.md |
    | ALL-FAIL | content/notes/auto-mode-and-the-sandbox.md |
    | SPLIT | content/notes/compaction-you-can-steer.md |
    | ALL-FAIL | content/notes/fan-out-with-scoped-permissions.md |
    | SPLIT | content/notes/hooks-beat-instructions.md |
    | ALL-FAIL | content/notes/layered-instruction-files.md |
    | SPLIT | content/notes/let-claude-interview-you.md |
    | SPLIT | content/notes/make-it-look-at-its-own-ui-work.md |
    | SPLIT | content/notes/pipe-data-straight-in.md |
    | SPLIT | content/notes/plan-mode-and-when-to-skip-it.md |
    | SPLIT | content/notes/point-at-the-file-dont-describe-it.md |
    | SPLIT | content/notes/research-is-eating-your-context.md |
    | SPLIT | content/notes/rewinding-is-free-so-take-risks.md |
    | SPLIT | content/notes/run-cheap-subagents-reserve-opus.md |
    | SPLIT | content/notes/run-init-before-anything-else.md |
    | ALL-FAIL | content/notes/sessions-are-branches.md |
    | SPLIT | content/notes/skills-as-parameterized-commands.md |
    | ALL-FAIL | content/notes/the-agent-sdk-is-the-next-step.md |
    | ALL-FAIL | content/notes/the-code-review-skill.md |
    | ALL-FAIL | content/notes/the-session-that-cannot-lie.md |
    | SPLIT | content/notes/the-two-correction-rule.md |
    | ALL-FAIL | content/notes/worktrees-for-real-parallelism.md |
    | ALL-FAIL | content/notes/you-are-the-verification-loop.md |
    | ALL-FAIL | content/notes/your-claude-md-is-why-it-ignores-you.md |
    | SPLIT | content/notes/your-reviewer-will-invent-problems.md |

## 2 — WHAT IS DONE (verify against real git log before trusting this list)

`profrod-site` @ `main`, HEAD `9b08b26` (verified this session via `git log -1 --oneline`).
Merge commits in order: two-architectures Tier-1 (+ eslint worktree-ignore fix), langgraph
Tier-1 (3 lessons), nvidia-nim Tier-1 (1), why-agents-fail Tier-1 (1), agentic-coding-with-cursor
Tier-1 (2), transformation-tracker Tier-1 (2), zeo-itam-autumn-2026 Tier-1 (2, live course),
tools-memory-and-multi-agent-systems Tier-1 (15), nebius lesson 00 real editorial fix (Master
caught and fixed a verification-timing overclaim before merging), transformation-tracker
Tier-2/3 (5), tools-memory Tier-2/3 (17), zeo-itam Tier-2/3 (11 of 16, live course),
voice-agents Tier-2/3 (6 of 11), nvidia-nim Tier-2/3 (3), langgraph Tier-2/3 (4),
why-agents-fail Tier-2/3 (9). Total: all 29 Tier-1 lessons corpus-wide, plus 55 additional
lessons across 7 courses via Tier-2/3 real editorial judgment, all independently verified by
Master (real diff review, real content-lint re-run, real vendor-honesty/live-course re-checks)
before merge, none merged on trust alone.

## 3 — NUMBERING RECONCILIATION DONE THIS FILING (see ledger above for the checkable form)

The chain had a real, unresolved collision at filing time: three files claiming `n:22`
(`nebius-lesson-03`, `two-architectures`, `langgraph`) and two files claiming `n:25`
(`claude-code-for-business`, `tools-memory-and-multi-agent-systems`). Same root cause `SOW-16`
already diagnosed once this session (concurrent zeo-stream agents writing into the shared,
non-worktree-isolated `org/` corpus directory), recurring at larger scale (11 concurrent streams
this time vs. 9 for `SOW-16`'s own occurrence). Reconciled by real git commit landing order:

- `nebius-lesson-03` keeps `n:22` (earliest commit, `88e1c5a`, 02:55:21).
- `two-architectures` renumbered `n:22` -> **`n:31`** (`724a4d4`, 02:56:58).
- `claude-code-for-business` keeps `n:25` (earliest commit, `b322bd2`, 02:57:04).
- `tools-memory-and-multi-agent-systems` renumbered `n:25` -> **`n:32`** (`b01804c`, 02:57:53).
- `langgraph` renumbered `n:22` -> **`n:33`** (`1089585`, 03:01:54); also had a pre-existing
  invalid `lifecycle: PROGRESS` value, corrected to `CLOSEOUT-RECORD` (disclosed in that file's
  own `renumbered_note`, not silently fixed — same class of defect `SOW-16` itself found and
  fixed in its own reconciliation).

Only `n:`/`supersedes:`/a new `renumbered_note` field were touched in any of the three files; no
substantive content, finding, or evidence was altered, per this corpus's own no-historical-
mutation discipline. All three now report `SOW READY` under `sow-lint doctor`. A pre-existing,
unrelated gap at `n:23` was found and left untouched — self-explained by `SOW-24`'s own text as
an earlier, already-resolved self-numbering choice, out of this filing's scope.

## 4 — WHAT IS NOT DONE, NAMED EXPLICITLY SO IT ISN'T LOST

1. **THE MISSING `SOW-6` PREREQUISITE, STILL OPEN**: a Tier-1 re-verification persona-review
   pass (re-run the 3 blind personas against the 29 already-shipped Tier-1 lessons to CONFIRM
   the hook-fix pattern actually held, per `RULING-212`'s own calibration discipline) has never
   been run. This blocks the 3 courses that refused to proceed on their remaining lessons.
2. **THREE COURSES' REMAINING TIER-2/3 LESSONS, ENTIRELY UNTOUCHED** (all their dispatched
   streams refused and escalated correctly): `agentic-coding-with-cursor` (all 9 briefed
   lessons, cross-persona tradeoffs), `claude-code-for-business` (all 12 briefed lessons),
   `two-architectures` (all 11 briefed lessons, the corpus's weakest course per `SOW-5`, 42%
   ALL-FAIL rate before today). Their full persona-review evidence is at
   `/tmp/course_briefs/{course}.json` IF THAT SESSION-SCRATCH STILL EXISTS (it may not survive
   to a successor session — if gone, the underlying persona-review data for these 3 courses
   would need to be regenerated, though `SOW-5`'s own filed convergence table for these 3
   courses' driving gates is NOT lost, only the full per-gate evidence detail might be).
3. **THE COMPARE-AND-VOTE TOOL** the operator explicitly asked for, this session, verbatim:
   "Let's have a tiny super basic app with no fancy layout that renders properly and it has 2 or
   3 columns and I can vote which version reads better or makes more sense." NOT BUILT. This is
   needed to resolve Tier-2 tradeoffs with real signal instead of Master's or a stream's
   unilateral read, per the operator's own stated reasoning (funnel math: free->paid->cohort at
   ~10% each step, cohort buyer is the rare ~1% survivor and should be weighted, but the
   operator wants to SEE candidate rewrites side by side and vote, not just apply a weighting
   rule blindly).
4. **THE 3 UNRESOLVED TIER-2/3 COURSES' actual rewrite work**, once unblocked by items 1-3
   above.
5. **ARTICLES (13) AND NOTES (28)**: persona-reviewed (see convergence table in section 1 item
   10 above, now durably filed), but ZERO rewrite work has started on any of them. This is the
   corpus's last untouched content class.
6. **THE STANDING INFRASTRUCTURE GAP**: `org/` (the corpus repo) has no per-seat isolation for
   concurrent zeo-stream agents, unlike `profrod-site` (which gets real git worktree isolation).
   This caused two separate numbering-collision incidents this session (`SOW-16`'s original fix,
   and this handover's own reconciliation of a second, larger occurrence). Whoever dispatches
   concurrent streams next should either serialize their SOW filings, pre-assign numbers, or
   push for the corpus tooling to gain real isolation — named as options, not decided, per
   `SOW-16`'s own precedent of not deciding this unilaterally.
7. **THE RENDER-CHECK PORT-CONTENTION ISSUE** multiple streams hit this session (a hardcoded
   port 8080 in `package.json`'s dev script, contended when multiple worktree sessions run
   concurrently) — worked around ad hoc by individual streams (`DEV_PORT` overrides, retries)
   but never fixed at the root. Worth a real fix if concurrent dispatch continues at this scale.

## 5 — FIRST THREE ACTS FOR THE SUCCESSOR, IN ORDER

1. Run `sow-lint --locate content-persona-review` and `sow-lint --inbox content-persona-review`
   from the corpus root (`org/`) — confirmed this session as the working CLI contract (some
   prior streams' spawn-message assumptions about the exact flag surface did not match; verify
   fresh rather than trust either this file or an old spawn message). Read every open item in
   the content-persona-review chain, oldest first, to EOF — this handover SOW should be the
   newest, but there may be other open escalations this session's Master didn't track.
2. Decide, with the operator, how to close the `SOW-6` prerequisite gap (section 4 item 1
   above) — either run the re-verification pass for real, or have the operator explicitly rule
   that "proceed with Tier-2/3" already supersedes it (a real ruling, filed, not inferred).
3. Build the compare-and-vote tool the operator asked for (section 4 item 3 above) BEFORE
   resuming any more Tier-2 tradeoff work — the operator's own instruction was clear that this
   tool is what should decide those tradeoffs going forward, not another round of a single
   stream's or Master's own unilateral judgment.

## CHANNEL AUDIT

Every claim above is checked against real disk state, real command output, or a real filed
SOW/ruling this session — the reconciliation's commit timestamps, the `sow-lint doctor` output,
the raw-JSON validation, and the merge/ledger inventory are not summarized from memory alone.
Nothing here is left only in this session's own chat transcript for a resuming Claude to
rediscover.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model, filing this
session's handover and the numbering reconciliation it required.
