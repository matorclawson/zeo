---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 5
n: 6
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 5
status: HELD
lifecycle: HANDOVER
issue_first: true
requested_by: "Master (quackverse), seeding an ANN-family first slice for a fresh session at end-of-pass handover"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 46418bc9
standdown_cause: RELIEVED
standdown_ground: "This is a fresh charter seed, not a resumption of a stalled round. Filed
  alongside SOW-05 (the pydantic-plugin investigation) as two INDEPENDENT round charters --
  pick up either one first, or run them as parallel streams, your call; they touch disjoint
  files (ANN-family sites vs. the LLM models file + mypy config) so there is no ordering
  dependency between them."
next_three_acts:
  - "zeo --locate quackverse-lint-mypy-backlog . && zeo --inbox lint-mypy-backlog -- confirm no
    ruling landed since RULING-230/231, re-measure fresh, don't trust this seed's own counts
    without checking (every round in this chain has found the prior round's numbers stale)"
  - "cut a fresh worktree off current origin/main, build a fresh venv, re-run ruff --select
    ANN205,ANN204,ANN002,ANN003 --statistics to confirm this seed's counts (57 ANN204 + 2
    ANN205 across 29 files; 21 ANN002 + ~24 ANN003 -- re-derive the ANN003 count fresh, this
    seed measured ANN002+ANN003 combined at 21+24=45 but did not double check the individual
    ANN003 split before writing this seed, verify before trusting it)"
  - "read RULING-228 s4 (this stream's own charter: increments must be ruff-rule-sized or
    file-cluster-sized, never 'fix ANN-family' as one giant charter) before picking a slice --
    this seed already did that scoping work (see restaufwand), but re-confirm the two proposed
    slices are still the right first cut given fresh numbers"
done_when: |
  # This is a HANDOVER rev, not a build rev. done_when for the picked-up slice is whatever
  # that slice's own SOW states once it lands.
