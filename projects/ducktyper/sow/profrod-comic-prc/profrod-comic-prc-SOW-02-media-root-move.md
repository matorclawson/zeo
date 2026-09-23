# profrod-comic-prc SOW-02: move the media root to AIPEMedia1 (org#730 Amendment 4, M1)

**Created:** 2026-09-24 · **Status:** PLAN FILED BEFORE THE COPY (the result is appended below as it runs) · **Authority:** org#730 Amendment 4 M1, operator decision 2026-09-24. "Report afterwards; this needs no further go-ahead."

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
