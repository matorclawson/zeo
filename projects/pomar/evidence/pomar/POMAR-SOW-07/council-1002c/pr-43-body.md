**A class now names its guest image, and so its base, from a pinned catalogue.**

**What:**
- **`internal/smoke.GuestImages` is a catalogue compiled into the code.** Each entry has a name, its registry repository, its index digest, its `linux/arm64` manifest digest (which keys the base), and its pinned Debian packages, if any.
  - **`golang-ci`:** the CI image, unchanged and the default. The CI class's base key is the same.
  - **`node24-slim`:** `docker.io/library/node:24-bookworm-slim`, Node 24.21.0.
    - index `sha256:0e0ff40c39bc087845bfb27465a0df4ea419520094bc35842ff83dd8cbe6f9b6`;
    - arm64 manifest `sha256:24b8bc17702002d2ed0c1da9ad66c3ee507cc279d0856726662ff2b6fc35c149`;
    - no packages.
    - **Before pinning,** the index's bytes, the arm64 manifest's bytes, and its config were each hashed and matched their digests.
- **`pomar manager -class-image NAME`** chooses the class's guest and base, and **`pomar base build -image NAME`** builds that base.
- **An unknown name, or a reference instead of a name, is refused** before anything is opened. **A new image is a reviewed change to the code, never a flag.**
- **`image load` refuses to retag any catalogue image.**

**Why:** an npm class needs a guest with `node`, and every class used to boot the CI image. Slim has no compiler or headers, so **it doesn't establish native-addon readiness.** That needs its own image and check.

**Tests:**
- `TestGuestImagesCatalogue`: the catalogue is consistent; the CI image is unchanged; a reference is refused.
- `TestCheckGuestImagesRefusals`: a duplicate name, a name that isn't plain, a short digest, no tag, and the same base twice are each refused.
- `TestGuestImageIsChosenFromTheCatalogue`: the manager and `base build` refuse an unknown image, with exit 2.
- `TestImageNameMustBeTaggedAndNotPomarsOwn` now covers the node repository.
- **`make verify` is GREEN** on the committed tree (`90e5104`).

**Run on a development manager, built from this branch, then restored:**
- `base build -image node24-slim` built the base in 62 s.
- **An npm class on `node24-slim`, with `-class-npm-lock` naming a fixture's lock in a subdirectory,** ran one attempt from a named test source at a pinned commit:
  - the guest reported `node v24.21.0`, `npm 11.19.0`, and `npm_config_registry=http://127.0.0.1:7071/`;
  - `npm ci --ignore-scripts` added the one locked package, which loads;
  - a package the lock doesn't name got 404 from the attempt's registry;
  - the public registry was unreachable (`EAI_AGAIN`);
  - it exited 0.
- **The record carries** `image_digest`, `image_arm64`, `npm_lock.path` and its sha256, the commit, and `started_by_uid`.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
