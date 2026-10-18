**Created:** 2026-10-15 · **Last-updated:** 2026-10-15 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# build-candidate-v6 and d2-check-v25 (2026-10-15)

## build-candidate-v6.sh

The answer to the Architect's REQUEST CHANGES on build-candidate-v5 (`msg-architect-20261015T062142Z-9b1226`). v5 is not edited; v6 is built from v4 again. The successor-declaration approved in `ans_4add5fc32ee55611` is kept; the review's findings are fixed:

- **P1-a (fail closed):** the validator's exit code is kept. The per-file lint runs ONCE over the added files passed as an array (a name with a blank or newline cannot split it). Exit 0 is accepted; exit 1 only when the summary agrees with the output: exactly one summary line, failed equals the number of `FAIL:` lines, cannot-grade is 0, and passed + failed + cannot-grade + skipped equals the number of files given. A batch that lints nothing (a path that no longer exists stops the validator with status 2 and no FAIL lines; v5 passed it silently) now refuses. Any other exit refuses. The skipped count sums EVERY `N skipped` clause (the validator can print several).
- **P1-b:** a successor must pass the lint ALONE: validator exit 0 and a summary of exactly `1 passed · 0 failed · 0 cannot-grade` with nothing skipped. An empty file (`1 skipped (no frontmatter)`) or one with junk frontmatter (`1 skipped (pre-schema block)`) no longer waives a real failure; both were observed with the pinned validator.
- **P2:** the declaration must be exactly three lines each ended by a newline (checked two ways: `awk` line count and `wc -l`), no CR; the failing-list is built with shell pattern matching, not `sed` on the work-directory name, so a `#` in the path cannot break it.
- **P3:** declarations are looked for under `projects/*/evidence/` exactly, a second declaration for the same original refuses, a trailing tab or extra field refuses, the successor sha256 must be 64 lowercase hex, and a symlink in ANY component of the successor path refuses.
- **Found while qualifying (not in the review):** v4 and earlier cut the list of added files at the first blank in a name (`awk` with the default separator on tab-separated `git diff --name-status`), so a design, SOW or ruling file whose name holds a space was never linted. v6 splits on the tab. For lists without such a name the output is byte-identical to v4.
- One behaviour difference from v4: an EMPTY list of added files prints a note and continues instead of aborting.

Grammar of the declaration, exactly as in `build-candidate-v5-qualification-20261015/README.md`, with the stricter rules above.

**Qualification:** `qualify-v6.sh`, result `qual-v6.result`: 25 ok, 0 FAIL on LOCAL never-pushed synthetic heads (zeo-rt `15eeda75` base): the 13 v5 cases plus missing path in the list, blank in a name (the file is verifiably in the lint list and graded), empty successor, junk-frontmatter successor, no final newline, `#` in the work directory, trailing tab, short successor hash, duplicate declaration, CRLF, symlinked folder in the successor path, and a control with two different skip reasons. A/A against v4: pomar `e285995c` byte-identical; zeo-rt `15eeda75` (one real failure) differs only by the added UNRESOLVED lines. Two drafts were corrected before release after matrix failures that I found: the skipped parse (it read only the last `skipped` clause and refused wrongly) and the blank-in-name list; one harness case that had passed without adding the spaced file (git splitting the path) was fixed and rerun.

## d2-check-v25.sh

The same blank-splitting flaw is in d2-check-v23 and v24: `awk '$1=="A"{print $2}'` on the tab-separated diff cut a name at its first blank, so for a file whose name holds a space the credential scan, the 1 MB limit and the evidence-folder `SHA256SUMS` check looked at a path that does not exist and passed silently. (The lane check uses `cut -f2` and was not affected.) v25 splits on the tab in all three places and reads the evidence-folder list with `while read`. Nothing else changes from v24.

**Qualification:** `qualify-d2v25.sh`, result `qual-d2v25.result`: 4 ok, 0 FAIL on LOCAL synthetic heads (pomar `e285995c` base): a clean spaced file passes in both; a fake `ghp_`-shaped string in a spaced file, a 1.2 MB spaced file and a spaced folder with a wrong `SHA256SUMS` each PASS under v24 (the hole) and REFUSE under v25. A/A, v25 against v24: byte-identical checks on pomar `e285995c`, zeroemployee `afde6ca0`, zeo-rt `c73b2b7c` (PASS) and zeo-rt `8b62f298` (REFUSE). **Impact check:** none of the 166 D2 runs zeo-ledger kept under `d2-runs/` added a file with a blank in its name, so no earlier D2 result is changed.

Not claimed: a council review of either script. The pinned lint (`zeo-pinned-v2`) is unchanged.
