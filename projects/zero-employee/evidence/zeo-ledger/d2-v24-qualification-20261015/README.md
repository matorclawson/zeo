**Created:** 2026-10-15 · **Last-updated:** 2026-10-15 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# d2-check-v24 and its qualification (2026-10-15)

`d2-check-v24.sh` is `d2-check-v23.sh` with ONE change, approved by the Architect (`ans_136f7e2ed24e6619`, read by zeo-ledger in zeo-rt's record copy `sow576-20261015/architect-exact-ruling.txt`, sha256 d8b44ad4f04bd7aa1b472d0a7031d5cb41d8090ae5c9a23f61f0f90c8c054b9c; the proposal was `ans_a67c534bb9997287`): a folder whose ORIGINAL `SHA256SUMS` has failing lines may pass only through an append-only successor marker. The original failures are never turned into "ok": the report says `superseded=<n>` and lists each retained failing line. A missing, wrong, malformed, extra or incomplete marker refuses. Original manifests are never edited.

## Marker grammar (exact)

Same folder as the original `SHA256SUMS`. File name `SUPERSEDES-SHA256SUMS-<first 12 hex of the sha256 of the original SHA256SUMS blob at the head>.tsv`. Tab separated, no blank lines, no comments.

- Line 1: `supersedes-sha256 <64 hex: sha256 of the original SHA256SUMS blob at the head>`
- `tracked<TAB><orig-line-no><TAB><sha256><TAB><repo-path>`: `repo-path` is a repo-root path, a regular file Git object at the head (mode 100644 or 100755), never absolute, never containing `..`, characters `A-Za-z0-9._/@+-` only; its blob sha256 must equal the row sha256, which must equal the sha256 of the original line. Exactly 4 fields.
- `omitted<TAB><orig-line-no><TAB><sha256><TAB><claimed-path><TAB><note-repo-path><TAB><note-sha256><TAB><ruling-repo-path><TAB><ruling-sha256>`: exactly 8 fields. `claimed-path` equals the path in the original line (compared as text, never opened). The note blob hashes to `note-sha256` and contains the original manifest sha256 and the exact original line. The ruling blob hashes to `ruling-sha256` and has a `from: architect` header line. The Architect's ruling admitted exactly two omissions (sow536 line 2, sow546 line 1); the checker itself does not know them, it checks the binding.
- Every failing original line is covered by exactly one row, and no other line number may appear.

## Qualification (what was run, by zeo-ledger on matormini)

1. **A/A on real heads:** v24 against v23 gives byte-identical `checks-*.txt` on zeroemployee `9845c4ed` (PASS) and pomar `e285995c` (PASS); on zeo-rt `8b62f298` both REFUSE and v24 only adds one `successor refused: no successor marker <name>` line per failing folder.
2. **Positive:** a LOCAL synthetic head (zeo-rt `063af884` plus the 13 markers generated from zeo-rt's `SUCCESSOR-OWNER-INTAKE.json` with this grammar; never pushed) gives PASS, 13 `superseded=`, 35 `retained-failure` lines, 2 `OMITTED`.
3. **Negative, 21 cases** (`qualify-v24.sh`, outputs graded by `eval-qual-v1.sh`; `qual2.regraded.txt`: 22 ok including the control): no marker, wrong header hash, line not failing, duplicate row, row sha flipped, `..` path, absolute path, directory, missing path, other file, extra field, unknown kind, blank line, no rows (incomplete), omission with wrong note sha / wrong claimed path / note for another manifest / ruling without `from: architect` / wrong ruling sha / omitted row written as tracked / omitted with missing fields. Plus one extra case run by hand: a tracked row pointing at a symlink object refuses. The first qualification run printed 19 failures that were a glob bug in the harness (empty markers), not checker behaviour; it was rerun after the fix, and the second run's reason lines carry a `row N:` prefix the harness assertion did not allow for, hence `eval-qual-v1.sh` regrades the SAME stored outputs. Nothing was edited to make a case pass.

Not claimed: any D2 PASS for any real head (none has a marker yet); that the checker covers marker files that are themselves edited after the fact (it reads the head's bytes only); the 84 evidence folders without a `SHA256SUMS` stay warnings, as in v23.

## The 13 markers zeo-rt needs (manifest path, original manifest sha256, marker basename)

See `marker-names-13.txt`.
