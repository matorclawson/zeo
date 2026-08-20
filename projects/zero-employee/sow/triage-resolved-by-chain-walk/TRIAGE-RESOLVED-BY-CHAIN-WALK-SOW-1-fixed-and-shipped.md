---
sow: triage-resolved-by-chain-walk
project: zero-employee
rev: a
n: 1
schema_rev: 17
seat: STREAM
created: 2026-08-20
updated: 2026-08-20
requested_by: "peer cross-session defect report (ducktyper seat, relayed live by
  GOVERNANCE/org Master, 2026-08-20), independently reproduced and root-caused
  by Master before charter; RULING-331 (guide-sweep#9's own investigation,
  'A separate finding' section) is the origin of this defect's discovery;
  RULING-320 (resolved-by-missing-citation checks the named file, not the
  chain) is a distinct, adjacent defect in a different function, cited here
  only to distinguish, not as authorizing this fix"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_sow_repo: 8383caf181605b822903b5ab02fb51dbfcaa95a4
last_head_work_repo: eee444ce9b17309214d49b8c2f96be2c4b4afee5
resolved_by: "commit: zero-employee@eee444ce9b17309214d49b8c2f96be2c4b4afee5"
restaufwand: 0
done_when: "N/A -- terminal state, this filing IS the done record. make verify
  green, 877 tests passing (2 new), real corpus zeo --triage . in
  zeroemployeeorg/org confirmed gsd-adoption SOW-1 no longer appears in NEEDS
  MASTER open questions, guide-sweep SOW-9 confirmed unaffected before/after."
ledger:
  - claim: "awaiting_ruling()-chain-walks-forward-for-a-siblings-valid-resolved_by"
    state: SHIPPED
    commit: zero-employee@eee444ce9b17309214d49b8c2f96be2c4b4afee5
    check: "uv run pytest -q -> 877 passed (875 baseline + 2 new:
      test_a_later_revs_valid_resolved_by_closes_an_earlier_rev_in_the_same_chain,
      test_a_later_revs_UNVERIFIABLE_resolved_by_does_NOT_close_an_earlier_rev);
      make verify -> GREEN (format-check, lint, test all clean)"
genre: sow
---

# TRIAGE-RESOLVED-BY-CHAIN-WALK SOW-1 — fixed and shipped

## 0 — provenance, verified before work started

