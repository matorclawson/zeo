**The three fixes to `pomar image load` that #34 didn't carry.** #34 was merged at `7d1c98f` (merge `2d3a7ba`) at 17:16Z. This commit, `faec2d0`, reached the branch after that, so it isn't on `main`. This PR brings it: one commit, and nothing else.

**What it fixes** (from the external adviser's note of 2026-09-27 18:19Z, §2):
- **Only zero padding may follow a layer's tar end-of-archive marker.** An unpacker stops at the marker, so anything else after it, such as a second gzip member, would be stored in the blob and never checked as files. It is now refused.
- **Only an empty regular file named `.wh.*` counts as a whiteout.** Any other entry with that name is refused, and is still checked as a credential path.
- **A load never replaces an image.** `pomar-host load-image` now takes `--reference` and refuses, before loading anything, a reference that is already in the store. So removing an image after a failed check only ever removes what this load put there.
- **The package now says what it does:** it refuses the named credential files and credential-like `Env` entries. It does not prove that an image holds no credential of any kind.

**Tests:**
- zero padding after the marker is accepted, while other bytes after it, and a second gzip member holding `root/.npmrc`, are refused;
- a non-empty `root/.ssh/.wh.payload` is refused, while an empty `etc/.wh.gone` passes.

**Run on this host:**
- in a fresh scratch root, a first load succeeded;
- a second load was refused: "`example.org/pomar-test/golang:load` is already in the store (arm64 manifest `4220c5d8…`); a load never replaces an image";
- the store still holds the image at index `42df0e72…`.

**Why it's safe to merge on its own:** `main`'s tree is exactly `7d1c98f`'s, so merging this gives exactly `faec2d0`'s tree.

**Verified:** `make verify` on `faec2d0`, with the hygiene deny-list: GREEN.

**Before merging:** the elders asked to read the image load diff before Rod merges (ruling of 17:21Z §5). This diff is posted on #728, in comment 5858851300.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
