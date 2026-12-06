**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE

# Independent retained eighteen runtime refs disclosure review

PASS for normal product ancestry preservation of the exact eighteen frozen heads, provided the preservation commit retains the approved active Go tree unchanged. No additional filtered archive export is required for the 754 newly reachable objects in this finite comparison. This is a disclosure and ancestry eligibility verdict, not acceptance of the intermediate implementations as active runtime behavior. No merge, source mutation, publication, archived program execution or candidate host execution occurred during review.

The comparison anchor is product `1154a5096077f666b8cbcb96a234be01d08e7e37`, active tree `0c1a85e724758da6bd6855374ca1a7a8a41a7f26`, together with advertised main `89bda71f293cbd571f0088fa50a3417ab508f40c`. The exact source heads and local ref names are recorded in the machine evidence below. System Git independently enumerated the complete positive source union of 9,200 objects and current union of 9,338 objects; their actual set difference exactly equals the ledger's 754 rows: 195 commits, 553 trees and six blobs. This review does not treat Git revision exclusion as proof of a full object-set difference.

All 754 complete raw objects were read as data and independently checked for type, size and Git OID. Every supplied blob/commit SHA256 and each of 195 message SHA256 values matched. All six complete Go blob bodies and all 195 commit messages were read; the messages total 12,316 bytes. Commit headers contain only ordinary tree, parent, author and committer fields. Complete raw headers and all tree bodies were included in the sensitive-literal scan. Every listed occurrence of the six blobs was independently re-enumerated from all 195 commit trees: 83 occurrences, all mode 100644, confined to four Go source paths.

| Blob | Bytes | Path |
| --- | --- | --- |
| `1d41bdf0aa59655f1beae22f724081057698e82a` | 4,822 | `cmd/zeo-cutover/main.go` |
| `6204db30a95907b2754eeaf00209766bdc245de2` | 6,014 | `cmd/zeo-cutover/ci_policy.go` |
| `908364330f3b4e6f6464447dcf8fb77fdcd28854` | 14,079 | `internal/runtimecutover/ci_policy_admission.go` |
| `a8c85c471a999074348e7e0505b48e6c368e5a9f` | 16,473 | `internal/runtimecutover/ci_policy_admission.go` |
| `cc5f833cb8c999d4d3bb13cccc22887f0b0ec6a1` | 5,550 | `cmd/zeo-cutover/ci_policy.go` |
| `d604bab6743a2247ddba687b318cbc838ec934ec` | 24,284 | `internal/corpus/command.go` |

These are intermediate command routing, CI admission transport and corpus command implementations. The admission pair adds credential role separation; the CLI pair adds proof staging/reconciliation dispatch. Their source contains credential path contracts and validation diagnostics, without embedded credential material. The six new blobs contain no Python implementation, binary or compressed container. Historical commits can reference already reachable historical content; this verdict requires that no historical tree replace the approved active tree.

The existing archive disclosure mechanism was reused with only the finite input enumeration changed. It derives the twelve held sequences in memory from the pinned original filter specification, never printing their values. Across 755 raw surfaces (754 objects plus provenance), there are zero opaque held sequence matches, zero credential-shaped literal detections, zero suspicious credential assignment detections and zero URL credential detections. One O06 occurrence appears only as an ordinary adjective substring in commit `8ccf351a926b1d7eca3adc91d33cf79e2f2d1c07`; its complete message was inspected and it is not a credential context. It must not be indiscriminately removed. O11 and all other groups have zero raw matches.

The long quoted literal scan returned 1,257 candidates: 1,255 object/checksum hexadecimal values and two provenance field identifiers. All classifications were resolved. The retained encoded-data check considered 1,836 strictly decodable Base64 candidates, totaling 59,031 decoded bytes. No opaque held sequence appeared in decoded data or UTF-16LE/BE form, and no decoded gzip, ZIP, binary property list or PDF marker appeared. Ref metadata and the final safe evidence narrative were also checked without disclosing original held values.

Evidence is under `/tmp/runtime-retained18-disclosure-20260912-v1`, directory mode 0700 and files mode 0600. This is local review custody, not a separate physical backup.

| Evidence | SHA256 |
| --- | --- |
| Original difference ledger | `b8b86333aa44e9a37e5f751e1dce831d868c5813dc438d719cce21a7905a3401` |
| Original complete provenance | `0c7c26875d07544bb8e40732a1f41d2672a227f6a66804aa24f3e1e6396a1bdd` |
| Relay final eligibility ledger | `9c48fee7255316253da1098c880ce1695adf19d0b687308e9e0737378a5595c3` |
| Independent raw candidate scan | `833db3530549171b9c47c6fc1e35cfec79df4ac673c6941169ba7292de707318` |
| Independent encoded scan | `d17b0496f7c9109f1de9e6e3cb4eca5b4eb684d791d494921fdcea0dd01ac8c0` |
| Independent complete provenance readback | `bb6008dbcab87799aa8d51428bd9473cf3e9e1db2df4f2a14f18c8842438bce3` |

The first provenance reader used a Ruby collection method unavailable in system Ruby; it stopped before producing acceptance. The corrected immutable version uses equivalent map/compact enumeration and repeats every comparison. This affected the local data inspector only, with no candidate/source changes.

Before publication, the Principal must verify that the resulting preservation commit retains the approved active tree exactly and makes all eighteen pinned heads reachable. No acceptance is asserted for a changed ref set, new content delta or modified working tree.
