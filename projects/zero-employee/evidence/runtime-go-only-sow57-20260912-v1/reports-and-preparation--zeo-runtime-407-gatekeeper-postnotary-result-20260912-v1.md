**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Actual post-notarization standalone runtime Gatekeeper refusal

At 19:33:32 UTC the Principal-admitted fresh assessment of signed runtime source `407d7a757454fee1c608723a26c8783a1247620d` completed. The fixed native status command exited 0 and reported `assessments enabled`. The cache-independent execute assessment exited 3. Its complete 162-byte stderr reported that the code is valid but does not seem to be an app. This differs from the preserved original assessment, which reported Unnotarized Developer ID. Neither assessment is a successful install authorization.

The signed runtime remains SHA256 `aaf1abd8a6d98c8a27ef61caaa3a494482c1e8f49a62d1a6552927fb8aba5666`. Actual Apple Accepted submission `c23ab4eb-3586-4117-9c42-fe4e6c941457` remains preserved; its result SHA256 is `b1a260192c10aeb597a69dbdaeb6300f1c8f00457b7dfe5fff31246a0d5ce7c2` and full notary-log SHA256 is `76201ca04a8bf75c92ee41f2b508d4ccb06e8427baa38e52aa9512d5f23f0503`. The fresh runner checked those exact bytes, source and signed identity, successful native call records and the single arm64 CDHash ticket before invoking spctl. Apple acceptance is not silently substituted for this unsuccessful native assessment.

## Exact invocation and observed output

Proposal `/tmp/zeo-runtime-407-gatekeeper-proposal-20260912-v3.json`, SHA256 `a4766d3420f4c4d2f0f4eac9a6fd591ea3eb27d55885178653920e24282d2c0e`; runner `/tmp/zeo-runtime-407-gatekeeper-runner-20260912-v3.rb`, SHA256 `7a854d4f52d11f0c70c97dc9f1f0d87a091431875369fad31e5f65d0f466887d`; outer invocation `/tmp/zeo-runtime-407-gatekeeper-outer-invocation-20260912-v2.json`, SHA256 `d05977e0b3e91ccba6af4e4eeb90f8c3536c097b1d42b704240aec8ff0e84bff`. Their exact hashes and interpreter pin were freshly verified, and all operation/log destinations were absent before the one admitted invocation. The runner independently validated native and artifact pins before effects.

Only these two native calls ran:

1. `/usr/sbin/spctl --status`, PID23776, exit0, stdout20 bytes, stderr0.
2. `/usr/sbin/spctl --assess --type execute --ignore-cache --no-cache --verbose=4 /Users/rodbot/.local/share/zeo/go-only-migration-20260911/runtime-407-signing-20260912-v1/signed/zeo`, PID23777, exit3, stdout0, stderr162 bytes.

Both calls completed at 19:33:32 UTC with no signal, capture error, timeout or truncation. The runner exited1 with state HELD; no automatic retry occurred. All four native streams and both outer streams were read completely. Every native stream's byte count and SHA matched its actual call record; outer stdout exactly equals the complete result and outer stderr is empty.

## Complete retained custody

Evidence directory `/Users/rodbot/.local/share/zeo/go-only-migration-20260911/runtime-407-gatekeeper-postnotary-20260912-v1` contains exactly nine regular owned0600 files: `assess.stderr`, `assess.stdout`, `call-1.json`, `call-2.json`, `intent.json`, `proposal.json`, `result.json`, `status.stderr`, `status.stdout`.

- `result.json` SHA256 `3a3ac1a105365e7b9999cda3033dc5437bb8c996d37156d150a5f40080286a4f`.
- `assess.stderr` SHA256 `e83e613e64899cffc2a06af0c322a0d9b91d1352d9d4b85b9362bc9e14f25823`.
- Outer streams `/tmp/zeo-runtime-407-gatekeeper-postnotary-execution-20260912-v1.stdout` and `.stderr` are independently indexed.
- Complete eleven-file readback index `/tmp/zeo-runtime-407-gatekeeper-postnotary-readback-index-20260912-v1.json`, SHA256 `c313b4a407a3a2060bc38cc55300b1f9661adfd8ee4a46ec5b3f863fef06fa54`, 3997 bytes. A new version of the already-used bounded data-only index reader verified exact inventory, stream hashes, outcome and artifact preservation. It did not rerun the assessment.

The signed runtime was freshly rehashed unchanged with mode0700. Received407 bootstrap `a9333de30c1cfb4b696e49b674151ed18e2054fd07ab2dd1fbbbe171fb57cd56` and cutover `dc7e184ddc393fb72b3ed922679fb764d388b76d71dcc91371f05595f946e1bd` remain unchanged inert0600. The proposed private pin root remains absent.

## Consequence and limits

The actual diagnostic supports a mismatch between this standalone executable and the assessor's app acceptance boundary. It does not prove a packaging repair or authorize altering the established bootstrap verifier. The current source's install-binary path itself requires spctl success before root creation. The prepared pin runner preserves that prerequisite and was neither admitted nor executed. A different supported distribution/verification contract requires source-grounded review and Principal disposition; this report supplies no bypass.

No runtime/bootstrap/cutover execution, installed pin, launcher/MCP selector update, service action, signing, notarization resubmission, xattr deletion or Gatekeeper policy mutation occurred. Cache flags constrain assessment object caching; this does not claim native policy/network logging is absent. Checked private ancestry and descriptor identities are not an openat proof against a hostile same-UID namespace writer. This is one local native assessment finding, not a completed migration or recipient-install verdict.
