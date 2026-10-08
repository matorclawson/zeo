---
sow: content-persona-review
project: profrod-site
rev: a
n: 50
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 49
status: PROGRESS
lifecycle: DECISION-RECORD
issue_first: false
requested_by: "SOW-48's own ruling (operator: skip the token Tier-1 step for articles/notes,
  go straight to real per-piece editorial judgment on all 41, using compare-vote for genuine
  tradeoffs) — this SOW dispatches that authorization against the 28 notes half of the 41,
  under a fresh dedicated worktree per this session's own repeated worktree-isolation
  discipline (three prior collisions this session alone)."
resolved_by: "self — all 28 content/notes/ pieces read in full (own persona-review findings +
  on-disk file) and given real per-piece editorial judgment via 4 parallel batch agents (7
  notes each), reconciled and spot-verified by this stream before commit. All 28 received a
  structural fix; 7 of those also carry a genuine, irreducible cross-persona tradeoff routed
  to compare-vote rather than resolved unilaterally. One real sourcing error introduced by a
  batch agent was caught and corrected by this stream before commit (section 3)."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site-notes-review
branch: content-persona-review-notes-pass
last_head_work_repo: 4a55704
last_head_sow_repo: 35a43bd
done_when: "satisfied when this stream's branch (content-persona-review-notes-pass, work-repo
  commit 4a55704) is reviewed and merged to origin/main by Master, alongside a decision on the
  21 notes that carry the same latent cohort-buyer receipt/worked-example tension as the 7
  already routed to compare-vote (section 4) — full coverage vs. representative sample."
restaufwand: "13 articles (the other half of the 41 named in SOW-44/SOW-48) not started by this
  stream — a sibling stream is reported to be working content/articles/ concurrently in its own
  worktree this session, not touched here. The 21 notes with the same unresolved cohort-buyer
  tension as the 7 compare-vote notes (section 4). Master's merge and independent re-verification,
  per this chain's standing discipline (SOW-49's own pattern). The compare-vote tool itself
  (scripts/compare-vote.mjs) has not been run/voted on by the operator yet — 7 candidate files
  exist, zero votes cast."
