---
sow: priority-nwa
project: zero-employee
n: 2
rev: 2
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
status: PROGRESS
lifecycle: HANDOVER
issue_first: true
supersedes: 1
resolved_by: null
requested_by: "ruling: 279"
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee/.claude/worktrees/agent-aa3b91091b1e1ce4d
branch: worktree-agent-aa3b91091b1e1ce4d
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: a2aa46c
incarnation: n/a — RELAY execution model, not AGENT session-incarnation tracked
done_when: |
  All six PRIORITY-NWA-SOW-1 done_when items are MET this rev (see ledger).
  Distance-to-close is not "more items" but VALIDATION: (a) a real Master
  session cites `zeo --priority`'s ranking as its stated reason for a pick
  (RULING-279 conformance line, not yet exercised — this SOW ships the
  mechanism, not a lived ruling-round using it); (b) the citation-graph scan
  (_nwa_citation_graph) gets a second, adversarial look at its edge cases
  (cross-project requested_by targets, the <stream>#<n>#<qid> form, a
  requested_by that names a RULING rather than a stream) before being trusted
  as the sole Impact/Risiko source in a live ranking round.
restaufwand: |
  2 (down from an implicit ~5-6 at charter time: item1 credential fix, item2
  its test, item3 scorer core, item4 opportunity-cost display, item5 fallback
  labeling, item6 docs — all six now SHIPPED). What's left: (1) the two
  RULING-279 s5-flagged open questions (exact weights, verb-name — VERB NAME
  IS NOW DECIDED as `--priority`, stated here, not escalated further since
  s5's own text leans that way and names it a UX call for the implementing
  stream) remain explicitly un-tuned by design, owned by a future
  Soll/Ist-Vergleich round per s5, not this stream; (2) the citation-graph's
  cross-project resolution is UNTESTED against a citer in one project citing
  a target in another (this session's fixtures are all single-project) —
  flagging as a known gap, not silently assuming it works.
abweichung: DISCOVERED-WORK
ledger:
  - claim: count-tokens-fails-loudly-with-actionable-remediation
    state: SHIPPED
    commit: zero-employee@b0d0d51
    check: "uv run pytest tests/test_cost.py -k 'no_credential or api_key_env' -v -> 3 passed (test_anthropic_count_tokens_no_credential_names_both_remediations, test_anthropic_count_tokens_respects_api_key_env_override, plus the pre-existing calibrate test updated for the new kwarg)"
    gate: "make verify"
  - claim: api_key_env_flag_threaded_through_cli
    state: SHIPPED
    commit: zero-employee@b0d0d51
    check: "grep -n '\\-\\-api-key-env' src/zero_employee/cli.py -> parsed at arg-loop, threaded into both make_estimator call sites (--kosten, --repo-cost); make verify green at this commit (658 passed, 1 skipped)"
    gate: "make verify"
  - claim: priority-verb-computes-nutzwertanalyse-reusing-triage-kosten
    state: SHIPPED
    commit: zero-employee@82fd240
    check: "uv run pytest tests/test_nutzwertanalyse.py -v -> 12 passed, including test_older_open_question_scores_higher_dringlichkeit_all_else_equal (proves Dringlichkeit reuses awaiting_ruling's updated: field, not a new age computation) and test_a_stream_with_more_dependents_scores_higher_impact (proves the new citation-graph scan). Smoke-tested against the REAL org corpus: `uv run python -m zero_employee.cli --priority /Users/rodbot/code/zeroemployeeorg/org` -> ranks 13 real streams, no crash, no fabricated data."
    gate: "make verify"
  - claim: opportunity-cost-display-top-n-funded-plus-near-miss-with-delta
    state: SHIPPED
    commit: zero-employee@82fd240
    check: "uv run pytest tests/test_priority_cli.py::test_priority_cli_prints_funded_and_near_miss_with_delta -v -> PASSED, fixture has 5 candidate streams against top_n=2/near_m=2 so the near-miss set is non-empty and printed with delta-to-last-funded; also test_priority_cli_json_shape proves the same shape in --json"
    gate: "make verify"
  - claim: no-restaufwand-fallback-visibly-flagged-never-silent
    state: SHIPPED
    commit: zero-employee@82fd240
    check: "uv run pytest tests/test_nutzwertanalyse.py::test_no_restaufwand_at_all_still_ranks_flagged_estimate_local_median -v -> PASSED; a stream with zero restaufwand declarations and zero ledger claims still appears in out['ranked'] with restaufwand_estimate_kind == 'ESTIMATE-LOCAL-MEDIAN', never dropped and never silently priced as the priced stream's kind"
    gate: "make verify"
  - claim: make-verify-green-and-readme-documents-the-verb-and-weights
    state: SHIPPED
    commit: zero-employee@ce59d9a
    check: "make verify -> '675 passed, 1 skipped' GREEN at ce59d9a (and again at a2aa46c, the final commit this rev). README.md 'Stream Priority (Nutzwertanalyse)' section states the four-criterion table with weights and the sentence 'A first cut, explicitly flagged for revision (RULING-279 s5)' verbatim — grep -n 'first cut, explicitly flagged for revision' README.md -> 1 hit"
    gate: "make verify"
  - claim: restaufwand-function-n-collision-crash-found-and-fixed
    state: SHIPPED
    commit: zero-employee@82fd240
    check: "uv run pytest tests/test_restaufwand.py::test_an_n_collision_with_mixed_restaufwand_types_does_not_crash -v -> PASSED. Reproduced pre-fix on UNMODIFIED code via git stash: `zeo --restaufwand <real org corpus>` raised TypeError('<' not supported between instances of NoneType and int) on ducktyper/editorial-recon (verified live n:1 collision between two files, one restaufwand: 0, one none). Post-fix: `uv run python -m zero_employee.cli --restaufwand /Users/rodbot/code/zeroemployeeorg/org` exits 0."
    gate: "make verify"
---

# PRIORITY-NWA-SOW-2 — credential fix + Nutzwertanalyse scorer, all six done_when items shipped

## s0 — what this rev closes, and the honest state of "done"

`PRIORITY-NWA-SOW-1`'s six `done_when` items are **all SHIPPED this rev** (see
ledger, each bound to a commit and a runnable check). `status: PROGRESS` rather
than a resting state because the charter's own distance-to-close was never
just "ship six items" — RULING-279's `conformance:` line says a *real* Master
ruling-round must eventually cite the ranking as its stated reason for a pick,
and that has obviously not happened yet inside this single build session. This
rev ships the mechanism honestly, not a lived validation of it. See
`done_when` above for the two concrete things that would move this to
`CLOSEOUT`.

