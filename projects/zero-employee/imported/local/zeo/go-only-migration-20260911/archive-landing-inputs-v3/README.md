**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** Landing packet v3; export and affected Go fixture qualification passed; remote publication and archival readback pending

# Zero Employee Python history archive

This repository preserves the retired Python implementation and its development
history for inspection and provenance. Active development belongs in
[rodriveracom/zero-employee](https://github.com/rodriveracom/zero-employee):
Go is the runtime implementation and Swift is the app implementation. Historical
Go, Swift, shell, tests and documentation remain alongside Python in this
archive so that the original development context and commit relationships remain
available. Their presence here does not establish another supported runtime.

**This archive is never an installation, build, test or runtime dependency of
the active product.** Historical setup commands, dependency files, workflows,
hooks and release instructions describe the past. They are not supported
instructions for installing or operating the current runtime. Use the active
repository's current release and installation documentation.

## Branches and exact history

The intended default branch, `archive-info`, is an orphan branch containing this
landing information and provenance data. It has no parent relationship to the
historical commits. The dated history is retained separately on
[`python-final-20260911`](https://github.com/profrod-principal/zero-employee-python-archive/tree/python-final-20260911), with exact filtered
tip:

`320291acafd9a8c73c89ebfaa84ee8a842d8f4bf`

The source history ended at original commit
`a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8`. It contains 748 commits and 6,924
unique reachable Git objects: 748 commits, 2,840 trees and 3,336 blobs. Those
counts describe the dated historical branch, excluding the separate landing
branch and any hosting-service metadata.

## Disclosure and preservation

This is a reviewed filtered history. Thirty-six precisely bounded spans in 11
historical blobs were replaced with specified neutral fixture constructions
across 12 groups. File paths, modes, commit messages, retained identity metadata
and ordered parent relationships were preserved. There are no dropped or
collapsed history objects. Unchanged objects retain their original identities;
changed trees and commits acquire new identities. Invalidated signatures are
removed and disclosed rather than presented as signatures over altered content.

The complete [manifest](provenance/manifest.json) maps every original object to
its filtered object, including unchanged mappings, raw-content hashes, sizes,
permitted edits and original retirement path identities. Its exact SHA256 is:

`a1df406d646524dbdaf23f778618e65246d49ddc5e90868c0dbcb7e0227e7252`

The [specification](provenance/spec-v1.json) records the approved transformation.
The [current provenance record](provenance/PROVENANCE-v2.md) identifies the source,
instrument and reviews. Neither the manifest nor the specification contains the
original held values, individual held-value hashes or an inverse patch.

Filtering is not a claim that any historical credentials are valid or that every
possible secret has been disproved. The precise scan scope, incidental common
text matches and qualification limits are recorded in the independent reports.
No credential probe or credential validity claim is part of this archive.

## Reconstruction and access

The original complete bundle is retained separately under restricted custody.
It is intentionally absent from this repository. Its SHA256 is:

`7f213b4f369ae1104eca38f586a6ca65ed5f1ebed2d18fd743957cd9c38a888b`

Reconstructing original bytes requires separately authorized access to that
bundle; the filtered repository alone cannot restore removed spans. An
independent reconstruction verified the original bundle's complete history,
tree manifest and object inventory. The documented custody is separate local
storage on the same filesystem, not proof of an independent physical backup.

Reproducing the filtered export also requires the exact reviewed private
instrument source, its qualified executable digest, the exact specification and
the original bundle. An authorized custodian must use an approved isolated
venue and compare the complete output against the pinned manifest. Historical
source does not need to be executed to inspect Git objects or verify mappings.

## Verification status

The included independent reviews establish original reconstruction,
specification fidelity, planned mappings, actual exported object bytes, closure,
ancestry and the bounded held-context scan. The affected neutral fixtures also
passed seven required tests across five packages in the migrated Go source.
The [qualification report](provenance/qualification/QUALIFICATION-v1.md) includes
the exact receipt, complete log, received results and reproducible instrument
source. This qualifies the specified Go consumer predicates, not every historical
Python test or an installed runtime. Earlier reports preserve their original
dated status and limits; [PROVENANCE-v2.md](provenance/PROVENANCE-v2.md) records
the current landing packet's acceptance boundary. Publication, independent destination fetch,
private visibility and archived state are separate observations; the existence
of this README or a local completion marker is not evidence that they occurred.
