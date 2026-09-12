**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — independently received EXPORT verified; remote append and reseal remain separate

Verdict: no mismatch found in the actual received repository. This independently qualifies its raw object/ref content against reviewed PLAN bab2da104c0287839298513562a508700c90997c52d1af989040ed73bec638a9. It is not a remote preservation, rearchive, public-disclosure or source-retirement receipt.

Received input:
ROOT/org-support-export-execution-20260912-v1/received-output-v1/repository.git, where ROOT is /Users/rodbot/.local/share/zeo/go-only-migration-20260911. Sibling manifest.json is byte-identical to the previously reviewed PLAN, 1,496,203 bytes; COMPLETE is its exact SHA256 plus newline. Only these three allowed top-level entries exist; no INCOMPLETE marker or unexpected sibling is present.

Independently read every one of 7,497 loose Git objects, totaling 71,481,420 raw body bytes. For each object, checked compressed stream completion/no trailing bytes, canonical type/length header, Git SHA1 over header+body, raw-body SHA256 and length against the full PLAN. All matched. The filesystem object set equals the manifest with no duplicate, missing, packed or extra object. This did not rely on the producer's raw-object summary.

Parsed every tree and commit as data, checked child existence/types and traversed the complete ref closure. All 7,497 stored objects are reachable from exactly the twelve expected refs. Traversing the eleven retained refs yields exactly the accepted 7,404-object set; every old object's complete metadata and rehashed raw bytes agrees with fixed accepted manifest 838d7fc6ee2d409a71ef0e9e0bbe25d6d2815ef72ef845efcd191240e7698152. No prior ref moved. HEAD is exactly refs/heads/archive-info.

The sole added ref is refs/heads/python-appendix-20260912-org-active-support-v1 at be3903be7a3c9319e0210144140f9e82beb82a45. Its commit has no parent and points to dcde5346bca3e5e7dd28fcb165b45de2725b85a2, matching the prior independently reconstructed PLAN tree. Recursive path/mode/blob enumeration equals only the 81 admitted original files plus README.md and ORG-SUPPORT-PROVENANCE.json. Its closed graph has 98 unique objects, five shared with the prior archive and 93 newly added. No original org/source commit ancestry or undeclared path is introduced.

Repository custody:
- All examined nodes are regular files or directories owned by the reviewing UID. Every received file is 0600 and directory 0700. No symlink or special node exists.
- Exhaustive file/directory allowlist admitted only object files, exact ref files, minimal HEAD/config/description/info-exclude metadata and the thirteen inactive Git .sample hooks. No active hook, alternates, graft, shallow file, replacement ref, remote/config include, credential helper or unknown metadata exists.
- Read config, description, exclude and all sample hook bodies in full. Config contains only repositoryformatversion=0, filemode=true and bare=true. Samples remain ordinary disabled non-executable 0600 files and were not executed; per-file hashes are in the adjacent JSON.
- Ran installed /usr/bin/git fsck --strict --full --no-reflogs with a clean fixed environment, network protocol refusal, no inherited Git overrides, hooks disabled and fsmonitor disabled. It returned 0 with empty output.

Evidence:
The actual EXPORT request is a7844fc84e433d9a7a9796bccb70141c0d5eabfe35cf03b2f10015690f35bcd8. Read the complete 9,922-byte worker log and rehashed it to 171f89c42d8af5e328e4f4cabbf0859e535b1b14f9c41cff7d8680cb327c670e. It invokes the qualified f0aa5ce8 instrument in EXPORT mode with exact f603217c specification and bab2da10 PLAN digest, and records completion. Principal separately owns signed-receipt verification. Rehashed the received 28,301,150-byte transport to f3d68767e7670d10c9bc1a492b1172256f2141b8b815abe0c8a3be7da5e75ea4; this worker did not re-extract it.

Method custody:
The independently authored /tmp/zeo-org-support-export-readonly-audit-20260912-v1.rb uses only installed standard JSON/digest/zlib/filesystem readers to examine received data, emits a summary and performs no subprocess call, network operation, repository write or archived-code execution. It is private review tooling, not a retained runtime implementation or product dependency. No received candidate, archived source, hook or interpreter implementation was executed. No original/received repository or remote ref changed.

Principal may now separately decide the exact private-archive append and reseal, retaining all existing refs. A fresh remote receiving/ref/object verification and archived-state readback remain required before claiming remote preservation or source retirement. The private protocol originals stay within the explicitly admitted private archival scope; none of this grants permission to publish them in the runtime.
