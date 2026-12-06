**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — actual planned mappings independently validated; exported repository qualification pending

# Independent actual archive plan review v1

**Verdict: PLANNED_MAPPING_VALIDATED.** The received plan matches the exact
reviewed specification, original object inventory and allowed byte changes.
No blocker was found in this plan's mappings or disclosure fields. Principal
retains the export decision. This review neither executes the candidate nor
claims that a filtered repository has been exported, transferred or archived.

## Exact received artifact

| Binding | Value |
| --- | --- |
| Principal-reported isolated test/vet/build/plan request | `59d41f9818fadf4e9f27067379d82ca492f5c8bda51c4a626dc53e92b7468adb` |
| Received file | `/Users/rodbot/.local/share/zeo/go-only-migration-20260911/archive-filter-plan-receiving-v2/filter-plan-v1.json` |
| Independently measured plan bytes | 2,881,819 |
| Independently measured SHA256 | `a1df406d646524dbdaf23f778618e65246d49ddc5e90868c0dbcb7e0227e7252` |
| Instrument digest asserted by plan and supplied qualification binding | `a37259b73cba8ed109e9fb9869c08a9634c4b4a95a4047b38789d29f81f6ce86` |
| Reviewed instrument source, org repository | `514c3c0eecb9af9da703a61da9bcf23d93d48ba9` |
| Exact specification SHA256 | `2055235455eb2d10900297cd3f365375260bc56de56583ac68e6d60ef614616c` |
| Original source | `a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8` |
| Original bundle SHA256 | `7f213b4f369ae1104eca38f586a6ca65ed5f1ebed2d18fd743957cd9c38a888b` |
| Pinned original audit report SHA256 | `794617ab098944f8969b32c9bf148cc7ddac02233589400f9f567524781fe951` |

The received file was mode `0600`, owned by UID 501/GID 20. Its digest was
remeasured after verification and remained unchanged. The reported test/vet/build
result was not rerun here; the candidate executable was not launched or admitted
as a host tool. This review independently verifies the actual plan, not the
provenance of the reported executable beyond its exact supplied digest binding.

## Independent method

Original bytes came only from the fresh bare reconstruction documented in
product commit `0cf9876390a8f8ff860f7118ac02d56368e036dc`, at
`archive-reconstruction-independent-20260912-v1/reconstructed.git` under the
same private migration evidence root. System Git read raw objects with replacement
objects disabled. A read-only Ruby data verifier parsed the plan, specification
and pinned audit, rejecting duplicate JSON keys and unexpected mapping fields.
No archived code or candidate instrument was imported, evaluated or executed.
No filtered Git objects were written.

The verifier did not accept an entry because the candidate supplied matching
looking hashes. It checked every original entry against the pinned audit and
independently read original object body, then reconstructed the permitted
expected bytes in memory:

1. For each of the 11 edited blobs, only the 36 reviewed intervals were replaced
   by the separately specified neutral constructions. All intervening byte
   ranges remained original. Other blobs remained byte-identical.
2. For every raw tree entry, the original mode/name/order prefix was preserved
   exactly and only its 20-byte child object ID was replaced by that child's
   actual plan mapping. Child types were checked against the original mode.
3. For each commit, the original tree and ordered parent identities were mapped.
   Messages and all other retained header bytes stayed unchanged. If a child
   identity changed, only the permitted signature headers were removed and the
   exact original-OID provenance header was added. Otherwise the complete
   original commit, including its signatures, remained unchanged.
4. Git SHA1 object identity, raw-content SHA256 and byte size were calculated
   independently for those expected bytes and compared with every actual plan
   entry. Removed-signature hashes, edit coordinates and provenance flags were
   independently compared as well.

This validates the bytes that the plan promises. It does not substitute
reconstructed expected bytes for an inspection of a future exported repository.

## Complete object and graph results

| Object type | Original and planned unique objects | Changed | Unchanged |
| --- | ---: | ---: | ---: |
| Blob | 3,336 | 11 | 3,325 |
| Tree | 2,840 | 981 | 1,859 |
| Commit | 748 | 614 | 134 |
| **Total** | **6,924** | **1,606** | **5,318** |

All 6,924 original entries match the original audit's OID, type, size and SHA256.
All 6,924 planned object IDs, sizes and SHA256 values match the independently
reconstructed permitted bytes. Original entries are unique and sorted; filtered
identities are also unique. There are no missing source entries, extra mapping
entries, collapsed objects or unreachable objects in the reconstructed planned
graph. No original edited blob OID occurs in the planned filtered store.

The comparison covers 62,601 entries across the distinct raw tree objects,
748 commit-to-tree edges and 897 ordered parent edges. File names, tree entry
order and modes are unchanged. Every commit message and retained metadata byte
is preserved. Exactly 99 `gpgsig` headers are removed, with matching recorded
SHA256 values, and 614 changed commits receive their original-OID provenance
header. No `gpgsig-sha256` or `mergetag` removal occurs in this actual plan.
Unchanged commits retain their original signatures.

The sole planned ref remains `refs/heads/python-final-20260911` and maps to:

`320291acafd9a8c73c89ebfaa84ee8a842d8f4bf`

PR111's original commit `a0276e140b2000fce56f9f4e5765e216848d8567` maps to:

`a8f12c5da8a7a037672435f01385c3078005f8d9`

That mapped predecessor remains reachable through the planned commit-parent
graph from the mapped tip. All 262 original retirement mode/OID/path rows and
all 12 group records in the actual plan exactly equal the pinned specification.
Their prior original-tree and manifest-document comparison is recorded in
product review `9abc6ede98c4b92b9f96c342d4436b273a3da629`. This plan preserves
original retirement identities for reconstruction; it does not mislabel changed
filtered blob identities as their original bytes.

## Actual manifest disclosure and expected content

The entire received manifest, including all keys, paths, reconstruction text,
object hashes, edits and group fields, was compared in memory against all 12
original held byte sequences. **Zero occurrences** were found. The independently
constructed neutral values also contain none of those sequences. No held value,
held-value hash or inverse patch was printed or added to this review.

Inspection of the expected transformed raw object bodies found no occurrence
of the original opaque sequences O01–O05, O07–O10 or O12. Only the incidental
common-word matches already distinguished in the specification review remain:
1,527 raw substring occurrences for O06 and 168 for O11. Those equal the original
counts minus their three and one context-bounded held spans respectively.
They include the previously enumerated unrelated negative controls and ordinary
text; broad substitution would alter material outside the approved scope.
This review therefore does not claim universal absence of every common character
sequence whose held field happened to contain the same spelling.

These expected-body checks strengthen the actual mapping review, but they are
not a scan of exported bytes. The full export closure, including its stored
objects, refs, names, metadata and any packaged artifact, still needs independent
inspection against the reviewed plan and the complete filtered-content policy.
The instrument's general missing whole-output scan guard remains as documented
in the prior specification review. A local `COMPLETE` marker does not close it.

## Remaining acceptance boundary

Principal may use this immutable review in the export decision for this exact
plan and instrument digest. Actual exported objects must subsequently match the
plan; affected fixture behavior must be qualified in the approved isolated
venue; the generated neutral inputs must receive explicit scan disposition; and
independent destination retrieval and private/archived state readback remain
separate obligations. None of those facts follows from this plan alone.

The original reconstruction record is a **product** commit, not an org commit.
Its restricted local access and same-filesystem storage limits continue to
apply. This task changed no source, original bundle, staging repository,
received plan, removal simulation or remote state.
