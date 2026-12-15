# Development entry points

The root Makefile is the development entry point. Run `make` or `make help`
for the five starting commands; `make help-all` lists every public target.
This adapts the Architect's 20 November Makefile direction and the
`dt-animationstudio` reference at `e787160d` to this Go repository.

| Command | Behavior |
|---|---|
| `make doctor` | Read-only development prerequisite and exact hook checks. Nonzero if a prerequisite needs fixing. No downloads, service connections or credentials. |
| `make setup` | Install the lightweight Git guard, then run doctor. Never downloads dependencies or builds. |
| `make hooks` | Install `scripts/pre-push` into Git's hook directory. Refuse a different existing hook, symlink or custom hooks path; ask that hook's owner to integrate the guard. |
| `make verify` | Sequential full source gate: builder restriction, formatting and shell syntax, Go vet/type diagnostics, all race tests. |
| `make lint` | Go formatting and POSIX shell syntax checks. No formatting changes. |
| `make format-check` / `make vet` | Individual formatting or compiler/type/vet checks. |
| `make test` | All Go tests, race detection enabled, cached results disabled. |
| `make test-bootstrap` | Focused bootstrap fixture tests; not a real target enrollment. |
| `make build` | Build every `cmd` executable into ignored `build/bin`, using `-trimpath`. Does not produce a qualified release. |
| `make run` | Show usage of an already-built `zeo-release` executable. No implicit build, server or installation. |
| `make release-candidate` | Refuse an unqualified candidate upload; no candidate packager/publisher is implemented. |
| `make release` | Refuse publication with a clear explanation: the integrated distribution and publisher are not implemented. |
| `make clean` | Delete only the generated root `build` directory; refuse a symlink there. Does not remove evidence, toolchains or caches. |

`builder-check` is also documented in `make help-all`; it is the shared guard
for every compiler, formatting and test target. It requires Linux, the
production-03/04 host identity, a non-root account and Go 1.27.0. Matching the
host name grants no admission: request capacity and execution through
zeoconnect. Builds and tests must not run on the Mac mini. The actor still
owns complete output custody and the standing post-job cleanup order.

The pinned Go version is **1.27.0**, matching `go.mod` and recorded gates.
`GOTOOLCHAIN=local` prevents automatic toolchain downloads. Formatting uses
`gofmt` from that Go installation. Race tests require a working Linux C
compiler; doctor checks command availability, while the gate proves usability.
Git, Make and the POSIX shell/awk utilities are required system tools; no
additional exact version pins have been adopted for them. Doctor reports
missing tools instead of silently provisioning replacements.

`GO` and `CC` may name single executable commands. No secret environment
variables are required by these offline source tools; doctor never prints
variable values. There is no required mounted evidence volume, network
endpoint or running platform service for development diagnostics. Consequently
there is no network probe to turn an unavailable unrelated service into a
false prerequisite. Optional organizational transport remains actor-owned.

The hook rejects every update to `refs/heads/main`, including deletion, before
any build or network work. It allows work-branch pushes to proceed to Git's
normal checks. Local hooks can be bypassed; server branch protection, two
readers, Architect signature and merger-only integration remain separate.
Do not replace another installed hook or bypass a read-only Git directory.
In this checkout hook installation and commit/push may require the Architect's
courier; doctor must report the missing guard honestly until it is installed.

A successful development doctor or source gate says nothing about installed
platform health. Installed-instance doctor, integrated installation, native
acceptance and a release publisher remain unfinished; see
[requirements](../REQUIREMENTS.md) and [installation standard](one-line-install.md).

The approved 20 November release strategy adds development, candidate and
release surfaces. The merger cuts and promotes releases from identical
candidate bytes after review and signature. Neither release target currently
publishes; both fail explicitly until the qualified route exists. Release
inventory and ordering precede the first candidate.
