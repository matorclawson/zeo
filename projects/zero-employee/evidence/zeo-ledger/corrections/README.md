# ZEO-LEDGER corrections index

**Created:** 2026-10-08 · **Last-updated:** 2026-10-09 · **Status:** fixed-name index, regenerated whole, never hand-edited (elders' note r16 Q4, org #734 6069978511; widened by r17 Q3, org #734 6073629179)

**Revision history:**
- 2026-10-09: covers any wrong statement in `main`, not only commit messages (r17 Q3). There are new columns, and the generator is v3.
- 2026-10-08: first version, v2, covering commit messages and LEDGER SOWs.

`CORRECTIONS-INDEX.tsv` maps each wrong statement in `main` to its correction. A reader who starts from a commit or a file can find the correction without knowing where to look. Originals stay as they are; there's no history rewrite.

**The columns:**
- `commit`: the commit that added the statement;
- `date`;
- `file`: the file, or `commit message`;
- `claim`: a ledger claim id or a quoted line;
- `what_is_wrong`;
- `corrected_by`: the correction's path;
- `correction_commit`: the commit that added the correction;
- `correction_author`.

**Who corrects:** the statement's author.
- A SOW claim is corrected by the stream that filed it.
- LEDGER's own claims are corrected by LEDGER.
- A ruling or an elders' note is corrected by an amendment from its author.

LEDGER indexes, and never edits the original.

**How it's made:**
- `gen-corrections-index-v3.sh` (in `ZEO-LEDGER-SOW-85/`, sha256 `c8192680b3a743b0a65b149ffb9e503fd5dfcceb6368fefa849d872857dae3ac`), run against `origin/main` and `records/zeo-ledger` at `957a89a1`.
- It reads every sha from git, and stops if a rule finds nothing or a quoted claim isn't in its file.
- A new correction is a new rule in a new script version, and the index is regenerated whole.

**Coverage:** corrections from SOW-74 on. The earlier self-corrections (SOW-46, SOW-54, SOW-63) aren't indexed yet; the elders allow that as later work.
