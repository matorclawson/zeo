**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HANDOVER`

# Sovereign Agent 1.4.0 publication closeout and resources handover

## Outcome

Sovereign Agent 1.4.0 is released on GitHub and PyPI. The accepted release
candidate became `main` commit
`3ad8e52788b9c10902e166cf3ddc6fa108e22a12`; annotated tag `v1.4.0` peels to
that exact commit; the hosted publication workflow succeeded; PyPI exposes both
immutable 1.4.0 distributions; and a fresh registry-only install passed CLI,
import, distribution-metadata, and doctor checks.

The release itself is closed. The resting `HANDOVER` status refers only to the
separate maintained-resource catalog migration, now open as
`profrodai/sovereign-agent-resources` PR #11 at exact head
`f96665438d631e27195249edf695d56980cb77be`. Returning Master and Sparring
seats review that exact diff; they do not recreate the release or publish it
again.

## Accepted source and immutable tag

- Release PR #85 candidate:
  `92d6d32d761a735960b053ae01b53baaa151677a`.
- Merged `main` commit:
  `3ad8e52788b9c10902e166cf3ddc6fa108e22a12`.
- Annotated `v1.4.0` tag object:
  `83b0a3086c9747791f86605fcaf6eaf1c0d3cd72`.
- Peeled tag target:
  `3ad8e52788b9c10902e166cf3ddc6fa108e22a12`.
- GitHub release: non-draft, non-prerelease, published at
  `2026-09-05T20:57:01Z`.

The candidate head is an ancestor of the merge commit. The tag therefore binds
the reviewed release content as merged, rather than a later moving branch tip.

## Hosted publication evidence

GitHub Actions publish run `33991592109` was triggered by the tag push at head
`3ad8e52788b9c10902e166cf3ddc6fa108e22a12` and completed successfully at
`2026-09-05T21:12:45Z`:

- build: success;
- publish to PyPI: success after the Operator approved the protected
  environment;
- TestPyPI: deliberately skipped by the workflow's release routing.

PyPI's version-specific JSON returned two 1.4.0 artifacts:

| Artifact | Size | SHA-256 | Uploaded |
|---|---:|---|---|
| `sovereign_agent-1.4.0-py3-none-any.whl` | 133,582 bytes | `6e2f9ef97fd269cf9d8b2868c8b45d8a714eb74caed2c1895dee4bc9401e625c` | `2026-09-05T21:12:41.725238Z` |
| `sovereign_agent-1.4.0.tar.gz` | 218,678 bytes | `de6397aabe98c066a5227961c6551372df411da6252a22d50708bc5e924ff6c9` | `2026-09-05T21:12:43.259622Z` |

These are the hosted registry hashes. They intentionally differ from the local
candidate-build hashes in the preceding handover because the tag workflow
built fresh distributions.

## Fresh PyPI consumer proof

A new Python 3.14 virtual environment was created outside every checkout. With
the index fixed to `https://pypi.org/simple`, `uv pip install --refresh
sovereign-agent==1.4.0` installed the registry distribution. The resulting
environment reported:

- `sovereign-agent --version`: `1.4.0`;
- package `__version__`: `1.4.0`;
- installed distribution metadata: `1.4.0`;
- module path: the new environment's `site-packages`, not a source checkout;
- `sovereign-agent doctor`: all checks passed.

This closes the distinction between a successful upload job and an installable
public release.

## Maintained resources migration

The resources repository's own `make migrate` mechanism verified that 1.4.0
exists on PyPI before writing, advanced the shared Sovereign Agent pin, changed
both maintained project pins, and regenerated both lockfiles. The locks contain
the hosted hashes above.

Current reader-facing verification text and the advanced-patterns `uvx`
command were also advanced to 1.4.0. Historical 1.0.0 instructor evidence,
resource package versions, capability identifiers, frozen community snapshots,
and ZeoCore's 0.6.0 pin were not rewritten.

At resource head `f96665438d631e27195249edf695d56980cb77be`:

- `make validate`: pass, 11 tooling tests, zero lint errors and warnings, six
  projects sound;
- `make check-all KEEP_GOING=1`: pass for all six projects;
- both maintained Sovereign Agent projects installed
  `sovereign-agent==1.4.0` from the registry and passed their smoke commands;
- hosted `offline gate`, `install every project`, and `zeo` checks: success;
- PR #11 is mergeable and held only for review.

## Instrument finding

`scripts/migrate_catalog.py` promises to move README verification text with the
pin, but its replacement currently recognizes only `sovereign-agent==1.3.0`.
The catalog READMEs use `Verified with: sovereign-agent 1.3.0`, and one current
command uses `sovereign-agent@1.3.0`; therefore the migration dry run did not
enumerate those stale current-version strings. They were corrected narrowly in
PR #11 and the full gates passed.

This finding does not invalidate the version, dependency, lock, installed
package, or smoke-test evidence. It is a future tooling-hardening opportunity;
it was not mixed into this release migration.

## Resting boundary

Do not recreate tag `v1.4.0`, rerun publication, or republish 1.4.0. Immutable
GitHub and PyPI release state is complete.

Review and merge resources PR #11 only at exact head
`f96665438d631e27195249edf695d56980cb77be` with its hosted checks green. A
head move requires a fresh review. No other Sovereign Agent action is pending
in this release correlation.
