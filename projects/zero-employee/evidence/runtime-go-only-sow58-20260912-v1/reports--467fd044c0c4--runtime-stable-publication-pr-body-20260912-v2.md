The runtime now has a separate stable-release publisher in Go and a corrected verifier for notarized command-line binaries. The publisher promotes qualified build artifacts through a protected release workflow, journals writes, verifies uploaded bytes, and supports read-only reconciliation after uncertain responses.

The bootstrap previously assessed the runtime as a macOS app, which rejected an Apple-notarized CLI. It now uses the notarized-code requirement with an online notarization check, preserving signature, team, source and digest checks before installation. A native assessment of the signed CLI passed, and Go tests verify refusal leaves the install root untouched.

Validation: the full isolated Go verification gate and race tests passed for fdd4b87a8f882f2402f6b58795f4bb247101c43f. Independent review also caught and fixed HTTP ownership of release asset descriptors; the regression uses a real HTTP server and verifies descriptor lifetime. Receipt SHA256: d2d4041e58f5162caf084050c73f37310c5fd2e333e2caf2444fe55027695367.

Depends on runtime-only PR #114. No production release or runtime activation is claimed: protected release configuration, qualified helper pins, platform artifacts and installer receiving remain required. Swift app releases and Social Connect onboarding keep separate contracts.
