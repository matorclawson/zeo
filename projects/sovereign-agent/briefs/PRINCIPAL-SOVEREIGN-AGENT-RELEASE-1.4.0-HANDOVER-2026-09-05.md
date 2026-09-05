**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HELD`

# Sovereign Agent 1.4.0 release handover

## Outcome

The Operator authorized a Sovereign Agent 1.4.0 release. Principal `sap1`
prepared the reviewed-source candidate as Sovereign Agent PR #85 at exact head
`92d6d32d761a735960b053ae01b53baaa151677a`.

The candidate is complete and verified but not merged, tagged, released on
GitHub, or published to PyPI by this filing. `HELD` means the release sequence
waits at the protected-trunk review/merge boundary; it does not mean a gate is
red.

## Release purpose

Version 1.4.0 is a backward-compatible correctness release for the two gaps
closed by merged PR #84:

1. `atomic_write` now uses unique same-directory temporary files and has
   behavioral proofs for replacement failure and simultaneous writers.
2. `record_sale` refuses non-positive quantities and inventory already
   promised through `reserved`, computes severity from post-sale available
   stock, and has no-partial-write and two-connection contention proofs.

This is a minor rather than patch release because callers that previously used
zero or negative quantities, or sold into reserved inventory, now receive an
intentional fail-closed `Refusal`. No public name is removed or renamed.

## Candidate contents

PR #85 changes only release surfaces:

- `pyproject.toml`, package `__version__`, and `uv.lock` to 1.4.0;
- exact version assertions in `tests/test_cli.py` and
  `tests/test_clean_import.py`;
- a dated 1.4.0 section in `CHANGELOG.md`, leaving `Unreleased` empty; and
- `docs/release-notes/1.4.0.md` with guarantees, migration impact, and
  explicit boundaries.

Runtime dependencies remain exactly `pydantic>=2,<3`; Python remains 3.14+.

The notes do not overclaim a full reservation lifecycle, catalog-authoritative
sale pricing, or parent-directory fsync. The book score is described as a
revision instrument, never as Manning or O'Reilly acceptance.

## Ground before preparation

The release source was a fresh clean clone of `profrodai/sovereign-agent` at
merged PR #84 commit `0840084e76038a67a286cf6ca84e0d73a848d8e7`.

At preparation time:

- GitHub's current public release was non-draft, non-prerelease `v1.3.0`;
- PyPI JSON reported version 1.3.0 with the previously recorded immutable
  wheel and sdist hashes; and
- the repository's newest tag was `v1.3.0`.

No 1.4.0 tag or immutable registry artifact existed.

## Verification

### Targeted behavioral surface

The version, file, inventory, persistence, and concurrency subset passed 53
tests.

### Exact committed repository gate

`make verify` passed at exact candidate head after commit:

- 476 passed, 10 deliberately deselected;
- runtime dependency exactly `pydantic`;
- 35 of 40 modules, 7,207 of 7,250 nonblank lines, 7 of 30 root exports;
- 13 of 13 curriculum exercises;
- 102 executable Python blocks and 92 byte-matched outputs;
- 13 of 13 companion labs deterministic twice; and
- hostile-path clean archive installed `sovereign-agent==1.4.0`, then passed
  471 tests with 5 Git-only skips and 10 deselections.

The pre-commit `make verify` was not counted as the clean-install proof because
the onboarding instrument archives `HEAD`; before the release commit it
correctly installed 1.3.0. The gate was rerun after commit and then explicitly
reported 1.4.0. This distinction is why the exact-head rerun is load bearing.

### Six-stage release-candidate gate

`scripts/verify_release_candidate.py` passed all six stages:

1. all 13 exercises twice from fresh source-tree roots;
2. built and installed wheel outside the source tree, then ran every exercise;
3. Andrea rubric machine-checkable portions;
4. proof-pack manifest verification;
5. local-pilot and live-pass non-claim boundaries; and
6. release reporting.

### Independent local artifact proof

A separately built wheel and sdist produced:

- wheel SHA-256
  `570fbca90710341b25ebb8f806acf0e9ca79dfef141d0e2004c00e80cec59e25`;
- sdist SHA-256
  `352877ad962c8a01100effbd805c4320919dbdf7f248185559fa6a6dd5c88f61`.

Wheel metadata reports version 1.4.0 and `pydantic<3,>=2`. A fresh Python 3.14
venv outside the source tree installed that wheel; CLI, import, and
distribution metadata all reported 1.4.0; the module resolved from that venv's
`site-packages`; and `sovereign-agent doctor` passed.

These are local candidate hashes, not predictions of hosted PyPI artifacts.
The tag workflow builds independently; immutable registry hashes must be read
back after publication.

## Instrument correction

The mandated cold-start command was run read-only against the work repository,
but its generated org SOW was rejected after inspection. It wrote to a doubly
nested path, declared `sow_repo: example-org/org`, and reported the latest
commit timestamp as both the first and last commit. The untracked generated
file was removed and is not evidence. No target work-repository byte was
changed by the survey.

This handover uses direct Git, GitHub, PyPI, gate, wheel-metadata, and installed
module evidence instead of laundering that defective report into the corpus.

## Release sequence after acceptance

1. Review PR #85 at exact head
   `92d6d32d761a735960b053ae01b53baaa151677a` and require green hosted checks.
2. Merge only after review. Verify the candidate head is an ancestor of the
   resulting `main` commit.
3. Create annotated tag `v1.4.0` on that exact accepted merge commit.
4. Publish the GitHub release from `docs/release-notes/1.4.0.md`.
5. Observe the tag-triggered `publish` workflow. The Operator approves the
   `pypi` environment gate if GitHub requests it.
6. Read PyPI JSON until 1.4.0 and both immutable artifacts appear. Record their
   actual hashes.
7. Install the real PyPI wheel into a new environment outside every checkout;
   verify CLI/import/distribution version and `doctor`.
8. File an append-only release closeout. Only then update
   `sovereign-agent-resources` to the real 1.4.0 hashes.

No retry should be made against an authentication or environment-approval
failure. Pause for the Operator at that exact gate.

## Resting state

PR #85 is the sole Sovereign Agent release candidate. No tag or publication is
authorized ahead of its exact-head review and merge. Returning Master and
Sparring seats begin here and do not recreate the packet from chat.
