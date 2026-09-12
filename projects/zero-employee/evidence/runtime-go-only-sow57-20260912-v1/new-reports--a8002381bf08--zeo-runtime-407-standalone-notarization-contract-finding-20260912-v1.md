**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Standalone CLI notarization verification contract

The observed blocker is the bootstrap's use of an app-oriented assessment for a standalone Go executable. This is a source-grounded correction proposal, not implementation authorization. Both actual spctl refusals remain intact. No candidate, bootstrap, pin apply or proposed new native observation has run under this finding.

## Actual causal evidence and falsification

At source `407d7a757454fee1c608723a26c8783a1247620d`, `internal/bootstraptools/install.go:71` begins `verifySignature`. It first performs strict codesign verification, then checks exactly one TeamIdentifier. At line95 it unconditionally invokes spctl execute assessment. `InstallBinary` applies that check before private pin-root creation. The file's SHA256 is `b499314f6a2cd7e632484978892d364e915d25e903ebf5a73ae12235453d8df0`, Git blob `65278657b07a15bba9757b02f7b4141cd21eae1d`. The clean integration HEAD was independently reread as exact407 during this review. Build metadata inspection restricts this operation to cmd/zeo, rather than a general app/package installer.

The original pre-notary spctl observation refused Unnotarized Developer ID. After actual Apple Accepted UUID `c23ab4eb-3586-4117-9c42-fe4e6c941457`, the same unchanged signed executable was freshly assessed with cache-independent flags at19:33:32UTC. This time native exit3 said the code was valid but did not seem to be an app. Enabled-policy status exited0. Complete native output was read and hashed; no timeout, signal or truncation occurred. Exact actual result SHA256 `3a3ac1a105365e7b9999cda3033dc5437bb8c996d37156d150a5f40080286a4f`, report `/tmp/zeo-runtime-407-gatekeeper-postnotary-result-20260912-v1.md` SHA256 `264dc77788b4dcea6cd56281782891eed9c44bd468de9fb108fcd5f6f4cc5c64`.

Hypothesis: requiring this app assessment as the CLI's notarization gate rejects valid notarized non-app code. Direct counter-observation would be the appropriate standalone notarization requirement failing for this exact code, which could expose a separate signing/ticket/service problem. Even if it passes, a real recipient install/use test remains distinct; this local observation cannot prove the whole product's Gatekeeper compatibility.

## Primary grounding and exact supported form

Apple DTS distinguishes app, image, installer-package and other-code checks. Its other-code example uses codesign with a notarized requirement and an online ticket check, whereas app checks use syspolicy_check or the older spctl execute form. Apple also describes command-line checks as less accurate than installing and using a quarantined product on a fresh machine. [Testing a Notarised Product](https://developer.apple.com/forums/thread/130560), read in full on2026-09-12, especially lines41–68 and24–36; page revision2024-12-05.

Local `/usr/share/man/man1/codesign.1`, SHA256 `c7295369c65a83bd44603a10e27a1c5176c8268af1aeea9828b067b9271a28c2`, establishes the actual installed CLI semantics: lines85–87 force an online ticket availability check;215–219 apply the supplied requirement during verification;225–234 distinguish verify from verbosity;353–369 document strict verification. Relevant complete sections were read, not inferred from a command summary. An initial absolute `/usr/bin/rg` source-search invocation failed because rg is installed elsewhere; normal rg immediately located the source. That read-only failure did not execute any assessment.

The proposed exact argv is `/usr/bin/codesign --verify --strict --verbose=4 -R=notarized --check-notarization` followed by the sole signed407 path. Explicit `--verify` removes shorthand ambiguity, `--strict` retains the existing integrity policy, and `-R=notarized` is one argv token without shell quotes. No signing action is present. This is an online service check; no offline availability, no cache suppression and no complete Gatekeeper verdict is claimed.

## Finite native-only observation packet

- Proposal `/tmp/zeo-runtime-407-codesign-notarization-proposal-20260912-v1.json`, SHA256 `e4a6093a9ef98a95a1af9453b0e051a86b14ab40417cc847dcda60dd1da2558a`,4642 bytes.
- Runner `/tmp/zeo-runtime-407-codesign-notarization-runner-20260912-v1.rb`, SHA256 `64822b76043c3bd83786f3c0743349abcb229a7dd01461c3c5c1d56ebb460714`,12050 bytes.
- Outer `/tmp/zeo-runtime-407-codesign-notarization-outer-20260912-v1.json`, SHA256 `a21b8db8d2f90d109bb3175bbf10b4966f4dcc7696c84a6fd9a76a142ade58f4`,3529 bytes.

The runner reuses exact previously admitted File.umask, held-file pinning, native-tool checking, bounded stream capture and owned-process-group cleanup methods. Its complete changed source was reread. Only the destination/proposal pins, one literal command/count and narrowly named result changed; the old enabled-status and cache assertions were removed. The original signing result/record and actual notary result/log verification remain. The new fixed argv is independently checked before any evidence root creation. Both system codesign and the signed artifact are pinned and rechecked around execution. Syntax-only system Ruby inspection passed; this is not a native behavior result.

Fresh custody is `/Users/rodbot/.local/share/zeo/go-only-migration-20260911/runtime-407-codesign-notarization-20260912-v1`. The one native operation has a180-second budget, at most five seconds owned-group failure cleanup, and2MiB per captured stream. Trusted preflight hashing/filesystem IO is outside that budget. Success is labelled NOTARIZATION_REQUIREMENT_EXIT_ZERO_REVIEW_REQUIRED; all nonzero/unknown/truncated outcomes remain HELD. Complete output review is required, not keyword-only acceptance. No private signing identity is invoked, no submit or policy update is possible through the literal argv, and no original evidence is overwritten.

## Proposed production correction, subject to Principal decision

After actual native observation, change only the standalone CLI verifier's final check to this explicit codesign notarization requirement. Preserve strict signature integrity, exact single TeamIdentifier, artifact SHA and clean Go command/revision validation, and verification before any pin-root creation. Do not add a skip flag, environment override, fallback from failure, or general exemption. Keep full package/app assessments in their existing distribution-specific paths.

Meaningful isolated tests should prove the exact required codesign argv, refusal on a nonzero notarization requirement before filesystem effects, wrong/missing/duplicate team refusal, and intact successful unselected pin/replay behavior. A changed bootstrap requires qualification and fresh artifact admission before use; the received407 bootstrap is not retroactively corrected by this proposal. The prepared inactive apply runner remains blocked by the recorded failed assessment and was not executed. Fresh-machine distribution proof and installed selector/MCP/service cutover remain separate outstanding work.
