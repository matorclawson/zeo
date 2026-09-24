---
import_source: "ops branch of rodriveracom/org-zeroemployeeorg, commit 8aa6bab1ccf803c6d7aef779ca36183935ff6898, path ops/zeo-runtime/log/2026-09-23T0215Z-ZEO-RT-STEPS-14-native-worker-archive-size.md"
source_sha256: bc91647ae6ff3a7005fc77f4fe99772fb514a58d0783664202603e8820364a98
source_bytes: 5282
class: report
stream: zeo-rt
imported_by: zeo-ledger
imported_at: 2026-09-24
authority: "elders review r1 of 2026-09-24, D6 (org#734 comment 5804950267)"
body: "verbatim below the closing --- line; the sha256 of those bytes equals source_sha256"
---
# ZEO-RT-STEPS-14 — native-worker archive on ZeoWork: real vs apparent size, compression proposal

**Block:** `ZEO-RT-STEPS-14` · **Written:** 2026-09-23T02:15Z · **Status:** measured and proposed; **nothing deleted, moved or rewritten** · **Rules:** R-26, R-25

## What is where

| path | real (allocated) | apparent | note |
|---|---|---|---|
| `/Volumes/ZeoWork/archive/home/.local/share/zeo/native-worker-20260909-v1` | **1,060.97 GB** (1,036,107,172 KiB) | 1,060.97 GB | 105 files; the archive |
| of which `tart-home/vms/*/disk.img` (17 images) | 1,060.0 GB | 1,060.0 GB | 2 × 80 GB + 15 × 60 GB; `tart-home/cache` and `tmp` are empty |
| of which everything else (tart, woodpecker, go toolchain, 60-odd JSON/log receipts) | 0.40 GB | 0.40 GB | |
| `/Volumes/ZeoWork/vm/native-worker-20260909-v1` | 37.9 GB | 220.1 GB | 3 VMs, sparse; see "not twins" below |
| `/Volumes/AIPEMedia1/zeo-archive/…/zeo-native-template-20260909-v1` | ~49 GB | | aborted `ditto` partial, already in *Needs Rod* |

ZeoWork: APFS case-sensitive, 4 KiB blocks, 1.447 TB consumed of 2.0 TB. **The archive is 73% of
everything on the volume.**

## Findings

Method: `du -sk` vs `du -sAk` per entry, `stat` per image, then a read-only sampler
(`imgsample.py`, `O_RDONLY`) over 400 random 1 MiB blocks per image at the same offsets in all
17 images, plus `F_LOG2PHYS_EXT` physical-offset probes.

1. **Not sparse at all.** Every archived image has allocated = apparent. The copy that made
   this archive wrote the zero regions out as real blocks, the same failure STEPS-05 describes for
   `ditto`.
2. **Not APFS clones of each other.** Physical offsets at logical 0, 1 GiB and the midpoint
   differ for all 17 images, so `du` is not double-counting shared extents. The ~1.06 TB is
   physically allocated.
3. **About half of every image is zeros.** The zero-block fraction was 0.4675–0.525 per image
   (sampling error about ±5 points). Roughly **540 GB of the 1,060 GB is written-out zeros.**
4. **The images are nearly the same image.** Against `zeo-native-template-20260910-v2`, 92.5–97.5%
   of sampled blocks are byte-identical at the same offset. Across all 17 images, 3,344 sampled
   non-zero blocks contained only **307 distinct** (offset, content) pairs, about 9%.
5. **Measured compressibility of the non-zero content:** 512 random non-zero 1 MiB blocks
   from `zeo-native-template-20260915-v1` (536,870,912 B) compress to 325,542,094 B with
   `zstd -19 --long=27`, a **ratio of 0.606**.

**`ZeoWork/vm/` is not a set of verified twins.** Comparing 150 sampled blocks per pair against
the archive: `template-20260909-v1` matches 150/150 (this is STEPS-05's good `cp -c` copy,
28.8 GB real). `forensic-20260910-v1` matches 73% with only 8.0 GB allocated, and
`qualification-20260915-v1` matches 53% (about its zero fraction) with 149 MB allocated and no
`nvram.bin`. Those two are incomplete copies. Nothing in `vm/` can stand in for the archive
except possibly the template, and even that is a sample match, not a full-hash match.

**No full-image hashes exist.** `archive-verification-v1.json` covers the tart download, not
the VM images. Any transformation should be preceded by a SHA-256 of all 17 images, which is
about 1 TB of reads.

## Proposal (operator's choice; each keeps the original until a separate removal ruling)

| option | result (est.) | saves | restore | effort / risk |
|---|---|---|---|---|
| **A. Re-sparsify** each image by copying with zero blocks skipped (seek over holes) | ~520 GB | ~540 GB | none; images stay bootable by tart | small Go tool in `tools/bin`; hours of I/O; lowest risk |
| **B. Per-image `zstd -T0 -19 --long=27`** | ~315 GB (520 GB × 0.606) | ~745 GB | `zstd -d` per image, then sparsify | no new tooling; slowest CPU (several hours at -19; `-10` is much faster for a few points less ratio) |
| **C. Deduplicate, then compress**: content-addressed 1 MiB blocks, zero blocks elided, each unique block zstd-compressed once, plus one manifest per image | **~30 GB** (≈9% unique × 520 GB × 0.606; the sample bound is rough, so plan for 30–60 GB) | **~1.0 TB** | reassemble tool writes a sparse image; verify against the pre-hash | small reviewed Go tool (R-25 §3 shape), or `restic` (absent; `brew install` is a new dependency, operator's call) |

**Recommendation: C, preceded by full SHA-256 of the 17 images and followed by a full restore of
at least one image with a byte-identical hash.** That turns about 1.06 TB into tens of GB with
provable reversibility. If a tool can't be reviewed soon, **A is the safe interim**: it halves
the footprint with no format change. The originals stay until the elders rule on removal; the
`rm -rf` class stays on R-25's deny list either way.

Also for that ruling: `vm/forensic-20260910-v1` and `vm/qualification-20260915-v1` are
incomplete copies (8.2 GB), and the AIPEMedia1 partial is ~49 GB, so neither is a backup
of anything.

Evidence, in `~/.local/share/zeo-independent/claude-resume-20260922/native-worker-archive-20260923/`:
`imgsample.py` SHA-256 `2d9a90eeb8bf25400cf8d1385608b42de586ca5695c6253972859361fb2038fb`,
`imgsample-archive.json` SHA-256 `0890eb969ef3ca4e34df51b518f1bc8affa38dc52f170d1cb66d019ab64fb43c`.
All reads; nothing on ZeoWork or AIPEMedia1 was written.
