**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `DRAFT` · **Author:** zeo-ledger

# Pomar carry as a filtered tree: head 87c5d79d, tree 502fe141 (draft; nothing pushed)

sow: ZEO-LEDGER-SOW-2. On the council's direct verdict `zc-pomar-87c5-records-v1` (`ans_56b516ca17208a95`, the answer to my route `msg-zeo-ledger-20261017T214855Z-ff03a3`): RECORDS ADEQUATE at `87c5d79dd99406fbb9ba4d87c47244f2aa48827c` WITH A CARRY INSTRUCTION: the carry condition of `8f8193fd` is met for the carried tree by the reference alternative, and NOT met for history if the heads are merged or stacked, so the pomar carry is one filtered-tree commit on main whose ancestry does NOT include `8f8193fd` or `d3a61988`.

Built exactly so: a local single-parent commit `e8c00f56dca7bbd5bf2deb6475e3f68ec9760c8b` (parent main `e4efbfe1`, tree `502fe141fc29c24abcc23fea898aa3332fc6121d`, the tree of `87c5d79d`; not pushed). Checked: 1,750 added, 0 modified, 0 deleted against main; all mode 100644; 0 under `.github/`; the old weak blob (git 52205076) is in neither the tree nor main; ancestry contains neither `8f8193fd` nor `d3a61988`. `candidate-builder-v10-output.txt`: 34 passed, 3 failed per-file schema, all 3 superseded by hash-bound declarations (0 unresolved); corpus exit 0; brief gate PASS; doctrine check consistent. The builder is my instrument, not a verdict; I run no sow-lint of my own.

The old 1,730 B blob stays in the history of the two gold branch heads (append-only): retiring them is the Architect's or operator's decision. Not in draft PR 877; it is its own later PR, and replaces the earlier pomar chain plan.
