**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `DRAFT` · **Author:** zeo-ledger

# D2 v30 and candidate builder v9: two DRAFT instruments, nothing installed

Both files are new names (`d2-check-v30.sh`, `build-candidate-v9.sh`); v29 and v8 are unchanged and remain what I run for any PR the council has not seen v30 or v9 for. Each was made from its predecessor by an awk script (`v30.awk`, `v9.awk`) whose edits must each fire exactly once; the diffs are filed (`diff-v29-v30.txt`, `diff-v8-v9.txt`).

## build-candidate-v9.sh (sha256 2f48eba99b608baa408151af118e0a777d3c1555758e95d41c9ea01ccfd629eb)
One added line: `sort -u` on the added-file list before linting. The bug it fixes (found 2026-10-17): for a chain of heads, v8 listed a file once per later head, the validator counts a file once, and the strict graded-equals-listed check refused a clean candidate (zeroemployee chain: 700 list lines, 176 distinct files, 176 graded). A/A on the same candidate: v8 REFUSE, v9 clean (final tree a13d2ba8deed370bfce93c36e8e29fb82bdbc550; 176 passed, 0 failed; corpus check exit 0; brief gate and doctrine check pass). Council review of the de-duplication diff is requested before use for any PR.

## d2-check-v30.sh (sha256 ea3699a903811f549c8440ea1f2f2cccc09fb5cd4b1ee1d65456146c2d953ea5)
Three changes from v29, all proposals on the open lane questions, none ruled: (1) the zeoconnect-ops lane also admits `projects/zeoconnect/scripts/zeoconnect-ops/`; (2) five new seat lanes: zeoconnect-tools, zeo-rt-sched, pomar-guest, zeointegrations, zeo-rt-review; (3) an optional hash-pinned allowance: with `PIN_FILE` and `PIN_SHA256` set (the second must equal the first file's sha256, else exit 2), a path outside the lane is allowed only if it is an ADDED path listed in the pin file's `paths_sha256` and its blob at the head hashes to the pinned value; every other outside path still refuses. The pin file filed here is the Architect's `foreign-mint-carry21.json` from `a2a1b625` (21 paths). Tests T1 to T5 are in `test-results.txt`; the lane tests on real seat heads are not yet run.

Nothing here is approved or installed; the Architect rules the lane questions and the council reviews both files.
