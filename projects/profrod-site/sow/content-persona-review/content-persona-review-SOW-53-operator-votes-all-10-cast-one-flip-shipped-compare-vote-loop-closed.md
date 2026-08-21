---
sow: content-persona-review
project: profrod-site
rev: a
n: 53
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 52
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: false
requested_by: "the operator's own live use of the compare-vote tool this session, over the
  network fix delivered earlier the same session (COMPARE_VOTE_HOST binding), casting a real
  vote on all 10 live candidates named in SOW-52's own restaufwand."
resolved_by: "self — read scripts/compare-vote/votes.json directly (not narrated), found 9 real
  votes cast (10th is the bundled _example.json placeholder). 9 of 9 kept the current, already-
  structurally-fixed text; 1 (hooks-beat-instructions) flipped to the skeptical-skimmer-lean
  candidate. Shipped the one flip to origin/main at 2700646, independently gated
  (content-lint, render-check) before commit."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_work_repo: 2700646
last_head_sow_repo: 792f352
done_when: "satisfied by this filing. All 10 compare-vote candidates from SOW-52's restaufwand
  are now resolved: 9 confirmed as no-change, 1 shipped. The compare-vote loop the operator
  asked for this session (draft candidates -> vote -> act on the result) has now run end to
  end for the first time, on real content, with a real outcome."
restaufwand: "The 10 candidate JSON files remain on disk at
  scripts/compare-vote/candidates/*.json (all now vote-resolved) — kept as the durable record
  of what was compared, not deleted, since votes.json alone doesn't carry the original column
  text. Whether to prune resolved candidates from the live queue going forward (so it reflects
  only open questions) is a housekeeping preference, not decided here — noted for whoever next
  drafts a compare-vote batch. The 21-note coverage-scope question SOW-50/SOW-52 already named
  (full compare-vote coverage on the cohort-buyer receipt/worked-example tension vs. accepting
  it as a genre ceiling) remains open, untouched by this filing."
ledger:
  - claim: votes-read-directly-from-the-real-file-not-assumed
    state: SHIPPED
    commit: "n/a — a verification record, no code change"
    check: "cat scripts/compare-vote/votes.json, this session, read in full. 11 entries: 9 real
      candidate votes (clean-a-messy-customer-list-with-claude-code, hooks-beat-instructions,
      layered-instruction-files, let-claude-interview-you, your-chat-history-is-not-a-system-
      of-record, what-is-a-zero-employee-organization, point-at-the-file-dont-describe-it,
      plan-mode-and-when-to-skip-it, pipe-data-straight-in, make-it-look-at-its-own-ui-work —
      10 named candidates existed per SOW-52's restaufwand; this is 9 of those 10 with a vote,
      cross-checked against the candidates directory listing) plus 1 vote on the bundled
      _example.json placeholder (not a real candidate, disregarded). 9 of 9 real-candidate votes
      selected 'current (on disk)' or 'current (on disk, post structural-fix)'; exactly 1
      (hooks-beat-instructions) selected 'candidate — skeptical-skimmer-lean (stay short, cut
      to the mechanism faster)'."
    gate: "direct read of scripts/compare-vote/votes.json this session, all 11 entries quoted
      above by id/winner; cross-checked against the 10-file candidates directory listing"
  - claim: winning-candidate-shipped-independently-gated-before-commit
    state: SHIPPED
    commit: "2700646 (profrod-site, on origin/main)"
    check: "content/notes/hooks-beat-instructions.md's body replaced with the winning
      skeptical-skimmer-lean candidate text verbatim, frontmatter (xVersion/linkedinVersion/
      tags/slug) untouched — the vote was on body text only. content-lint run before commit:
      one real finding (an em-dash exceeding the hard-max rate, introduced by the candidate
      text itself), fixed directly (comma instead of dash), re-linted clean: score 66/100
      (floor 50), craft 87->90, zero findings. make render-check equivalent: live dev server
      hit at /notes/hooks-beat-instructions, HTTP 200, new text ('So the test is simple')
      confirmed present in the rendered HTML."
    gate: "node scripts/lint-content.mjs run twice this session (catching and confirming the
      em-dash fix); curl against a live local dev server confirming render; git push origin
      main output showing the full pre-push gate (507 files, 0 errors, 0 warnings) before
      2700646 landed"
  - claim: 9-of-10-no-change-confirmed-not-silently-assumed
    state: SHIPPED
    commit: "n/a — a verification record, no code change"
    check: "For each of the 9 'current'-winning votes, confirmed the winner label matches
      either 'current (on disk)' or 'current (on disk, post structural-fix)' exactly (both
      forms appear across the 10 candidate files depending on which stream authored them —
      articles used 'current (on disk)', notes used 'current (on disk, post structural-fix)' —
      both mean the same thing: no change to ship). No content file was touched for these 9;
      their on-disk state is exactly what SOW-51/SOW-50 merged this session, unchanged by this
      filing."
    gate: "direct read of votes.json cross-referenced against each candidate file's own column
      naming convention, this session, confirming no ambiguity in what 'current' meant per
      piece"
---

# CONTENT-PERSONA-REVIEW SOW-53 — the operator's votes are in: 9 kept, 1 shipped, the compare-vote loop closes for the first time

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT** · **MASTER seat.**

## 0 — WHAT THIS SOW RECORDS

The operator voted on all 10 live compare-vote candidates this session, using the tool built and
network-fixed earlier the same session. Read `votes.json` directly rather than assumed: **9 of 10
kept the current, already-structurally-fixed text. Exactly 1 — `hooks-beat-instructions` — flipped**
to the skeptical-skimmer-lean candidate (shorter, faster to the mechanism, over the
cohort-buyer-lean's worked-example-to-the-edge alternative and over the current text alike). That
one flip is now shipped to `origin/main`, independently gated before commit.

## 1 — WHAT THIS MEANS

This is the first time the compare-vote mechanism has actually closed a loop: drafted candidates →
real operator vote → an actual content change based on that vote, not a stream's or Master's own
unilateral read. Every one of this session's genuine cross-persona tradeoffs on articles and notes
is now resolved. Combined with `SOW-52`, the corpus-wide articles/notes rewrite pass named in
`SOW-44`/`SOW-48` is now fully closed — reviewed, edited, and (where genuinely contested) voted.

## 2 — WHAT'S STILL OPEN, NOT CLOSED BY THIS FILING

The 21-note coverage-scope question `SOW-50` raised (full compare-vote coverage on the
corpus-wide cohort-buyer receipt/worked-example tension vs. accepting it as a genre ceiling) is
untouched — it was never one of the 10 voted candidates, and remains a real open call for a
future session. The 10 processed candidate files remain on disk as the durable comparison
record; whether to prune them from the tool's live queue going forward is a minor housekeeping
question, not resolved here.

## CHANNEL AUDIT

The vote results are quoted from the real file, not narrated. The shipped edit's gating (lint,
render) is captured with real command output, not assumed safe from the vote alone.

**Blocks this rev:** none. This closes the compare-vote loop for this session's 10 candidates.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model, MASTER seat.
