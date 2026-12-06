**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE

# Independent actual appendix plan acceptance

**Verdict: PASS, plan only.** The actual received manifest is byte-identical to an independent reconstruction prepared before reading that manifest. It preserves both accepted refs and all 6,969 accepted objects, maps the exact 406 newly selected runtime objects, and adds only the specified org evidence and information snapshots. No export or remote mutation was performed by this reviewer. Actual exported-object and remote acceptance remain separate gates.

## Exact reviewed result

| Binding | Identity |
| --- | --- |
| Isolated plan request | `1b1617fc44d405b56d3f4f8555b69bfcc77b6711858699063288b5821236eb6f` |
| Input envelope commit | `0b868f6d98c7d4af4982e715d7a774e5324cdd5b` |
| Admitted specification SHA256 | `7205af4e5b6820f8767aa3f4e663e01f365ff68be8136b547bfafb337c7c1c48` |
| Actual manifest SHA256 | `838d7fc6ee2d409a71ef0e9e0bbe25d6d2815ef72ef845efcd191240e7698152` |
| Actual manifest size | 1,639,381 bytes |
| Received executable SHA256 | `cc688a1e2763fa4b894c00077cc1f6272145cbac124ff95d1838ab8b8607e4b4` |
| Received executable size | 4,862,544 bytes |
| Prior accepted mapping SHA256 | `a1df406d646524dbdaf23f778618e65246d49ddc5e90868c0dbcb7e0227e7252` |
| Unchanged disclosure review SHA256 | `cec25b9699b1f122ef0462b81c438606b392f49ed5db7e1e4b840e63d58fe387` |
| Original-org provenance SHA256 | `60436a9f87a7e0a72404edd09e45f209fdd6bca2345aa38c00177261eca33810` |

The received manifest is private migration evidence at `archive-appendix-plan-execution-20260912-v1/manifest-readback-v2.json`. The received executable is the sibling `archive-appendix-v1.inert`; it was independently hashed and read as data, is a regular nonsymlink file with mode 0600, UID 501, and has a 64-bit little-endian AArch64 ELF header. It was never executed or made executable on the host. The specification was independently compared with unadmitted `8d13f8aaa5d366c55cd66df76b10006e5d43df17cc78843182a9a183082e4698`: only the empty disclosure field changed. The copied disclosure review bytes are identical to the committed review.

The complete isolated log is 15,353 bytes, SHA256 `e4e6d6885548ff211d9bfce2f58b5cb7a77c025243cb9609cbd4a12e8ece3f83`. The Principal controller's verified receipt, read independently and bound by SHA256 `c94c2a964b8fbc5db07320844afba8e1c1a70254f00a9e5932c3d76aad426d6f`, reports PASSED/exit 0, completion `2026-09-12T12:52:02.541696Z`, and that exact request/head/log identity. This reviewer inspected the verified receipt bytes; the controller performed the signature acceptance.

Both encoded command transports were decoded as data and the actual 4,597-byte plan script was read in full, SHA256 `46273db709be1a67f825776820fd2ab633b4971bd8ffa86248ecd102bd6ed7b3`. It verifies all input files, builds from the frozen module under the unprivileged isolated identity, checks the resulting executable against `cc688a1e…`, reconstructs exact runtime/accepted/org bare scopes and invokes only the `plan` verb. The full operational log records successful input checks, executable hash check, Go 1.27.0 Linux arm64 build identity, exact 7,330/6,969/23 stored-and-reachable input scopes and the final manifest digest/length. It contains no failed operational result. The full earlier qualification log remains pinned to `af8346a2f525754aff03bcfc89f2eb0422aa1cf431f0ff76dfb00a823d6efcc0`, request `2cb6374b7983258c6134064c8935a1699602957b608d2400421b693aefc51d10`.

## Independent derivation and complete scope

System Git read the selected original runtime union directly: 7,330 raw objects, comprising 775 commits, 2,971 trees and 3,584 blobs. Every object's Git identity was checked. All 6,924 prior mapping rows were matched to original raw bodies and the previously independently fetched accepted archive's filtered bodies by type, size and SHA256. The accepted archive's exact two refs and full 6,969-object closure were checked. This reused the prior accepted mapping; it did not re-run the original filter or substitute a new interpretation of its edits.

