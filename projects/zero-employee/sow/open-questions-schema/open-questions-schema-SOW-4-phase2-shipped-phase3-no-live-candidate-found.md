---
sow: open-questions-schema
project: zero-employee
rev: 4
n: 4
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 3
status: RULING-REQUESTED
resolved_by: "ruling: 280"
lifecycle: ESCALATION
execution_model: AGENT
issue_first: true
done_when: "Phase 2 is MET this rev (see ledger). Phase 3 is fenced on Master naming which of the three options in s3 below to take -- once named, the next rev either files the pilot (option A/B) or closes Phase 3 as correctly-not-attempted (option C), citing this ruling."
restaufwand: 1
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee/.claude/worktrees/agent-a2916abe465527751
branch: worktree-agent-a2916abe465527751
last_host: rodbot
last_head_sow_repo: e272dc0
last_head_work_repo: 6121856
next_three_acts: ["Wait on Master's ruling naming which Phase 3 option (s3) to take -- this is a fenced direction, not a halt, per BOOT-SUBAGENT.md s5", "If A or B is named: build the chosen fixture/pilot exactly as scoped in s3, gate-green, its own SOW rev", "If C is named: file the Phase 3 closeout citing the ruling, restaufwand: 0, chain done"]
carry_forward:
  - "Phase 3 fork named in s3: no currently-live chain-tail SOW in the corpus carries more than one distinct, ruling-resolvable open question right now. Escalated rather than force-fit a candidate or invent a need."
ledger:
  - claim: "phase2-fixture-chain-proof-against-real-sow25-34-259-shape"
    state: SHIPPED
    commit: "zero-employee@6121856"
    check: ".venv/bin/python -m pytest tests/test_open_questions_sow25_chain_fixture.py -q -> 3 passed. Proves the two-stage timeline the charter names: stage 1 (only the first ruling landed, 2 of 3 questions resolved) -> cli.main(['--inbox', 'archive-arch', root]) prints 'PARTIAL (2/3)'; stage 2 (a second, later ruling -- genre: ruling, not a SOW, matching the real RULING-259's own shape -- resolves the third) -> prints 'RESOLVED (3/3)'. A third test proves a bare whole-file <stream>#<n> citation is never mistaken by check_resolves for resolving a specific still-open question (RULING-268 s1's backward-compat carve-out stays check_ruling_receipts'/check_resolved_by's grain). Fixture built read-only against org/projects/zero-employee/sow/archive-arch/ARCHIVE-ARCH-SOW-25-*.md, org/ruling/RULING-210-genre-visibility.md, ARCHIVE-ARCH-SOW-34-*.md, org/ruling/RULING-259-genre-visibility-probe-is-the.md -- all four read in full this session, none edited (RULING-268 s2's no-retroactive-backfill rule)."
    gate: "make verify"
  - claim: "phase2-proof-found-and-fixed-a-real-gap-the-charters-own-dod-line-names"
    state: SHIPPED
    commit: "zero-employee@4e9998e"
    check: "Before the fix: cli.py's OPEN QUESTIONS rollup only composed the (n/m) fraction for tag PARTIAL; an all-RESOLVED file printed a bare 'RESOLVED' with no fraction. The charter's own Phase 2 acceptance text names 'RESOLVED (3/3)' verbatim as the expected string once the second ruling lands -- no prior test (test_open_questions_inbox.py) ever asserted the CLI's rendered OPEN/RESOLVED strings, only the dict open_questions_summary returns. Fixed: the fraction is now always composed, for every tag. Two new regression tests (test_inbox_cli_prints_resolved_fraction_once_the_third_lands, test_inbox_cli_prints_open_fraction_for_all_open_file) cover the previously-untested strings directly. .venv/bin/python -m pytest tests/test_open_questions_inbox.py -q -> 8 passed."
    gate: "make verify"
  - claim: "full-gate-green-no-regression"
    state: SHIPPED
    commit: "zero-employee@6121856"
    check: "make verify -> [1/3] format-check 98 files already formatted, [2/3] lint All checks passed!, [3/3] test 656 passed, 1 skipped -> '=== make verify GREEN ===' (baseline 651 from SOW-2/3's own Phase 1 landing + 3 fixture-chain tests + 2 fraction regression tests = 656; the pre-existing 1 skip is the sibling-repo digest test, unrelated to this work)."
    gate: "make verify"
  - claim: "phase3-live-corpus-search-exhaustive-this-session-zero-fitting-candidates-found"
    state: FINDING
    commit: self
    check: "Reproducible via: cd org && rm -f STATE.md && zeo --board >/dev/null && zeo --triage -> NEEDS MASTER: 0 streams, 0 open questions; grep -c 'OPEN —' STATE.md -> 0. Every file fleet-wide carrying status: RULING-REQUESTED anywhere in its history (112 files, grep -rl) cross-checked against its stream's REAL chain tail via zeo --locate/--inbox per stream -- every single one already resolved, chain moved on (verified concretely for the three candidates STATE.md's stale, untracked cache still showed as OPEN before regeneration: quackverse-coverage-90 now SOW-12 FINDING, quackverse-lint-mypy-backlog now SOW-67 HANDOVER, worldprops now SOW-26 CLOSEOUT -- all three's actual open questions already answered by RULING-246/RULING-277/RULING-274 respectively). The 3 fleet-wide still-working DRAFT/DESIGN/PROGRESS streams (zero-employee/cold-start SOW-1, zero-employee/priority-nwa SOW-1, zero-employee/repo-equip SOW-2) each read to EOF: each is a single-implementation-ask charter with prose design considerations, not multiple distinct citable OPEN questions. The one structurally-closest fit found, cosmovitral-SOW-4 (BLOCKED, citing 25 unresolved Phase-0-gating decisions at cosmovitral-SOW-2-v2.md:1305-1337), is a business/editorial input checklist (fonts, brand colors, counsel contacts, credentials) resolved by the operator/editorial team supplying an input, not by a Master ruling citable via resolved_by -- a category mismatch with RULING-268 s1's schema (built for questions a ruling or another SOW's citation resolves), not a fit to force."
    gate: "none — a corpus-search finding, not a code gate; the board/triage commands above are independently re-runnable"
