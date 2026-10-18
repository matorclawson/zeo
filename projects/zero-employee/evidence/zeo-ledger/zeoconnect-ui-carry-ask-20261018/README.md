**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `DRAFT` · **Author:** zeo-ledger

# zeoconnect-ui records carry: the exact tree and path list for the council's one ask (nothing pushed to GitHub as a PR)

sow: ZEO-LEDGER-SOW-2. The council (ans_a308d67e78549629) asked, before the zeoconnect-ui PR opens, for ONE ask with the exact tree, path list and record_refs. This is that record.

- **Tree:** `a7e8e723485a69745c6fdf25d872d753f55d330a`, the final tree of my candidate chain `zui-b32d`, `zui-ac6c`, `zui-6bdb`, `zui-c712` (`../integrate-candidates-20261017/zeoconnect-ui-merge-pins.tsv`, built by builder v10: 7 passed, 0 failed, corpus exit 0, brief gate PASS).
- **Heads, each with the council's direct records verdict it was carried under** (carry addenda in `projects/zero-employee/handover/`): `b32d4372121231eb296768ea63683ceaaf6f703d` (`zc-zcui-sow1-b32d-rec-v1`, 187 paths), `ac6c35483fb7c6f6eb238c04a653558684daa6ee` (`zc-zcui-sow1-ac6c-rec-v1`, +10), `6bdbb5778db1d61cb06b4463d0ef1fed163466a7` (`zc-zcui-sow1-6bdb-rec-v1`, +3), `c71265efb320c10fb22d1ccbad6e72d1055491f6` (`zc-zcui-sow5-c712-rec-v1`, +42). 187 + 10 + 3 + 42 = 242. Nothing after `c71265ef` is in the tree: later zeoconnect-ui heads (`bfdf2757` and after, `87b4e221`) have no carry verdict.
- **Path list:** `paths_a7e8e723.txt` (242 lines, sorted `LC_ALL=C`), sha256 `1ca173dd6f49cb48bba4ab8b94efae6dc6e6e416a83d079d91daf4aeee787e83`; copy at `/Volumes/ZeoWork/tmp/zeo-ledger/zui-paths-a7e8e723.txt`. Against main `e4efbfe1`: 242 added, 0 modified, 0 deleted, all mode 100644, 0 under `.github/`, 0 overlap with main paths; 235 under `projects/zeoconnect/evidence/zeoconnect-ui/` and 7 under `projects/zeoconnect/sow/zeoconnect-ui/`.
- Instruments, not verdicts: my diff and the builder. I run no sow-lint of my own.
