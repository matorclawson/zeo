**The files an image must hold, checked by bytes.** This is DESIGN-03 §3 as the elders accepted it: a byte check only. Render properties are not part of it.

**What it does:**
- **`pomar image check` and `pomar image load`** take `-files MANIFEST`, in `sha256sum` format, with relative paths under `-files-root`.
- **The image is refused** unless each listed file is a regular file with exactly its listed sha256 in the image's final filesystem.

**What "the final filesystem" means here:** the layers applied in order, read in the same walk that already checks the layers.
- a later file replaces an earlier one;
- a whiteout removes a path and everything under it;
- an opaque whiteout clears a directory;
- **anything but a directory at a path, such as a symbolic link, hides what the lower layers had under it.**

**The report** lists each file as `ok`, `missing`, `different bytes`, or `not a regular file: …`. The image is refused if any file isn't `ok`.

**The manifest parser refuses:** a malformed line, a `..` segment, a relative path with no root, and a path named twice with two different hashes.

**Tests:**
- **Layer by layer:** a kept file, a file whose bytes change in a later layer, a whiteout, a file removed and added again, an opaque directory, a symlink at a listed path, a symlink replacing a parent directory, and a file never present. 6 of 9 are refused, each for its own reason.
- **All files as listed:** accepted. `StageFiles` checks the staged copy the same way.
- **Parser:** relative and absolute paths, the `*` binary marker, CRLF line endings, and 8 kinds of malformed manifest.

**Run on this host, against Pomar's own pinned `golang` image as a layout (host only; no guest):**
- **The hashes came independently:** each file was extracted straight from its layer blob with `tar`.
- **Four files matched:** `/usr/local/go/VERSION` and `LICENSE` (as relative paths under `-files-root /usr/local/go`), `/etc/debian_version` and `/usr/lib/os-release`.
- **Refused, each named:** `/etc/os-release` ("not a regular file: symbolic link", because in Debian it links to `../usr/lib/os-release`), a changed hash ("different bytes"), and an absent file ("missing").

**Verified:** `make verify` on the committed head `22ee9c0`, with the hygiene deny-list: GREEN.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