---

# open-questions-schema-SOW-4 — Phase 2 shipped and gate-green; Phase 3 escalated, no live multi-question candidate found this session

> **Status: RULING-REQUESTED.** Phase 2 (the fixture-chain proof against the real
> SOW-25/34/259 shape) is complete, gate-green, and found+fixed a real gap in Phase 1's
> own shipped code against the charter's own literal DoD text. Phase 3 (one live pilot)
> hit the fork the charter itself named as a live possibility: "do not assume
> `open_questions:` is needed somewhere just because it would be tidy." This rev asks
> Master which of three options (s3) to take, and does not decide it itself
> (RULING-206: streams execute, they escalate genuine forks, they do not self-rule).

## 0 — what I read, in the order the charter demanded

`zeo --locate open-questions-schema` and `zeo --inbox open-questions-schema` first (clean:
0 truly open, nothing fenced). Then this chain's own SOW-2 and SOW-3 in full (what Phase 1
shipped and how Master independently re-verified and merged it — `7fceb30`, plus the small
unrelated Makefile fix at `970eea3`, both on current `origin/main`). Then, per the spawn
instruction's own reading order: `RULING-268` to EOF (again, to re-ground Phase 2/3's exact
scope before building), `CHARTER-open-questions-schema.md`'s Phase 2 and Phase 3 sections
closely, and `master-SOW-48` for the concrete failure shape context (already read by the
prior session per SOW-2's own account; re-confirmed present and unchanged this session).

## 1 — Phase 2: the fixture-chain proof, and the real bug it found

### 1a — reading the real chain before building a fixture of it

Read all four real, landed files in full, read-only, never edited (RULING-268 s2 forbids
retroactive backfill outright):
`org/projects/zero-employee/sow/archive-arch/ARCHIVE-ARCH-SOW-25-visibility-does-not-arrive.md`,
`org/ruling/RULING-210-genre-visibility.md`,
`org/projects/zero-employee/sow/archive-arch/ARCHIVE-ARCH-SOW-34-six-resolved-by-backfills-verified-against-ruling-clauses.md`,
`org/ruling/RULING-259-genre-visibility-probe-is-the.md`.

**The real shape, precisely:** SOW-25 files three §4 asks (does the finding change
RULING-203 §1; is the probe DS-6's acceptance test; does the queue start now).
RULING-210 (2026-08-07) answers asks 1 and 3. SOW-34 (2026-08-07, same day) backfills
`resolved_by` for six OPEN inbox rows including SOW-25, and — the discipline the charter's
own Phase 2 item 2 is testing for — **does not silently mark ask 2 closed just because
RULING-210 cited the whole file.** It reports ask 2 PARTIAL, `restaufwand: 1`, honestly.
RULING-259 (2026-08-16, nine days later, and a RULING not a SOW — matching the charter's
own "one of them not even a SOW" phrasing literally) closes ask 2.

This predates `open_questions:` and used the pre-field scalar `resolved_by`/`restaufwand`-
comment workaround RULING-268 §2 explicitly grandfathers ("stays legible as the record of
how this was done before the field existed"). Phase 2's job is not to backfill this real
chain — forbidden — but to translate its SHAPE into `open_questions:` form as a fixture
and prove the NEW tooling reproduces the same honest behavior across a genuine two-stage
TIMELINE, which no existing Phase 1 test did (every existing fixture was a single
snapshot, never a before/after over the same file).

### 1b — what shipped: `tests/test_open_questions_sow25_chain_fixture.py`

Three tests, `zero-employee@6121856`:
- **Stage 1** (only RULING-210-shaped fixture landed, asks 1/3 resolved, ask 2 still
  OPEN): `cli.main(["--inbox", "archive-arch", root])` prints `PARTIAL (2/3)`, and
  `check_resolves` reports zero findings (the two fine-grained citations are clean).
- **Stage 2** (a RULING-259-shaped fixture, `genre: ruling`, lands later and resolves
  ask 2): the SAME asking file's row flips per RULING-268 s1's lands-together rule ->
  `--inbox` now prints `RESOLVED (3/3)`, not a stale `PARTIAL`.
- **The trap named by the charter's own Phase 2 item 2**: a ruling citing the SOW by
  bare `<stream>#<n>` (no `#<question-id>` suffix, the old whole-file form) while ask 2
  is still OPEN must never be silently read by `check_resolves` as having resolved ask
  2 specifically — proven: `check_resolves` returns `{}` (the bare form is invisible to
  it by design, RULING-268 s1's own backward-compat carve-out, `check_ruling_receipts`'/
  `check_resolved_by`'s grain, not this function's), AND the row-driven summary still
  honestly reports `PARTIAL (2/3)` (a bare citation does not itself flip any row).

### 1c — the real bug this proof found, and the fix

Building stage 2's assertion literally against the charter's own quoted acceptance text
(`RESOLVED (3/3)`) failed against the actual Phase 1 code: `cli.py`'s OPEN QUESTIONS
rollup only composed the `(n/m)` fraction when `tag == "PARTIAL"`; an all-`RESOLVED` (or
all-`OPEN`) file printed the bare tag word with no fraction. This was never a design
decision recorded anywhere — no prior SOW discusses it, and `test_open_questions_inbox.py`
(Phase 1's own test file) only ever asserted `open_questions_summary`'s **dict** shape for
the all-open/all-resolved cases, never the CLI's **rendered line**. This is exactly the
SEAM-shaped gap Phase 2 exists to catch (CLAUDE.md §6: "a green gate that never exercised
the real failure shape... is presence proving nothing about behavior") — the PARTIAL case
alone was well-tested; the two other tags' printed strings were not, and the charter's own
worked example spells out the untested one verbatim.

**Fix** (`zero-employee@4e9998e`, its own commit, its own regression tests, not folded into
the fixture-chain commit): always compose the fraction, for every tag — strictly more
informative, matches the charter's own example string exactly, and removes an arbitrary
special-case rather than adding one. Two new tests in `test_open_questions_inbox.py` cover
the previously-untested `RESOLVED (n/m)` and `OPEN (0/n)` printed strings directly, since no
test exercised either string before this session.

### 1d — gate

`make verify`: **656 passed, 1 skipped** (baseline 651 from Phase 1's own landing +3
fixture-chain tests +2 fraction-regression tests = 656; the 1 skip is the pre-existing,
unrelated sibling-repo digest test). Format-check and lint both green. Two commits, one
concern each: `4e9998e` (the fraction fix + its direct regression tests),
`6121856` (the Phase 2 fixture-chain proof itself, which is what surfaced the bug the
prior commit fixes — committed in dependency order, fix before the proof that needed it).

## 2 — Phase 3: the search, exhaustively, before concluding no fit exists

Per the charter's own instruction — "`zeo --triage` plus reading a handful of candidates
to EOF will find one; do not assume `open_questions:` is needed somewhere just because it
would be tidy" — this session did not stop at the first plausible-looking candidate.

**Board/triage, freshly regenerated** (the stale-cache trap, caught mid-session): `zeo
--triage` reported `NEEDS MASTER: 0 streams, 0 open questions`. The pre-existing, untracked
`STATE.md` (last regenerated before today's ruling landings) still showed three chain-tails
as `OPEN` — `quackverse-coverage-90` SOW-10, `quackverse-lint-mypy-backlog` SOW-34,
`worldprops` SOW-25. Per doctrine ("THE BOARD IS NAVIGATION, NOT EVIDENCE"), each was
verified against its stream's REAL chain tail rather than trusted: `zeo --locate
quackverse-coverage-90` -> real tail is SOW-12 (`FINDING`); `zeo --locate
quackverse-lint-mypy-backlog` -> real tail is SOW-67 (`HANDOVER`); `zeo --locate
worldprops` -> real tail is SOW-26 (`CLOSEOUT`). All three chains had already moved past
their cached-stale OPEN row — `zeo --inbox` on each confirms the specific SOW named in the
stale cache is now `RESOLVED <- ruling: 246/277/274` respectively. Regenerating the board
(`zeo --board`) fixed the cache; `grep -c "OPEN —" STATE.md` -> 0 afterward. (This
stale-cache exposure is itself worth a diary entry if it recurs — noted here, not filed
separately, since it did not cost a block this session, only an extra verification step
that the doctrine's own "board is navigation, not evidence" rule already anticipated.)

**All 112 files fleet-wide ever carrying `status: RULING-REQUESTED`** were grepped; every
one checked belongs to a chain whose REAL tail (not the historical file) has since moved
on and resolved. **The 3 genuinely still-working streams fleet-wide**
(`zero-employee/cold-start` SOW-1, `zero-employee/priority-nwa` SOW-1,
`zero-employee/repo-equip` SOW-2, all `status: DESIGN`) were each read to EOF: each is a
single-implementation-ask charter (build this one verb/hook/scorer) carrying prose design
considerations in its `restaufwand:`/body, not multiple distinct, individually-citable
OPEN questions in the sense `open_questions:` schematizes.

**The closest structural fit found**: `cosmovitral-SOW-4` (`status: BLOCKED`), whose
`carry_forward:` names "25 unresolved Phase-0-gating decisions/inputs" citing
`cosmovitral-SOW-2-v2.md:1305-1337`. Read that section directly (`sed -n
'1290,1340p'`): 25 real, individually-numbered items — but every one is a **business/
editorial input** (masthead name, accent color, font licensing, counsel contact,
Anthropic API key, Mailgun config) resolved by the **operator, editorial team, or
counsel supplying an answer**, not by a Master ruling a SOW could cite via
`resolved_by: "ruling: NNN"`. `open_questions:`'s own schema (`RULING-268` §1) is built
for questions a ruling or another SOW's citation resolves — forcing this 25-item business
checklist into that shape would be a category mismatch, not a demonstration of the field
working as designed. The two BLOCKED/PAUSED streams checked
(`cosmovitral`, `openclawdaily` — the latter has no SOW chain to check) yielded nothing
closer.

## 3 — THE ASK

**No currently-live chain-tail SOW in this corpus carries more than one distinct,
ruling-resolvable open question right now.** Three ways forward, none decided here:

**(A) Wait, re-check later.** The fleet is highly active (92 streams, several rounds
landing rulings daily per today's own evidence — RULING-274/277/278/279 all landed
today). A genuinely fitting multi-question candidate may appear within days. This
stream re-runs the same search (`zeo --board` regenerated fresh first) on its next
pickup rather than settling for a stale or forced fit.

**(B) Pick the best available imperfect fit and pilot it anyway**, most plausibly
`repo-equip-SOW-2`'s s2 (the "same session" persistence design gap, which names three
candidate answers but is structurally one question with multiple candidate resolutions,
not three separate askable questions) — reshaped as a single-entry `open_questions:` row
if Master judges a single-question demonstration still satisfies the charter's intent
("demonstrating the field on one real, current case") even though the charter's own
language ("multi-question," "more than one distinct unresolved ask") more precisely
describes the SOW-25/34/259 shape this rev's Phase 2 fixture already exercises fully.

**(C) Treat Phase 2's fixture proof as sufficient demonstration for now** and close Phase
3 as correctly-not-forced, re-opening it only when a genuine live candidate appears —
consistent with RULING-268 §2's own no-backfill, no-migration discipline: forcing a fit
onto a single-question charter or a business-input checklist would be exactly the kind of
"assume it's needed because it would be tidy" move the charter explicitly warned against.

**My lean:** (C), with (A) as the natural follow-up — Phase 2's fixture-chain proof
already demonstrates the field's full mechanics (schema, addressing, two-stage timeline,
the whole-file-citation trap) end-to-end against a shape drawn from real corpus history;
a forced single-question Phase 3 pilot would add a filing without adding proof the
mechanism wasn't already shown to work. But this is a judgment call about what "pilot"
is for, not a fact I can verify alone — Master's call per RULING-206.

## 4 — discipline ledger

- **The stale-STATE.md trap** (s2 above): caught before it produced a wrong Phase 3
  pick, but only because `--inbox` per-stream was checked against each board row rather
  than trusting the board directly. Worth naming plainly: an untracked, ungated
  generated file that nothing regenerates automatically is a silent staleness risk this
  org's own doctrine already warns about ("THE BOARD IS NAVIGATION, NOT EVIDENCE") — this
  session is a concrete instance of that warning paying for itself, not a new finding.
- **No fork found in Phase 2 that RULING-268's schema didn't fit.** The fixture chain
  reproduced the real shape cleanly; the one gap found (the fraction bug) was an
  implementation gap in Phase 1's own shipped code, not a schema-design gap in the ruling.
- **Phase 3's fork is real, not manufactured**: three independent search passes (fresh
  triage, fresh board, per-stream inbox verification) converged on the same finding.

## 5 — resume pointer

**If ruled (A):** re-run `zeo --board` fresh, then `zeo --triage`, then check any new
`RULING-REQUESTED` chain-tail for genuine multi-question shape before picking. **If ruled
(B):** build the named single-entry `open_questions:` pilot on `repo-equip`'s own next
SOW revision (not this stream's chain — filing another stream's own next rev, per the
charter's write-set), citing this ruling. **If ruled (C):** file the Phase 3 closeout
citing the ruling, `restaufwand: 0`, chain moves to a resting status.

**Channel audit:** all decisions, the fork, and the ruling-request are filed in this SOW;
nothing lives only in chat. This is a genuine RULING-206 escalation (a fork discovered
mid-build, three named options, a stated lean, not a self-authorized pick) — not a repeat
of any prior open question on this chain (Phase 1's own chain carried zero open questions
at last check, `zeo --inbox open-questions-schema` re-run this session, clean).

**Commits:** `zero-employee@4e9998e` (the fraction fix + regression tests),
`zero-employee@6121856` (the Phase 2 fixture-chain proof), both on branch
`worktree-agent-a2916abe465527751`, not yet merged/pushed to `origin/main` — Master's act,
same boundary as Phase 1's own landing (SOW-2/SOW-3's precedent). This SOW itself lands in
the org repo by its own commit, explicit pathspec.

- open-questions-schema, 2026-08-17