restaufwand: |
  WHY THIS SEED EXISTS: ANN-family (ANN001/ANN002/ANN003/ANN201/ANN202/ANN204/ANN205/ANN401)
  is the single largest remaining mass in the ruff backlog -- 1410 of 1844 findings (76%) as of
  this seed's own measurement (2026-08-16, post-RULING-231's E501 strip execution). It has been
  named as "the highest-value remaining lever" across FOUR prior rounds (SOW-01 through SOW-04)
  and never touched, correctly, because "fix ANN-family" is not a well-scoped increment --
  it has zero autofix (ruff's own `--fix` reports 0 fixable for every ANN code) and needs a
  correctly-inferred type at every site, not a mechanical rule application. RULING-228 s4's own
  charter text: lint-mypy-backlog "should charter itself in ruff-rule-code-sized or
  file-cluster-sized increments." This seed does that scoping work so a fresh session can start
  building instead of re-deriving the same "this is too big, needs breaking down" conclusion a
  fifth time.

  THE FULL ANN-FAMILY BREAKDOWN (measured fresh 2026-08-16, post-E501-strip):
    555  ANN001  missing-type-function-argument
    553  ANN201  missing-return-type-undocumented-public-function
    142  ANN401  any-type (explicit `Any` used, flagged for review not just annotation)
     58  ANN202  missing-return-type-private-function
     55  ANN204  missing-return-type-special-method
     24  ANN003  missing-type-kwargs
     21  ANN002  missing-type-args
      2  ANN205  missing-return-type-static-method
    ---
   1410  total (76% of the 1844-finding backlog)

  TWO SUGGESTED FIRST SLICES, chosen for being the SMALLEST and most MECHANICAL of the eight
  codes (not the highest-count -- deliberately starting small to prove the per-site-judgment
  method works cleanly on this codebase before scaling up to ANN001/ANN201's much larger mass):

  **Slice A -- ANN204 + ANN205 (57 + 2 = 59 hits, ~29 files).** These are missing return-type
  annotations on SPECIAL methods (`__init__`, `__eq__`, `__repr__`, etc.) and STATIC methods.
  Special methods overwhelmingly return `None` (constructors) or a specific type dictated by
  Python's data model (`__eq__` -> `bool`, `__repr__` -> `str`, `__len__` -> `int`, etc.) --
  the correct annotation is very often mechanically derivable from WHICH dunder method it is,
  not a judgment call. Static methods need the same per-site read as any function but are a
  small, contained set. Read every flagged site in full before annotating (per this corpus's
  own repeated discipline -- SOW-37's "read DELETE vs REWORK on bytes, not assumption" applies
  equally to "read what this function returns before typing it") -- do not blindly stamp every
  `__init__` as `-> None` without confirming it does not, in fact, return something (it
  shouldn't in valid Python, but verify, don't assume).

  **Slice B -- ANN002 + ANN003 (21 + 24 = 45 hits).** Missing type annotations on `*args`/
  `**kwargs`. Genuinely needs more per-site judgment than Slice A (what SHOULD `*args` be
  typed as depends on what the function actually does with them -- `*args: Any` is often
  correct but not always; a wrapper/decorator forwarding to a known-signature callee may want a
  narrower type). Smaller than Slice A's file-count but each site needs real reading, not a
  pattern-match. Sample already read (see ledger): `quack-core/src/quack_core/adapters/http/
  __init__.py:20`'s `create_app(*args, **kwargs)` is a fallback stub in an `except ImportError`
  branch (FastAPI not installed) that immediately raises -- `Any` is almost certainly correct
  there since the real signature lives in the try-branch's own properly-typed function, but
  CONFIRM this per-site, do not assume the pattern holds for all 45.

  NOT SEEDED YET, DELIBERATELY: ANN001 (555) and ANN201 (553) are the two largest codes by far
  -- more than 3x either suggested slice above. This seed does NOT charter them because they
  need their own file-cluster-sized breakdown (e.g. by subsystem: core/fs, integrations/llms,
  tools/, adapters/, etc.) rather than being tackled as one 1108-finding block. Whoever executes
  Slice A/B should, at the end of their own SOW, propose the next file-cluster slice of
  ANN001/ANN201 based on what they learned about this codebase's actual type-annotation gaps
  (which subsystems are worst, whether there's a common pattern like "this whole module's
  functions are all missing return types because it predates the mypy gate") rather than Master
  guessing that cluster shape blind from outside the code.

  METHOD, same discipline every round in this stream has used: read each flagged file/site in
  full before annotating (not grep-and-stamp), attribute every mypy/ruff red as
  mine/pre-existing/foreign before touching anything outside scope, verify behaviorally (re-run
  the actual gate before/after, full test suite FAILED/ERROR-line diff byte-identical since
  ANN annotations are a type-only change with zero runtime effect UNLESS a type stub turns out
  to be wrong and something downstream was relying on duck-typing that a strict annotation now
  narrows -- check for this, it is a real risk category for return-type annotations
  specifically, not just a formality), name explicitly anything declined and why.

  Gate with `make verify`'s non-lint stages or a scoped equivalent; whole-repo `make verify`
  will still fail on ANN001/ANN201/E501-residual/etc. debt this slice doesn't touch -- that is
  expected, not this slice's blocker, per every prior round's own established precedent
  (RULING-070/Track-A-SOW-18's pre-existing-dirt-is-not-a-blocker discipline).

  UNTOUCHED, CARRIED FORWARD: ANN401 (142, `Any` usage flagged for review -- different in kind
  from the other ANN codes, worth its own separate charter since "should this be Any or a real
  type" is a design question per-site, not scoped here). N999 (95, routed to RULING-111).
  N803 (18, correctly declined twice, real API names). C901 (24, needs test coverage first).
  A002 (12). E402 (7). S110 (4). 2 phantom invalid-syntax hits.
ledger:
  - claim: ann-family-breakdown-measured-two-smallest-codes-scoped-as-first-slices
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "ruff check quack-core/src quack-core/tests examples/ --statistics (full);
      --select ANN204,ANN205 --output-format=json (file count); read one ANN002 site in full
      (adapters/http/__init__.py:20) as a sample"
    check: "1410 of 1844 total ruff findings (76%) are ANN-family, across 8 distinct codes.
      ANN204+ANN205 (59 hits, 29 files) and ANN002+ANN003 (45 hits) are the two smallest codes
      combined, chosen as first-slice candidates over the much larger ANN001 (555)/ANN201 (553)
      specifically to prove the per-site method at small scale before scaling to file-cluster
      increments of the two dominant codes. Sample read (adapters/http/__init__.py:20)
      confirms ANN002 sites need real per-site judgment, not pure pattern-matching."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 5 (n:6) — ANN-family first-slice seed (ANN204/205, ANN002/003)

**Created:** 2026-08-16 — **Status:** HELD — **Lifecycle:** HANDOVER — **Supersedes:** Rev 4 (n:5, `quackverse-lint-mypy-backlog-SOW-05-round4-seed-pydantic-mypy-plugin.md` — a sibling seed, not a predecessor of this one's own work; both are independent round charters filed in the same handover pass)

## Resume note for a fresh Claude with zero memory of this session

This is `quackverse-lint-mypy-backlog`. Four prior rounds (SOW-01 through SOW-04) all correctly
named ANN-family as the dominant remaining lint mass and correctly declined to tackle it as one
undifferentiated block, per `RULING-228` s4's own charter (increments must be ruff-rule-sized or
file-cluster-sized). This seed does the scoping: two small, mechanical-leaning sub-codes
(`ANN204`/`ANN205`, `ANN002`/`ANN003`) as a first slice, with the two dominant codes
(`ANN001`/`ANN201`, 1108 combined hits) deliberately left for a LATER seed once this slice's
executor has learned the codebase's actual type-gap shape well enough to propose a sensible
file-cluster breakdown.

Full reasoning, the exact counts, and the method to use are in `restaufwand` above — read it in
full before starting. This stream is explicitly open-ended (RULING-228 s4) — stop when the
backlog is genuinely at a sane baseline, not when you run out of things to list.

— MASTER (quackverse), 2026-08-16
