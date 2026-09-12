**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** SOURCE-REVIEW-READY — QUALIFICATION PENDING

# Standalone runtime notarization verifier correction

This bounded correction starts from runtime-only `195f97e4e740401a3829141c7b4918626b69d7f9` in isolated branch `stream/bootstrap-cli-notarization-20260912`. It changes only the final native command in `internal/bootstraptools/install.go` and adds focused inert-fixture tests and a release fragment. It does not import the stable-publication branch, alter app or installer assessment, or run any installation/activation. The original main, mixed407 and publication branches remain intact.

The bootstrap verifies a standalone `cmd/zeo` Go executable. Its final `spctl --assess --type execute` operation used an app assessment. [Apple's artifact-specific guidance](https://developer.apple.com/forums/thread/130560) assigns other code a codesign notarized requirement with an online ticket check; it also distinguishes this limited command-line observation from fresh-machine distribution acceptance. The corrected final argv is:

```
/usr/bin/codesign --verify --strict --verbose=4 -R=notarized --check-notarization ARTIFACT
```

`ARTIFACT` is the existing sole path argument, never shell interpolation. There is no fallback after failure, skip flag, environment override, policy change or xattr removal. The earlier strict/deep signature verification and exact single `TeamIdentifier` check are unchanged, as are the artifact SHA256, clean Go command/revision identity, explicit apply/activation rules and verification-before-pin-root-creation ordering. The existing preview still runs no native commands. The online check may contact Apple and fails closed when unavailable; this change makes no offline availability promise.

## Actual causal evidence

The source finding `/tmp/zeo-runtime-407-standalone-notarization-contract-finding-20260912-v1.md`, SHA256 `435180da866a6d21c5e37b6155bf3b9ad6e73b493c2b1d0b8a85e8d3d126fc02`, records both preserved app-assessment refusals and the exact Apple/manual contract. It was read in full for this implementation. The independent native result `/tmp/zeo-runtime-407-codesign-notarization-result-20260912-v1.md`, SHA256 `97c4104926bd441dda94258d7b93a80b5f8a0ac364a79b3e53b295d55c662fd3`, was also read in full: at 19:38:28 UTC the unchanged signed407 runtime, SHA256 `aaf1abd8a6d98c8a27ef61caaa3a494482c1e8f49a62d1a6552927fb8aba5666`, passed that exact codesign argv at native exit0. Its full 388-byte diagnostic was independently received, without timeout, signal or truncation. Result JSON SHA256 is `0dc51e4482a202719f744f1c2753ff72d9c2d67efbf0d5ec25ffdbdccf4a9c14`.

That prior observation establishes the standalone verifier's relevant behavior on those exact signed bytes. It does not retroactively correct the old bootstrap binary or qualify this new source. Neither this implementation nor that observation establishes full Gatekeeper compatibility, a fresh recipient installation, package notarization/stapling, app acceptance, runtime execution, a selector change or service cutover.

## Meaningful regression controls and remaining qualification

`install_notarization_test.go` supplies literal expected command arrays independently of production construction and an injected Runner over inert fixture bytes. It asserts all three commands, successful unselected pin bytes/alias/manifest, replay without manifest change, and continued absence of `current`. Ten refusal cases cover strict verification, native transport, team inspection, absent/wrong/duplicate team (including duplicates split across streams), notarization rejection, online unavailability and cancellation. Every case requires immediate refusal without fallback and no root, pin or selector creation, even with activation requested. Separate digest and Go-source refusal cases prove native checks are not reached before identity admission; an empty explicit team is refused before any command. Existing bootstrap tests preserve the actual build-info refusal and activation/tampering contracts.

Only source reading, targeted editing, gofmt and Git whitespace/source inspection occurred here. `install.go` grew from 264 to 268 lines; its sole behavior change is the final command, and unrelated functions are unchanged. No host candidate test or build ran. The Principal must qualify the committed integrated source in the admitted isolated venue, including `go test -race ./internal/bootstraptools`, relevant `cmd/zeo-bootstrap` tests and the full `make verify` gate. The tests' injected command success is not native signing/notarization proof.

Before use, receive and admit a freshly built bootstrap with exact source and digest, then perform the separately authorized bounded native pin operation against the already signed/notarized runtime bytes. Preserve its complete results and refusal behavior. The runtime payload may retain407 provenance while the corrected bootstrap has its own distinct source identity. Do not relabel either artifact or reuse the old bootstrap as if source edits changed it. Installation, selection, MCP wiring, runtime/service launch and production cutover require their existing separate authorization and evidence.
