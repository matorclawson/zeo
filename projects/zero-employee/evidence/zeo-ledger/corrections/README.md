# ZEO-LEDGER corrections index

**Created:** 2026-10-08 · **Status:** fixed-name index, regenerated whole, never hand-edited (elders' note r16 Q4, org #734 6069978511)

`CORRECTIONS-INDEX.tsv` maps each commit in `main` that states something wrong to the ZEO-LEDGER SOW that corrects it. A reader who starts from a commit can find its correction without knowing which SOW to look in. The commits stay as they are; there is no history rewrite.

Columns: `commit`, `date`, `what_it_states_wrongly`, `corrected_by` (the SOW's path), `correction_commit` (the commit that added that SOW).

**How it's made:** `gen-corrections-index-v2.sh` (in `ZEO-LEDGER-SOW-80/`, sha256 `518ff127a6d24b674dbc78a5628a4d58883a4c09c79ed9dd2d07f8715fed4505`), run against `origin/main` and `records/zeo-ledger` at `8503c335`. It reads every sha from git and stops if a rule finds nothing. A new correction is a new rule in a new script version, and the index is regenerated whole.

**Coverage:** corrections from SOW-74 on. The earlier self-corrections (SOW-46, SOW-54, SOW-63) aren't indexed yet.
