---
design: pomar-ducktyper-class
project: pomar
genre: design
created: '2026-09-27'
updated: '2026-09-27'
status: OPEN
requested_by: "elders' ruling of 2026-09-27 04:21Z §4 (#728): DuckTyper's class is a design memo first, before any code"
sow: POMAR-SOW-04 (§36)
---

# DESIGN-03 — DuckTyper's job class: its image, packages, fonts and budget

QUESTION: how does a Chromium and ffmpeg job (DuckTyper's `make verify-full`) run in a Pomar guest? Its image must be pinned and arm64, its npm packages must come without a network, and its fonts must be read-only and pinned by hash. It must also fit a share of the host budget.

## Ground (what is read, not assumed)

**The ruling (§4)** asks four things:
- the image: pinned by digest, arm64, "loaded into Pomar's image store the way r25 set out for the Python image";
- a proxy that serves only what `package-lock.json`'s integrity hashes name;
- fonts and assets from the vault, read-only and pinned by hash (r16);
- the class's share of the §1.2 budget.

**The image** is ZEO-RT's `ducktyper-ci:20260926-fonts`, `sha256:5670320a16ddb6451e7ee3ab7f23be7b150220fd4f436701e5c465ae9fbb480c`. Its record is `ZEO-RT-SOW-62/ducktyper-fonts-derivation.txt` on `records/zeo-rt`.
- **Its base:** `ducktyper-ci:20260919`, `sha256:ee5e17c8…`.
- **Its fonts:** 82 files at `/opt/ducktyper-inputs/fonts/`, checked in the build by `sha256sum -c` against `fonts.manifest` (`4b16c5b1…`, DuckTyper `main` `fb98ebdd`). They include `DejaVuSans.ttf` `7da195a7…` and `Noto-COLRv1.ttf` `0ae57fe5…`.
- **r18 keeps `5670320a` pinned.** The rebuild `8f537caa…` was not approved, and DuckTyper #234 reverted to `5670320a`.
- **r16 §4:** "Later, this image becomes DuckTyper's Pomar job image too."

**That digest is a local Docker image ID, not a registry digest.**
- It was made by `docker build` in colima `wp-linux-canary` on matormini.
- The derivation file says a re-derived image gets a different ID.
- **No registry holds it.** So the ruling's question "does it have an arm64 build?" cannot be answered from a registry.
- **Its architecture is arm64 by strong inference, not yet read.** `wp-linux-canary` is `vz aarch64` (`ZEO-RT-SOW-25/venue-sizing.txt:22`), and DuckTyper's agent is `platform=linux/arm64` (`ZEO-RT-SOW-18/observations.txt:28`). No `Architecture` field has been read from the image itself.

**How Pomar gets images today** (`main` at `8d78d2b6`):
- **Only by pull, as `ref@digest`, from a registry.** `host/Sources/PomarHostCore/Rootfs.swift:23` calls `images.get(reference:, pull: true)`. The digest is enforced at `Rootfs.swift:24` and `Helper.swift:405`, and the arm64 manifest is chosen at `Rootfs.swift:27–28`.
- The pins are in `internal/smoke/pins.go:24–28`.
- **Pomar has no path that loads a local image.** The containerization library has `ImageStore.load(from:)` for an OCI layout, but Pomar does not call it.

**r25** (#728 5843279196 §2) set out the Python image:
- an official image pinned by digest, Debian-based so r13 §3's `InRelease` check applies;
- "a new base keyed by image and package set".

**The PyPI proxy (#22,** `internal/pypiproxy/pypiproxy.go`):
- a lock is a set of sha256 digests; hashless or non-sha256 requirements are refused (`:53–74`);
- an unlocked digest is refused before any fetch (`:157–178`);
- the upstreams are fixed (`:33`), and only GET and HEAD are accepted;
- **it is not yet wired into attempts.** Only the Go proxy is: `cmd/pomar/main.go:361,378`, `internal/manager/goproxy.go:16`.

**How the Go proxy reaches the guest:**
- the shim listens on loopback only (`cmd/pomar-shim/main.go:32`);
- it forwards to `/run/pomar/goproxy.sock`, relayed over vsock (`Helper.swift:271`);
- **the guest has no network interface.**

**Inputs** (`-input NAME=PATH`):
- copied to `/pomar/inputs/NAME`, with the sha256 recorded (`main.go:502–512`);
- at most 16 files and 32 MiB in all (`internal/manager/inputs.go:31–32`);
- **not read-only:** `Helper.swift:247` gives them to the job user.

**DuckTyper's CI today** (`ZEO-RT-SOW-62:45,55,98`):
- in `wp-linux-canary`, 2 CPUs and 4 GiB;
- median 13 min 43 s, worst 18 min 39 s, over 35 runs (22 passed);
- **not found in the records:** any memory peak for Chromium or ffmpeg, and any description of its npm install or its network use. SOW-62:135 notes only that a rebuild downloads Playwright's Chromium.

**The budget after `upgrade`** (SOW-04 §35):
- 12 vCPUs and 24 GiB;
- `ci-zero-employee` at 4 × 6 GiB × 3 uses all 12 vCPUs and 18 GiB;
- **0 vCPUs and 6 GiB are left.**

## 1. The image: loaded from an OCI layout, pinned by its manifest digest

**Proposed:** a new, reviewed step, `pomar image load -layout DIR -digest sha256:M`.
- It loads an OCI image layout into Pomar's image store with the library's `ImageStore.load(from:)`.
- The pin **`M` is the layout's manifest digest.** An image ID is not a content address anyone else can check; a manifest digest is.

**It refuses the image unless all of these hold:**
- **`index.json` names exactly one manifest, and it is `M`.** Every blob's sha256 matches its name, walked from `M`.
- **The config says `linux/arm64`.** This is where "arm64" is read, not inferred.
- **The config's diff IDs match the uncompressed layers.**

**Then:**
- the class names the image as `name@M`;
- the base is keyed by image and package set, as r25 set out.

**The package set for this class is empty.** The image already carries Chromium, ffmpeg and Node, so the base adds only Pomar's own files and no `apt` runs. So r13 §3's `InRelease` question does not arise. POMAR reads `/etc/os-release` from the loaded image and records it anyway.

**Who makes the layout:**
- **ZEO-RT**, where the image lives, exports it as an OCI layout (for example `docker save` of `5670320a` on matormini, or a registry-free `skopeo copy` to `oci:`).
- **ZEO-RT posts** the layout's manifest digest, **and** the image ID it came from, so the chain `5670320a → M` is on the record.
- **POMAR never runs Docker.** The layout reaches the MacBook as a file, through a path the elders name, and `pomar image load` checks every byte of it.

APPROACHES:

- name: A — an OCI layout, loaded by a reviewed Pomar step and pinned by its manifest digest
  evidence: |
    - **The mechanism exists:** the containerization library Pomar already uses has `ImageStore.load(from:)` for an OCI layout. Pomar needs a caller and its checks, not a new dependency.
    - **Every byte is content-addressed:** a layout's blobs are named by their sha256, so the load is checked end to end on the host, with no network and no credential.
    - **The kept image is the one used:** the layout is exported from `5670320a` itself, the image r18 kept, and the `5670320a → M` link is on the record.
  tradeoff: |
    - **The pin changes form,** from an image ID to a manifest digest. The link is only as good as ZEO-RT's export statement, so it is recorded along with the layout.
    - **A file must cross from matormini to the MacBook,** by a path the elders name.
    - **One more reviewed step** in Pomar's code, and one more runbook act when the image changes.
- name: B — push the image to a private registry and pull it as `ref@digest`, as Pomar does today
  evidence: |
    - **No new Pomar code:** the pull path, the digest check and the arm64 selection already exist (`Rootfs.swift:23–28`).
    - **The registry's manifest list answers the arm64 question directly.**
  tradeoff: |
    - **Pomar would hold a registry credential.** The manager has none today, and the rules keep credentials out of Pomar's reach wherever they can be avoided.
    - **The push re-encodes the image,** so the pin is a new registry digest either way. A private registry is also a new external service to trust.
- name: C — a public registry, or rebuilding the image with Pomar's tools
  evidence: |
    - **Public:** no credential at all.
    - **Rebuild:** Pomar would control every layer.
  tradeoff: |
    - **Public publishes DuckTyper's fonts and toolchain.** Rejected.
    - **A rebuild makes a third digest,** not the one r18 kept. Rejected.

**POMAR recommends A.** B only if the elders prefer a registry and name its credential's custody. C is rejected.

## 2. npm without a network: a lock-integrity proxy

**Proposed:** `internal/npmproxy`, the PyPI proxy's pattern for npm.

**The lock:**
- The manager reads it **on the host, from the mirror at the attempt's exact SHA** (#30), never from the guest. So a job cannot widen its own lock.
- **Every entry under `packages`** must have an `integrity` of `sha512-…` and a `resolved` URL on `https://registry.npmjs.org/`.
- **The whole lock is refused before the attempt is created** if any entry has only `sha1`, has no `integrity`, or resolves to a git URL, a `file:` path or another host. The refusal names the entry.

**The proxy:**
- Written in Go, on the host. The upstream is fixed to `registry.npmjs.org`, and it accepts GET only.
- It fetches a tarball only if its path is one the lock resolves to. It serves it only after its sha512 matches the lock.
- It caches by hash in the data root.
- **Anything else gets 404,** including packuments. `npm ci` with a complete lock fetches tarballs directly: npm's `replace-registry-host` rewrites `registry.npmjs.org` to the configured registry.

**How it reaches the guest:**
- a second loopback listener in the shim, forwarded to `/run/pomar/npmproxy.sock` over vsock, the same way as the Go proxy;
- the job's environment sets `npm_config_registry=http://127.0.0.1:<port>/`.

**Install scripts:**
- **Playwright's postinstall downloads a browser. That can't work here, and must not.**
- The class sets `PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD=1`, and the browser comes from the image.
- **Asked of DuckTyper's stream (through ZEO-RT):**
  - that the gate uses the image's Chromium at a stated path;
  - which other packages run install scripts that reach the network.
- Any such script is a finding before the class opens, not an allowance.

**Tests, as #22's:**
- a tarball not in the lock is refused before any fetch;
- a tarball whose bytes don't match is not served;
- a `sha1`-only lock, a git dependency and a foreign `resolved` host are each refused;
- a real `npm ci` in a guest with no network succeeds from the proxy alone.

## 3. Fonts and other vault assets

**The fonts are already pinned by the image.**
- r16's derivation put all 82 at `/opt/ducktyper-inputs/fonts/`, checked against `fonts.manifest` in the build.
- They sit in the image's layers, which §1 checks by hash. They are root-owned in a read-only image path.
- **So nothing extra enters the guest for them.**
- **Proposed:** the base build for this class runs `sha256sum -c` against the same manifest and records the result. A font that differs fails the base, and the class refuses starts (`base-unverified`, #27).

**For vault assets that are not in the image, a later option, not built now:**
- a root-owned, read-only `/pomar/assets/` in the guest, filled from a host directory of content-addressed files (the file name is its sha256), each checked on the host before the attempt starts;
- a class lists the hashes it may have.
- **Pomar never reads the vault itself.** ZEO-RT's controller places the assets, and Pomar checks them.
- **`-input` is not the path for them.** Inputs belong to the job user and are capped at 32 MiB in all.

## 4. The class and its share of the budget

**The name:** `ci-ducktyper` (§1.3). The gate is `make verify-full`, and render verdicts stay operator acts (R-40 amendment 1 §2.1).

**Nothing about its size is known yet.** No memory peak for its renders is on record, and its baseline ran at 2 CPUs and 4 GiB. So **it is measured first**, by the rule used for `ci-zero-employee`:
1. **One gate at a time,** at 2, 4 and 8 vCPUs, with memory capped at 12 GiB so the cap doesn't bound the peak. POMAR reads each run's peak memory and cores from the signed result.
2. **Chromium's `/dev/shm`** is read in the guest. If it's too small for renders, the class says so rather than failing unexplained.
3. **The proposed size is run clean twice** at its concurrency.

**The budget,** which the elders decide after the measurement. Two shapes, both within the host after Pomar's reserve:
- **(a) Keep the budget at 12 vCPUs and 24 GiB.**
  - `ci-zero-employee` goes to 4 × 6 × 2 (8 vCPUs, 12 GiB), re-measured clean twice at 2.
  - `ci-ducktyper` gets 4 vCPUs and up to 12 GiB at concurrency 1.
  - **The cost:** zero-employee's third parallel check.
- **(b) Grow the budget to 14 vCPUs,** the most the host allows after the manager's 2-CPU reserve (#33), with 32 GiB.
  - `ci-ducktyper` runs at 2–4 vCPUs × up to 8 GiB alongside zero-employee's 3.
  - **The cost:** less headroom for zeoapp's builds on this Mac, which already put the load at 3.5–10 during the sizing.

**POMAR recommends (a) until the measurement says otherwise.** The one known number is 6 GiB left, which is less than a Chromium render gate is likely to want.

**The time limit** is set from the measurement. The worst run today is 18 min 39 s at 2 CPUs, so 40 minutes is the starting proposal.

## 5. What this needs beyond Pomar's code

- **A mirror of DuckTyper's repositories,** synced by the permanent manager.
  - A private repository needs a read-only deploy key, made by a new `opP keys` run as `_pomar`, and a new `-mirror-url`. Both go for the elders' read.
  - **R-9 keeps POMAR's stream off DuckTyper's repositories.** The mirror would be the daemon's, not the stream's. The elders rule whether that is within R-9.
- **ZEO-RT:**
  - the OCI layout and the `5670320a → M` statement;
  - the answers on install scripts and the Chromium path;
  - DuckTyper's target time (R-40 amendment 1 §2.1).
- **R-40 amendment 1 §2.4:** DuckTyper moves to Pomar only after `ci-zero-employee` passes, and moves once.

## Order of work, once this memo is read

1. `pomar image load`, as a PR: the checks in §1, and tests that include a layout with a foreign blob and an amd64 config.
2. The npm proxy, as a PR, with a real `npm ci` in a guest.
3. The font check at base build (§3), as part of 1 or its own PR.
4. The mirror's key and URL, as a runbook step for the elders' read.
5. The measurement (§4), on the development manager, then the class and budget through an `upgrade` step.

**Open questions for the elders:**
- whether the daemon's mirror of DuckTyper is within R-9;
- how the OCI layout reaches the MacBook;
- budget shape (a) or (b), after the measurement.

NOT DECIDING HERE:
- DuckTyper's gate itself, its target time, and which render verdicts stay operator acts (ZEO-RT's design SOW; R-40 amendment 1 §2);
- the executor that starts DuckTyper's jobs (ZEO-RT's, through the control socket);
- where the vault's assets live and who may read them (ZEO-RT, r16);
- the class's final numbers, which come from the measurement in §4.
