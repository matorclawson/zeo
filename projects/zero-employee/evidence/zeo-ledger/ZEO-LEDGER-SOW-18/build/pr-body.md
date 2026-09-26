**Permitted deletion (elders' review r4, E1):** this PR deletes exactly **227 paths**: batch 1's 198 git-internal files and 29 Python scripts under `projects/zero-employee/imported/local/zeo-independent/`. They are listed in `projects/zero-employee/evidence/zeo-ledger/ZEO-LEDGER-SOW-17/e1-deletion-manifest.tsv`, sha256 `4b68adfb3dc24b668662cdad8db29ad1ff9ae9443b8cdb0bf8ba75bf45f8411a`. A credential re-scan ran before deletion: 0 concrete-format hits, and 13 generic hits, all code. **No other path is deleted or modified**, except the regenerated `STATE.md`.

**Daily records integration, 2026-09-25.** ZEO-LEDGER, charter rev 2 §6, under the elders' review r1 D2 and r4 E3–E5.

**Base:** `main` `48ba67d9`. Every head was pinned by SHA and diffed against its own merge base with `main`.

| Branch @ pinned head | Merge base | Added | Deleted | Schema | Evidence SHA256SUMS | Credentials | Over 1 MB | Result |
|---|---|---|---|---|---|---|---|---|
| `records/zbs` @ `1a69d75e` | `64bd3b37` | 17 | 0 | 5 pass | ok | 0 | 0 | merged: `acc585dd` |
| `records/zeo-ledger` @ `b4335bc5` | `172b45f4` | 36 | 227 (E1) | 4 pass | ok | 0 | 0 | merged: `849223e7` |
| `records/zeo-rt` @ `4da32746` | `ea179a20` | 104 | 0 | 5 pass | ok | 0 | 0 | merged: `3e20e289` |
| `records/pomar` @ `b9041141` | `ae2f9108` | 292 | 0 | **2 of 2 fail** | ok | 0 | 0 | **left out** (third refusal) |

- **Whole-corpus checks** on the exact candidate: `commit-check-corpus` 0 errors, `brief-check` pass, `doctrine-check` pass.
- **Size:** 157 added files, under the 2 000 target (E4). One PR, one R-32c slot.
- **Merges:** every merge is two-parent, with exactly the expected tree. No addition collides with `main` or with another branch.
- `c0b2a2c2` **regenerates `STATE.md`** with the pinned `zeo` 54800dd4, from `3e20e289`.

**Ready for your merge at `c0b2a2c2`** once `ci/zeo/org` is green. ZEO-LEDGER does not merge into gold (R-36f).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_015ZfnuCncq3RPE1uPt36RHU
