**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE

# Independent disclosure review of the finite archive appendix

**Verdict: PASS for disclosure of the exact proposed input data identified below into the existing private principal archive.** No additional held-material replacement is required for these selected new objects. This is a source-specific disclosure judgment, separate from instrument qualification and actual plan/export/remote acceptance. It authorizes neither execution of historical programs nor expansion of the selected source scope.

The reviewer independently read original Git objects as data, verified their identities against the frozen inventory, reviewed narrowed credential/context evidence, and inspected the historical app binary and decoded disk image without mounting, installing or executing either. The existing accepted history remains governed by its earlier review and unchanged mapping; this review covers the newly selected material and its org provenance.

## Exact admission scope

| Input | SHA256 or exact identity |
| --- | --- |
| Unadmitted source specification | `8d13f8aaa5d366c55cd66df76b10006e5d43df17cc78843182a9a183082e4698`, 102,700 bytes |
| Independent source selection | `f2a2179b0bba9fb5827a9586150ec8da5f4da819cfdb042e43ebfc0748f38ecd` |
| Independent custody inventory | `7e48084b3e0b7a3037d9ad70a8980ecc0bdb87b7b8ac77cf6927eeca03431e1d` |
| Existing accepted original-to-filtered mapping | `a1df406d646524dbdaf23f778618e65246d49ddc5e90868c0dbcb7e0227e7252` |
| Original org provenance file | `60436a9f87a7e0a72404edd09e45f209fdd6bca2345aa38c00177261eca33810` |
| Original org synthetic input | `refs/heads/appendix-org-input-v1` at `6a765e0420431c318b9cd3775c0ac18e19edc126` |
| Independent specification comparison | `41a719ccc19f22b059b58bc1d9f4c22640d716f8f6731801d0a54f086dd16f31` |

The specification was compared row by row with the independent frozen selection/inventory: all seven source/output ref pairs, all 406 new raw object type/size/SHA/OID rows, all eleven original org artifact path/mode/blob/size/SHA/source-commit/source-ref rows, and all 68 regular container member path/mode/size/SHA rows match. The accepted two refs, 6,969 accepted stored objects, original base and full 7,330-object runtime union census also match. The org provenance file's eleven rows and three original refs match that inventory; system Git independently rechecked each selected introduction commit's ancestry under its recorded original source tips.

The Principal may create a new immutable admitted specification by filling only `disclosure_sha256` with the SHA256 of this complete review. Every other field must remain equal to the reviewed specification. Any other change requires a new review. A source hash labels evidence; it is not substituted for the source/data descent described here.

## Complete raw and decoded scan scope

All 406 original runtime objects were read from system Git and independently matched by raw SHA256: 27 commits, 131 trees and 248 blobs, totaling 4,649,620 bytes. All eleven original org blobs were similarly checked, totaling 656,482 bytes. The six gzip archives were decoded as data; all six complete expanded streams, totaling 1,669,120 bytes, and all 113 physical tar records were scanned, including 68 regular bodies and 45 PAX metadata bodies. The archive bytes remain original; no archive paths were extracted or executed. Physical framing was parsed with bounded sizes and a zero-only trailing region check.

Known held sequences were derived in memory from the original, previously reviewed context spans. No opaque group O01–O05, O07–O10 or O12 occurs in any selected raw object, complete expanded tar stream, physical member body, decoded disk image, specification or org provenance data. The two common-word groups were retained only after contextual classification:

| Surface | O06 occurrences | O11 occurrences |
| --- | ---: | ---: |
| 406 runtime raw objects | 54 | 4 |
| Eleven org raw blobs | 22 | 0 |
| Six complete expanded tar streams | 75 | 7 |
| Physical tar member bodies, overlapping those streams | 75 | 7 |
| Complete decoded disk image | 0 | 0 |

All 86 unique contextual windows, covering the 244 counted appearances above including overlap, were reviewed. They are ordinary explanatory prose, variable names, diagnostic labels, synthetic scope/owner test inputs and refusal descriptions. None is an occurrence in a held credential/identity field. The rejected staged relay patch remains historical evidence; this review does not reopen its design or permit its use in the Go runtime.

The new-material scan additionally checked credential-shaped provider/GitHub/AWS/JWT values, private-key delimiters, quoted secret assignments and credential-bearing URLs. No such match was found. The broad long-quoted-string instrument returned 829 candidates: 448 hexadecimal object/checksum identities, 130 lowercase identifiers, 69 lowercase labels, 34 alphabetic identifiers, 20 path identifiers, seven uppercase identifiers and 121 command-flag/diagnostic-label occurrences reviewed by surrounding source context. These are source/provenance or program syntax, not newly admitted credentials. Counts include repeated source revisions and overlapping tar/member surfaces.

Supplementary inspection covered UTF-16LE/BE representations of opaque held sequences and 12,178 strict Base64 candidates, yielding 266,777 decoded bytes across the 539 raw/decoded/metadata surfaces. No encoded opaque held sequence or decoded gzip/ZIP/binary-plist/PDF marker was found. This check is evidence for these bytes, not a claim to detect every possible encryption or arbitrary encoding scheme.

