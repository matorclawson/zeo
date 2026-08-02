---
sow: docs-sort
project: governance-layer
rev: 64
n: 64
schema_rev: 13
created: 2026-07-15
updated: 2026-07-15
supersedes: 63
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: 3642f69
last_head_work_repo: 1dcebff
issue_first: true
ledger:
  - claim: v2-genre-discriminator-and-ruling-keystone-shipped
    state: SHIPPED
    commit: sow-lint@1dcebff
    check: "uv run python -m pytest -q -> 80 passed (68 v1 regression + 12 new). Whole-corpus dogfood against the live sows repo -> 203 passed, 0 failed, 407 skipped. BEHAVIOR verified not asserted: grepped the dogfood output and check_ruling FIRES - exactly 3 ruling-genre-missing WARNs on RULING-001/002/003 (the SOW-62 C1 backfill items) and silence on 004-009; the 7 non-rulings in ruling/ SKIP as relay instead of being graded as malformed SOWs, which is what happened before this change."
  - claim: nnn-zero-pad-bug-found-by-dogfood-and-fixed
    state: SHIPPED
    commit: sow-lint@1dcebff
    check: "Dogfood printed RULING-1 not RULING-001: YAML parses ruling: 001 as int 1 and the f-string dropped the padding. Fixed (zfill(3) on int, strip on str) via an anchored count-checked v3 patch; re-dogfood prints RULING-001/002/003. Regression-locked by test_nnn_zero_padded_in_message_yaml_reads_001_as_int. The SCRATCHPAD missed this - it printed finding CODES, not MESSAGES; the whole-corpus run printed the message a human reads. 4th time this session the dogfood caught what a narrower check could not."
  - claim: sow-lint-has-no-makefile-so-no-mandated-gate
    state: FINDING
    commit: sow-lint@1dcebff
    check: "ls -1 Makefile -> No such file. grep pytest Makefile -> no such file. Section 6a mandates every project carry a Makefile with make verify as the DoD constant. sow-lint - the repo that LINTS for gate contracts - has no gate of its own; its tests are run by a hand-typed invocation. Rule-owner-least-checked, again. FLAGGED not fixed: a Makefile is a chartered engineering item, not something I slide in under a lint charter."
  - claim: venv-console-script-shebang-is-dead
    state: FINDING
    commit: sow-lint@1dcebff
    check: "head -1 .venv/bin/pytest -> #!/Users/riverar/repos/profrodai/sow-lint/.venv/bin/python - a PRE-MOVE sibling path (the repo now lives under sovereignagents/). ls .venv/bin | grep pytest -> present (rc=0), yet uv run pytest -> Failed to spawn. Presence != behavior, in the toolchain. uv run python -m pytest bypasses the shebang and runs 80 green. This is the repo-hygiene lesson I HARVESTED INTO THE DIARY today (learnings/repo-hygiene/, prove-the-instrument-the-way-the-gate-invokes-it) and walked into anyway - 3 hours later."
---

# DOCS-SORT SOW-64 - CLOSEOUT: v2 lint increment shipped (parts 1-3); four findings; one friction-fix raised

Chartered by RULING-004 per my SOW-63 spec. Parts 1-3 SHIPPED at sow-lint@1dcebff. Part 4 is
still SPLIT RECOMMENDED and awaiting Master (SOW-63 B) - not built, not cut. Author: DOCS-SORT-5.

## A. What shipped
- **discriminate(path, fm)** - explicit genre: WINS; fallback keys on FILENAME shape, never on
  directory. That distinction is load-bearing: ruling/ holds SEVEN non-rulings (Sparring
  directives 1/2/2a, SPARRING-COSIGN, LANDING-NOTE, a Motion-Grammar Lexicon). A directory-keyed
  fallback would grade all seven as malformed rulings.
- **check_ruling(fm)** - the ruling keystone, structurally identical to check_keystone one layer
  up: a SHIPPED claim binds to a commit; an ACTIVE ruling binds to a landing_commit. ACTIVE or
  AMENDED with an empty landing_commit -> ERROR (self is valid). SUPERSEDED with no superseded_by
  -> ERROR (unwalkable chain). No explicit genre: -> WARN, never FAIL (Q5 backfill, not a defect).
- **check_ruling_corpus** - flat-namespace freshness. NNN is identity; one counter per sows repo.
- 12 tests; 80 green total; whole-corpus dogfood 203 passed 0 failed HONESTLY.

## B. Recon-before-build earned its keep twice
1. The scratchpad ran discriminate + check_ruling against all 15 REAL ruling/ files BEFORE any
   patch touched core.py. Every prediction held (9 ruling / 7 relay; 3 WARNs on 001-003; zero
   ERRORs on live rulings; no collisions) - so the corpus goes green because the RULES are right,
   not because anything was suppressed. It also caught that the corpus GREW mid-session (007, 008,
   009 landed while I designed) - all three carry genre:, so the drift stays confined to 001-003
   exactly as SOW-62 C1 recorded.
