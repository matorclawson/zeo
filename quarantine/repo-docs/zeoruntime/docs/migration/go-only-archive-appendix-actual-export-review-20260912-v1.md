**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE

# Independent actual appendix export acceptance

**Verdict: PASS for the received local export.** Every one of its 7,404 stored Git objects has the exact type and complete raw body independently reconstructed for the accepted plan. The eleven refs are exact, the entire stored set is reachable, and both prior refs and all 6,969 previously accepted objects remain unchanged. This review performs no remote operation and does not claim remote archive custody is complete.

The Principal may proceed with the separately authorized additive publication of the nine new refs. The two existing refs must remain fixed; the resulting remote requires a fresh independent fetch and complete object/ref readback before closure.

## Actual result and qualification evidence

The reviewed received root is `/Users/rodbot/.local/share/zeo/go-only-migration-20260911/archive-appendix-export-execution-20260912-v1/received-output-v1`. It contains exactly `repository.git`, `manifest.json` and `COMPLETE`.

| Binding | Exact value |
| --- | --- |
| Export request | `d8f4294b1b381810727b83cb77a9a4d5f1f9baa36bd45bee730fb3ffd3e7cfee` |
| Isolated input | `0b868f6d98c7d4af4982e715d7a774e5324cdd5b` |
| Specification SHA256 | `7205af4e5b6820f8767aa3f4e663e01f365ff68be8136b547bfafb337c7c1c48` |
| Executable SHA256 | `cc688a1e2763fa4b894c00077cc1f6272145cbac124ff95d1838ab8b8607e4b4` |
| Plan and exported manifest SHA256 | `838d7fc6ee2d409a71ef0e9e0bbe25d6d2815ef72ef845efcd191240e7698152` |
| Exported manifest size | 1,639,381 bytes |
| COMPLETE SHA256 | `08d3721b8e7c7c5d627873f0dc61b6bcf41122a63c15f2d3510ad088b46f6b03` |
| COMPLETE bytes | Exactly the accepted plan digest plus LF, 65 bytes |
| Received transport SHA256 | `332dc07aaada3d2884c271fec28f69383642434414f1074ffc10225a9d268cfa` |
| Received transport size | 28,147,550 bytes |
| Verified receipt SHA256 | `d751252fc816cac6664be2a30c005198a8e740371850650dec01380b1b9aa307` |
| Complete log SHA256 | `af9435d9a04961b0092a701452ad9dc24156869840993818d2577be2d3497d37`, 17,560 bytes |

The full operational log and both encoded transports were read; the 5,707-byte export script decodes to SHA256 `25094c32c475c7fcbaf3208d7a78f5a92ed8bb01141858d76a3ed81834ac8639`. Its actual invocation binds the accepted specification and `--plan-sha256`, checks the measured executable, reconstructs exact input scopes, exports to a fresh directory and packages only the three completed outputs as bounded USTAR. The log records the successful input checks, executable digest check, complete source scope counts, exported manifest/COMPLETE hashes and transport hash/length, without a failed operational result. The controller-verified receipt reports PASSED, exit 0, completion `2026-09-12T13:06:48.637572Z`, and binds that exact input/request/log. Signature acceptance was performed by the Principal controller; this reviewer independently read and checked the resulting receipt's identities.

The receiving worker separately inspected all 7,700 USTAR members before extraction, with a 7,434-file inventory and 34,652,160 expanded bytes. Its member-index digest is `77d7595f017d982165d9d425b252289ae32bb44d708c3598260c5c1f4dde3680`. This reviewer independently hashed the complete received transport and inspected the actual resulting filesystem and raw Git objects; the receiving worker's archive-header inspection is not substituted for those checks. Its initial zero-length-entry reader failure occurred before extraction and is preserved in the receiving record; no successful extraction is attributed to that failed version.

## Complete independent object comparison

The data inspector first reproduced the accepted plan from original source bytes, preserving the 6,924 accepted original-to-filtered mappings, all 6,969 accepted stored objects and the exact 406 new mappings. It independently reconstructed both authored orphan snapshots. The previously filed plan review at product `b302e10d13064a6559ec576379f114d886007c10` records the finite scope and every ref.

It then enumerated **all stored objects** in the received bare repository, read each full raw body through system Git, independently recomputed its Git OID and compared its type and complete body directly with that reconstructed output. The set and every comparison match: **778 commits, 2,996 trees and 3,630 blobs, totaling 7,404 objects**. The comparison includes all original app binary and org container bytes already admitted by the separate disclosure review. No archived source, app or executable was run.

The received refs exactly match all eleven entries in the accepted plan. Traversal from those refs equals the entire stored set, with no extra or unreachable objects. System Git `fsck --strict --full --no-reflogs` exits 0 without diagnostic output. Every previously accepted object remains byte-identical. The accepted `archive-info` stays at `a1f04734e569d4eb7aee0ba7049e776003b74bc3`; `python-final-20260911` stays at `320291acafd9a8c73c89ebfaa84ee8a842d8f4bf`.

The org snapshot is exactly `de793192c60280ba290aed02ff7eb48affc3b633`, with its eleven original files plus two disclosure files and zero parents. The information snapshot is exactly `c9473d510430a656c805524c21fb4c6925e5268e`, containing its two independently reconstructed files and zero parents. Their raw tree/commit bytes match the independent plan. Neither exports the original org parent graph. The eleven original edited/held blob OIDs are absent from the entire exported object store. The actual manifest is byte-identical to the accepted plan and contains no occurrence of any of the twelve original held sequences.

## Repository metadata and custody

The received filesystem contains only ordinary directories and regular files; no symlinks or special files were present. There are no object alternates, grafts or shallow-history files. The exact 66-byte config contains only `core.repositoryformatversion=0`, `core.filemode=true` and `core.bare=true`; it has no remote, include, credential helper or command override. HEAD is exactly `ref: refs/heads/archive-info` plus LF.

All thirteen hook files have inactive `.sample` names and match the corresponding previously accepted export template bytes. The complete non-object metadata inventory, including hashes of config, HEAD, description, exclude, templates, refs and the two outer completion files, is recorded in the private machine report. No raw metadata was rewritten or activated during review. No candidate program or archive content was executed on the host. The actual exporter ran only in the Principal's admitted isolated venue.

Independent result: `/tmp/zeo-archive-appendix-actual-export-review-20260912-v1.json`, SHA256 `fba5a97dc1f38c3346de16759f87c75da0decc6bd6ca9900fa2c43b9353b51cf`. It records full source/output counts, all eleven exact refs, per-metadata-file identities and complete actual-versus-predicted equality. Its `candidate_execution` and `export_execution` booleans describe the reviewer's data-inspection process; they do not deny the isolated export evidenced above. The separate source disclosure review remains SHA256 `cec25b9699b1f122ef0462b81c438606b392f49ed5db7e1e4b840e63d58fe387`; no source scope or disclosure admission changed in this review.
