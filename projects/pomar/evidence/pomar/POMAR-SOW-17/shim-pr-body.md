The shim checked the loopback IP but accepted service names and invalid numeric ports until the listener failed. Require 1–5 ASCII decimal digits in `0..65535`, retaining port zero for ephemeral listeners and existing literal IPv4/IPv6 loopback behavior.

<details>
<summary>Validation and provenance</summary>

Regression cases cover zero/max boundaries, leading zeros, service names, signs, whitespace, non-ASCII digits, oversized input and out-of-range values across IPv4/IPv6 loopback literals. Full required `make verify` passed at exact head `d7054f2b5a4b13c37bed7cab3f7f2ac154c67ce6`, including all macOS Go tests and 28 Swift tests.

This exact patch was produced by the bounded authenticated Linux Codex guest task and exported without alteration. Its focused shim tests passed using the existing Go 1.27 toolchain. The initial invocation retained a login-shell PATH failure; the later all-package Linux run failed on unchanged macOS-specific venue fields. Linux all-package success is not claimed. This PR contains only the two shim source/test files; the explicit continuation API is reviewed separately in PR46.

</details>
