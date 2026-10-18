**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `DRAFT` · **Author:** zeo-ledger

# api-push-records-v19: v18 plus the Architect's two required changes, never run against GitHub

sow: ZEO-LEDGER-SOW-203

Written on the Architect's review of v18 (`REVIEW-zeo-ledger-push-v18-2f8295f3-2026-10-17.md`, sha256 `7ae36bda9c891bf5cf5c40370f06d9a67b13310b45d7bf93a62fa03c65e00c30`): approve with changes, a v19 with C1 and C2, then a diff-only re-review and the council's verdict on the same bytes. v19 is a new file; v18 (sha256 `2f8295f365378a9658ace40babc2dd4a347f3f4f85e07379207d53a9e46276ea`) stays unchanged. v19 sha256: `6c4d35683a973352de060bf3b22202518b626d5a3e2bc67174622c2af4a6dd73`, 110 lines. The installed copy is `/Volumes/ZeoWork/tmp/zeo-ledger/api-push-records-v19.sh`.

## The diff from v18 (diff-v18-v19.txt: one header comment line and four code lines)
- C1: `[ "$#" -ge 1 ] || { echo "REFUSE: no commits given (v19 C1)"; exit 1; }` straight after the argument parse, so an empty commit list refuses before a temporary directory is made or any call is sent.
- C2: right after `TMP` is created, `cp "$WRAP" "$TMP/gh-wrapper-v14.sh"`, a re-hash of the copy against the pinned `b213142e…` (refuse otherwise), and `WRAP=$TMP/gh-wrapper-v14.sh`, so every later call uses only the private copy. The original check on the path stays. The wrapper has no sibling or $0 dependency, so relocating it is safe (grep).

## Tests run (offline only; no GitHub call was made)
- T1 `records/zeo-ledger` refused; T2 `zeo-ledger/org-fix-x` refused; T3 `WRAP=gh-ledger-v8.sh` refused with the not-approved-v14 message; T4 the installed wrapper hashes to `b213142e…`.
- T5 (C1) no commit argument: `REFUSE: no commits given (v19 C1)`; the count of apipush7.* directories is unchanged before and after.
- T6 (C2) the script's own three lines run in a harness: normal, WRAP points into the private directory and the file exists; with a shadowed cp that appends a byte after copying (the swap the review worried about), it refuses: `REFUSE: the private copy of the wrapper does not hash to the approved v14 … (v19 C2)`.

## Not done, on purpose
- N1 (pin the deletion checker) and N2 (a trap cleanup): the review says no change needed for v19, so I left them out to keep the re-review a diff of exactly C1 and C2; they are for a later version. For information: 789 old apipush7.* directories sit under /Volumes/ZeoWork/tmp/zeo-ledger from earlier runs (N2); I have not deleted them.
- N3 is a condition on the integrate commit I will build, not on this script: its message will list every integrated stream as `<repo>@<sha>`.
- Untested, as for v18: multi-parent and signed-commit refusals and the create-then-fast-forward pair, which need a reachable fork branch; left for the first controlled run after approval.
