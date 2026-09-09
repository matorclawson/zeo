# DuckTyper IR Bible — verified probe outputs and elder corrections

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

Supersedes joint-diagnostics v1's evidence-packaging status. Its measurement definitions
and finite-sample qualifications remain in force. Paper-performance v3 and face-construction
v1 retain their wider contract and art scope. This correction introduces an output ledger;
it does not change paint, masks, poses, evaluation thresholds or production selection.

## Latest review and action

Issue612 comment5593604908 reviewed the374637-byte packet at org0360b1bc, verified all
five records, ran its self-test and checked numerical consistency across225samples.
The reviewer accepts the qualifications and identifies one omission: the report's `inputs`
ledger contains loaded inputs, not the18 newly written negative-probe outputs. The prior
prose said the new IR/native PNG hashes accompanied the report. A separate repository
evidence file did carry probe hashes, but it was not embedded in the forwarded packet.
The omission is real and is fixed in both the instrument and the replacement packet.

Comment5593607012 is Steward correction msg_ddbddaf7-226b-48f5-b96a-e817be74a269,
superseding section C of msg_6a09617b-f7d8-4392-b82d-17a3aa9b933e. It accepts the
Principal's qualifications: semantic references must be independent, point displacement
does not imply gap freedom, and ink does not imply intent. A/B/C4/D stand within their
earlier scope. Both complete new comments are embedded with their IDs and timestamps.

The first reviewer explicitly did not replay the216 native-frame comparisons or run
the109 product tests. Those remain Principal-executed evidence, not newly independent
certification. The reviews do not approve moving art, facial replacements or live Runtime.

## Implemented correction

Private instrument `dtp3-joint-diagnostics-v4.mts` adds an `outputs` array to
`diagnostics.json`. Each entry has a relative `file`, exact `bytes`, and hexadecimal
`sha256`. There are exactly18 unique entries: nine authored probe JSON files and nine
native1024×1024 PNG files. Output writes still refuse existing files. The helper reads
back the bytes actually written, checks equality and records their hashes. Duplicate or
nonlocal filenames refuse, and completion requires all18 entries before the report exists.
Entries are sorted by filename. The input ledger remains separate.

No report self-hash is put inside the report. Its complete bytes are hashed by the flat
packet's enclosing record. Likewise, the packet's own digest is reported at publication.
There is no recursive or self-certified checksum claim. These hashes establish artifact
identity, not anatomy, quality, or provenance beyond the explicitly recorded generation.

V4 reruns the same216 archived exposures and nine extra −0.44rad wrist probes using the
same shared resolver and renderer. Independent post-run checks must compare all18 actual
files with their ledger entries and with v3's output bytes, and compare the report after
removing only the new `outputs` field with the prior report. The verified run therefore
demonstrates a packaging-only change, not merely a matching headline summary.

## Measurement definitions retained

All rasters are1024×1024, with sampled occupancy at alpha≥128. Coordinates, proposed
ownership polygons and source hashes are in the embedded recipes and report. Every
archived resolved frame and native RGBA raster is compared against the current shared
resolver/renderer result. Input asset hashes are checked before use.

C1 compares canonical pixel-centre assignments from prior and corrected proposals.
Movement disagreement means their owner transforms differ by more than0.5delivery pixels;
visible disagreement counts thresholded diagnostic contribution after actual occlusion.
Exact source RGBA is checked before attributing original paint. C's repainted ellipse
pixels are excluded from that attribution. A/B have no source-paint mismatches. B/C's
zero ownership disagreement is consistency against their own proposed masks, not semantic
proof. An independently approved map, versioned with canonical art, is still absent.

C2 uses an UNAPPROVED candidate zone: visible canonical proposed arm/hand silhouette
within the wrist-centred ellipse of radii1.4×fill.rx and1.7×fill.ry. The proximal transform
is stationary and enforced. Reports distinguish area uncovered by both joint parts from
area uncovered in the entire scene. An unreviewed zone can demand inappropriate coverage;
these numbers identify inspection locations, not automatic construction failures.

C3 traces each isolated part's4-neighbour alpha boundary within that zone. An inked point
has a pixel with alpha≥128 and every RGB channel≤80 within Chebyshev radius2. Empty
boundary means a null fraction; malformed/empty zones refuse. This is local boundary ink,
not a certified exposed-cut segment or closed outline. Missing ink on a concealed joint
is not a defect. Ink on an exposed edge remains pixel evidence, with intent and acceptance
belonging to provenance and the operator's visual judgment.

The existing C is an ellipse added to B's hand, not a completed border along both parts'
actual cut edges. It does not satisfy the Steward's differently ordered C4 artwork recipe
by being relabelled. That construction task and wider art qualification remain open.

## Erosion proposal disposition

The Steward offers a margin-based sufficient-condition approach for a rigid distal piece,
fixed pivot, stationary proximal piece and stationary zone: test coverage using an eroded
distal shape at sample angles. This is a different proposition from the withdrawn claim
that subpixel angular spacing alone guarantees coverage.

Decision: retain discrete measurements in this instrument; do not adopt a continuous
coverage guarantee in this packaging correction. Adopting such a guarantee needs an
explicit geometric interpretation of thresholded pixels, angular neighborhoods, a declared
distance metric, a justified raster error bound and adversarial tests. A generic additional
one-pixel allowance is not an implemented, validated raster contract. No blanket claim
about the correctness or incorrectness of all possible erosion implementations is made.
The proposed research does not block the already authorized facial/construction work.

## Results and their limits

Maximum pair-uncovered candidate-zone pixels across the original24 exposures per variant:

| Character | A prior extraction | B corrected overlap | C overlap plus ellipse |
|---|---:|---:|---:|
| Mator |4071|623|623|
| ProfRod |1103|218|218|
| Quackster |1381|211|211|

At the additional −0.44rad wrist sample:

| Character | A | B | C |
|---|---:|---:|---:|
| Mator |1991|427|427|
| ProfRod |852|39|39|
| Quackster |919|353|353|

The corrected construction improves sampled coverage. The ellipse gives no additional
coverage benefit. Quackster353 versus211 shows why the original clip is not a stand-in
for that added pose. At the negative probe, B/C hand ink counts remain Mator0/167,
ProfRod14/132 and Quackster0/153. Counts remain conditional on the candidate zone.
All225 detailed records, including both parts' ink measurements, accompany this packet.

## Continuing work and delivery

No provider call or product-code change occurs here. ProfRod's jaw crop and Quackster's
truncated lower beak remain rejected; Mator remains the bounded positive reference.
Face-construction v1 still calls for a mouth-free base with isolated ProfRod mouth cels
and complete Quackster beak cels preserving the contour. Semantic mask approval, wider
acting art, live Runtime connection/trust and the canonical renderer remain distinct
unfinished obligations. Neither these elders nor this checksum fix qualify them.

The forwarding deliverable is one flat Markdown file below1000000bytes, including the
complete current instrument, report with the18-output ledger, source recipes and reviews.
Native raster files are identified by exact bytes and hashes without embedding an archive.
The source is sufficient to inspect the measurement and output-ledger logic; native replay
still requires the recorded local input assets. The self-test runs without those assets.
