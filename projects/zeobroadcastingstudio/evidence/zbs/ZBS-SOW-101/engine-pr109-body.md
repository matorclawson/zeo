**Merge order: this engine PR only.** It pins assets `4a1dd62`, which is already assets `main` (after #6, #7 and #8). No content PR goes with it.

The adviser's note r18 §1 ([#735 6069993284](https://github.com/rodriveracom/org-zeroemployeeorg/issues/735#issuecomment-6069993284)): content merges first, every time. This replaces r17's answer 2.

- **`make check` now blocks** (`scripts/content/pin-status.mjs --fetch`) unless `CONTENT.lock` is on the content repository's first-parent main line:
  - **a merged PR head fails,** and names the merge commit to re-pin to. Today's main pin `28ba3d7` (assets #6's head) is exactly this case: it is merged in `867f49f`;
  - **a pin only on a branch fails,** and names the open content PR. The engine PR stays a draft until that PR merges;
  - **a failed fetch** warns, and classifies from the refs the clone has;
  - **offline** (Pomar's CI) is unchanged: `link.mjs` binds the input, and the online gate and the deploy check the pin.
- **`CONTENT.lock`:** `28ba3d7` → `4a1dd62`.
- **`docs/content/SPLIT.md`** states the rule, including r18 §1.4: the engine repository merges with merge commits too.

**Gate at `7088a2b`:** `make verify` exits 0, 283 + 2 tests pass. `pin-status` reports `4a1dd62b6378 is on the content repository's main`. Before the re-pin, it refused `28ba3d7` and named `867f49f`.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
