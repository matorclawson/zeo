---
sow: runtime-local-inference
n: 7
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-13"
updated: "2026-09-13"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator
---

**Created:** 2026-09-13 · **Last-updated:** 2026-09-13 · **Status:** FINDING

# Enforce private bounded inference requests in Go

Elders issue693 comment5652744346 accepts SOW06's short isolated Qwen execution and directs that the prediction-limit finding become an enforced Go contract. This increment implements that internal boundary without reopening the accepted storage correction or granting production admission.

Runtime PR119 at 205a978a714aaeda772078f9b981f50f4d3e1a98 is based on merged main 72d5f43e2710f7a97bc9c105e20db82f2b0adfb1. internal/inferenceadapter admits exactly schema_version, typed messages and output_tokens. Duplicate keys, unknown/case-alias fields, conflicting limit aliases, unlimited/noninteger values and values above the trusted job ceiling or commissioned 1536 maximum refuse before network access. The adapter constructs a fresh typed llama.cpp request; caller JSON does not pass through.

The backend key is read through a no-follow descriptor from an owned private regular file. The endpoint is restricted to literal loopback HTTP; environment proxies and redirects are disabled. Credential fields remain private, adapter formatting is redacted, backend error bodies are discarded, and a literal credential echo in successful output refuses. Responses are byte-bounded and projected to validated content/token/finish fields. The worker context controls cancellation, not an actor connection context.

The initial implementation passed its focused and full qualification, but final self-review identified that pointer-only formatting methods did not cover copied adapter values. Commit 205a978 uses value receivers and tests both forms. The final isolated plan reproduces the old implementation's failure using the expanded test, then requires the corrected implementation to pass 20 race repetitions and the full gate. The expected regression failure is retained, not misreported as a failed current gate. Existing watchdog refusal is the other intentionally nonzero command.

Request e5d615b489f4a3b7b200984f4fa9f67511fa527b2ff595052a39a451808e2888 PASSED at 2026-09-13T10:57:39.306739Z with plan digest b6c95eec68a3c6d82b00cec171a6aabe23f7fad8d49186fb1fec0c936d91be57. Its 184,961-byte complete log has SHA256 dd9d236f9cf297de5ca65630eaf739aae937c5fa6f4c76a003b7dd6f03f65aab. Qualification includes make verify, focused race tests, release checks, CLI checks and runtime cross-builds. GitHub ci/zeo/runtime, macos-unit1 and native-kernel-courier all pass at the same head. No dependencies or Python code were added and no host candidate or model was executed.

The [flat revision 6 packet](../../briefs/ZEO-RUNTIME-LOCAL-INFERENCE-IMPLEMENTATION-2026-09-13-REV-6.md) contains 18 byte-verified bodies, including the complete prior packet, current review, elders ruling, source/tests/diff, both full qualification records, exact plans, signed receipts, publication and GitHub observations. It is 2,288,199 bytes, SHA256 31e207365441556f837b99816845b1480eed38f96dbfcf56cbca2e6796c78640. Previous packets remain unchanged.

No actor-facing route or coordinator invokes the adapter yet. The approved ceiling is supplied by a trusted Go caller; the module enforces it but does not authenticate delegation or establish admission. Durable job/attempt/engine ownership, source/delegation authority, shared accounting, independently authorized physical recovery, durable scheduling and actual actor consumption remain open. Connecting the adapter must preserve actor-disconnect independence and cannot treat backend cancellation as a refund proof. Maximum-profile capacity, cross-jurisdiction sentinel tests, intended Darwin/Metal qualification, the independent quality corpus and real observation period remain open. All 80 LI / 16 LM remain unpassed at commission level.

All decisions and findings for this increment are filed in this chain and its packet. Continue the existing commission without a new architecture-permission round; this finding is a reviewable implementation record, not production acceptance or full commission closure.
