---
sow: master
project: profrod-site
rev: a
n: 15
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 14
lifecycle: CLOSEOUT-RECORD
requested_by: "operator: 2026-08-17, session start — supplied the avoid-ai-writing skill verbatim and asked for a linter + pre-commit wiring across all content collections"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot
issue_first: true
status: SHIPPED
resolved_by: "ruling: RULING-057"
done_when: "RULING-057's two spawned streams (content-skills n:3, content-tools n:3) both landed, both gates (make verify + pre-push lint:ci/test/typecheck) green on the merged tree, both trunks (profrod-site, profrodai/org) pushed with zero foreign-commit surprises, this closeout filed and self-linted"
restaufwand: 0
ledger:
  - claim: content-skills-landed-the-skill-byte-verbatim-independently-reverified-before-merge
    state: SHIPPED
    commit: "profrod-site@f066001"
    check: "CONTENT-SKILLS-SOW-3 (org@4359427) ledger records: diff between the staged source-of-truth and .claude/skills/avoid-ai-writing/SKILL.md empty/exit 0; wc -l 813/813; em-dash count 144/144; curly-quote/guillemet line verified intact; frontmatter (name/description/version/license) intact; final line matches source close. This Master independently confirmed the file exists at profrod-site@b91b877 (post-merge) with `grep -c '—' .claude/skills/avoid-ai-writing/SKILL.md` -> 144, matching the stream's own count, before pushing."
    gate: "make verify (profrod-site, this session, post-merge) — exit 0, 9/9 stages green"
  - claim: content-tools-landed-the-linter-as-a-craft-subscore-not-a-gate-per-ruling-057-2d
    state: SHIPPED
    commit: "profrod-site@b91b877"
    check: "CONTENT-TOOLS-SOW-3 (org@d35fbfe) ledger records the decision and its ground: scripts/content-lint/report.mjs's fileOk() treats every rules/ finding as commit-blocking, so a new rules/ pack would have violated RULING-057 §2(d)'s WARN-first requirement structurally, not just by convention — craft-subscore + nextActions was the only compliant integration surface, not a coin flip. This Master read score.mjs's diff directly (33 lines changed) rather than trusting the SOW's prose-only claim, confirming the craft dimension gained an ai-writing sub-signal and no rules/index.mjs entry was added."
    gate: "node scripts/content-lint/index.mjs --all --json (profrod-site, this session, post-merge) -> 124 files, summary.ok true, craft dimension present on every file; npx vitest run scripts/content-lint scripts/content-tools -> 62 pass (this session's own re-run, not copied from the stream's report)"
  - claim: instrument-header-correctly-withheld-not-a-ruling-gap
    state: FINDING
    commit: "n/a — read-only verification, this session"
    check: "content-tools's SOW flagged (not silently decided) that ai-writing-lint.mjs carries no stream-instruments PROVES/PAID-FAILURE/proven-at header, citing authoring/stream-instruments-SKILL.md's own description line: 'Do NOT use for product tooling that ships with a public repo.' Read that file directly this session (line 3) — confirmed verbatim. Also confirmed none of the tool's four content-tools siblings (specificity-check.mjs, brief-lint.mjs, deck-split.mjs, transcript-clean.mjs, provenance.mjs) carry the header either, via `grep -l 'PROVES' scripts/content-tools/*.mjs` -> zero matches. The stream's reading is correct; no ruling owed."
    gate: "direct grep of authoring/stream-instruments-SKILL.md and scripts/content-tools/*.mjs, this session"
  - claim: both-trunks-pushed-clean-both-gates-green-on-the-merged-tree-no-foreign-commits
    state: SHIPPED
    commit: "profrod-site@b91b877, profrodai/org@d35fbfe"
    check: "profrod-site: git rev-list --left-right --count origin/main...HEAD -> '0 2' before push (no foreign commits to reconcile), make verify exit 0 (9/9 stages) run on the merged tree before push, git push origin main -> ec7e5e2..b91b877, and the pre-push hook itself (lint:ci + test + typecheck) ran and passed as part of that push -> 'Result (382 files): 0 errors, 0 warnings, 132 hints' (pre-existing deprecation hints, unrelated to this landing). org: git rev-list --left-right --count origin/main...HEAD -> '0 2' before push, both SOWs self-linted (zeo <path>, 1 passed/0 failed each) immediately before, git push origin main -> 7c71d2b..d35fbfe."
    gate: "git push origin main, both repos, this session, output captured directly not summarized from memory"
---

# MASTER SOW-15 — avoid-ai-writing skill and linter: landed, both gates green, both trunks pushed

**Created:** 2026-08-17 · **Status:** `SHIPPED` · **Execution model: AGENT** (RULING-206).

## 0 — WHAT THIS CLOSES

`RULING-057` chartered two streams in parallel (`content-skills` n:3, `content-tools` n:3). Both
reported completion this session. This SOW is the Master's own independent re-verification
before merge — not a re-statement of the streams' own claims — followed by the merge ritual
(rebase/gate/merge/gate/push) and the closeout record.

