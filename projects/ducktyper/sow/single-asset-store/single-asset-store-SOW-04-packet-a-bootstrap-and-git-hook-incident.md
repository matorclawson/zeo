---
sow: single-asset-store
n: 4
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-04'
updated: '2026-09-04'
genre: sow
done_when: 'rodriveracom/ducktyper-assets PR #1 is admitted and merged at the reviewed exact head; protected main runs the same make verify gate; Packet B selects one existing high-use SVG only after the admission foundation is on trunk.'
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper-assets
requested_by: operator:2026-09-04-principal-only-ducktyper-ownership
branch: principal/dtp1/packet-a-bootstrap-v2-20260904
last_head_sow_repo: 82e3768fa0c06d3f087e7a06bc8601a8130a516b
last_head_work_repo: 6544657ffc2bcf1a87bcf2a5a0a4d7989ae37fa3
sow_worktree: /private/tmp/org-dtp1-ducktyper-assets-packet-a-20260904
work_worktree: /private/tmp/ducktyper-assets-dtp1-packet-a-v2-20260904
---

# SOW-04: Packet A bootstrap delivered; nested Git hook incident contained

## Outcome

The Operator created the private `rodriveracom/ducktyper-assets` repository.
Principal implemented Packet A on its first isolated branch and opened
DuckTyper Assets PR #1 at exact head
`6544657ffc2bcf1a87bcf2a5a0a4d7989ae37fa3`.

The proposed tree establishes the definitive-image boundary without promoting
any legacy asset: `assets/` is empty of image payloads, the manifest has zero
entries, the parsed admission and manifest gates are live, and all negative
payloads are generated only inside temporary test directories. No paid
provider was called.

## Delivered bytes

- `tools/asset_policy.py` parses XML and refuses raster magic, embedded image
  data, image/feImage, foreignObject, canvas, object/embed/iframe/audio/video,
  script, event handlers, DTD/entities, external references, unresolved
  internal references, font-dependent text, a non-SVG namespace, and geometry-
  empty documents.
- `tools/validate_assets.py` closes repository admission over payload paths,
  symlinks, logical IDs, brand boundaries, roles, SHA-256, byte size, source
  identity, exact-digest Operator approval, and first asset release.
- `schema/asset-manifest.v1.schema.json` makes the v1 record shape explicit.
- `tests/test_asset_policy.py` carries eleven tests. Forbidden image bytes and
  malformed SVG controls are created at runtime and never committed.
- `.githooks/pre-commit`, `Makefile`, and `.github/workflows/verify.yml` make
  `make verify` the local, commit, and CI gate.
- `evidence/ducktyper-c3da054f-asset-census.v1.json` is an explicit 200-row
  disposition generated directly from Git objects, not a working tree.

## Exact census receipt

The census tool resolves the requested treeish to its commit, walks
`git ls-tree`, and reads each blob with `git cat-file`. The output binds itself
to `c3da054f18db8335d7c95bd5f67d5bc1300885af` and reports:

```text
159 SVG candidates     54,020,908 bytes     159 ADMIT / 0 REFUSE
39 raster sources     217,444,453 bytes     SOURCE_ONLY, never promoted
2 provenance JSON files
0 unsupported files
```

The evidence artifact SHA-256 is
`60448a1af787cf9cc8ce443ca080621070ae48febea3e1310aa9d77c8624c151`.
This reproduces brief 03's corrected exact-archive totals digit for digit while
making commit identity part of the instrument.

`ADMIT` here is structural candidacy under the implemented predicate. It is not
repository promotion: approval/provenance manifest entries, exact-byte copy,
asset tagging, engine lock, shared view, and release pack remain Packet B and
later work.

## Verification

At the clean proposed tree:

- `make verify` exited 0;
- all eleven tests passed;
- the complete test suite also passed with an inherited `GIT_INDEX_FILE`, the
  hook context that exposed the incident below;
- the branch head remained byte-identical before and after the nested-Git test;
- `git diff --check origin/main...HEAD` exited 0;
- filesystem census found zero PNG, WebP, JPEG, GIF, TIFF, AVIF, or PSD files;
  and
- the clean proposed commit tree
  `4b788ccaf8755bc78d659e42ee7707d446b00e47` exactly matches the final tree
  that passed the repository-owned pre-commit gate.

## Incident and containment

The first commit attempt ran `make verify` from Git's pre-commit hook. The
exact-tree census test created a temporary Git repository, but its nested Git
commands inherited the outer hook's local repository environment—most
materially `GIT_INDEX_FILE`. The fixture commit therefore moved the outer
branch from `0dc5aa9` to unintended local commit `aec6ce8`, deleting the README
and adding `packages/assets/src/assets/committed.svg`. Git then refused the
intended commit with `cannot lock ref HEAD` because the expected head had
changed. The refusal prevented an ambiguous commit.

The first repair cleared the inherited variables for the fixture repository's
own Git commands. The next pre-commit run still went red because the census
subprocess itself had not received the sanitized environment. That refusal
prevented the partial repair from landing.

The final regression clears every name returned by
`git rev-parse --local-env-vars` for both the fixture commands and the census
subprocess. The hook-context test now proves the outer head does not move.

The contaminated branch was never pushed. Its final verified tree was placed
on clean one-commit branch `principal/dtp1/packet-a-bootstrap-v2-20260904`,
parented directly to `origin/main`; source and clean tree hashes were compared
before the clean worktree was created. Only the clean branch and commit
`6544657f` reached origin.

## Remaining sequence

1. Admit and merge Assets PR #1; re-prove `make verify` on protected main.
2. Packet B: select one already-vectorized high-use SVG with existing
   provenance, bind the Operator's prior approval to its exact digest, promote
   it without a provider call, and tag the first immutable asset release.
3. Add DuckTyper's asset lock, shared content-addressed view, doctor, resolver,
   and portable release pack with missing/corrupt/wrong-brand controls.
4. Build the 39-row raster disposition and migrate remaining SVGs in bounded
   batches. No tracked DuckTyper payload is removed before every consumer has a
   verified locked replacement.

## Catch-up note for Master and Sparring

The Operator temporarily paused Master and Sparring workflows and directed the
Principal to own DuckTyper implementation end to end. This SOW records work
performed during that interval; it does not manufacture a Master merge or a
Sparring verdict. On return, the seats can reproduce the exact census and
review PR #1 from the hashes above without reconstructing chat history.