**Channel audit:** all decisions and findings this session are filed in this
SOW (frontmatter ledger + this prose), none left in chat. No ruling-request was
opened this session — the one fork I hit (the exact Restaufwand-to-tokens
conversion shape) had enough real machinery already in the corpus
(`kosten()`'s per-claim average) to resolve as an implementation judgment
within the charter's own stated intent (s2: "run through `--kosten`'s existing
token-conversion path"), not a genuine ambiguity needing Master's ruling.

## s1 — sequencing, as actually run

Per the charter's own restaufwand note and this session's spawn instructions:
count_tokens fix first (commit `b0d0d51`), then the scorer (commit `82fd240`,
which also fixed a real pre-existing bug found while building — see s3), then
docs (`ce59d9a`), then a small cleanup (`a2aa46c`). `make verify` was run and
confirmed green after every commit, not just at the end — baseline confirmed
at boot (656 passed, 1 skipped = 657, matching the charter's stated number)
before any change.

## s2 — the credential fix (RULING-279 s4, PRIORITY-NWA-SOW-1 s1)

`cost.py:207-217`'s `anthropic_count_tokens` now raises a message naming BOTH
remediation paths (set `ANTHROPIC_API_KEY`, or install+auth the `ant` CLI) and
the exact env var it checked, instead of a bare "not set" string. Added
`--api-key-env <VARNAME>` (default `ANTHROPIC_API_KEY`), threaded through
`anthropic_count_tokens` → `calibrate_ratio` → `make_estimator` → both CLI call
sites (`--kosten`, `--repo-cost`). Deliberately did NOT shell out to `ant auth
print-credentials` or attempt any other credential-chain resolution — per
RULING-279 s5's explicit exclusion, confirmed by re-reading s5 before writing
a line of this fix.

Regression tests reproduce the EXACT measured failure mode from RULING-279 s4
(unset `ANTHROPIC_API_KEY`, no `ant` on PATH) and assert the message names
both remediations, plus a second test proving `--api-key-env` actually works
end-to-end against a custom variable name.

## s3 — the scorer: `nutzwertanalyse()` + `zeo --priority`

Built in `core.py` right after `restaufwand()` (adjacent in the file, mirrors
the doctrine that new corpus-wide functions sit beside their nearest kin).
Reuses, per s2's own instruction, checked against the bytes before writing
anything new:

- **Dringlichkeit** — `awaiting_ruling()`'s own `updated:` field on unanswered/
  unresolved rows. Verified this is literally the same data `--triage`'s NEEDS
  MASTER bucket already reads (`cli.py` `_triage`, `openq = [r for r in aw if
  not r.get("answered") and not r.get("resolved")]`) before building
  `_nwa_age_days` as a thin wrapper, not a new age computation.
- **Restaufwand** — `restaufwand()`'s declared `remaining` (the stream's own
  small integer, RULING-202 s3's own unit — confirmed by grepping the real
  corpus: values like 0-8, NOT tokens) converted to tokens via `kosten()`'s
  `per_claim` (tokens-per-SHIPPED-claim) for that stream. This is the one
  place the charter's wording ("run through `--kosten`'s existing
  token-conversion path") needed an implementation decision: `--kosten`
  itself has no "convert restaufwand units to tokens" function — it has
  `per_claim`, a real per-stream token-per-claim average, which is the
  closest existing token-conversion path in the corpus. Used that,
  documented the reasoning inline in the function's own docstring so a
  future reader doesn't have to re-derive it, and did NOT open a
  ruling-request for this — it is a defensible reading of the charter's own
  words, not a genuine fork the charter left open (RULING-279 s5's actual
  open list is the weights, the verb name, and the no-restaufwand-at-all
  case — none of which is this).
- **Impact / Risiko** — genuinely new: `_nwa_citation_graph()`, a corpus-wide
  scan that EXTENDS the existing `_split_requesters`/`_STREAM_N_RE` parsing
  (`check_requested_by`'s own machinery) rather than inventing a second
  citation grammar, per the charter's explicit s4 instruction to check
  `--ruling-index`/`--inbox`/`answered_by` first. None of those three compute
  "which streams cite this one" as a reusable corpus-wide map (confirmed by
  reading each) — `answered_by` matches ONE ruling's `requested_by` against
  ONE stream's filename, not the corpus-wide graph the ranking needs — so
  this is legitimately new bookkeeping logic, but built on the existing
  regex/split primitives rather than a rewrite.

`zeo --priority [path] [--top N] [--near-miss M] [--json]` wired as a
SEPARATE verb from `--triage` (RULING-279 s5 leans this way; confirmed by
NOT touching `_triage`'s own sort order anywhere in this diff). Output prints
weights, the funded top-N, and the OPPORTUNITÄTSKOSTEN near-miss set with each
row's Nutzwert delta to the last funded stream — RULING-279 s3's explicit
requirement, proven by a fixture with 5 candidates against `top_n=2,
near_m=2` so the near-miss set is provably non-empty (test in
`test_priority_cli.py`).

## s4 — a real bug found while building, fixed in the same commit

Smoke-testing `zeo --priority` against the REAL org corpus (not just fixtures
— doctrine's own "live bytes beat docs" applied to my own new code) crashed
immediately: `restaufwand()`'s `revs.sort()` raised `TypeError: '<' not
supported between instances of 'NoneType' and 'int'`. Falsified against
UNMODIFIED code via `git stash` before touching anything, to rule out a bug I
introduced — confirmed `zeo --restaufwand <real corpus>` crashes identically
on `b0d0d51` (pre-scorer), so this is a genuine pre-existing defect, not
something my new code caused.

Root cause: `revs` is a list of `(n, rest, done_when, sid, status)` tuples.
Three real streams in the org corpus (`ducktyper/editorial-recon`,
`quackverse/lint-mypy-backlog`, `zero-employee/ds-6`) carry a genuine `n:`
collision — two files independently declaring the same `n`. When one collider
declares `restaufwand:` (an int) and the other doesn't (`None`), the old
`revs.sort()` compared the WHOLE tuple, tied on `n`, fell through to comparing
`rest`, and `None < int` is not comparable in Python 3.

Fixed to `revs.sort(key=lambda x: x[0])` — sort by `n` alone, never falling
through to `rest`/`done_when`/`status`. This is squarely in this stream's
circle of control: it sits directly on `nutzwertanalyse`'s own dependency
path (`R = restaufwand(root)`), so the scorer literally cannot run against the
real corpus without this fix — not an unrelated wart noticed in passing.
Regression test reproduces the exact collision shape (two same-`n` files, one
with `restaufwand: 0`, one without) in `test_restaufwand.py`.

This mirrors the `open-questions-schema` precedent's own Phase 2 shape
("fixture-chain proof, plus a real bug found and fixed") closely enough that
it is named here explicitly as the same pattern, not a coincidence.

## s5 — what was deliberately NOT built (PRIORITY-NWA-SOW-1 s3 / RULING-279 s5)

- No currency anywhere in `--priority`'s own output — enforced by a literal
  test (`test_priority_never_prints_currency`, greps the function's own
  source for `usd`/`$`).
- No full `ant`-CLI-equivalent credential chain — `--api-key-env` is the
  narrow escape hatch only.
- `--triage`'s own sort order is byte-for-byte untouched — confirmed by
  `git diff` touching zero lines inside `_triage`.
- The exact weights (0.30/0.30/0.25/0.15) are shipped AS RULED, not
  recalibrated — RULING-279 s5 flags them for a future Sparring-cosigned
  revision after real ranking rounds exist to check against, not this
  session's job.
- The verb name: the charter left `--priority` as "implementer's call, state
  it in the next rev" — stated here: `--priority`. Chosen because it reads
  naturally beside `--triage` and matches the doctrine's own framing in
  RULING-279 s5 ("leaning separate verb").

## s6 — resume pointer

Everything in `done_when` above (the SOW-1 items) is shipped and gated. If a
successor picks this up: the two real remaining threads are (a) getting this
ranking in front of a live Master ruling-round to see if `conformance:`'s
citation requirement is actually exercised, and (b) an adversarial pass on
`_nwa_citation_graph`'s cross-project and `#n#qid`-form edge cases, which
this session's fixtures did not cover (all single-project, `<stream>#<n>`
form only). Neither blocks calling this SHIPPED at the code level — `make
verify` is green and every ledger claim has a real, re-runnable check — but
neither is CLOSEOUT-worthy either, hence `status: PROGRESS` rather than a
resting state.

Work landed on branch `worktree-agent-aa3b91091b1e1ce4d` in the
`zero-employee` worktree at `/Users/rodbot/code/zeroemployeeorg/zero-employee/.claude/worktrees/agent-aa3b91091b1e1ce4d`,
four commits ahead of `main`@`716db95`:
`b0d0d51` → `82fd240` → `ce59d9a` → `a2aa46c`. Not merged to `zero-employee`
main by this stream, per instruction — Master re-verifies and lands via the
merge ritual.
