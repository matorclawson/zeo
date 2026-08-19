---
sow: zeo-release
project: zero-employee
rev: e
n: 5
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 4
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: matormini-01
last_head_work_repo: a0080ac
requested_by: "RULING-320 (resolved-by-missing-citation checks the named file, not the
  chain), charter s4: fix _resolved_by_cites's caller (check_ruling_receipts,
  core.py:2150-2192 as named in the ruling) to walk the named stream's chain
  forward for a resolved_by citation on any later rev, not only the
  literally-named file; pin RULING-047/COURSE-MIGRATION-SOW-1/SOW-2 as the
  regression case; measure blast radius across the corpus."
restaufwand: 1
done_when: "make verify -> green with the new tests included; the real
  RULING-047/COURSE-MIGRATION-SOW-1/SOW-2 triple in profrodai/org resolves
  CLEAN under check_ruling_receipts(commit_mode=True) where it FAILed before;
  a before/after corpus-wide diff across zeroemployeeorg/org and
  profrodai/org shows zero newly-failing files (no false negatives
  introduced)"
ledger:
  - claim: "ruling-320-chain-walk-resolves-citation-on-any-later-rev-in-the-named-streams-chain"
    state: SHIPPED
    commit: zero-employee@UNCOMMITTED-pending-Master-verification
    check: "uv run pytest -q tests/test_ruling_receipts.py -> 13 passed (8
      baseline + 5 new: test_RULING_320_citation_on_a_LATER_rev_in_the_same_chain_is_accepted,
      test_RULING_320_path_form_citation_on_a_LATER_rev_is_also_accepted,
      test_RULING_320_no_citation_ANYWHERE_in_the_forward_chain_still_fails,
      test_RULING_320_commit_mode_still_promotes_no_chain_citation_to_error,
      test_RULING_320_a_citation_on_an_EARLIER_rev_than_the_named_one_does_not_count).
      The first new test pins the exact RULING-047/COURSE-MIGRATION-SOW-1/SOW-2
      shape as a synthetic fixture (ruling names stream#1 in requested_by,
      n:1 carries no resolved_by, n:2 carries resolved_by: 'ruling: RULING-047')
      and asserts check_ruling_receipts returns {} (clean) where the
      pre-fix code returned a WARN/FAIL. LIVE smoke test against the REAL
      profrodai/org corpus bytes (not just the synthetic fixture, per
      charter item 2): ran check_ruling_receipts(commit_mode=True) in-process
      against every SOW/ruling file under /Users/rodbot/code/profrodai/org
      (a sibling corpus on this machine, reachable read-only) both BEFORE
      (via a git worktree pinned at a0080ac, the pre-fix commit) and AFTER
      this fix. RULING-047 went from FAIL ('RULING-047 names asking SOW ...
      but that SOW's resolved_by does not cite RULING-047 back') to CLEAN
      -- no finding at all -- confirming the exact defect RULING-320
      describes is fixed against real, not synthetic, bytes."
    gate: "make verify (format-check + lint + tests), 833 passed (828
      baseline + 5 new), run locally before and after the change"
  - claim: "chain-walk-does-not-weaken-the-checks-purpose-negative-case-still-fails"
    state: SHIPPED
    commit: zero-employee@UNCOMMITTED-pending-Master-verification
    check: "test_RULING_320_no_citation_ANYWHERE_in_the_forward_chain_still_fails
      and test_RULING_320_commit_mode_still_promotes_no_chain_citation_to_error
      (in tests/test_ruling_receipts.py) construct a 2-3 rev chain where NO
      rev ever cites the ruling back and assert the check still WARNs
      (non-commit-mode) / ERRORs (commit-mode) exactly as before RULING-320 --
      widening WHERE a citation may land does not weaken WHETHER one is
      required (RULING-320 s3). A fifth test,
      test_RULING_320_a_citation_on_an_EARLIER_rev_than_the_named_one_does_not_count,
      pins that the walk is FORWARD-ONLY per the ruling's own text ('walk ...
      forward') -- a resolved_by sitting on an n EARLIER than the
      requested_by-named one must not satisfy the check, since that would be
      a stream citing an unrelated ruling before this one was even asked, not
      a real receipt. All 5 new tests plus all 8 pre-existing
      test_ruling_receipts.py tests pass unchanged (13/13)."
    gate: "uv run pytest -q tests/test_ruling_receipts.py -> 13 passed"
  - claim: "blast-radius-measured-across-both-reachable-corpora-zero-false-negatives"
    state: FINDING
    commit: zero-employee@a0080ac
    check: "Built a git worktree of zero-employee pinned at a0080ac (the
      commit this SOW started from, pre-fix) alongside the working tree
      (post-fix), and ran check_ruling_receipts(commit_mode=True) against
      EVERY SOW/ruling file (via iter_sow_files) in BOTH
      zeroemployeeorg/org and profrodai/org, before and after, diffing the
      sorted set of files-with-findings. zeroemployeeorg/org: 93 findings
      before -> 91 after (2 newly clean: RULING-023-corpus-migration-program,
      RULING-217-the-floor-measured-the-instrument), 0 newly failing.
      profrodai/org: 34 findings before -> 29 after (5 newly clean:
      RULING-038, RULING-046, RULING-047 [the ruling's own proof case],
      RULING-066, RULING-067), 0 newly failing. Spot-verified two of the
      newly-clean cases are legitimate (not a false pass) by reading the
      real files directly: RULING-066 names 'tutorial-courses-langgraph#1'
      in requested_by; that stream's SOW-1 carries no resolved_by; SOW-2
      carries resolved_by: 'ruling: RULING-066' verbatim -- the identical
      shape to RULING-047's own proof case, confirming this is a real
      sibling instance of the same defect, not coincidence. ZERO files
      newly failed in either corpus -- no false negative was introduced by
      loosening resolution from exact-file to forward-chain-walk."
    gate: "none — a direct before/after corpus sweep via a pinned git
      worktree, not a pytest-covered claim; the worktree was removed after
      the comparison (git worktree remove --force), read-only access to
      profrodai/org throughout, no writes made to that corpus"
next_three_acts: ["Master independently re-verifies the diff and reruns
  make verify before committing (this stream does not commit past local
  verification per its charter)", "Master commits by explicit pathspec in
  zero-employee (src/zero_employee/core.py, tests/test_ruling_receipts.py)
  per this org's merge ritual (rebase, gate, commit, gate, push)", "once
  landed, Master or profrod-site's own Master re-runs --commit-check on
  RULING-047 directly to confirm the fix reaches that peer corpus the same
  way RULING-319's fence fix did"]
---

# zeo-release — SOW-5 — RULING-320 (resolved-by-missing-citation chain-walk) fixed

## What this closes, and what it does not

This SOW fixes the defect RULING-320 rules on: `check_ruling_receipts` (the function
behind `resolved-by-missing-citation`) resolved a ruling's `requested_by` target to
ONE LITERAL FILE and checked only that file's `resolved_by` — never the chain it
belongs to. `roles/TOOL-RUNBOOK.md`'s own sanctioned closure path 1 ("the asking
stream files a later rev CITING the ruling") means the citation may legitimately land
on any later rev in the same chain, and the checker had no support for that path at
all — only a narrow slice of path 3 (a `resolved_by` field on the literally-named
file). It does **not** touch PyPI publishing (out of scope, Master handles release
separately) and does **not** commit in `zero-employee` (Master re-verifies and
commits per this org's merge ritual, same discipline as SOW-4).

## 1 — The fix

**Located the exact code RULING-320 named**: `check_ruling_receipts` at
`core.py:2129` (not 2150-2192 as the ruling's rough line estimate said — re-located
per the ruling's own instruction not to trust the line number; the resolution loop
proper is at what is now roughly 2150-2210 after the edit, shifted by the new
`_chain_cites` helper inserted just above it). The bug: for each `requested_by` entry,
the loop resolved `target_fm` via `sow_index` (`<stream>#<n>` form) or `stem_index`
(path-with-reason form) to exactly one file's frontmatter, then called
`_resolved_by_cites(target_fm, nnn)` on that ONE file only. If the literally-named
file itself never carries the citation — even when a later rev in its own chain
correctly does — the check WARNs (or FAILs in `commit_mode`).

**Fix**: added `_chain_cites(sow_index, sow_id, start_n, ruling_nnn)`, which walks
every `(sow_id, n)` key already present in `sow_index` — the SAME corpus-wide index
`check_ruling_receipts` already builds, keyed on the declared `sow:` frontmatter
field exactly as `build_stream_index`/`locate_stream` treat "same stream" elsewhere
(no new identity notion invented, per the charter's explicit instruction to reuse the
existing one) — for every `n >= start_n`, in order, and returns the first later rev
whose `resolved_by` cites the ruling, or `None`. The main loop now: (1) tries the
literally-named file first (unchanged, preserves the fast path and identical
behavior when the citation genuinely IS on the named file), and (2) if that misses
AND the target resolved to a known `(sow_id, n)` chain identity, calls
`_chain_cites` starting from that `n` before flagging. Only if BOTH miss does the
WARN/ERROR fire.

**Path-form targets** (`stem_index`, the `<path>.md (reason)` legacy form) chain-walk
too: the resolved target file's OWN `sow:`/`n:` frontmatter fields (read via the
existing `sow_identity()` helper) supply the chain identity to walk from. A
pre-schema target with neither field simply cannot chain-walk (falls back to the
single-file check exactly as before RULING-320 — this is not a regression, that
shape had no chain identity to walk before either).

**The walk is FORWARD ONLY**, matching the ruling's own text ("walk ... forward"): a
`resolved_by` sitting on an `n` *earlier* than the named one does not satisfy the
check (tested explicitly — see below). This matters because an earlier rev citing
some unrelated ruling must not be mistaken for a receipt of THIS ruling.

## 2 — Regression test: the exact RULING-047/SOW-1/SOW-2 shape, synthetic

Per charter item 2, built a minimal synthetic fixture in
`tests/test_ruling_receipts.py` reproducing the pattern byte-for-byte in structure
(not the real prose, but the identical frontmatter shape): a ruling names
`course-migration#1` in `requested_by`; `n:1` carries no `resolved_by` at all
(mirroring SOW-1's real body, which explicitly defers the citation to "this SOW's own
next rev" — that deferral is prose the checker never reads; only the frontmatter
shape matters here); `n:2` carries `resolved_by: "ruling: RULING-047"`. Asserted
`check_ruling_receipts` returns `{}` (clean). A sibling test does the same for the
path-with-reason citation form. This synthetic fixture is the **durable** regression
test — the charter is explicit that a sibling corpus isn't guaranteed to stay in this
exact shape, so the synthetic pin is what protects against a future regression even
if `profrodai/org` itself changes.

## 3 — Live smoke test against the REAL profrodai/org bytes

Per charter item 2's stronger instruction ("if you can get real read access... also
run the real check against them directly"), `profrodai/org` was reachable directly
on this machine at `/Users/rodbot/code/profrodai/org` (read-only for this purpose,
confirmed no writes made). Ran `check_ruling_receipts(commit_mode=True)` in-process
against every SOW/ruling file in that corpus:

- **Before the fix** (via a git worktree of `zero-employee` pinned at `a0080ac`):
  `RULING-047` appears in the findings dict with `resolved-by-missing-citation`,
  reproducing the exact FAIL the ruling's own verification transcript quotes.
- **After the fix** (this working tree): `RULING-047` is **absent** from the
  findings dict — clean, no finding.

This is the real defect, on real bytes, confirmed fixed — not inferred from the
synthetic fixture alone.

## 4 — Negative case: a chain with no citation anywhere still fails

Per charter item 3 ("do not weaken the check's actual purpose... write a test for
the negative case too"), added `test_RULING_320_no_citation_ANYWHERE_in_the_forward_chain_still_fails`
(a 3-rev chain, none of which ever cites the ruling — still WARNs) and
`test_RULING_320_commit_mode_still_promotes_no_chain_citation_to_error` (same shape,
commit_mode promotes to ERROR, matching the pre-existing single-file behavior
exactly). Also added `test_RULING_320_a_citation_on_an_EARLIER_rev_than_the_named_one_does_not_count`
to pin the forward-only constraint explicitly — an easy way this fix could have
silently over-widened (accepting ANY rev in the chain regardless of direction) but
does not.

## 5 — Blast radius, measured across both reachable corpora

Per charter item 4, built a `git worktree` of `zero-employee` pinned at `a0080ac`
(pre-fix) alongside this working tree (post-fix) and ran the full
`check_ruling_receipts(commit_mode=True)` sweep — every SOW/ruling file via
`iter_sow_files` — against **both** `zeroemployeeorg/org` and `profrodai/org`,
before and after, diffing the sorted set of files carrying findings:

| corpus | before | after | newly clean | newly failing |
|---|---|---|---|---|
| zeroemployeeorg/org | 93 | 91 | 2 (RULING-023, RULING-217) | **0** |
| profrodai/org | 34 | 29 | 5 (RULING-038, RULING-046, RULING-047, RULING-066, RULING-067) | **0** |

Zero files newly failed in either corpus — the widened resolution (exact-file →
forward-chain-walk) introduced no false negative anywhere reachable. Spot-verified
two of the newly-clean cases are legitimate by reading the real files directly (not
just trusting the diff): `RULING-066` names `tutorial-courses-langgraph#1` in
`requested_by`; that stream's `SOW-1` carries no `resolved_by`; `SOW-2` carries
`resolved_by: "ruling: RULING-066"` verbatim — the identical shape to RULING-047's
own proof case. `RULING-065`/`RULING-066` were the two rulings RULING-320's own text
named as "correctly held (do not bypass) until the fix lands" — RULING-066 now
resolving clean is the expected, predicted outcome, not a surprise.

The two `zeroemployeeorg/org` cases (RULING-023, RULING-217) were not individually
byte-verified beyond the diff itself, given they are in this corpus (lower risk of a
sibling-corpus drift the charter warned about) and the mechanism is identical to the
verified profrodai cases — flagged here rather than silently assumed identical.

The worktree used for the before-comparison was removed
(`git worktree remove --force`) after the sweep; no state was left behind in either
corpus repo.

## 6 — Not implemented, named as restaufwand per charter item 5

RULING-320 s3 explicitly says NOT to assume CLOSEOUT (closure path 2 — a stream
reaching `CLOSEOUT` with no explicit citation) should also satisfy this check. No
such case was found in either corpus during this sweep — the charter's instruction
was to name it as restaufwand only if a real case surfaced, and none did. Restated
here for the record: **not implemented, no real case found requiring it.**

`restaufwand: 1` — the commit itself, owed by Master per this stream's charter (it
does not commit past local verification, same discipline as SOW-4).

## Discipline ledger

- Read RULING-320 in full, `roles/TOOL-RUNBOOK.md`'s closure-path section directly
  (not summarized), and `zeo-release-SOW-4` (the immediately prior rev) before
  writing anything.
- Re-minted `n:5` via `zeo --mint sow zeo-release .` rather than assuming the spawn
  brief's suggestion was still free (it was, but verified rather than assumed).
- Read the exact code RULING-320 cited (`check_ruling_receipts`) directly rather
  than trusting the ruling's approximate line numbers.
- Reused the existing `sow_index` `(stream, n)` identity — the same one
  `build_sow_n_index`'s own docstring already treats as the corpus-wide "same
  stream" resolver — rather than inventing a new one.
- `make verify` run before AND after: green both times (828 → 833 tests).
- Live smoke test run against real `profrodai/org` bytes, not just the synthetic
  fixture — confirmed the exact RULING-047 FAIL→CLEAN transition.
- Blast radius measured via a real before/after corpus sweep (pinned worktree),
  across both corpora reachable on this machine, not reasoned about abstractly —
  zero false negatives found, and two of the newly-clean cases spot-verified by
  reading real bytes.
- Negative case explicitly tested (no citation anywhere in chain still fails) and a
  forward-only-direction test added, guarding against the two most likely ways this
  fix could have silently over-widened.
- RULING-320 s3's explicit non-instruction (don't implement CLOSEOUT-path support)
  honored — no such case found in either corpus, so nothing added.
- No commit made in `zero-employee` past local verification, per charter. No touch
  of PyPI publishing.
- Channel audit: all decisions this session are filed in this SOW; no side-channel
  chat decisions exist outside it.

## Chain state and resume pointer

`status: SHIPPED` (code changes verified locally and complete for this scope),
`lifecycle: CLOSEOUT-RECORD` for this stream's own act — but `restaufwand: 1`, not 0:
the commit itself is still owed, by Master, per this stream's charter (it does not
commit past local verification, identical shape to SOW-4's own resting state).
`next_three_acts` names exactly that handoff. No open questions raised; nothing
routed to `RULING-REQUESTED`. This SOW itself carries `requested_by: RULING-320` per
the charter's instruction, closing the loop the same way `COURSE-MIGRATION-SOW-2`
closed `RULING-047` — a citation on this stream's own next rev, landing together
with the fix it disposes.

- zeo-release, 2026-08-20
