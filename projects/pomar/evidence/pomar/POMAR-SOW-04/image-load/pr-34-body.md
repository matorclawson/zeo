Loads an image that no registry holds, from an OCI image layout, pinned by its **linux/arm64 manifest digest**. This implements approach A of the design the elders accepted, with the credential refusal they added (ruling of 2026-09-27, §3.1).

**The commands:**
- **`pomar image check -layout DIR -digest D`** runs every check in place and prints the report.
- **`pomar image load -root R -host-bin H -layout DIR -digest D -name REPO:TAG`** does this in order:
  1. copies the layout into a ledgered directory in the data root that only Pomar writes, hashing each blob as it copies. It copies only the blobs the root reaches;
  2. checks that copy;
  3. loads that same copy with `pomar-host load-image`, so nothing can change between the check and the load;
  4. removes the staging copy.
- **`pomar-host load-image`** calls the library's `ImageStore.load(from:)`. The store keeps a loaded manifest under an index it builds itself, so the image's own digest is not the pin. The helper checks the loaded image's **arm64 manifest** against the pin, as the bases already do, and removes the image on a mismatch.

**Refused, by name:**
- `index.json` with more than one root;
- a platform manifest other than linux/arm64. Attestation manifests (`unknown/unknown`) are checked and allowed;
- no arm64 manifest, or one that isn't the pin;
- a blob that is missing, of the wrong size, not a regular file (a symlink, say), or not hashing to its name;
- a digest that is not sha256;
- a config that isn't linux/arm64;
- a layer whose uncompressed bytes don't match its diff ID. Layers must be uncompressed or gzip; zstd is refused by name;
- **credentials:**
  - the named credential files: a layer holding `.npmrc`, `.netrc`, `.git-credentials`, anything under `.ssh/`, or `.docker/config.json`, **even one a later layer deletes**, since its bytes still ship. These checks refuse the named files and credential-like `Env` entries; they do not prove an image holds no credential of any kind;
  - an `Env` variable whose name or value looks like a credential. **A refused value is never recorded:** it reads `NAME=<refused>`;
- **names:**
  - a load whose `-name` differs from the reference the layout gives;
  - a `-name` that isn't `repository:tag`;
  - a `-name` that is Pomar's own pinned golang or init image, so a load can never retag an image the guests use.

**What gets printed:** the report, whether or not the layout is refused. It gives the manifest, the root, the config, the platform, every layer with its diff ID, the blob count and bytes, `Env`, the credential paths, the refusals, and the image's `os-release` (`ID`, `VERSION_ID`, `PRETTY_NAME`).

**Tests:**
- `internal/ocilayout`, 13 tests: accepted layouts, both single-manifest and index-with-attestation with gzip layers; a wrong pin; an amd64 config; another platform in the index; a changed blob; a missing blob; a diff-ID mismatch; five credential paths plus a whiteout; credential `Env` names and values, never recorded; two roots; staging copies only what the root reaches and refuses an existing destination; a symlinked blob; a short pin;
- `cmd/pomar`: the name rules, a malformed pin, and a missing layout.

**Run on this host, with a real image** (Pomar's pinned `golang` arm64 manifest `4220c5d8…`, laid out from the development store's blobs as a single-manifest OCI layout named `example.org/pomar-test/golang:load`):
- `image check`: accepted in 3.7 s. 9 blobs and 290,774,579 bytes; all 7 diff IDs match; Debian 12; no credential paths.
- `image load` into a scratch data root: loaded in 7.8 s. The store's index is `42df0e72…`, and its arm64 manifest is the pin. The staging copy is torn down, and the venue has 0 unaccounted entries.
- **Refused:** a wrong pin, another `-name`, and `docker.io/library/golang:…`. A second load of the same image succeeds.
- **`pomar-host build-base` from the loaded image,** under its made-up `example.org` name, so no registry was involved: it unpacked in 133 s into a base keyed by the same arm64 manifest, `4220c5d8…`.

**Not in this PR:** a class that names a loaded image, and the npm proxy. Both come next.

**Verified:** `make verify` on the committed head `7d1c98f`, with the hygiene deny-list: GREEN.


---

**Correction, 2026-09-27:** #34 was merged at `7d1c98f` (17:16Z). The commit below, `faec2d0`, was pushed to the branch after that, so **it is not part of this PR and not on `main`.** It is carried by **#36**. The text below is kept as it was written, for the record.

**Second commit, `faec2d0`: the external adviser's note of 18:19Z, §2**

**1. Whole-blob checks**
- **What's refused:** anything but zero padding after a layer's tar end-of-archive marker.
- **Why:** an unpacker stops at the marker, so a second gzip member (for example) would be stored in the blob without ever being checked as files.
- **Tests:** zero padding is accepted; bytes after the marker are refused; a second gzip member holding `root/.npmrc` is refused.

**2. Real whiteouts only**
- **The rule:** only an empty regular file named `.wh.*` is a whiteout. Any other entry with that name is refused, and it is still checked as a credential path.
- **Test:** a non-empty `root/.ssh/.wh.payload` is refused and named, while an empty `etc/.wh.gone` passes.

**3. A load never replaces an image**
- **The rule:** `pomar-host load-image` now takes `--reference`, and refuses before loading anything if that reference is already in the store. So removing an image after a failed check only ever removes what this load put there.
- **Run on this host:**
  - In a fresh scratch root, the real `golang` layout loaded.
  - A second load was refused ("`example.org/pomar-test/golang:load` is already in the store (arm64 manifest `4220c5d8…`); a load never replaces an image").
  - The store still holds the image at index `42df0e72…`.
  - The earlier root, which already held the image, also refused a reload and kept its entry.

**4. The wording**
- The package, and this description, now say it **refuses the named credential files and credential-like `Env` entries.** It does not prove an image holds no credential of any kind.

**Verified:** `make verify` on `faec2d0`, with the hygiene deny-list: GREEN.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
