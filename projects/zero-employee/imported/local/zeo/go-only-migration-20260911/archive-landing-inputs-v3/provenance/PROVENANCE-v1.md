**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** PREPARED — landing data only; fixture qualification and remote acceptance pending

# Archive provenance and reproduction bindings

Destination: private `profrod-principal/zero-employee-python-archive`.
Intended default orphan branch: `archive-info`. Dated historical branch:
`python-final-20260911`. This packet creates no Git ref or remote state and does
not modify the independently verified export repository.

| Input or result | Exact identity |
| --- | --- |
| Original tip | `a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8` |
| Filtered tip | `320291acafd9a8c73c89ebfaa84ee8a842d8f4bf` |
| Original complete bundle SHA256 | `7f213b4f369ae1104eca38f586a6ca65ed5f1ebed2d18fd743957cd9c38a888b` |
| Original bundle size | 6,603,564 bytes |
| Pinned original audit report SHA256 | `794617ab098944f8969b32c9bf148cc7ddac02233589400f9f567524781fe951` |
| Reviewed private org instrument source commit | `514c3c0eecb9af9da703a61da9bcf23d93d48ba9` |
| Instrument source directory | `tools/stream-instruments/archive-filter-20260912-v1` |
| Qualified filter executable SHA256 | `a37259b73cba8ed109e9fb9869c08a9634c4b4a95a4047b38789d29f81f6ce86` |
| Exact specification SHA256 | `2055235455eb2d10900297cd3f365375260bc56de56583ac68e6d60ef614616c` |
| Exact manifest SHA256 | `a1df406d646524dbdaf23f778618e65246d49ddc5e90868c0dbcb7e0227e7252` |
| Exact manifest size | 2,881,819 bytes |
| Received filtered export archive SHA256 | `6a1cbfb67089f58039ea043bca9cb5d1a8cd076f0c80051df709ae3cc23fda1b` |
| Export archive size | 25,219,200 bytes |
| Original retirement manifest document SHA256 | `eebfc3c233d08652dcf554945b047acdb2fdf43b49c8cd98aa42258e70b8df38` |
| Original retirement rows | 262 mode/OID/path records |
| Historical predecessor, PR111 | `a0276e140b2000fce56f9f4e5765e216848d8567` |
| Mapped predecessor, reachable from filtered tip | `a8f12c5da8a7a037672435f01385c3078005f8d9` |

The original-to-filtered object map is complete and one-to-one. Of 6,924 objects,
1,606 change and 5,318 remain unchanged. Changed objects comprise 11 blobs,
981 trees and 614 commits. All 897 ordered parent edges remain represented.
Exactly 99 invalidated gpgsig headers are removed and their hashes recorded;
614 changed commits receive original-OID provenance headers. Unchanged commits
retain their original signatures. Filtered commits must not be described as
byte-identical or signature-equivalent to changed original commits.

## Included immutable reports

These are exact copies from the product repository, preserving all prior status
statements. Later stages qualify earlier pending statements only within their
own explicit scope:

1. [Independent original reconstruction](reports/go-only-archive-independent-reconstruction-20260912-v1.md), authored at product `0cf9876390a8f8ff860f7118ac02d56368e036dc`.
2. [Specification review](reports/go-only-archive-filter-spec-review-20260912-v1.md), authored at product `9abc6ede98c4b92b9f96c342d4436b273a3da629`.
3. [Actual planned mappings](reports/go-only-archive-actual-plan-review-20260912-v1.md), authored at product `e5c556f8c334bc7e8d843cfb24a845476792cbe8`.
4. [Actual export review](reports/go-only-archive-actual-export-review-20260912-v1.md), authored at product `c092bd8d032ab78961142622ea9fe41446fcc5af`.

The first three files were copied from product e5c556f8; the fourth was copied
from c092bd8d. `SOURCE-INVENTORY-v1.json` binds these paths and exact copied
bytes. The root `SHA256SUMS` covers every landing payload file except itself.
Those hashes verify packet integrity; they are not signatures or approvals.

## Remaining acceptance and safe reproduction boundary

At preparation, the actual export's mapping, object-byte comparisons, full
closure, strict fsck, dated ref, predecessor ancestry and bounded held-context
scan have an independent accepted review. Affected neutral-fixture behavioral
qualification remains pending. No remote push, independent retrieval, default
branch selection, visibility confirmation or archived-state receipt is produced
by this packet. The last Principal observation described the destination as
private, empty and unarchived; that is contextual information, not an observation
made by the packet author.

Before transfer, Principal must combine the fixture result and export review
and confirm the exact landing payload. After transfer, independently retrieve
the dated branch and compare its complete manifest object closure, verify the
landing tree bytes separately, confirm `archive-info` is an orphan/default
branch, and read back private visibility and archived state. Keep the original
restricted bundle out of that transfer. Historical workflow files are part of
the preserved dated tree; they do not authorize workflow activation or wider
credential scope. A permission refusal requires a separately bounded resolution.

Reproduction requires authorized access to the restricted original bundle,
original audit, exact private instrument source and qualified toolchain or
executable. Verify their digests before use in the approved isolated venue.
Compare every output object and ref against the manifest and reviewed permitted
byte transformations; do not treat fsck, a COMPLETE marker or expected counts
alone as proof. The full-object map and specification are safe provenance data;
they are not an inverse patch and cannot recreate withheld original bytes.
