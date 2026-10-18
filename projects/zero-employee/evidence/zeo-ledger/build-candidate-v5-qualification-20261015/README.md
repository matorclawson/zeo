**Created:** 2026-10-15 · **Last-updated:** 2026-10-15 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# build-candidate-v5 and its qualification (2026-10-15)

`build-candidate-v5.sh` is `build-candidate-v4.sh` with ONE change, approved by the Architect (`ans_4add5fc32ee55611`, option A, asked for by zeo-rt#598): a per-file lint failure of an ORIGINAL file is tolerated only through a hash-bound successor declaration, as `d2-check-v24` does for checksums. The original failure stays in the report and is counted as "superseded", never as passed. Originals are never edited.

## Declaration grammar (exact)

A file named `SUPERSEDES-LINT-<first 12 hex of the sha256 of the ORIGINAL file's bytes>.tsv` anywhere under `projects/*/evidence/` of the candidate tree. Exactly three lines, no blank lines, tab separated:

1. `supersedes-lint <64 hex: sha256 of the original file's bytes>`
2. `original<TAB><repo-path of the failing original, exactly as the lint reports it>`
3. `successor<TAB><repo-path><TAB><64 hex: sha256 of the successor's bytes>`

The successor must be a regular file (not a symlink), a different path from the original, with no `..`, characters `A-Za-z0-9._/@+-` only, hash to the stated value, be one of the added files this run linted, and itself have PASSED the lint. Anything else leaves the failure UNRESOLVED and the script exits 1, as v4 did. When there is no failure the output is byte-identical to v4.

## Qualification (by zeo-ledger on matorclawson, local synthetic heads, nothing pushed)

- **A/A against v4:** on pomar `e285995c` (no failures) `corpus-and-schema.txt` is byte-identical; on zeo-rt `15eeda75` (one failure) v4 and v5 both exit 1 and v5 adds only the line `UNRESOLVED: ... (no SUPERSEDES-LINT-3c427f53dca8.tsv declaration)` and the counts line.
- **13 cases** (`qualify-v5.sh`, result `qual1.result`: 13 ok, 0 FAIL), each a zeo-rt `15eeda75` base plus one declaration: control (valid; superseded 1, the script goes on to the corpus, brief and doctrine checks and exits 0), no declaration, wrong header hash, original row names another file, successor hash wrong, successor is the original, successor missing, `..` in the successor path, successor not an added file, successor itself fails the lint, four lines, extra field, malformed successor row. The control's successor is another existing, passing design file, used only to prove the mechanics; it is not a claim about zeo-rt's v2.

Not claimed: any PASS for any real head with a declaration (none exists yet); a council review of v5. The pinned lint (`zeo-pinned-v2`) is unchanged and decides what passes.
