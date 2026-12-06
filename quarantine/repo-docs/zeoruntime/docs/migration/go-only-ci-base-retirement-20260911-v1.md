**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** ACTIVE

# Retire the inherited CI image interpreter

The first rebuilt Go CI image, `sha256:103c9a63ee9ae8a5c23cd4bcb3cd79812ef666308ee3396a3a2772434d815e83`, failed the interpreter inventory because `/usr/bin/python3` resolves to the inherited `python3.11` binary. Its pinned Go base contains Python and Mercurial even though this runtime no longer uses either. The failed inventory stopped before the full gate; that image is not a qualified Go-only worker.

The parent measured the complete installed package versions, Depends and Pre-Depends inside the accepted isolated worker. The unchanged 208-package measurement is retained as [the package inventory](../../internal/bootstraptools/manifests/ci-base-packages-linux-arm64-20260911-v1.txt). Its SHA256 is `e9d4de9b7673fbd65378db19a42a956027a0ac9bbfb22524a95b57a3b15a92d5`.

| Packages removed | Exact installed version |
| --- | --- |
| mercurial, mercurial-common | 6.3.2-1+deb12u1 |
| python3, python3-minimal, libpython3-stdlib | 3.11.2-1+b1 |
| python3.11, python3.11-minimal, libpython3.11-minimal, libpython3.11-stdlib | 3.11.2-6+deb12u8 |

Mercurial and its shared package are the only installed reverse dependents outside the seven Python packages. Removing that exact nine-package set leaves no retained package requiring a removed package in the measured Depends/Pre-Depends data. Shared libraries remain installed, including libraries also used by retained tools. Go, git, gh, jq, tmux, gcc, g++, and make remain required.

`CIDockerfile` now emits an offline retirement instruction before its existing pinned tmux dependency installation. Every package version must match before any purge. `dpkg --purge` removes only the nine named packages; dependency checks remain enabled. There is no package resolver, package upgrade, network install, forced dependency removal, or broad filesystem deletion. A changed base fails version preflight instead of silently changing the removal set.

After removal, a dirty `dpkg --audit`, remaining Python/Mercurial package, interpreter executable, or interpreter/shared-library file refuses the image build. The instruction then invokes Go, git, gcc, g++, and make. The existing generated image checks for pinned gh/jq bytes and versions and tmux version remain intact.

The new tests consume the frozen measured inventory, verify the dependency closure, and execute the actual emitted Docker RUN instruction with an exclusive inert command directory. They cover success, version drift before mutation, failed purge, dirty audit, and package/executable/file residue. Fixture commands never reach a real package manager or compiler. These tests are to run only through the approved isolated test route; no candidate test or build was executed on the host for this change.

## Evidence and remaining qualification

- Failed interpreter inventory: request `98bb34a3033a3126cc3dbfb3f72bafa65aa6390982fce043e75a0ffc222ec36c`; source `6d0373008149f26f65fc5affbc73405672880aa2`; plan `705e0671e147c446cd448ee2f972be82ea0a11d301e5c1103ca3079613085670`; log SHA256 `302eedf8e1696d7ef60cdf64c3113031799aebc78acf7f16e23c2504d1d6bec2`.
- Successful package measurement: request `8d63afa129d7d2b7a404e1d68c7dae47d42a25a580cc928b26a21813200a0b47`; log SHA256 `f16e48c008388bab60614a45992499ded02f9eb153f8e77d6c5118928ec05d59`. Success describes the measurement only.
- The parent must run the new bootstrap tests, regenerate the exact context through the accepted isolated generator, and rebuild through the pinned guest Docker route described in [qualification v2](go-only-ci-image-qualification-20260911-v2.md).
- The replacement image must pass the actual interpreter/package inventory, retained-tool checks, and full Go gate. Real compiler behavior is graded by that gate, including its race-enabled tests. No successful image qualification, controller promotion, or release is claimed by this source change.
