**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** ACTIVE

# Distribution qualification packet v2

Review state: **PREPARED, NOT EXECUTED**. This revision supersedes [v1](go-only-distribution-qualification-plan-20260912-v1.md) for the next execution. V1's plan, scripts, review and digests remain unchanged.

Principal reported that the full gate at `72712c0` failed two relay discovery tests, corrected by `0e81e65`. V2 binds the new frozen source; it does not turn the prior failure or the newly prepared full-gate plan into a pass.

| Binding | V2 value |
| --- | --- |
| Source commit | `8b9363f6231857e5f34a93dc0a038364e2ec2692` |
| Source worktree | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/go-only-retirement-simulation-20260912-v3` |
| Plan path | `/tmp/runtime-go-only-distribution-20260912-v2.json` |
| Plan SHA256 | `b10a1023fd79e87f22804196a7070615f74fd0e03c4adfd62ff2c1478786228c` |
| Orchestration review script | `/tmp/runtime-go-only-distribution-orchestrate-20260912-v2.sh` |
| Orchestration SHA256 | `cbc8c67e05c92c7403a672e3380aeb1cb7e846f75b892db67cbaaf28938484e2` |
| Separately prepared full-gate plan SHA256, supplied by Principal | `ef1337ab299e523038f6d3080ecbfea0e3d60055325abb56ff30d4ae12b3a129` |

The frozen workflow was read again in the new worktree. Its Git blob remains `1311e3ae1d67c8e763b503f612582c8da1033345` and SHA256 remains `0dce1d2903cfae693a32d19c8caad047cd7e2553c6b456b5721c9d954a1aa7f8`.

The orchestration script differs by exactly one source-commit assignment. The plan changes only its ID, repository path, embedded orchestration bytes and associated checksum. The exact workflow build block, the receiving block with its same three amd64-to-arm64 substitutions, the independent archive audit, image, qualification label, runtime directory layout, permissions and execution commands are otherwise unchanged.

| Retained script | SHA256 |
| --- | --- |
| Exact workflow build block | `2d20e55a01e5b58a580d315eeba155ef7d056eca6005f864f76cba9f72849f48` |
| Receiving block with exactly three native-platform substitutions | `9fa3664ff966e0ba8287c49f31eef6a4db6027d29c9184339372b10e9aca678c` |
| Additional six-archive audit | `132aad92cefe1beb8ab10afbf706f2b7dad9ecd0875177f939d94c3b851c4955` |

The qualified image remains `sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a`. V2 has eight commands, a maximum command length of 2,891 characters, and a 5,400-second timeout. It retains the four runtime and two protected-controller archive checks, 40 packaged executable identity/metadata checks, metadata-tamper refusal, org governance positive/collision-negative receiving checks, and protected-controller admission refusals described in v1.

Static preparation verified the unchanged workflow bytes, unchanged embedded build/receiving/audit payloads, exact single-line orchestration difference, JSON command bounds and shell syntax. The v1 plan still hashes to `b1a2e216c4857b33377857b6614b986c936d97ca6f1effca0b24448a25ff9adc`. The `diff` inspection returned its expected status 1 because of the single intended source-line change; no candidate process was run.

Principal must review and execute v2 in the approved isolated venue. All v1 limits remain: no publication, signing, notarization or tag creation; the receiving directory remains in the same worker; Mach-O inspection is not Darwin execution; this is not independent G20 receipt or a replacement for the full gate.
