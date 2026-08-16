---
sow: docs-sort
project: zero-employee   # path-derived correction 2026-08-16: dir renamed governance-layer -> zero-employee after filing; field re-derived from path per --backfill-project doctrine
rev: 63
n: 63
schema_rev: 13
created: 2026-07-15
updated: 2026-07-15
supersedes: 62
status: SUPERSEDED       # terminal (Rev 16 s5): stale RULING-REQUESTED flag closed per STALE-FLAG-RECON evidence table 2026-08-16 - the ask was answered (see resolved_by), verified at bytes. Sanctioned frontmatter-only write (RULING-020 s7), ducktyper Master (lane ceded by Governance Master in-session)
resolved_by: "ruling: RULING-016"
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: 0aa6dc7
last_head_work_repo: d4b22c8
issue_first: true
ledger:
  - claim: v2-spec-grounded-against-v1-architecture
    state: FINDING
    commit: d4b22c8
    check: "Read of sow-lint v1 source (DS5-RECON-93/96): lint_file:335-339 applies check_keystone + check_n + check_schema_rev + check_project + check_b2 unconditionally - no genre notion, confirming SOW-59 5b. Finding = namedtuple(severity, code, message); ERROR/WARN str constants. check_keystone (45-74) is the exact shape check_ruling mirrors. All 11 v1 checks are SINGLE-FILE and git-blind - no git plumbing anywhere in core.py (493 lines). 10 test modules exist."
  - claim: skill-staleness-check-exists-and-IS-wired
    state: FINDING
    commit: d4b22c8
    check: "check_skill_staleness (core.py:219) IS wired - cli.py:12 imports it, cli.py:61 calls it on a --skill path. NOT dormant. I hypothesised dormant and the bytes falsified it. The Rev-11 staleness GUIDE-SWEEP hit was NOT a missing check: the check existed, was wired, and would have WARNed skill-stale (declared 11 < canonical 13) the moment anyone ran it against the skill. Nobody pointed it at the file. Different failure, cheaper fix - see section D."
---

# DOCS-SORT SOW-63 - DESIGN + RULING-REQUEST: the v2 lint increment (genre discriminator, check_ruling) and one SPLIT

Chartered by RULING-004 per my own SOW-59 5b spec (~40 lines: discriminator + check_ruling +
flat-namespace freshness), my sequencing. Design filed BEFORE code (recon-before-build). One
genuine scope fork goes up rather than getting cut unilaterally. Author: DOCS-SORT-5.

## A. Grounded spec - parts 1-3, as chartered, buildable now
**Insert point: lint_file line 335**, before the SOW checks. Today the dispatch is:
    findings = check_keystone(fm); findings += check_n(...); check_schema_rev; check_project; check_b2
applied to EVERY frontmattered .md. The gate goes above it:
    genre = discriminate(path, fm)
    if genre == "ruling":  return check_ruling(fm)
    if genre in ("learnings","charter","relay"): return "SKIP", []
    # else fall through to the existing SOW dispatch, UNCHANGED

**1. discriminate(path, fm)** (~15 lines). Explicit fm["genre"] WINS. Fallback keys on the
FILENAME shape (RULING-NNN-*), NOT on the directory - because ruling/ holds four NON-ruling
genres (SOW-62 C6: Sparring directives 1/2/2a, SPARRING-COSIGN, LANDING-NOTE, a Motion-Grammar
Lexicon). A file in ruling/ that is neither explicitly genre-tagged nor RULING-NNN-shaped is
SKIPPED, never graded-as-SOW. That is F-E answered (SOW-50: not every dated .md is a gradeable
SOW). Mirrors project_of: derive from PATH, ground not frontmatter - except genre is the one
case where frontmatter WINS, because SOW-62 C1 proves inference fails on the live corpus
(001/002/003 carry no genre:; SEAM-2-Conversion2-Postmortem carries SOW frontmatter while its
own body says it is not a work record).

**2. check_ruling(fm)** (~20 lines). Structurally IDENTICAL to check_keystone (core.py:45-74):
iterate, skip what does not match, flag the empty required field.
    status ACTIVE (case-insensitive) -> landing_commit MUST be non-empty -> else ERROR
    landing_commit: self is VALID (RULING-004; means the commit that files this ruling)
    status SUPERSEDED -> superseded_by MUST be non-empty -> else ERROR
This is the SOW keystone one layer up: a SHIPPED claim binds to a commit; an ACTIVE ruling
binds to a landing commit. An ACTIVE ruling with no landing_commit is a decision that exists
only in a chat window - the exact failure the keystone exists to prevent.

