**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — SOURCE DELTA REVIEW; ACTUAL PACKET UNBOUND

# Decoded runtime package inspector correction review

This incremental review closes the two source findings in `/tmp/zeo-runtime-727-decoded-payload-independent-review-20260912-v1.md`, SHA256 `0fc453a094dc8a0bda4443224a2862d2cfe0f8ce458e28b29c10b7cee3d00df0`. That report and all earlier runner bytes remain unchanged. Its complete core inspector review and stated limits continue to apply.

Reviewed the complete v2-to-v3 source diff and the surrounding preflight-to-native data flow in `/tmp/zeo-runtime-727-decoded-payload-runner-20260912-v3.rb`, SHA256 `9591e81e2461803cf1ff617df1b3c9c66df270bb4c97adcaca08621eef538e82`. Independently reread the actual result assembly and signed observation construction in `/tmp/zeo-runtime-727-package-presubmit-supervisor-20260912-v1.rb`, including its native readback and final ensure block. This was source and data inspection only: no instrument execution, syntax test, build, package expansion, native invocation, payload execution or remote action by this reviewer.

## Findings closed

D1 is closed at source level. The runner now parses the held, hash-pinned presubmit result before creating the decode evidence root. It requires the successful `SIGNED_PRESUBMIT_PACKAGE` state and exact source, package path, package SHA and package size. It requires decoded/notarized/installed flags to remain false, accurately identifying this preceding phase. It checks all 28 native call records for zero exit, no signal/error and no truncated logs. The observed schema is grounded in one stage call plus 27 command-specific verification/display/requirement calls in the actual presubmit supervisor.

The result must contain exactly the same nine command names. For each command, its presubmit observation must agree with the original manifest unsigned SHA, bound signed SHA, bound signing-record SHA, CDHash, command identifier and signed path; its timestamp must be a nonempty string other than `none`. Existing signing-record checks then independently bind unsigned input, signed output, source, identifier and team. Malformed or absent relationships refuse before native decode. This validates the admitted result's relationships; it does not recreate its native calls or substitute for reviewing their actual logs.

D2 is closed at source level. Every signed row now requires an explicit integer size from 1 through 40,000,000 bytes and mode 0700 before any input opening or native action. The package requires a positive bounded integer size and explicit 0600 or 0644 mode. Each input's held-file size and mode are subsequently checked against those values. A missing signed byte count can no longer reach expansion and fail only at decoded comparison.

The CDHash boundary is now explicit in code: each row requires a 40-character lowercase hexadecimal value and equality to the presubmit native-display observation. The signing record does not supply CDHash, and the decoder does not derive it. Whole signed-file SHA equality remains the actual signed-to-decoded byte preservation proof.

## Finite verdict and next admission boundary

No concrete blocking defect found in this bounded correction. D1 and D2 are closed, with the original exact inventory, BOM ownership/type/mode checks, relative alias constraint, native deadline/capture handling and no-payload-execution boundary unchanged.

The proposal remains `/tmp/zeo-runtime-727-decoded-payload-proposal-20260912-v1.json`, SHA256 `65fd4f1de8ff63eed0d6d1fa4d8065e1ae9d63032fae694689645e24a00cc98b`, with null actual package/signing bindings. The v3 runner still pins that unbound template. Therefore this is a source-review PASS only, not authorization to run that template and not actual package, notarization, installation or release acceptance. A new immutable final packet and its runner binding must be compared with the actual successful presubmit result, manifest, nine signed outputs and records before Principal admits one native decode. Actual outputs and complete logs must then be reviewed separately.