## Explicit historical binary admission

Both binary blobs are admitted as inert historical evidence at their exact identities:

| Original artifact | Git blob | Raw SHA256 | Bytes |
| --- | --- | --- | ---: |
| `app/release/zeo-app-v0.1.0-playtest.1.dmg` | `b2ea05309c3f45320f8d9af2df1221448ba0d2d3` | `6970c955b9c7b724e83101201400d7afbb0fc9eba4ce213853fa7f6d6d8d71c9` | 160,997 |
| `app/release/stage/ZEO.app/Contents/MacOS/ZEOPlayground` | `d4bdac10a2c3015a542f778eee2c13afd6a2bd37` | `09eb0428dce4afa8e9742e46a8d363607bcdadff0d94a9bdf8e1e4a33abc320e` | 480,864 |

System `hdiutil imageinfo` identifies the image as unencrypted UDZO/zlib with APFS and 21,628 sectors. A data-only `hdiutil convert -format UDRW` produced the complete 11,073,536-byte decoded disk image, SHA256 `dc59a8e9b1a99ea80c7748366168a1f1ebd2f1078913f74254aead24fd4bf923`. No attach or mount operation occurred. The entire decoded image was included in raw, credential, opaque-sequence and encoded-content checks.

System `otool -l` identifies the executable as a 64-bit ARM Mach-O with normal Swift/AppKit/system load commands, symbols, strings and code-signature data. Every one of its 118 consecutive 4,096-byte chunks, including the short final chunk, was found byte-for-byte in the decoded disk image. This is a block-presence comparison, not a filesystem extent/order claim. The original 828-byte Info.plist blob `784c7b815461c519295b7e46a71af953e8fc0670` was also found exactly at disk offset 888,832.

After excluding every matching executable block from a private in-memory inspection copy, the 31 remaining unique printable strings of length six or greater were read. They are GPT/APFS identifiers and formatting metadata, the playtest volume name, bundle paths, provenance metadata and the complete app plist. No opaque credential, private-key material or personal-content payload was identified. No compressed-file xattr marker or binary-plist marker was present. The complete Mach-O C-string section was also read: customer-like text is explicitly labeled synthetic quotation/transcript material in the binary, matching the synthetic fixture source at original tip `634abc75c4977cf0396e9a9b9fba5d854df39163`, `app/ZEOPlayground/Experience/Summoned.swift`. It is not represented as captured customer data.

The binary judgment rests on complete raw/decoded-byte inspection, exact original identity, block correspondence, source-linked fixture text and residual metadata review. It does not claim an APFS file catalogue obtained by mounting, malware analysis, executable safety or reproducible-build equivalence. No such claim is needed to preserve these exact programs as private, non-executable archive history.

## Evidence custody and review corrections

Private inspection files are under `/Users/rodbot/.local/share/zeo/go-only-migration-20260911/archive-appendix-disclosure-independent-20260912-v1`. This is a new private directory under the same user's local storage, not a separate physical backup. Original Git repositories, original bundle/staging and the existing remote archive were not altered. Held values were never written into this review or the diagnostic records; contextual evidence masks the original common-word groups and candidate payloads.

| Private evidence file | SHA256 |
| --- | --- |
| `candidate-scan-v3.json` | `0bb4d1a5c50901887f017a37018d0da976a39c7c5d7d35cd7809185c2261c649` |
| `common-contexts-v2.json` | `3c7f74bdf297bb5ab55276ac96055dd34c85b4c22e329702f78693169b44c1ae` |
| `encoded-scan-v2.json` | `cd986ae8122ce05e5d53ad3c4a714f0581f43afc7b91c0124f4bb832d61833f4` |
| `macho-block-comparison-v1.json` | `1ad4348f64aee24ee71c5f5c5cbf2fe8fa5598a8a8736134540b99d22347b0e9` |
| `disk-residual-strings-v1.json` | `6e47ae6333cf89c5e82794ea6fcbbd4e456bc9d02340ab8200f13bfc27271d28` |

The final context scan explicitly uses byte offsets. Earlier private scan versions mixed character offsets with byte slicing on decoded UTF-8 data; their counts were stable but some diagnostic windows were misplaced. They were preserved and superseded before the windows were classified or this verdict issued. The earlier `bsdtar` attempt correctly refused the APFS image and supplies no filesystem proof. A C-string JSON display encoding error was corrected by explicit UTF-8 decoding; no candidate executable was involved.

Source review follow-up: the independently read `5646591e` addition binds the original-org provenance file before output effects. The isolated failure reported for that source was a synthetic member-length expectation error, not a passing qualification. `6a3af437` changes only that expected length from 23 to the actual 24, making the mutation negative 25. The correction and `REVIEW-v1.md` were read; the earlier source review at product `89632ebaceff5de89bb0aba0126f42f87891d420` remains scoped to its recorded source. Actual isolated qualification, full new plan comparison, exported-object readback and remote acceptance remain separate Principal-owned gates.
