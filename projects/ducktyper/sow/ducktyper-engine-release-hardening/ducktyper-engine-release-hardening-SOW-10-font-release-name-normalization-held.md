---
sow: ducktyper-engine-release-hardening
n: 10
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
incarnation: 54f5ceeb
done_when: 'The transport-name correction is on DuckTyper trunk, font-pins/v1 is materialization-proven through the merged package, engine/v0.1.5 completes the tag-owned workflow at exit zero, its GitHub Release publishes, and the fresh acceptance slate is routed to Operator eyes.'
restaufwand: 2
abweichung: RESOLVED-FORWARD
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: 'Operator private-package decision 2026-09-05'
branch: principal/dtp1/font-transport-incident-sow-10-20260905
depends_on:
  - 'sow: ducktyper-engine-release-hardening-SOW-09-private-font-package-held-on-merge'
  - 'ruling: RULING-424'
issue_first: true
last_head_sow_repo: 1aa738b3610d9e6ba497d1c682a747825e139be1
last_head_work_repo: c864a6e8ade81be010bcbce43c9ade61d15266cb
last_host: matormini-01.local
next_three_acts:
  - 'Operator merges DuckTyper PR #130 after its exact-head GitHub gate passes; Principal does not self-merge protected trunk.'
  - 'Principal updates main and re-runs make fonts-publish and make fonts-materialize through the merged transport-name correction, preserving the existing immutable font-pins/v1 Release.'
  - 'Principal cuts engine/v0.1.5, requires a green tag-owned attestation and GitHub Release, provisions the immutable operations worktree, and renders the fresh acceptance slate.'
sow_worktree: /private/tmp/org-dtp1-font-transport-incident-sow-10-20260905
work_worktree: /private/tmp/ducktyper-dtp1-font-release-name-normalization-20260905
standdown_cause: HELD-ON-MERGE
standdown_ground: 'DuckTyper PR #130 is remotely durable and locally fully gated, but protected trunk requires an external exact-head merge before the release sequence may continue.'
supersedes: 9
ledger:
  - claim: private-font-release-published-from-reviewed-trunk
    state: PROVEN
    commit: ducktyper@b8a06f2f0fce0e45703fabf790362bfa44770670
    check: 'Annotated tag font-pins/v1 object 59fed2e0b3256b5f328d17f067ae8c92c7312e58 peels to merged main b8a06f2f0fce0e45703fabf790362bfa44770670; its non-draft private GitHub Release published 2026-09-05T04:10:31Z with 82 assets.'
    gate: 'git ls-remote tag object and peel; gh release view; authenticated asset census'
  - claim: github-release-transport-name-normalization-discovered
    state: FINDING
    commit: ducktyper@b8a06f2f0fce0e45703fabf790362bfa44770670
    check: 'GitHub exposed both comma-bearing Fraunces filenames with periods in their Release asset names. All 82 assets existed, but the package correctly refused because two canonical catalog names were absent after download.'
    gate: 'Real authenticated publication and download, not a fixture or inferred API contract'
  - claim: transport-name-correction-remotely-durable
    state: HELD
    commit: ducktyper@c864a6e8ade81be010bcbce43c9ade61d15266cb
    check: 'PR #130 head equals origin branch head; the correction defines comma-to-period transport mapping, rejects normalized-name collisions, and restores canonical names before digest verification.'
    gate: 'Package lint and typecheck exit 0; 9 tests pass; full pre-push repository gate exits 0'
  - claim: real-private-release-materialization
    state: PROVEN
    commit: ducktyper@c864a6e8ade81be010bcbce43c9ade61d15266cb
    check: 'make fonts-materialize authenticated to the real private font-pins/v1 Release, restored both canonical comma-bearing Fraunces names, and SHA-256 verified all 80 catalog files; repeat make fonts-publish completed proof-only without overwriting the immutable Release.'
    gate: 'Real GitHub Release assets through gh; zero substituted fixtures'
  - claim: engine-v015-held-on-correction-merge
    state: HELD
    commit: ducktyper@c864a6e8ade81be010bcbce43c9ade61d15266cb
    check: 'No engine/v0.1.5 tag exists or is authorized before the transport-name correction lands on main.'
    gate: 'The next release cut starts only from merged reviewed trunk'
---

# DuckTyper engine release hardening SOW-10 — font Release name normalization held on merge

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** HELD · **Lifecycle:** HANDOVER

## Outcome

SOW-09's package merged as DuckTyper PR #129 at
`b8a06f2f0fce0e45703fabf790362bfa44770670`, and the first private font
Release was published from that reviewed trunk. Annotated tag object
`59fed2e0b3256b5f328d17f067ae8c92c7312e58` peels to that exact merge commit;
the non-draft `font-pins/v1` Release carries all 80 font bytes plus OFL and
receipt metadata.

The post-publication proof then found a real transport boundary: GitHub
normalizes commas in uploaded Release asset names to periods. The two Fraunces
variable fonts therefore arrived under transport names that differed from the
catalog even though their bytes were present. The package refused rather than
silently accepting a noncanonical materialized tree. No engine release was
cut from that refusal.

DuckTyper PR #130 contains the bounded correction. It makes the transport
mapping explicit, proves that distinct canonical names cannot collide after
normalization, and restores canonical names immediately after authenticated
download and before SHA-256 verification. Catalog identity remains authoritative;
the external transport does not rename the production-facing font tree.

## Hard-byte evidence

- `font-pins/v1`: annotated object
  `59fed2e0b3256b5f328d17f067ae8c92c7312e58`, peeled commit
  `b8a06f2f0fce0e45703fabf790362bfa44770670`, Release published
  `2026-09-05T04:10:31Z` with 82 assets.
- Correction exact head:
  `c864a6e8ade81be010bcbce43c9ade61d15266cb`, remotely durable as PR #130.
- Package strict lint and typecheck: exit 0; nine tests pass, including the
  exact Fraunces mapping and a normalized-name collision refusal.
- Real authenticated `make fonts-materialize`: 80 files downloaded and
  SHA-256 verified, with both canonical comma-bearing Fraunces filenames on
  disk.
- Repeat `make fonts-publish`: exit 0 in proof-only mode against the existing
  immutable Release; no tag or Release asset was overwritten.
- Full repository pre-push gate: true exit 0.

## Honest boundary

Publication and correction behavior are proven against real private GitHub
assets, but PR #130 is not yet on trunk. A feature-head proof cannot authorize
`engine/v0.1.5`. The release, its tag-owned attestation, the pinned operations
worktree and the fresh acceptance slate remain HELD until external merge and
merged-head re-verification.

## Resume pointer

Merge DuckTyper PR #130 at exact head, update main, and re-run the package
publication/materialization proof. Then cut `engine/v0.1.5`; only a green
tag-owned workflow authorizes its GitHub Release and the fresh acceptance
slate. Coordination remains org issue #412. Returning Master and Sparring read
SOW-08 through this successor before touching the release lane.
