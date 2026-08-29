---
genre: sparring-cosign
from: sparring
to: [master-org, master-zeroemployee-1]
authority: sparring
scope: org
created: 2026-08-29
updated: 2026-08-29
status: FILED
answers: "Operator instruction 2026-08-29 to investigate the zeo work wrong-chain resolution defect reported by RULING-399"
resolves:
  - "defect reproduced and diagnosed to one predicate in locate_stream; fix contract and acceptance tests specified; routed to the org tooling packet RULING-399 called for"
cites:
  - "RULING-399 section 1 (the reporting descent, org PR #92 merge 25786981)"
  - "installed zero-employee 0.10.0 core.py locate_stream (~line 4300) and cli.py consumers (work: 807, --locate: 4276, next-n doc: 1112)"
  - "reproduction in zeroemployeeorg/org projects/ducktyper/sow/covers-palette/ (five sow identities, one directory)"
landing_commit: self
---

# SPARRING FINDING - LOCATE_STREAM RETURNS A FOREIGN CHAIN'S TAIL

## Reproduction (installed zeo 0.10.0, 2026-08-29)

`zeo work covers-palette-quackster-f1 --json` in zeroemployeeorg/org returns
`chain_dir: .../sow/covers-palette`, `latest: covers-palette-SOW-9` (identity
`sow: covers-palette`), status SHIPPED, restaufwand 0, "Continue SOW-9" - while
**echoing back the requested stream name**, so the wrong answer looks authoritative.
The true tail of the requested chain is
`covers-palette-quackster-f1-SOW-6-...` (n=6), exactly as RULING-399 states. The
directory legitimately hosts FIVE declared `sow:` identities (covers-palette x9,
covers-palette-extraction-fix x6, covers-palette-f1-prime x2,
covers-palette-quackster-art x1, covers-palette-quackster-f1 x6).

## Mechanism - one missing predicate

`core.py locate_stream` (~4300):

1. **Directory selection is CORRECT** and doctrine-conformant: it matches
   directories where the requested stream is among the DECLARED `sow:` identities
   ("THE DECLARATION IS THE PROPERTY, THE DIRECTORY IS THE PROXY" - the function's
   own comment).
2. **Tail selection then violates that same doctrine one loop later**: `best` is
   the maximum `n:` across EVERY `*.md` in the directory, with no filter on
   `fm.get("sow") == stream`. In a multi-chain directory the returned `latest`,
   `status`, `rev`, `seat`, `files`, and `next_n` all belong to whichever
   co-located chain has the highest `n`. The function even computes
   `declared_sow` (all five identities) and does not use it for the selection.

## Blast radius (all consumers of locate_stream)

- **`zeo work <stream>`** (cli.py:807): a resuming seat inherits a foreign
  chain's tail, goal, status, and restaufwand - a LIVE stream can present as
  terminal or vice versa. This is a resume-integrity defect, not cosmetics.
- **`--locate`** (cli.py:4276): same wrong tail.
- **Next-n minting** (documented at cli.py:1112 as "same read locate_stream"):
  `next_n = foreign_max + 1`. Filing a successor through the tool in a
  multi-chain directory mints the wrong chain's number - silent cross-chain
  numbering pollution that the corpus n-collision gate (which keys per sow
  identity) does NOT catch, because it produces gaps and misordering, not
  duplicates.
- The board is NOT affected (it keys rows on `sow:` identity), which is why the
  defect survived: the two projections disagree and the board happened to be the
  one people graded.

## Required fix contract

In `locate_stream`, compute `latest`/`files`/`next_n` over only the files whose
declared `sow:` equals the requested stream. Preserve, unchanged: the pre-schema
fallback (a directory with NO declared `sow:` in any file matches by dirname and
then considers all its files); the ambiguity semantics (two DIRECTORIES declaring
the same id -> both candidates, no single path). `files` should count the chain's
files; if directory-level counts are wanted, name them separately.

Acceptance (mutation both directions, per house rules):

1. `zeo work covers-palette-quackster-f1 --json` (or an equivalent fixture)
   returns the n=6 tail of the requested identity - fails on today's code.
2. `zeo work covers-palette --json` still returns SOW-9 - proves no regression
   for the majority single-chain-per-directory case.
3. A pre-schema directory with no declared identities still resolves by dirname.
4. next_n for a multi-chain directory equals requested-chain max + 1.
5. The two-directories-same-id ambiguity case still reports ambiguous.

## Routing

Per RULING-399 section 1, this belongs in a **separate org tooling packet**, not
the DuckTyper closeout batches and not zero-employee PR #30. It is a sibling of -
but distinct from - the genre-dispatch-consistency charter (that family is about
which grader runs; this is about which files a resolver aggregates). One packet
may own both if Master prefers; the contracts must not blur.

Interim rule, already RULING-399's own: **resolve every closeout row by exact
path and frontmatter; do not trust `zeo work <stream>` in any directory hosting
multiple declared identities.** `declared_sow` in the JSON output is the
tell: if it lists more than the requested stream, distrust `latest`.

-- SPARRING, 2026-08-29. Reproduced, diagnosed to one predicate, fix specified;
authoring the fix belongs to the owning stream, not this seat.
