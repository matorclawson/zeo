**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE

# Independent archive appendix source review, revision 1

This is a completed source review under the Principal's delegated archive reconciliation scope. It does not qualify an executable, admit a disclosure review, accept an actual export, or authorize remote changes. No candidate program, build or test was executed on the host.

Reviewed org source: `d6fbb5cf6170044907270ee705c61d87be16c53d`, plus focused tests at `70fb7780c50068e3daf58639cba8a943a2c164a8`, under `tools/stream-instruments/archive-appendix-20260912-v1`. The reviewer did not author these files. The new CLI, model, graph traversal/rewrite, synthetic org input validation, snapshot/container code and focused tests were read in full. Existing Git/rewrite helpers were inspected; the inherited `main.go` differs from the prior filter only in dispatch to `runAppendix`. The module adds no external dependency.

## Source verdict and admission boundaries

No concrete implementation blocker was found for the finite proposed custody scope. Isolated tests and review of the exact specification, disclosure record, plan and exported objects remain required. In particular, passing the old held-value guard does not approve newly discovered material.

The authority is the exact canonical specification supplied with its independently admitted SHA256. Unknown fields, duplicate keys and noncanonical representations are refused. `selection_sha256` and `inventory_sha256` are provenance labels inside that authority; the instrument does not open the separately named source-selection or inventory reports. The caller must compare the actual specification rows to those independently frozen inventories before admission.

The disclosure file is required, read as data, and matched to the SHA256 in the admitted specification before plan/export processing. This establishes identity of an externally admitted review, not reviewer identity or an automated classification of its prose. Every one of the 406 new raw objects, including the historical DMG and app executable, must be covered by that separate review. Version 1 preserves new blob bytes unchanged and cannot silently redact new held material. Newly discovered disclosure problems therefore require a revised disposition and instrument/specification where necessary.

The `--org` repository is deliberately a synthetic orphan containing exactly the eleven selected original blobs at their original paths and modes. Its refs, complete stored/reachable closure, zero parents and full recursive file listing are checked. Original org source refs and introduction commits remain externally verified provenance metadata. The synthetic input cannot prove original org ancestry; both the source comments and generated information README state that limit.

## Traced invariants

- Runtime and accepted inputs require exact refs, bare SHA1 repositories, complete stored/reachable object equality, raw Git identity checks, child type checks and bounded graph traversal. Extra refs, unreachable objects and partial/indirect custody fail.
- All accepted mapping rows are matched against original base objects and actual previously accepted filtered objects by type, length and SHA256. Missing, duplicate or conflicting base rows fail. Existing accepted refs and payloads enter the export unchanged.
- The selected runtime union must equal the accepted original base plus the exact new-object inventory. Every new object is visited and mapped. New trees preserve entry prefixes/modes and replace only child identities. New commits retain parent order and message bytes; changed ancestry triggers inherited signature-removal/provenance rules. Commit identity collapse fails.
- Org evidence retains exact raw blobs, including compressed container bytes. Gzip framing, expansion, tar member types, names, duplicate members, lengths, padding and resolved regular-member inventory are checked. Local PAX metadata remains in the unchanged raw container; the member inventory is not a claim to inventory every PAX field. Decoded data is also passed through the known opaque-value guard. Source-specific review must cover metadata and any nested content beyond that guard.
- Export writes a fresh local destination and explicit prepared objects, never copies original packs. A local ref transaction creates preserved and additive refs. Strict fsck, exact ref/closure readback and comparison of every object body precede the manifest and COMPLETE marker. An existing destination is refused. Input refs are not updated; no remote or credential operation is present.
- The filesystem model remains the Principal's isolated, exclusively held input/output venue. Path checks are not a descriptor-held defense against concurrent hostile replacement of ancestor directories. This review does not extend the instrument's custody claim to such a venue.

## Test review, not execution

The focused tests exercise actual local Git export using a synthetic base and prior landing; unchanged accepted bytes; signature-distinct siblings and ordered merge parents; exact org container bytes and orphan semantics; incomplete, duplicate and conflicting mapping rows; extra source refs and unreachable objects; org path/mode/member drift; unsafe tar types, traversal, duplicates, suffixes, multiple gzip streams and expansion/member bounds; raw and decoded synthetic held values; deterministic replanning; and CLI refusal before output when plan or disclosure identity changes. These are meaningful behavior checks rather than only presence checks. Their execution result must come from the Principal's isolated venue. Fixture-generation helpers share snapshot code with the implementation, so actual independently reconstructed output remains necessary to establish noncircular correctness.

## All eight historical app shell bodies are covered

The active integration document was read at product `906c8e1c52ce87f0d98a834c430bebf69ee2f8fb`: `docs/migration/internal-operations-integration-20260912-v1.md`. System Git independently verified each exact executable blob, its introduction commit and ancestry beneath the selected root `7d9e7532b10facf1814ddaa656f44285aae8e312`. Every body is included in the frozen 406 new-object inventory and absent from the old accepted mapping. No eighth runtime history root is needed.

| Historical path under `app/ZEOPlayground/` | Original blob |
| --- | --- |
| `test-playground-v7.sh` | `5d80aca61e69149b19861dafb8b18bfd6bb5457b` |
| `test-playground-v8.sh` | `e96502707d13e8c1eb224237b80e3284c0af700d` |
| `test-playground-v9.sh` | `07f8d3c30dcf91ab047efe15c322f07da9bdb797` |
| `test-playground-v10.sh` | `4d3eca0fccbd05151e7d16f80a5de6008db3b06d` |
| `test-playground-v11.sh` | `ab3a94c2b0e37b39398c9f0412fe2e58b75d8337` |
| `test-playground-v12.sh` | `a2fb7aaa48a69d2079cda0580e8bee990aeb1063` |
| `test-playground-v13.sh` | `1c623b304633d57e57cd0a58c80cb7df0604b2cf` |
| `test-recording-transcriber-v2.sh` | `03a417c26e536a5bc94fe700c445013ead2ed659` |

Exact private evidence is `/tmp/zeo-archive-appendix-eight-shell-custody-20260912-v1.json`, SHA256 `dd16ef4d2d5149577a4dd1cfe217dba7987831995976e52e39fb04d3be1290d8`. Source selection is `/tmp/zeo-archive-appendix-source-selection-20260912-v1.json`, SHA256 `f2a2179b0bba9fb5827a9586150ec8da5f4da819cfdb042e43ebfc0748f38ecd`; custody inventory is `/tmp/zeo-archive-appendix-custody-inventory-20260912-v1.json`, SHA256 `7e48084b3e0b7a3037d9ad70a8980ecc0bdb87b7b8ac77cf6927eeca03431e1d`. These establish local identities, not publication or disclosure clearance.

Original branches remain in custody until the additive archive is independently accepted. This review does not alter the prior accepted two-ref archive, authorize execution of archived programs, reopen the rejected relay patch, or reintroduce Python into the active Go runtime.