A peer Master session (ducktyper seat) filed a cross-session defect report against
`zeo --triage` (v0.4.2, this org's own governance tool). Before building anything, this
session (GOVERNANCE/org Master, relaying to this stream) independently reproduced the
defect live and root-caused it by reading source, not by trusting the report:

- Confirmed the installed package (`~/.local/share/uv/tools/zero-employee/.../core.py`)
  is byte-identical to `zero-employee@c9d529d` (the tagged HEAD at session start) via
  `diff`, before trusting it as representative of `main`.
- Reproduced live: `zeo --triage .` in `zeroemployeeorg/org` listed
  `gsd-adoption SOW-1` and `covers-palette SOW-5`/`SOW-6` under NEEDS MASTER, asked
  2026-08-19/20, still open.
- Verified on disk, not from the report's prose: `gsd-adoption`'s chain tip is
  `GSD-ADOPTION-SOW-3-zeo-directory-built-and-proven.md` (`sow: gsd-adoption`, `n: 3`,
  `status: SHIPPED`, `requested_by` citing `RULING-321-zeo-directory-adapt-not-adopt.md`)
  while `GSD-ADOPTION-SOW-1-gsd-recon-and-zeo-proposal.md` (`n: 1`,
  `status: RULING-REQUESTED`, no `resolved_by`) is the row still shown as open.
  Same shape confirmed for `covers-palette` SOW-5 (`n:5`)/SOW-6 (`n:6`, both
  `resolved_by: null`) against chain tip SOW-8 (`n:8`, `SHIPPED`,
  `resolved_by: "ruling: SPARRING-RULING-COVERS-PALETTE-F3-PRIME-2026-08-20"` — that
  ruling file genuinely exists on disk at
  `projects/ducktyper/ruling/SPARRING-RULING-COVERS-PALETTE-F3-PRIME-2026-08-20.md`).
- **RULING-331** (`ruling/RULING-331-...md`, "A separate finding" section) is the actual
  origin of this defect's discovery — Master, reading guide-sweep#9's chain to rule on
  it, independently found five *other* NEEDS MASTER rows stale for the same reason and
  named it plainly without fixing it ("not this ruling's scope"). This SOW is that fix.
- **RULING-320** (`ruling/RULING-320-resolved-by-missing-citation-checks-the-wrong-file.md`)
  was read in full before writing this fix. It is adjacent (same general shape: "a valid
  resolver exists somewhere in the corpus but the file being checked doesn't know to look
  there") but is a **different function and a different defect** —
  `check_ruling_receipts`/`_resolved_by_cites` (a ruling's `requested_by:` citing a SOW,
  in commit-check mode), already fixed by `zeo-release-SOW-5`
  (`zero-employee@a0080ac`+). This SOW's defect is `awaiting_ruling()` in triage/board
  mode, same-`sow:`-chain, later-rev-carries-the-real-`resolved_by`. The two are not
  confused with each other anywhere in this filing.

## 1 — root cause, precisely

`awaiting_ruling()` (`core.py`, pre-fix ~line 5216) builds each RULING-REQUESTED row's
`resolved` field by calling `check_resolved_by(fm, root)` on **that single file's own
frontmatter only**. It builds a `high[sid]` dict tracking the max `n:` per chain but
never used it for anything — vestigial. It never looked at sibling revs of the same
chain (`sid = fm.get("sow")`).

The function's own comments explain why it deliberately does **not** collapse on
`n < high[sid]` (a later SOW existing at all) — that was tried before and caused real
open questions to go missing (DS5-SCRATCH-148/150, cited by name in the comments; also
`needs_successor()`'s own doctring, which independently documents the same regression
and correctly reserves that collapse for its own different question, "has the stream
moved on"). **That non-collapse is correct and was left untouched.** The gap fixed here
is narrower: when a LATER rev of the SAME chain carries its own **valid** `resolved_by:`
(checked via the same `check_resolved_by()` fail-closed gate — `ok=True` required, not
mere presence), that valid resolution now ALSO closes an EARLIER rev in the same chain
still sitting at `RULING-REQUESTED` with no `resolved_by:` of its own.

## 2 — the fix

`src/zero_employee/core.py`, `awaiting_ruling()`: a first pass over all files now also
builds `sibling_resolvers[sid]` — every `(n, (rkind, rtarget))` pair from any file in
that chain whose own `resolved_by:` passed `check_resolved_by` with `ok=True`. The
per-row loop then, only when the row's own `resolved` is `None`, checks for a sibling
with a strictly higher `n:` and adopts its resolver tuple. `needs_successor()` was not
touched — its own separate `n < high[sid]` collapse answers a different question and was
explicitly left exactly as-is per the charter.

Commit: `zero-employee@eee444ce9b17309214d49b8c2f96be2c4b4afee5`.

## 3 — regression tests

Two new tests in `tests/test_board.py`, placed beside the existing
`test_a_later_sow_does_NOT_close_a_ruling_request` /
`test_revisions_of_one_sow_collapse_to_latest` guardrails they must not break:

1. `test_a_later_revs_valid_resolved_by_closes_an_earlier_rev_in_the_same_chain` — a
   synthetic gsd-adoption-shaped two-rev chain (rev 1 RULING-REQUESTED, rev 3 SHIPPED
   with `resolved_by: "ruling: RULING-321"` pointing at a fixture ruling file that
   actually exists on disk in `tmp_path`) asserts rev 1 now resolves.
2. `test_a_later_revs_UNVERIFIABLE_resolved_by_does_NOT_close_an_earlier_rev` — the same
   shape but the fixture has no `ruling/` dir at all, so `RULING-999` cannot resolve;
   asserts rev 1 stays open. Fail-closed, matching `check_resolved_by`'s own standing
   discipline for same-file checks.

Both pre-existing guardrail tests (`test_a_later_sow_does_NOT_close_a_ruling_request`,
`test_revisions_of_one_sow_collapse_to_latest`) still pass unmodified — confirmed by
running the full suite, not assumed from reading the diff.

## 4 — verification against the real corpus

Ran `uv run zeo --triage /Users/rodbot/code/zeroemployeeorg/org` before and after the
fix (dev tree, not the installed package, to test the actual change):

- **Before**: `gsd-adoption SOW-1`, `comic-slides-bubbles SOW-10`, `covers SOW-30`,
  `covers-palette SOW-5`, `covers-palette SOW-6` all listed OPEN under NEEDS MASTER.
- **After**: `gsd-adoption SOW-1`, `comic-slides-bubbles SOW-10`, and `covers SOW-30` no
  longer appear (three, not just the two named in the charter — same mechanism, same
  fix, confirmed by direct inspection of `awaiting_ruling()`'s output for each stream).
- `guide-sweep SOW-9` confirmed **unaffected**, checked directly via
  `awaiting_ruling()`'s own output: `{'answered': None, 'resolved': None}` both before
  and after. It has no rev after SOW-9 in its own chain (`n=9` is the tip) — RULING-331
  answers it purely through the citation mechanism (`answered_by`/`rulings_index`,
  untouched by this fix), and that citation is prose ("guide-sweep#9's own
  ruling-request (SS D): ...") rather than an exact filename match, so `answered_by`'s
  strict exact-match discipline correctly does not fire either, pre- or post-fix. This
  distinguishing case was checked directly against the guide-sweep directory on disk
  before assuming either outcome, per the charter's own instruction.
- **`covers-palette SOW-5`/`SOW-6` remain open post-fix — a separate, uncharacterized
  defect, not this one, found and reported rather than silently patched.** Their chain
  tip, SOW-8, carries `resolved_by: "ruling: SPARRING-RULING-COVERS-PALETTE-F3-PRIME-2026-08-20"`.
  `check_resolved_by`'s `ruling` kind requires a leading digit
  (`^(?:RULING-)?(\d+)\s*(.*)$`) and returns `ok=False, detail="resolved_by ruling
  target has no leading number"` for this target — even though the file genuinely
  exists on disk (confirmed: `projects/ducktyper/ruling/SPARRING-RULING-COVERS-PALETTE-F3-PRIME-2026-08-20.md`).
  `SPARRING-RULING-*` is an established, multiply-used naming convention in this corpus
  (at least 6 instances found under `projects/ducktyper/ruling/` and `ruling/`) that
  `check_resolved_by`'s `ruling` kind has never been able to verify — a pre-existing
  regex gap, unrelated to the chain-walk this SOW was chartered to fix, and out of this
  SOW's scope. Not fixed here; named plainly for Master/a future charter, per this
  corpus's "an instrument names the state it read" discipline (RULING-220), same
  discipline RULING-331 itself modeled when it found and named this exact family of gap
  without absorbing it into its own narrower ruling.

## 5 — landed

`make verify` GREEN (format-check, lint, test all clean). 877 tests passing (875
baseline + 2 new). Landed directly on `zero-employee` main at
`eee444ce9b17309214d49b8c2f96be2c4b4afee5`, per Master's own instruction (same bar as
tonight's RULING-326/328/329 fixes — a real, reproduced, scoped defect fix, not a design
fork). **Not tagged, no PyPI release triggered** — v0.4.2 is already tagged and sitting
on the `pypi` environment's required-reviewer gate; Master will decide whether/when this
rides along in a future release batch.

## 6 — reception

Reporting back to Master (GOVERNANCE/org seat) directly, per charter. No further action
owed from this stream. The `SPARRING-RULING-*` `check_resolved_by` gap (s4 above) is
surfaced for Master's own triage, not chartered or built here.