**3. Flat-namespace freshness** (~10 lines). RULING-NNN unique across ruling/ - simpler than
check_n: one flat namespace per sows repo (RULING-004 section 3: the repo IS the namespace), no
per-project scoping (that scoping is what made n: complex), and NO (ns,n,rev) key needed because
rulings do not carry revs (the mutable-field spec makes them supersede-only + append-amendments,
which ANSWERS my SOW-59 5c question more sharply than my own lean did).

Cost: ~45 lines + tests, in the shape v1 already has. Verdict: Sparring "extends, does not fork"
is CONFIRMED for parts 1-3 - once the discriminator gates dispatch first.

## B. SPLIT RECOMMENDED - part 4 (append-only enforcement) is NOT a ~40-line extension
The Sparring mutable-field append is binding spec: on a LANDED ruling only status,
superseded_by, updated, landing_commit may mutate in place; everything else is append-only;
violations FAIL. I adopt the spec. But enforcing it is a DIFFERENT KIND of check:
- To know a field MUTATED, the linter must compare the file against its PRIOR bytes - i.e. read
  the blob at landing_commit and diff frontmatter field-by-field.
- **Every one of v1 s 11 checks is SINGLE-FILE and git-blind.** core.py (493 lines) contains no
  git plumbing at all. The linter reads a path and its frontmatter; that is the whole model.
- So part 4 is a NEW CAPABILITY (the linter shells out to git / uses a git library), not an
  extension of an existing one. It brings real questions: what if landing_commit is unreachable
  or `self`? what if the file is untracked? does the linter now require a git worktree to run
  (today it runs on any path)? is a pre-commit hook the right home instead?
**Proposed cut-line:** ship parts 1-3 now (single-file, cheap, immediate value: the discriminator
unblocks Q5 backfill and stops ruling/ being graded as malformed SOWs). File part 4 as its own
increment with its own design. **This is a SPLIT RECOMMENDED under section 7, not a scope cut -
the ruling is Master s.** My lean: yes, split - and part 4 may belong in a hook rather than the
linter, since it is fundamentally about a MUTATION event, not a file state.

## C. What lands quiet, and what needs the backfill first
With the discriminator in, RULING-001/002/003 (no genre:, RULING-NNN-shaped) classify by
filename and grade correctly. The four non-rulings in ruling/ SKIP. Nothing in ruling/ gets
graded as a malformed SOW - which is what happens TODAY if anyone runs the linter at the repo
root. The Q5 genre: backfill (SOW-62 C1) then lands quiet, exactly as RULING-004 sequenced it.

## D. A finding that changes a fix I was about to propose
I went into the recon expecting to report check_skill_staleness as DORMANT. The bytes falsified
me: it exists (core.py:219), it is IMPORTED (cli.py:12) and it is CALLED (cli.py:61) on a
--skill path. It would have WARNed skill-stale (declared 11 < canonical 13) the instant anyone
ran it against the skill. So the four-sighting staleness finding is NOT a coverage gap - it is
an ADHERENCE/FRICTION failure: the check is opt-in behind a flag nobody passes. Per RULING-004
s standing principle (an adherence failure gets a gate or a friction-fix, never a re-statement),
the fix is FRICTION: make the skill check run by DEFAULT (auto-discover authoring/*SKILL.md from
the walk root) rather than requiring --skill. ~5 lines. Raising it here rather than sliding it
into the v2 increment, since it is outside the charter s scope. This is also the second time
this session that reading the bytes killed a plausible finding I would otherwise have filed.

## E. Channel audit (SOW-58 3a)
All decisions/ruling-requests this session are filed in the SOW chain: YES. The SPLIT (B), the
skill-check friction fix (D), and both skills now living in authoring/ (0aa6dc7) are filed here.

## Resume pointer
Cursor DS-63 (RULING-REQUESTED / DESIGN-MEMO). v2 spec GROUNDED against v1 source: gate inserts
at lint_file:335; discriminate keys on explicit genre: else FILENAME shape (not directory -
ruling/ holds 4 non-rulings); check_ruling mirrors check_keystone (ACTIVE -> non-empty
landing_commit, self valid; SUPERSEDED -> superseded_by); flat freshness ~10 lines. Parts 1-3 =
~45 lines + tests, BUILDABLE NOW. SPLIT RECOMMENDED on part 4 (append-only/mutable-field
enforcement): it needs the landing_commit BLOB to diff against and all 11 v1 checks are
single-file and git-blind - a new capability, not an extension; may belong in a hook. AWAITING
Master ruling on the split. Also raised: check_skill_staleness is wired but opt-in behind
--skill - the staleness gap is friction, not coverage; ~5-line default-on fix, outside charter.
Both skills now in sows authoring/ (0aa6dc7); platform pointer pending. Chain 30->63 contiguous.

DS5-SOW-63-V2-LINT-DESIGN-FILE-75
