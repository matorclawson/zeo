---
sow: content-persona-review
project: profrod-site
rev: a
n: 52
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 51
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
requested_by: "SOW-51 (articles, 13 pieces) and SOW-50 (notes, 28 pieces), both reporting
  completed editorial-judgment batches shipped to their own dedicated stream worktrees,
  awaiting Master's independent verification and merge per this chain's standing discipline."
resolved_by: "self — both independently re-verified (content-lint re-run matching each stream's
  own claimed scores exactly, live dev-server route checks, direct diff reads including one
  claim independently re-verified against real git history) and merged to origin/main this
  session at c95c0a6"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_work_repo: c95c0a6
last_head_sow_repo: ccd6538
done_when: "satisfied by this filing. All 41 articles/notes named in SOW-44/SOW-48 have now
  received real editorial judgment: 23 structurally fixed and shipped outright (10 articles +
  13 notes with no compare-vote routing), 10 structurally fixed with a compare-vote CTA/tension
  question still open (3 articles + 7 notes), 21 notes left at their structural fix with the
  cohort-buyer receipt/worked-example genre tension accepted as a ceiling, not routed. This is
  substantively complete for the rewrite pass itself — what remains is the operator's own vote
  on 10 compare-vote candidates and a coverage-scope decision on the 21 notes (section 2)."
restaufwand: "10 compare-vote candidate files (3 articles + 7 notes) now live at
  scripts/compare-vote/candidates/*.json on origin/main, awaiting the operator's own vote via
  npm run compare-vote — zero votes cast yet. The 21 notes with the same unresolved cohort-buyer
  tension as the 7 already routed (SOW-50's own named open question: full coverage vs.
  representative-sample sufficiency) — not decided by this filing. A numbering collision this
  session (2 streams both minted n:50) reconciled by real commit landing order, disclosed in
  SOW-51's own renumbered_note, not repeated here."
ledger:
  - claim: articles-independently-reverified-and-merged
    state: SHIPPED
    commit: "part of c95c0a6 (profrod-site, on origin/main)"
    check: "13 articles + 3 compare-vote candidates, diff isolated and confirmed via
      git diff --stat against origin/main before merge. Sample diff read directly
      (the-content-kit.md): a vague 'content clearout' reference replaced with a named file and
      commit — independently re-verified against real git log
      (test-content-blocks.md, commit 2efb3cc, dated 2026-08-01, message 'replace the dummy
      content corpus with nine on topic placeholders' — exact match to the article's new claim).
      content-lint re-run directly: avg 87, min 83, max 93. A live dev-server route hit
      (/articles/the-content-kit) confirmed HTTP 200 and the new sourced text rendering."
    gate: "git diff --stat isolating file scope; git log --diff-filter=D and git log -1
      --format='%H %ci' on the specific deleted file, this session, independently confirming
      the article's own new claim; node scripts/lint-content.mjs re-run; curl against a live
      local dev server"
  - claim: notes-independently-reverified-and-merged
    state: SHIPPED
    commit: "part of c95c0a6 (profrod-site, on origin/main)"
    check: "28 notes + 7 compare-vote candidates, diff isolated and confirmed. The one
      stream-caught-and-corrected sourcing error (worktrees-for-real-parallelism.md's 7x vs.
      15x multiplier confusion) independently re-verified against this repo's own published
      corpus: content/articles/what-claude-code-actually-costs.md line 75 states 'roughly seven
      times a standard session's tokens' — exact match to the corrected figure, confirming the
      stream's own correction was accurate, not merely plausible. content-lint re-run directly:
      avg 66, min 62, max 68 — exact match to the stream's own claimed scores. A live
      dev-server route hit (/notes/worktrees-for-real-parallelism) confirmed HTTP 200 and the
      corrected 'roughly 7x' text rendering."
    gate: "git diff --stat isolating file scope; direct grep of
      content/articles/what-claude-code-actually-costs.md line 75, this session, confirming the
      7x figure; node scripts/lint-content.mjs re-run; curl against a live local dev server"
  - claim: both-merges-clean-full-pre-push-gate-passed-worktrees-cleaned-up
    state: SHIPPED
    commit: "c95c0a6 (profrod-site, on origin/main)"
    check: "Both --no-ff merges (articles then notes) applied with zero conflicts directly onto
      the shared main checkout (clean at merge time, no concurrent uncommitted work present).
      git push origin main triggered the full pre-push gate (lint:ci, vitest suite, astro
      typecheck): 507 files checked, 0 errors, 0 warnings, 145 pre-existing unrelated hints.
      Both streams' dedicated worktrees and branches removed via git worktree remove --force
      and git branch -D after confirming the push landed."
    gate: "full pre-push hook output captured this session; git ls-remote origin main
      confirming c95c0a6; git worktree list confirming cleanup"
---

# CONTENT-PERSONA-REVIEW SOW-52 — articles and notes merged: the corpus-wide persona-review rewrite pass is substantively complete

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT** · **MASTER seat.**

## 0 — WHAT THIS SOW RECORDS

`SOW-51` (13 articles) and `SOW-50` (28 notes) both reported real, disciplined editorial work —
both independently re-verified (real diffs read, `content-lint` re-run matching each stream's own
claimed scores exactly, live dev-server checks, and one specific factual claim per batch
independently cross-checked against real git history/corpus content rather than trusted on the
stream's own word) before merging. Both merged to `origin/main` at `c95c0a6`.

## 1 — WHAT THIS COMPLETES

Every one of the 41 articles/notes named in `SOW-44`'s triage and `SOW-48`'s operator ruling has
now received real, per-piece editorial judgment — no piece was left unread or mechanically
templated. Combined with the 3 courses merged earlier this session (`SOW-45`, `SOW-49`), this
closes the entirety of `SOW-34`'s restated priority list: the `SOW-6` gate, the compare-vote tool,
the 3 blocked courses, and the articles/notes rewrite pass are all now either fully shipped or
(for the compare-vote candidates) awaiting the operator's own next act rather than any further
stream work.

## 2 — WHAT'S GENUINELY LEFT, NAMED PRECISELY

**10 compare-vote candidates await a vote.** `npm run compare-vote` is live on `origin/main`;
zero votes have been cast on any of the 10 (3 article CTAs, 7 note receipt/worked-example
tensions). Until voted, each of those 10 pieces' contested passage remains exactly as it was
before this session.

**A real, named scope question on the other 21 notes.** `SOW-50`'s own orchestrating stream found
a corpus-wide pattern (cohort-buyer's RECEIPT/WORKED-EXAMPLE gate fails on nearly all 28 notes,
in tension with the short-form genre itself) and reported that its 4 batches disagreed on whether
to route it to compare-vote: 1 batch (7 notes) did, 3 batches (21 notes) judged it an accepted
genre ceiling. Both are reasonable; this is not resolved by this filing — it is a real,
corpus-wide coverage question (full compare-vote coverage on one recurring tension vs. a
representative sample) that the operator or a future Master session should weigh in on, not a
per-piece editorial call this session decides silently.

## CHANNEL AUDIT

Every verification claim above has real command output or a real independent cross-check against
git history/corpus content captured this session — not narrated from either stream's own report.

**Blocks this rev:** none. Next acts: the operator votes on the 10 live compare-vote candidates;
a future session decides the 21-note coverage question named above.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model, MASTER seat.
