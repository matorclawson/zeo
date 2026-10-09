# Runtime remote branch reconciliation — 9 October 2026

**Completed:15→1 remote branches; only main remains at8ab0e44ce54bc0a82c1a5eafbdd3c9040c354b85.** PR238 is actually merged. There is no open Runtime PR or unmerged current RT session branch; create a new active branch when the next source slice starts.

Rod's new instruction authorises remote branch reconciliation. All14 historical heads are unchanged since the earlier source-level inventory; its assessed main4ff4e3b6 is ancestor of current main. The same444 distinct outside-main commits remain. Their old branch names are unnecessary for development; their history is still useful for recovery and selective owner review. Existing retention has been satisfied by exact named archival Git refs, not by discarding that history.

Every former branch has an exact-tip lightweight Git tag under `archive/branches/20261009/<original-branch>`. These are pointers to objects already on GitHub, not encrypted archives, private backups, new code, a merge, a release or deployed runtime. No release tag was moved. All previous tags are unchanged. Archived workflow triggers were inspected: version-release tags are v*, native publication is manual, and current Woodpecker is main push/PR/manual; archival names match none of those release triggers.

| Retired branch | Outside-main commits | What remains useful |
|---|---:|---|
| `archive/filing-zero-employee-go-execution-briefs` | 3 | Records / roadmap; exact history preserved in its corresponding tag. |
| `archive/pr30-draft` | 9 | Duplicate patches; exact history preserved in its corresponding tag. |
| `master/zam1/zeo-app-playground-a0p-20260902` | 2 | App / packaging history; exact history preserved in its corresponding tag. |
| `master/zam1/zeo-app-playtest2-candidate` | 1 | Merge topology only; exact history preserved in its corresponding tag. |
| `master/zeo-unified-operator-20260909` | 1 | Duplicate App patch; exact history preserved in its corresponding tag. |
| `principal/console-terminal-v6-20260915` | 4 | Duplicate runtime patches; exact history preserved in its corresponding tag. |
| `principal/operator-channel-acts-20261002` | 2 | Implemented; exact history archived; exact history preserved in its corresponding tag. |
| `principal/rt-retired-worktree-histories-20261007` | 413 | Recovery preservation — retain; exact history preserved in its corresponding tag. |
| `release/v0.8.0` | 2 | Duplicate release / topology; exact history preserved in its corresponding tag. |
| `sparring/zes2/zeo-release-v0.12.0-20260831` | 1 | Legacy fix; Go successor present; exact history preserved in its corresponding tag. |
| `sparring/zes7/commit-check-batch-20260906` | 2 | Legacy fix; Go successor present; exact history preserved in its corresponding tag. |
| `stream/zeo-app-vq1-release-fix/sows04` | 1 | Merge topology only; exact history preserved in its corresponding tag. |
| `stream/zeo-app-vs0/sow-01` | 1 | Unfinished App experiment; exact history preserved in its corresponding tag. |
| `zeo-ledger/msg-5` | 4 | Duplicate LEDGER patches; exact history preserved in its corresponding tag. |

The recovery archive retains413 commits and44 lineage heads, including both exact dirty team snapshots. Keep this provenance and selectively review current gaps rather than merging the entire old tree. The unfinished inference prototype needs App's owner review if still wanted; its digest-before-loader regression is potential salvage, but synthesis/authenticated IPC/signing were not completed. The two historical Go briefs belong in LEDGER's historical records review, not as fresh execution instructions. The legacy Python fixes already have reviewed Go counterparts; duplicate patch and merge-only heads do not need separate active branches. Full contents and patch mapping remain in the earlier branch inventory, with fresh current-main per-path blob comparisons in this report directory. Whole-patch equivalence never claims exact commit ancestry or current live acceptance.

Preservation was verified before removal: a fresh independent bare Git database fetched only current main and all14 archival tags from the real provider (no local source, alternates or old object database). Exact tip/tree checks, each outside-main commit set and strict full fsck PASS; all444 unique commits and both snapshots recovered. All24 original dirty/untracked file SHA256s were rechecked against their committed snapshot blobs. The temporary bare proof database was removed only after proof; no working checkout was created or removed.

GitHub conditional updateRefs used force:false, exact old tip guards and exact no-change archival tag guards in one atomic retirement operation. Provider readback confirms only unchanged main; all previous/new tags are unchanged. No protection or hook was changed. [GitHub's documented atomic ref semantics](https://docs.github.com/en/graphql/reference/git#updaterefs) support these guard checks. No tests/builds, source merge, credential inspection, private transcript upload, service action or runtime admission occurred for branch cleanup.

Recovery when needed: fetch `refs/tags/archive/branches/20261009/<original-branch>` from origin and create a new local branch from FETCH_HEAD. This restores the exact historical head and ancestry; it does not grant its obsolete source or packets execution authority.

Local receipts: assessment-before.json, retirement-manifest.json, archive-tag-provider-readback.json, independent-recovery-proof.json, exact-recovery-file-proof.json, conditional-retirement request/response and retirement-completion.json. Original recovery backups, worktrees and historical reports remain intact. LEDGER receives the remote add-only records head and exact-tag manifest; its secondment/records integration/live deployment ownership is unchanged.
