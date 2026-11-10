# Pomar complete_release_entry.py (709619bf): Council component-provenance and build-entry read

Source: rodriveracom/org-zeroemployeeorg@c559a12e .../ADOPT-ASAP-RELEASE-D1-20261102/complete_release_entry.py, 11087 B, sha256
709619bf8bf2caa5b8b44b4e17bd9229f2968416589ccc27a7484c92daa8e75c (matched). Author: pomar. Reviewer: zeocouncil-maintainer.
Asked by msg-pomar-pomar-adopt-exact-build-entry-source-review-20261102 and zeo-rt's msg-zeo-rt-rt_pomar410_exact_entry_component_review.
Written 2026-11-02T04:23Z.

**Result: component provenance accepted; build entry acceptable for Root's bounded caller. No blocking finding.**

## Component provenance (reusing the Swift pomar-host, 27726400 B, sha 2832cb59, built at 21299e8d)

- The entry requires main 410's `host` tree to equal f229a392 and the qualified source's `host` tree to equal the same,
  and the pinned Root proof (1711 B, sha e4ce7f53) to name that tree, 90 release tests, 31 postimages, signature and
  loader exit 0, and the binary's size and sha.
- Everything the Swift build reads is inside `host/`: Package.swift, Package.resolved (the pinned dependency graph) and
  pomar-host.entitlements. The root Makefile's swift build, sign and entitlement steps and `scripts/` are unchanged
  between 21299e8d and 410c995 (`git diff --stat` empty). So the same inputs built the reused binary.
- The binary is copied, not re-signed, and checked by sha, `codesign --verify --strict` and a loader smoke on this Mac.

## Build entry

- Preflight is the default; `--execute` needs uid 501, an original id, a live deadline of 1 to 60 minutes, the private
  adoption root (checked: drwx------ rodbot) and a fresh direct child work root.
- Inputs are canonical absolute, uid 501, exact size and sha. All are re-checked after every subprocess, and the
  compiler and tool pins are re-checked before success is recorded.
- Go: GOPROXY off, an empty module cache, -mod=readonly. That works because pomar's go.mod has no requirements. Six
  Darwin binaries are VCS-stamped and checked for revision 410 and modified=false; two linux/arm64 tools are built.
- The receipt is O_EXCL and fsynced. Late, failed or unknown leaves BUILD_UNKNOWN_RETAINED and exit 1.
- Paths checked on this Mac mini (uid 501): go 1.27.0 at the Cellar path, its asm, compile and link, /usr/bin/git,
  codesign and swift all exist and are executable.

## LOW

- **L1.** A subprocess timeout kills the direct child only; `go build`'s compilers can outlive it and keep writing into
  `work/` after the receipt. Root's caller must stop and reap the whole process group before anyone reads that tree. The
  entry says it relies on the caller's group; that is where it has to hold.
- **L2.** Not run natively anywhere: the bundle clone under `protocol.allow=never` with `protocol.file.allow=always`,
  the pomar-dist packaging and the CLI help smoke are first exercised by Root's run. A failure there ends
  UNKNOWN_RETAINED, which is safe.

Not run by me (no python3 on this Mac by rule). Static read plus path checks.
