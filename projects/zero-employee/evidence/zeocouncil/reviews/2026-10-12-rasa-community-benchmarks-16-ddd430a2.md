# Interim zeocouncil review: RasaHQ/rasa-community-benchmarks#16 at ddd430a2db8bbae84d824f4f936e250c32a8756e (post-merge)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 blockers, 1 low, 2 info) · **SENSITIVE** (scripts/)
**Request:** msg-rasa-bench-review-rasa-community-benchmarks-16-ddd430a2db8b (p1). It was merged before review as
e8e371f5 (parents 7bcf10ed and ddd430a2), and `git diff ddd430a2 e8e371f5` is empty.
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. **This is not an elder's advice.** It ran nothing. The repository is internal.

## Facts
- One commit: 11 files, +313/−148. The five numerical JSONs are unchanged (bfc07d16, dde14769, 3cdb78a2, 351e79d6,
  and voxpopuli 60f8e7ba). The only data edits are hash refreshes: generator hashes that match their scripts, and the
  readability receipts. No dependency, Makefile, raw-data, figure or archive change. No local paths or secrets.
- **The new explanation matches the data** (cache-interventions-v1, model_usd, 8 admitted and 0 unknown per arm):
  - the paid warm-up is higher in all 9 frameworks (+1.7% to +34.9%);
  - stable key: 4 lower, 5 higher;
  - sorted definitions plus key: 2 lower, 7 higher.

  So "only the added paid warm-up is higher in all nine; key and ordering are mixed" holds, and report.md:54-62
  matches.
- **#15's LOW 1 is fixed.** validate_narrative() (current.py:47-80) runs first and raises when the data stops
  supporting a claim: the lanes, policies and dates, warm-up net > 0 everywhere, admitted and strict passes, mixed
  signs, Rasa's orchestrator purpose, Deep Agents' cached fraction, and source unacquired.
- **#15's LOW 2 is fixed.** Both tables go through one guarded cost_comparison(): count an int > 0 (bools excluded),
  cost finite and ≥ 0, no unknown posts, default > 0, matched counts. mean_usd_per_admitted is no longer read.
- **INFO fixed:** UTF-8 I/O at :187, :199 and :203.
- The five tests each assert a specific message, and would fail without their guards.

## Findings
1. **LOW:** a few rendered claims still have no assertion, though all are true today:
   - "slightly lower mean includes missing work" (:145; Rasa stable key is −0.15%);
   - "Prepared 12 October" and "the same three speech-model settings" (:161, :166);
   - "the same OpenAI model in all applications" (:117).

   The hand-written cache-learnings sentences outside the generated block are unchecked, which predates this PR.
   Assert them, for example `cost_comparison(rasa, 'routing-key')[2] < 0` plus the source and model facts.
2. **INFO:** the positive-integer count guard isn't tested on its own, because the matched-count check catches the
   same cases. Both counts at 0 with a default cost > 0 would separate them: it raises ZeroDivisionError without the
   guard.
3. **INFO:** cache_interventions.py's findings() still appends "These estimates include every paid warm-up." to the
   stable-key and sorted lines, which have no warm-up. That predates this PR.
