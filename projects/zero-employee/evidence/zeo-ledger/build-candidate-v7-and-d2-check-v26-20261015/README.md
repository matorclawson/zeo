**Created:** 2026-10-15 · **Last-updated:** 2026-10-15 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# build-candidate-v7 and d2-check-v26 (2026-10-15)

Both answer the Architect's REQUEST CHANGES on v6 and v25 (`ans_0f81cc345a4b0fa4`, 41 synthetic cases of his own). v6 and v25 are not edited; v7 is built from v4 again and v26 from v25. v24 stays the pinned D2 until the Architect admits a newer one.

## build-candidate-v7.sh (v6 plus)

- **P1:** the work directory is resolved with `pwd -P`, so the validator's printed `FAIL: <resolved path>` lines match the prefix. v6 reached through a symlinked work directory matched nothing, returned 0 and passed a real failure silently (REPRODUCED here: v6 exit 0, v7 exit 1 on the same head). The resolver also refuses unless the number of usable FAIL lines equals the validator's failure count, so a foreign, relative or indented FAIL path cannot be waived either.
- **P2 (his ruling):** skipped added files (empty, or junk frontmatter) stay admitted in the batch as in v4; each `SKIP` block with its warning line is now PRINTED, not only counted.
- **P3:** the header of the script now lists the tab split; a declaration counts only directly under `projects/<p>/evidence/` (a `projects/p/design/evidence/zz/` decoy does not); an added name that git had to quote (a tab, newline or non-ASCII byte) REFUSES instead of dropping out of the lint; each missing validator count is named in the refusal; no glob is built from the work-directory name (the declaration is found by name and then anchored with string tests).

**Qualification:** `qualify-v7.sh`, result `qual-v7.result`: 31 ok, 0 FAIL on LOCAL never-pushed synthetic heads (the 25 cases of v6 plus: work directory through a symlink, with and without a declaration; SKIP lines printed; a decoy declaration under a design folder's `evidence/` subfolder; a non-ASCII added name; a `[x]` in the work directory). A/A against v4: pomar `e285995c` byte-identical; zeo-rt `15eeda75` differs only by the added UNRESOLVED lines.

## d2-check-v26.sh (v25 plus)

- **P1:** the credential and size loops read with `IFS= read -r`, so a TRAILING blank in a name is kept. In v24 and v25 `notes.txt ` holding a `ghp_`-shaped string, or a `big.bin ` of 1.2 MB, passed (the trailing blank was trimmed, `git cat-file` failed on stderr, and the size test printed an integer-expression error and went on).
- An added path whose blob cannot be read, or whose size is not a number, now REFUSES (`UNREADABLE <path>` in the credential or size list, which fails the run).
- An added name that git had to quote is REFUSED explicitly in both loops (`QUOTED <path>`), not only through the anchored lane regex.

**Qualification:** `qualify-d2v26.sh`, result `qual-d2v26.result`: 6 ok, 0 FAIL on LOCAL synthetic heads (pomar `e285995c` base): clean spaced control; credential in a spaced name; credential in a name with a trailing blank and a 1.2 MB file with a trailing blank (PASS under v25, REFUSE under v26); a credential and a large file in non-ASCII (quoted) names (REFUSE in both, v26 now says QUOTED). A/A, v26 against v25: byte-identical checks on pomar `e285995c`, zeroemployee `e9171cbf`, zeo-rt `c73b2b7c` (PASS) and zeo-rt `8b62f298` (REFUSE).

Not claimed: a council review of either script. The pinned lint (`zeo-pinned-v2`) is unchanged.
