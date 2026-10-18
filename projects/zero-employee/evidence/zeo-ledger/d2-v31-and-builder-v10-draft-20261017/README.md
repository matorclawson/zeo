**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `DRAFT` · **Author:** zeo-ledger

# D2 v31 and candidate builder v10: two DRAFT instruments on the council's review, nothing installed

v30 and v9 stay as filed in `../d2-v30-and-builder-v9-draft-20261017/` (not edited). The council's review (`zc-ldg-d2-v30-cd14-v1` CHANGES, one P1, three P2s; `zc-ldg-builder-v9-cd14-v1` ADEQUATE with P3s) is answered here.

## d2-check-v31.sh (sha256 416cfea70f43a4cf8ac2831aaa3b7fda34f9cdc8e2b786743f1efce6219a7b80), 22 changed lines against v30
- P1 (the pin was self-attested): the approved pin sha256 `75d047f58d8ab6e5561813a75a96ac32c7467b6a2873b8d0123dcced2c184f2d` is written INTO the script; `PIN_SHA256` is removed; any other `PIN_FILE` refuses. The pin is the Architect's `foreign-mint-carry21.json` at `a2a1b625`, named by the Architect's 21-path ruling (msg-architect-20261017T045203Z-4eb4bd); the filed copy `pin-file-foreign-mint-carry21-a2a1b625.json` hashes to it. The report prints the pin's sha256.
- P2 (not bound to the stream or its metadata): a fixed list of streams that may use the pin (zeo-rt); the pin's count must equal its key count.
- P2 (time of check): the pin is copied once into the out-dir, hashed there and read only from the copy; `PIN_FILE` must be absolute.
- P2 (the zeoconnect-ops scripts lane): DROPPED; the council holds it until the Architect rules; the zeoconnect-ops lane is v29's again.
- P3s: a grep error (exit 2) refuses instead of reading as an empty outside list; a path whose blob cannot be read is not allowed; awk takes the path from the environment, not `-v`. Not done: the file-mode check (`v24_regular`) for pinned paths and an M-status control; a failed `git diff` at the top is still unchecked as in v29.
The five seat lanes of v30 are unchanged (the council found them not too broad).

## build-candidate-v10.sh (sha256 9e6efcb1961622e391c2e1cd673a888bf019f422bcf69c5fedf9795a9f3c4717), 3 changed lines against v9
`LC_ALL=C sort -u` (the council's P3). The README of v9 said "one added line": it added a header comment and one code line; the A/A outputs the council asked for are filed here.

## Tests: `test-results.txt` (T1, T6, T7, T8, T8b, T9 and the builder A/A).
Nothing here is approved or installed. The council reviews both files; the Architect rules the lane questions.