The independent data inspector recursively rebuilt the 406 new mappings from original bytes and previously accepted child mappings. It preserved raw tree prefixes/names/modes, rewrote only child OIDs, preserved ordered commit parents/messages and independently derived signature removal and provenance headers. The actual new-mapping entries match every computed field. There are 248 unchanged new blobs, 131 trees and 27 commits; 29 trees and 25 commits change identity, leaving 352 new mappings unchanged. Exactly one `gpgsig` header is removed with its recorded hash, and 25 rewritten commits receive original provenance. All 27 new commits remain distinct. The new graph traversal checks 3,497 tree entries, 27 commit-tree edges and 29 ordered parent edges.

The original org blobs were read independently from the org object database, not from candidate-generated output. Their exact eleven paths/modes/bodies and the already admitted 68-member inventory determine the org snapshot. The reviewer independently constructed its directory trees, eleven source blobs, two authored disclosure blobs and zero-parent commit. Its tree contains precisely thirteen files; there is no original org parent graph. The separate information snapshot similarly contains only independently reconstructed `APPENDIX.json`, its reviewed explanatory README, directory tree and zero-parent commit. Original org source refs/commits remain externally verified provenance; neither snapshot pretends to reproduce the original org history.

The entire canonical manifest was then independently serialized, including the complete sorted inventory of all planned object bodies. Its exact expected SHA256 was recorded at `2026-09-12T12:54:22Z`, before reading the actual received manifest. Actual-byte comparison completed at `2026-09-12T12:56:52Z` and matched. This is independent source-to-output derivation, not a test that adopts the candidate's expected values.

The complete planned output has **7,404 reachable objects: 778 commits, 2,996 trees and 3,630 blobs**. A separate traversal from all eleven planned refs reaches exactly that object set, with no extras. Every previously accepted object remains byte-identical. None of the eleven original edited/held blob OIDs re-enters the planned store. The actual manifest contains zero occurrences of all twelve original held sequences. The prior disclosure admission remains unchanged and was not rerun as a substitute for this graph/mapping review.

## Exact planned refs

| Ref under `refs/heads/` | Planned commit |
| --- | --- |
| `archive-info` | `a1f04734e569d4eb7aee0ba7049e776003b74bc3` |
| `python-final-20260911` | `320291acafd9a8c73c89ebfaa84ee8a842d8f4bf` |
| `python-appendix-20260912-runtime-go-execution-briefs` | `223258d27fc305f3aae21a99f59e6060b2e69b26` |
| `python-appendix-20260912-runtime-playground-a0p` | `73c07bf4e99e731fc5bfc5bfcb8743cb1495d40b` |
| `python-appendix-20260912-runtime-internal-operations` | `aa4a5270df8d13fe0b00d655dd2ccbcf69bb9827` |
| `python-appendix-20260912-runtime-release-v0.8.0` | `5c3894bb436934761435d3a51c1930e12d690fa3` |
| `python-appendix-20260912-runtime-envelope-poll` | `432b221213f6539efb771b43c04be1598f2a7fab` |
| `python-appendix-20260912-runtime-batch-lint` | `2cd1d106e788930cc500b6bfab0c708c7c6326db` |
| `python-appendix-20260912-runtime-app-vs0` | `313df4feb67c6ee7b1e0786719a4817bddbaa12c` |
| `python-appendix-20260912-org-evidence` | `de793192c60280ba290aed02ff7eb48affc3b633` |
| `python-appendix-20260912-info` | `c9473d510430a656c805524c21fb4c6925e5268e` |

Private independent evidence: `/tmp/zeo-archive-appendix-independent-prediction-20260912-v1.json`, SHA256 `c91f7bdd3fa63f958f491740e11d171a59a459ade9c443283c17ea48e726a369`; and `/tmp/zeo-archive-appendix-actual-plan-review-20260912-v1.json`, SHA256 `83501bf6f3be6607fc506f837a629946be2324d38b85241c1cda923cbccfb841`. The standalone data-inspection source is `/tmp/zeo-archive-appendix-plan-review-data-oracle-20260912-v1.rb`; it reads source objects and verifies/reconstructs data, and never invokes the candidate or writes an export repository.

The Principal may now bind a separately commissioned isolated export to the exact accepted plan/specification/executable pins. Its actual objects and complete remote readback must still be verified; a planned object inventory is not custody of objects already exported or published. No active Go source, original branch or existing remote ref was changed by this review.