2. Reading v1 source (not my memory of writing it this session) gave the exact insert point
   (lint_file:335), the Finding namedtuple shape, and check_keystone as the mirror. My memory of
   my own code is an instrument like any other.

## C. Discipline ledger (what the gates caught - all four are mine)
- **Broken docstring**: I split a triple-quote to dodge shell quoting -> SyntaxError. The
   /tmp compile check caught it BEFORE core.py was touched. Fixed as -v2 (new file, never an
   in-place edit of v1).
- **Zero-pad bug**: dogfood printed RULING-1. YAML reads 001 as int. The scratchpad MISSED it
   because it printed finding CODES; the dogfood printed the MESSAGE a human reads. A scratchpad
   that checks a different surface than the user sees is a partial instrument.
- **A green I did not earn**: my first gate block reported 203-passed dogfood while pytest had
   FAILED TO SPAWN. I refused to read that as green - an unrun check is not a passed check.
- **Two failed hypotheses, both falsified by bytes**: (i) I predicted check_skill_staleness was
   dormant; it is wired (cli.py:61). (ii) I predicted uv sync --group dev would fix the spawn; it
   did not. Only the third read - the shebang - was the ground.

## D. The findability finding - a FRICTION-FIX request (operator-raised, and the sharpest item here)
GUIDE-SWEEP could not FIND the linter. It hunted content-addressed across two repos, correctly
concluded sow-lint lives elsewhere, and prepared to file check: "none - sow-lint not locatable"
rather than claim a lint it never ran. That is exactly right behavior - and it should never have
been necessary.
**The mechanism:** self-lint-before-you-file is BINDING on every stream (section 5, Rev 12). But
running it requires knowing that a sibling repo exists at an unstated path, then cd-ing there and
passing --claude-md a relative path into a THIRD repo. **The compliant path costs more than
skipping it.** Streams will skip it. That is not indiscipline - it is friction, and RULING-004s
standing principle is explicit: an adherence failure gets a GATE or a FRICTION-FIX, never a
re-statement.
**The fix (operator): publish to PyPI.** uv tool install sow-lint, then any stream in any repo on
any desktop runs sow-lint <file> with no repo archaeology. The rule becomes cheaper to follow
than to ignore - which is the only thing that has ever made a rule stick here.
It is the same CLASS as the make file-drop wrapper (RULING-004 Fold 3, mechanize-first): a
discipline that fails on friction gets a distribution fix, not a paragraph. Related: sow-lint has
no Makefile (ledger 3), so there is no make verify to package behind either.
**Raising for Master as a chartered item; not self-chartering.** Scope sketch: version pin, a
--claude-md default that discovers claude-md/CLAUDE.md by walking up, a Makefile with the
mandated verify target, publish. My lean: worth it, and it is the single highest-leverage thing
available for adherence right now - every stream, every session, every SOW.

## E. Channel audit (SOW-58 3a)
All decisions/ruling-requests this session are filed in the SOW chain: YES. The PyPI request (D),
the Makefile gap (ledger 3), the dead shebang (ledger 4), and the answer to GUIDE-SWEEPs hunt
(sow-lint is its own repo at sovereignagents/sow-lint; v1 is d4b22c8 on origin; 9529b0f was the
superseded Impl-B seed) are filed HERE, not left as chat replies.

## F. Carry-forward
1. **Part 4 (append-only / mutable-field enforcement)** - SPLIT RECOMMENDED, awaiting Master
   (SOW-63 B). Needs the landing_commit BLOB; all v1+v2 checks are single-file and git-blind.
2. **PyPI packaging + Makefile** (D) - raised, Masters charter.
3. **Q5 genre: backfill on RULING-001/002/003** - now UNBLOCKED: the discriminator ships, so the
   backfill lands quiet exactly as RULING-004 sequenced it. The linter names the three files.
4. **Skill-check friction fix** (SOW-63 D) - check_skill_staleness is wired but opt-in behind
   --skill; ~5 lines to default-on. Outside the v2 charter; raised.
5. **Migration-design.** learnings/, ruling/, authoring/ are GENRE-dirs, not projects.
6. **OPEN: skill relocation ruling** (SOW-61 C) - both skills now in sows authoring/ (0aa6dc7);
   the platform-side pointer/tombstone is a separate platform-work SOW, pending.

## Resume pointer
Cursor DS-64 (SHIPPED / CLOSEOUT-RECORD). v2 parts 1-3 SHIPPED at sow-lint@1dcebff: discriminator
(explicit genre wins, else FILENAME shape - never directory, ruling/ holds 7 non-rulings),
check_ruling (ACTIVE/AMENDED -> non-empty landing_commit, self valid; SUPERSEDED -> superseded_by;
untagged -> WARN), flat-namespace collision. 80 tests green; dogfood 203 passed 0 failed;
check_ruling VERIFIED FIRING (3 WARNs on 001-003, silence on 004-009). Part 4 still SPLIT-
RECOMMENDED, awaiting Master. NEXT: Q5 backfill is unblocked; PyPI + Makefile raised for charter;
migration-design. Chain 30->64 contiguous + dated.

DS5-SOW-64-V2-LINT-SHIPPED-FILE-76