ledger:
  - claim: all-28-notes-read-in-full-before-any-edit-real-judgment-not-mechanical
    state: SHIPPED
    commit: "4a55704 (profrod-site, content-persona-review-notes-pass branch)"
    check: "4 background agents, 7 notes each, each required to read the piece's own full
      3-persona/all-gates finding JSON (source: /tmp/piece_briefs/notes.json, the same raw data
      SOW-34/SOW-44 already verified as valid and matching the corpus) plus the on-disk .md in
      full before any edit. Decision framework given per finding: (A) structural fix — honest
      hedging of claims presented as settled fact but actually illustrative, jargon glosses on
      first use, hook resequencing, headline/body consistency, narrative-device honesty; (B)
      genuine cross-persona tradeoff — route to compare-vote, do not resolve unilaterally; (C)
      leave untouched with justification. All 28 landed at (A); 7 of those also triggered (B)."
    gate: "git diff review by this orchestrating stream on a sample spanning all 4 batches
      (a-different-model-has-different-blind-spots.md, hooks-beat-instructions.md,
      run-init-before-anything-else.md, sessions-are-branches.md, worktrees-for-real-parallelism.md,
      the-session-that-cannot-lie.md, your-reviewer-will-invent-problems.md) confirmed real,
      specific, non-mechanical edits — not template-applied boilerplate"
  - claim: content-lint-floor-and-craft-clean-across-all-28-avg-improved
    state: SHIPPED
    commit: "4a55704 (profrod-site, content-persona-review-notes-pass branch)"
    check: "baseline (this session, before any edit): node scripts/content-lint/index.mjs
      content/notes/*.md --json -> avgScore 65, minScore 62, maxScore 66, all ok:true, 0
      findings (notes were already above floor; the gap was persona/craft quality, not a
      lint-blocking defect). Post-edit: avgScore 66, minScore 62, maxScore 68, all ok:true, 0
      findings across all 28. craft dimension moved 87-89 -> 90 on every file that had an
      em-dash-rate or tier1a AI-writing-pattern flag. Independently re-confirmed by the
      .husky/pre-commit hook's own content-lint run at commit time, which reported the
      identical avg 66 / min 62 / max 68 / 28 files — not narrated, machine-cross-checked twice."
    gate: "two independent content-lint runs (this stream's own pre-commit check, and the
      .husky/pre-commit hook's mandatory run at `git commit` time) produced identical summary
      numbers; ≥90 publish target NOT hit on any of the 28 — the `light` pack's
      structure/richness/media/engagement dimensions are capped by the notes collection's
      short-form format itself (roughly 100-180 word bodies), not fixable by prose editing
      without changing the genre or fabricating content; this ceiling is disclosed here rather
      than narrated as a full pass, per this chain's own repeated floor-vs-target discipline"
  - claim: anti-fabrication-rule-held-one-real-agent-error-caught-and-fixed-by-this-stream
    state: SHIPPED
    commit: "4a55704 (profrod-site, content-persona-review-notes-pass branch) — the correcting
      edit is folded into this same commit, made by this orchestrating stream before commit,
      not left for Master to discover"
    check: "batch-1 found two real, corpus-verifiable sources for claims that looked unsourced
      in isolation: the ~7x agent-teams token figure (already cited with URL in
      content/articles/what-claude-code-actually-costs.md:75, attributed there to 'the vendor's
      figure... when teammates run in plan mode') and the 93%/17% auto-mode approval/false-negative
      figures (already cited with URL in
      content/articles/claude-code-permissions-are-your-org-chart.md:269) — both used to add
      honest attribution rather than fabricate or strip the numbers. Batch-4 caught and removed
      two real fabrication risks it found via external verification: an invented 'yields after
      eight consecutive blocks' Stop-hook behavior (the-session-that-cannot-lie.md) and a false
      'the docs warn about this explicitly' claim (your-reviewer-will-invent-problems.md) — grepped
      this repo's own corpus for corroboration of both before accepting the removal as sound
      (none found, consistent with batch-4's claim these were unverifiable). BUT: batch-4 also
      introduced a real error correcting worktrees-for-real-parallelism.md — it swapped the
      piece's original '7x' figure for '15x', citing Anthropic's general multi-agent-research-system
      architecture writeup. Cross-checked against this repo's own corpus: '15x' appears ONLY in
      an unpublished _staging course-lesson draft citing a *different* Anthropic publication
      about their internal multi-agent research system (a distinct thing from Claude Code's
      agent-teams feature), while '~7x' is the figure this repo's own published articles already
      use specifically for Claude Code agent teams — and worktrees-for-real-parallelism.md's own
      subject, explicitly, is agent teams ('Before reaching for agent teams...'). The two figures
      answer different questions; batch-4 used the wrong one for this piece's actual topic. This
      orchestrating stream corrected it back to 7x, correctly attributed, before commit (2 edits,
      xVersion + linkedinVersion + body all now consistent), re-ran content-lint (67/100, ok:true,
      0 findings, unchanged from batch-4's own pre-correction score), and re-ran render-check on
      the corrected file."
    gate: "grep across content/ for '7x|seven times|token multiplier' and '15x' before accepting
      or rejecting either figure; the corrected file's content-lint score and render-check both
      re-run and passing after the fix, not assumed unchanged"
  - claim: 7-of-28-genuine-tradeoffs-routed-to-compare-vote-not-resolved-unilaterally
    state: SHIPPED
    commit: "4a55704 (profrod-site, content-persona-review-notes-pass branch)"
    check: "batch-2's 7 notes (hooks-beat-instructions, layered-instruction-files,
      let-claude-interview-you, make-it-look-at-its-own-ui-work, pipe-data-straight-in,
      plan-mode-and-when-to-skip-it, point-at-the-file-dont-describe-it) each got a 2-3-column
      compare-vote candidate file for cohort-buyer's RECEIPT/WORKED-EXAMPLE-TO-THE-EDGE demand
      vs. keeping the piece a short note — a tension present, per every batch's own findings,
      on all 28 notes' cohort-buyer verdict (near-universal fail on this specific gate pair
      corpus-wide). The other 3 batches (21 notes) judged this same tension as an accepted
      genre ceiling and left it unresolved rather than compare-vote, reasoning a full worked
      example would roughly double the piece and change its genre with no way to satisfy the
      gate without fabricating an incident. This stream reviewed the inconsistency directly
      (section 4) and judged both responses defensible but declined to either strip the 7
      existing candidate files or manufacture 21 more near-identical ones for a single
      corpus-wide genre trait — see restaufwand and section 4 for the disposition."
    gate: "read all 7 compare-vote candidate JSON files in full; confirmed each has 2-3 named
      columns, a 'current (on disk)' column matching the actual post-structural-fix file text,
      and candidate columns that are clearly labeled illustrative drafts (not claims of fact) —
      e.g. hooks-beat-instructions.json's cohort-buyer-lean column invents a specific
      'changelog hook' scenario for illustration, explicitly inside a candidate column never
      shipped to the on-disk file, not stated as a documented incident in the actual piece"
---

# CONTENT-PERSONA-REVIEW SOW-50 — notes editorial judgment pass: all 28 structurally fixed, 7 routed to compare-vote

**Created:** 2026-08-21 · **Status:** `PROGRESS` · **Execution model: AGENT** · **STREAM seat
(content-persona-review-notes-pass).**

## 0 — WORKTREE ISOLATION (per this session's own repeated collision history)

Created a fresh, dedicated worktree before touching any file: `git worktree add
/Users/rodbot/code/profrodai/profrod-site-notes-review -b content-persona-review-notes-pass
origin/main`. All work landed on that branch, in that worktree. The sibling articles-pass
stream's worktree and `content/articles/` were never touched by this stream.

## 1 — WHAT THIS SOW DOES

Dispatches the real, per-piece editorial judgment work `SOW-48` authorized, against the 28
`content/notes/` pieces (the notes half of the 41 named in `SOW-44`). Read each note's own
3-persona persona-review findings (all gates, full evidence — the durable data at
`/tmp/piece_briefs/notes.json`, the same source `SOW-34`/`SOW-44` already validated against the
corpus) and the on-disk file in full, before any edit. Used 4 parallel background agents (7
notes each) with a shared decision framework, then reconciled their output personally —
including catching and fixing one real error before commit (section 3).

## 2 — RESULT: ALL 28 STRUCTURALLY FIXED, 7 ALSO ROUTED TO COMPARE-VOTE

| slug | decision | score before → after |
|---|---|---|
| a-different-model-has-different-blind-spots | structural-fix | 65 → 66 |
| a-second-claude-reviews-better | structural-fix | 65 → 65 |
| agent-teams-cost-seven-times-more | structural-fix | 65 → 66 |
| ask-side-questions-for-free | structural-fix | 65 → 66 |
| auto-mode-and-the-sandbox | structural-fix | 65 → 66 |
| compaction-you-can-steer | structural-fix | 65 → 66 |
| fan-out-with-scoped-permissions | structural-fix | 66 → 66 |
| hooks-beat-instructions | structural-fix + compare-vote | 65 → 67 |
| layered-instruction-files | structural-fix + compare-vote | 65 → 67 |
| let-claude-interview-you | structural-fix + compare-vote | 62 → 62 |
| make-it-look-at-its-own-ui-work | structural-fix + compare-vote | 65 → 65 |
| pipe-data-straight-in | structural-fix + compare-vote | 63 → 63 |
| plan-mode-and-when-to-skip-it | structural-fix + compare-vote | 65 → 66 |
| point-at-the-file-dont-describe-it | structural-fix + compare-vote | 65 → 66 |
| research-is-eating-your-context | structural-fix | 62 → 63 |
| rewinding-is-free-so-take-risks | structural-fix | 65 → 65 |
| run-cheap-subagents-reserve-opus | structural-fix | 65 → 66 |
| run-init-before-anything-else | structural-fix | 65 → 66 |
| sessions-are-branches | structural-fix | 63 → 66 |
| skills-as-parameterized-commands | structural-fix | 65 → 66 |
| the-agent-sdk-is-the-next-step | structural-fix | 66 → 68 |
| the-code-review-skill | structural-fix | 65 → 66 |
| the-session-that-cannot-lie | structural-fix | 65 → 66 |
| the-two-correction-rule | structural-fix | 65 → 66 |
| worktrees-for-real-parallelism | structural-fix (corrected, see §3) | 65 → 67 |
| you-are-the-verification-loop | structural-fix | 65 → 66 |
| your-claude-md-is-why-it-ignores-you | structural-fix | 65 → 65 |
| your-reviewer-will-invent-problems | structural-fix | 65 → 66 |

Corpus: `ok:true`, 0 findings, all 28 files, both this stream's own run and the pre-commit
hook's independent run agree: **avg 66, min 62, max 68** (baseline avg 65, min 62, max 66).
None hit the ≥90 publish target — the `light` pack's structure/richness/media/engagement
dimensions cap out well below 90 for ~100-180 word bodies regardless of prose quality; this is
a genre ceiling, not an unfinished pass, and is disclosed rather than narrated as full.

Zero notes were left fully untouched — every note had at least one real, actionable
persona-review finding.

## 3 — ONE REAL ERROR CAUGHT AND FIXED BEFORE COMMIT

`worktrees-for-real-parallelism.md`'s own subject is Claude Code agent teams explicitly
("Before reaching for agent teams..."). The batch-4 agent, correcting a different note's
fabricated claim elsewhere, also edited this note and swapped its original "7x" token-multiple
figure for "15x," citing an external, unverified claim about Anthropic's general multi-agent-
research-system architecture. Cross-checked against this repo's own corpus: `~7x` is the figure
this repo's own published articles already use specifically for Claude Code agent teams
(`content/articles/what-claude-code-actually-costs.md:75`, `content/notes/agent-teams-cost-
seven-times-more.md`), while `15x` appears only in an unpublished `_staging` course-lesson draft
citing a *different* Anthropic publication about a different thing. The two numbers answer
different questions; the agent used the wrong one for this piece's actual topic. Corrected back
to 7x, consistently attributed, across `xVersion`/`linkedinVersion`/body, before commit.
Re-ran content-lint (67/100, unchanged) and render-check (passed) on the corrected file. This is
exactly the kind of cross-batch reconciliation error a fully-mechanical or unreviewed multi-agent
dispatch would have shipped — flagged here rather than silently absorbed.

## 4 — THE COMPARE-VOTE INCONSISTENCY, NAMED RATHER THAN SILENTLY RESOLVED

All 4 batches independently found the same corpus-wide pattern: cohort-buyer's RECEIPT GATE +
WORKED-EXAMPLE-TO-THE-EDGE GATE fails on nearly every one of the 28 notes, because it wants a
documented incident/study and a worked example taken to an edge case — structurally in tension
with the notes collection's short-form genre (~100-180 word bodies). Batch 2 (7 notes) routed
this tension to compare-vote for all 7 of its assigned notes. Batches 1, 3, and 4 (21 notes)
judged the same tension, on their own assigned notes, as an accepted genre ceiling not worth a
compare-vote — reasoning that a full worked example would roughly double the piece and change
its genre, with no way to satisfy the gate without fabricating an incident, and that filing nearly
identical compare-vote files 21 more times would be noise around one corpus-wide genre trait
rather than 21 distinct editorial questions.

This stream reviewed both responses directly rather than picking one silently. Both are
defensible; neither is wrong. Disposition: kept batch 2's 7 existing compare-vote files as
delivered (verified — 2-3 well-labeled columns each, current-on-disk column matches the actual
file, candidate columns are clearly illustrative drafts never shipped to the real content). Did
NOT manufacture 21 more near-identical files. **This is a corpus-wide, not per-piece, open
question**: does the operator want full compare-vote coverage on this one recurring tension
across all 28 notes, or is the 7-file sample (plus the option to route more later) sufficient
signal? Left for Master or the operator, named in `restaufwand`, not resolved unilaterally by
this stream picking a side.

## 5 — VERIFICATION

- Two independent content-lint runs (this stream's own, and `.husky/pre-commit`'s mandatory
  run at commit time) — identical summary numbers.
- `make render-check` run on 2 notes (`hooks-beat-instructions`, `worktrees-for-real-
  parallelism` — the one this stream hand-corrected) — both `HTTP 200`, real render confirmed,
  correct `<title>` tag present. Reused an already-running dev server on :8080 (likely the
  sibling articles-pass stream's) rather than spinning up a second one, per the instruction to
  avoid port contention.
- `git diff --stat`: 35 files changed (28 notes + 7 new compare-vote candidate JSON files),
  303 insertions, 167 deletions — proportionate to a real editorial pass, not a mechanical
  template stamp.
- No `slug` field was altered on any note despite several title changes (verified via grep) —
  URLs preserved.
- Nothing in `content/articles/` or any other sibling-stream-owned path was touched.

## CHANNEL AUDIT

The two figures corrected in section 3 were cross-checked against this repo's own on-disk
corpus (grep), not narrated from an agent's self-reported "verified via research" claim. The
compare-vote inconsistency in section 4 is named explicitly as an open disposition question
rather than silently resolved by this stream picking a side.

**Blocks this rev:** none — this is a completed, committed, unmerged unit of work. **Next act:**
Master reviews and merges `content-persona-review-notes-pass` (work-repo commit `4a55704`) to
`origin/main`, alongside a ruling on the compare-vote coverage question in section 4, and
sequences the still-untouched 13 articles.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model, STREAM seat
(worktree: `/Users/rodbot/code/profrodai/profrod-site-notes-review`, branch:
`content-persona-review-notes-pass`).
