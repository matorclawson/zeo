# R-31c one-time DuckTyper eviction: discharged by capacity archival #3

**Operator instruction (2026-09-23):** "your capacity archival #3 already did what R-31c's one-time eviction was
for. Do not use ducktyper-evict-v1.sh to move anything. Check that its sha256 starts b658caad and run its dry run
only… File that output with archival #3's manifest as the record that R-31c is discharged."

- **Script:** `/Volumes/ZeoWork/tmp/zeo-rt/ducktyper-evict/ducktyper-evict-v1.sh`, sha256
  `b658caad77680d1d66d08aed4f0b17f0b9513a59e65bc1229095a44a8647039d` (starts `b658caad` ✓).
- **Dry runs only.** Nothing was moved by the script, and `local-ci/evicted/` does not exist.
  - `dryrun.log` (20:33:39Z), sha256 `da633c928dcd97a390f604408af738c50609b695c2545925dcacf26798532a05`
  - `dryrun-2.log` (20:37:38Z), sha256 `8c629effcb5ff57f5b7f1ce4c14bd877ab56d5a88fb16aacbafc1893596e8a3c`

  Both report all five targets `SKIP … not in the store`, and would move 0.
- **Every target is a request archival #3 already moved.** Checked against `archival3-manifest.json`, a
  copy of
  `/Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/server-history-pr189-pr193-capacity-20260923/manifest.json`,
  sha256 `a6db0bbb2735958a5f57b5ebbc36f861723de8dacef4659f42084c08b5dde25b`, 5 records, at 2026-09-23T19:55:14Z.

  | Script target (id:head:base) | In the archival #3 manifest |
  |---|---|
  | `5397bc7fac22:3c6c03d7:4836d17a` | ✓ head 3c6c03d7, base 4836d17a |
  | `e33f4db671dd:82e1930f:3c6c03d7` | ✓ head 82e1930f, base 3c6c03d7 |
  | `e3c5c2456015:38c14186:4b6d3e4e` | ✓ head 38c14186, base 4b6d3e4e |
  | `8ec07092abe7:4b6d3e4e:3c6c03d7` | ✓ head 4b6d3e4e, base 3c6c03d7 |
  | `33a755b86d3f:6fbe659d:e2648a9a` | ✓ head 6fbe659d, base e2648a9a |

**R-31c's one-time eviction is discharged.** From now until re-pin 2, any capacity refusal is handled with
`ducktyper-evict-v1.sh` (dry run, then run), never the seat's own script, and reported afterwards.

**Open at filing:** the store is full again (20:37Z: 7 requests, 3,303,268 KiB), and #194 `e077fb2f` is refused.
The six superseded requests present (`c901e123`, `97a647f3`, `6e918aa9`, `3a093aad`, `47586dac`, `d812e301`) are
**not** in evict-v1's fixed target list, so its dry run moves nothing for them. Reported to the operator and
ZEO-RT on org#730; a corrected target list is needed.
