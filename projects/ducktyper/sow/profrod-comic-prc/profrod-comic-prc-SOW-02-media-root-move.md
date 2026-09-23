# profrod-comic-prc SOW-02: move the media root to AIPEMedia1 (org#730 Amendment 4, M1)

**Created:** 2026-09-24 · **Status:** DONE for the interactive side (2026-09-24T00:42 BST); no launchd job to switch · **Authority:** org#730 Amendment 4 M1, operator decision 2026-09-24. "Report afterwards; this needs no further go-ahead."

## Destination (stated before the copy)

`/Volumes/AIPEMedia1/code/zeroemployeeorg/SA_Media`

**Why this path:** AIPEMedia1's only media tree is `AIPE/`, which belongs to another project's video library. `code/zeroemployeeorg/` is R-26b's designated home for this org's workloads, and it already holds the ducktyper repo and worktrees. A sibling `SA_Media` keeps the vault next to its only consumer. The volume has 350 GiB free; the root is 45 GiB.

## Inventory (read-only, 2026-09-24)

- **Root:** `/Users/rodbot/Documents/SA_Media` on the internal Data volume. 45 GiB, 48,853 files, 166 symlinks. A sha256 manifest is taken before the copy.
- **`SA_MEDIA_ROOT` homes:**
  - `ducktyper/.env` (primary checkout). Every worktree `.env` symlinks to it except `eyes`.
  - `ducktyper-worktrees/eyes/.env`, which symlinks to `/Users/rodbot/code/zeroemployeeorg/ducktyper/.env` (the pre-R-26 internal checkout). That file carries its own `SA_MEDIA_ROOT` line.
  - `~/.zshrc:79` `export SA_MEDIA_ROOT=…`. A process-environment value takes precedence over a `.env`, so this is a live second home.
- **Links into the root:** 7 vault links (`packages/assets/public/{media,anchors,compiled,music,recordings,sfx,fonts}`) in the primary checkout and each of 11 worktrees. They are re-made by `dt link-media && dt link-fonts`.
- **Links inside the root:**
  - 153 absolute self-references (`tmp/episode-runs`, `tmp/hud-runs`, `tmp/rasa-episode-full-render-20260823`, `rigging/dtp3-20260908`, `rigging/dtp4-20260909`, `recon/agent-eyes-review-20260920`);
  - 10 to `node_modules` in the old internal checkouts;
  - 1 to a uv Python build;
  - 2 relative.
- **launchd:** no plist under `~/Library/LaunchAgents`, `/Library/LaunchAgents` or `/Library/LaunchDaemons` references the media root. **No launchd job reads it**, so step 4 has nothing to switch at the screen.
- **CI:** the ducktyper CI runtime references the root only as recorded data (`lab-real-demo-*.json`), not as configuration.
- **Code:** no committed code path hard-codes the root. The key is read from the environment.

## Procedure (M1 steps)

1. **Quiet window:** no render or CI execution reading the media root. Checked with `ps` and `lsof +D` on the root before the copy.
2. `rsync -a` to the destination, keeping symlinks as symlinks. Then compare the file list, the sha256 of every regular file, and every symlink target: all equal, or stop.
3. **Switch, as a named step after the equality proof:**
   - Retarget the 153 self-referencing links in the *copy* to the new root. The old-to-new target of each is recorded, and each is proven to resolve to a file with the same sha256.
   - The 13 others are left untouched and listed.
4. Update `SA_MEDIA_ROOT` in both `.env` homes and in `~/.zshrc` (backed up first). Re-run `dt link-media && dt link-fonts` in every checkout. Render 973/975/999 and prove the output byte-identical to renders from the old root.
5. Rename the old root to `SA_Media.moved-20260924`, with a pointer file naming the new path. Nothing is deleted.

## Result (2026-09-24)

**Quiet window: 2026-09-23T23:27:26Z to 23:38:14Z** for the copy, and on through the switch (step 3) to the byte-identity renders (~23:41Z). No render or CI execution read the media root: `ps` showed no render processes, and `lsof +D` on the root was empty before the copy and again before the rename.

1. **Copy.** Source manifest, `rsync -a` (symlinks kept as symlinks), destination manifest. **Equal**: 48,853 files by sha256, 166 symlinks by target, 4,232 directories.

   | Manifest | sha256 |
   |---|---|
   | files | `b376463c…68b6` |
   | links | `a908cb71…bbc1` |
   | dirs | `aca7eaed…57b6a` |

   Scripts and manifests: `/Volumes/AIPEMedia1/code/zeroemployeeorg/SA_Media.m1-manifests-20260924/` (`SHA256SUMS`). The link list, retarget list, sums and scripts are also in `evidence-ducktyper-media-root-m1-20260924/`. The file list is kept off-repo: it names the private vault's files.
2. **Self-links retargeted, in the copy only.** 153 absolute links into the old root now point to the same path under the new root. Each resolves to identical content (sha256 of the file, or of the directory listing), and none dangle (`retarget.tsv`, sha256 `436c320b…52a0`). Left as they were:
   - 10 links to `node_modules` in the pre-R-26 internal checkouts (`tmp/` scratch runs, one `recon/` run);
   - 1 to a uv Python build;
   - 2 relative links.
3. **Switch.** Each home was backed up first, to `/Volumes/ZeoWork/tmp/ducktyper/m1/backup/`, then one line changed:
   - `ducktyper/.env:82`;
   - `/Users/rodbot/code/zeroemployeeorg/ducktyper/.env:82`, the file the `eyes` worktree's `.env` links to;
   - `~/.zshrc:79`.

   `dt link-media && dt link-fonts` was then re-run with `SA_MEDIA_ROOT` set explicitly, in the primary checkout and 10 worktrees. Each now has 9 vault links to the new root and 0 to the old. `ci-provision-timeout` was never provisioned (no `node_modules`, no vault links), so there was nothing to switch. A sweep of every checkout found no remaining link to the old root.
4. **Byte identity.** 973, 975 and 999 rendered on the new root (`8bcb4bda` tree; runs `20260924004101`, `…004116`, `…004138`). **22/22 PNGs are sha256-identical** to the last old-root runs of the same decks (`20260923223416`, `…223430`, `…223453`). The old root received no new run.
5. **Old root renamed, not deleted**, to `/Users/rodbot/Documents/SA_Media.moved-20260924`, with `MOVED-TO-AIPEMedia1.txt` inside it. At the old path there is now a regular **pointer file** naming the new path. That is deliberate: anything still using the old path fails, rather than recreating the vault on the internal disk. Deleting the moved root is the operator's act (R-31e item 6), after one clean production week on the new root.
6. **launchd:** no job reads the media root, so there is nothing to switch at the screen.

## Findings (not acted on)

- **`SA_MEDIA_ROOT` has three homes, not one (§10).**
  - The two `.env` files were byte-identical copies (`4690e76b…`). The `eyes` worktree links to the pre-R-26 checkout's copy instead of the primary.
  - `~/.zshrc` also exports the key, and a shell value takes precedence over `.env`. Which one stays as the single home is the operator's call.
- **Long-lived shells keep the old value.** A session whose environment was captured before the switch still carries the old path until it restarts. The seat passes the new value explicitly on every command. The pointer file at the old path makes any missed case fail instead of writing to the internal disk.
