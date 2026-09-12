**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Actual standalone runtime notarization requirement satisfied

At19:38:28UTC the one Principal-admitted native codesign verification completed at exit0. It checked the exact unchanged signed407 runtime, SHA256 `aaf1abd8a6d98c8a27ef61caaa3a494482c1e8f49a62d1a6552927fb8aba5666`, using `/usr/bin/codesign --verify --strict --verbose=4 -R=notarized --check-notarization` plus that sole artifact path. PID40822 exited0 with no signal, timeout, error or output truncation. Stdout is empty. The entire388-byte stderr states valid on disk, satisfaction of the code's designated requirement, and satisfaction of the explicit requirement.

The runner exited0 with narrowly named state NOTARIZATION_REQUIREMENT_EXIT_ZERO_REVIEW_REQUIRED. This is a successful online notarization requirement observation. It is not a passed app assessment, fresh-recipient install, offline-stapling proof or permission to invoke the runtime. Both prior spctl refusals remain unchanged, including the19:33:32 post-notary refusal for valid code that does not seem to be an app.

## Exact execution and receipt custody

Proposal `/tmp/zeo-runtime-407-codesign-notarization-proposal-20260912-v1.json` SHA256 `e4a6093a9ef98a95a1af9453b0e051a86b14ab40417cc847dcda60dd1da2558a`; runner `/tmp/zeo-runtime-407-codesign-notarization-runner-20260912-v1.rb` SHA256 `64822b76043c3bd83786f3c0743349abcb229a7dd01461c3c5c1d56ebb460714`; outer `/tmp/zeo-runtime-407-codesign-notarization-outer-20260912-v1.json` SHA256 `a21b8db8d2f90d109bb3175bbf10b4966f4dcc7696c84a6fd9a76a142ade58f4`. These exact hashes and interpreter pin were freshly checked, together with absent output/root destinations, before the one authorized invocation. The runner itself rechecked artifact, signing and actual notary custody around the native call.

Complete evidence is at `/Users/rodbot/.local/share/zeo/go-only-migration-20260911/runtime-407-codesign-notarization-20260912-v1`, exactly six regular owned0600 files: call-1.json, intent.json, proposal.json, result.json, verify.stderr, verify.stdout. Two exclusive outer streams are `/tmp/zeo-runtime-407-codesign-notarization-execution-20260912-v1.stdout` and `.stderr`.

- Result SHA256 `0dc51e4482a202719f744f1c2753ff72d9c2d67efbf0d5ec25ffdbdccf4a9c14`.
- Complete stderr SHA256 `562b29fac5da64838ca72b1c500598b929ce5380d98e121559d3faaf38a07a05`,388bytes; native stdout and outer stderr empty.
- Eight-file readback index `/tmp/zeo-runtime-407-codesign-notarization-readback-index-20260912-v1.json`, SHA256 `9cb53c998405be8e35c9437ba4bf6338cd737517627b37b40ce65dfde263c646`,2258bytes.

All native and outer stream bytes were read. Independent data-only inspection verified exact file inventory, owner/mode, byte counts, every stream hash, success conditions, and byte identity between outer stdout and retained result. It freshly rehashed the signed artifact unchanged and observed bootstrap/cutover still inert0600 and proposed pin root absent. No receipt was inferred from log markers alone.

The result binds actual Apple Accepted UUID `c23ab4eb-3586-4117-9c42-fe4e6c941457`, result SHA256 `b1a260192c10aeb597a69dbdaeb6300f1c8f00457b7dfe5fff31246a0d5ce7c2`, and full notary-log SHA256 `76201ca04a8bf75c92ee41f2b508d4ccb06e8427baa38e52aa9512d5f23f0503`. The exact single arm64 CDHash ticket and unchanged signing record/result were validated before the observation.

## Interpretation and remaining boundary

Source finding `/tmp/zeo-runtime-407-standalone-notarization-contract-finding-20260912-v1.md`, SHA256 `435180da866a6d21c5e37b6155bf3b9ad6e73b493c2b1d0b8a85e8d3d126fc02`, grounds the different verifier forms in [Apple's Testing a Notarised Product](https://developer.apple.com/forums/thread/130560) and the installed codesign manual. This actual observation supports correcting the standalone bootstrap verifier; it does not modify the received407 bootstrap's behavior. A revised bootstrap still requires isolated qualification, exact artifact receiving, and separate admission before pin apply.

The reused runner retains generic assessment wording in some helper error strings and its intent state, and its copied leading comment refers to Gatekeeper. Those inherited labels do not change the fixed one-command argv or broaden this outcome. The authoritative operation and successful result are explicitly notarization-only. No spctl invocation occurred in this operation, and no app-acceptance label is assigned.

The fresh native operation was bounded by180seconds plus at most five seconds owned-group failure cleanup and2MiB per stream. Trusted filesystem/hash IO is outside that budget. Native online ticket lookup may contact Apple and affect system ticket/cache state; no absence of such side effects is claimed. No runtime/bootstrap execution, chmod, pin/selector/MCP/service update, signing, resubmission, policy change or xattr deletion occurred. The whole migration remains incomplete.