## 1 — WHAT LANDED

- `.claude/skills/avoid-ai-writing/SKILL.md` (813 lines) — the operator's supplied skill,
  byte-verbatim, permanently exempt from the house Rev-teaching-header convention per
  `RULING-057 §2(a)`. Independently re-verified post-merge (ledger claim 1).
- `scripts/content-tools/ai-writing-lint.mjs` (962 lines) + test suite (313 lines) + two
  fixtures — the deterministic detection engine, covering the skill's mechanically-checkable
  rules (em-dash rate, tier 1/2/3 word tables, hashtag stuffing, placeholders, title-case
  headings, list-label periods, bullet-NP lists, sentence/paragraph uniformity, TTR) and
  explicitly excluding the skill's own self-declared judgment-only rules (narrated candor,
  aphorism formulas, paragraph-reshuffle immunity, treadmill effect, self-labeling
  significance, invented contrast-pair mirroring, and the full noun+adjective form of
  moral-adjective category errors — the tractable passive-adverb subset was implemented).
- `scripts/content-lint/score.mjs` — a 33-line change adding an AI-writing sub-signal to the
  existing `craft` dimension. **No new file in `scripts/content-lint/rules/`** — the linter
  stayed one scorer, one JSON shape, one pre-commit step, per `RULING-057 §2(b)`'s explicit
  fork-avoidance rule. Confirmed by reading the diff directly (ledger claim 2), not by
  trusting the SOW's prose.

## 2 — WHY craft-subscore, NOT a new rules/ pack (the fork RULING-057 §4 left open, now closed by fact)

`content-tools` found the deciding fact I had not seen when I wrote the ruling:
`scripts/content-lint/report.mjs`'s `fileOk()` treats every `runAllRules()` finding as
commit-blocking. A `rules/ai-writing.mjs` pack would therefore have gated the commit on day
one, directly violating `RULING-057 §2(d)`'s WARN-first requirement. This was not a judgment
call between two legal options — it was one option becoming illegal once the actual gate
mechanics were read. Recorded here so a future reader sees the reasoning was fact-forced. This
also **closes** the open item at `RULING-057 §4` bullet 1: the sub-score path, not a rebalance
of `SCORE_WEIGHTS`.

## 3 — THE ONE FLAGGED, CORRECTLY-RESOLVED ITEM

`content-tools` withheld the `stream-instruments` PROVES/PAID-FAILURE header and flagged the
decision rather than silently deciding or silently adding it. Verified this session
(ledger claim 3): the instrument skill's own scope line excludes "product tooling that ships
with a public repo," and none of the tool's four siblings carry the header either. No ruling
owed — the stream read its own governing skill correctly on the first pass.

## 4 — THE MERGE RITUAL, RUN

Both streams committed directly on `main` in their worktrees (matching the `branch: main`
convention `CONTENT-TOOLS-SOW-1` already established for this charter pair), so "rebase onto
origin/main" was a no-op ancestor check rather than an actual rebase — verified via
`git rev-list --left-right --count origin/main...HEAD` returning `0 2` on both repos (no
foreign commits, nothing to reconcile) before either gate ran.

**Gate 1 (profrod-site, pre-push):** `make verify` — 9/9 stages green, ends `✓ verify complete
— safe to deploy`. `make lint-content` — 124 files, `avg 82 min 48 max 95`, exit 0.
**Push:** `git push origin main` → `ec7e5e2..b91b877`. The `.husky/pre-push` hook itself
(lint:ci + test + typecheck) ran as part of the push and passed: 382 files typechecked, 0
errors, 0 warnings.

**Gate 2 (profrodai/org):** both SOWs self-linted (`zeo <path>`, 1 passed/0 failed each)
immediately before push. **Push:** `git push origin main` → `7c71d2b..d35fbfe`.

No red at either gate; nothing reverted.

## 5 — DURABILITY AUDIT (CLAUDE.md §8.1 / BOOT-MASTER §8.1)

Both trunks pushed this session, verified by the push command's own output (not assumed):
`profrod-site` `ec7e5e2..b91b877 main -> main`, `profrodai/org` `7c71d2b..d35fbfe main -> main`.
Nothing local-only remains on either repo as of this filing (the `org/tmp/` staging file is
untracked scratch, superseded by the landed skill file, deliberately not committed —
duplicating 813 already-landed lines as a tracked artifact would be clutter, not durability).

## CHANNEL AUDIT

All verification in this SOW was performed directly this session (diffs read, gates run,
push output captured) rather than copied from the spawned streams' own self-reports, per §6's
adversarial-self-review stance applied one layer up (a Master re-grading a stream's SHIPPED
claim, not trusting its summary).

**Blocks this rev:** none. Chain resting at `SHIPPED`.

— Master (profrod-site), 2026-08-17, AGENT execution model
