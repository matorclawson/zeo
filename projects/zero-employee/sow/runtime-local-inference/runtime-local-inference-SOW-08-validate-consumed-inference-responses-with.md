---
sow: runtime-local-inference
n: 8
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

# Validate consumed inference responses without ambiguous fields

Elders issue693 comment5652887562 accepts SOW07's outbound Go limit enforcement and requires a correction to response parsing. Runtime commit 17bda402a54d321fd7fa74a1d170219605d0ca58 on merged base 8862dce8a68bf544134a95842d309efc91037ddf validates consumed response objects with exact names, decoded-key duplicate detection, required fields and explicit JSON types. Missing/null content cannot become successful empty text. Empty or whitespace-only content refuses. Listed optional telemetry is opaque and discarded; unknown or duplicate envelope fields refuse.

The actual HTTP boundary has regressions for the elders' duplicate 2000-then-1 count counterexample, escaped duplicates, case aliases, required fields, invalid content types and telemetry policy. The same counterexample must fail against the preceding implementation before the corrected implementation runs. Trusted Runtime code must construct messages and supply the ceiling; the internal system role does not confer actor instruction authority. Result length means truncation, not an accepted evidence map or completed procedure.

The first isolated qualification passed 20 race repetitions and make verify, then failed cross-building because the CI guest filesystem filled. Its signed FAILED receipt and complete log remain in the packet. A full replacement archive of 39 completed guest jobs was verified before controller-authorized retirement reclaimed 3.6 GiB; host receipts and source bundles remain. The retry retains the same source bundle and every original command, under a new immutable plan/request. No gate or production hold was waived. No candidate or model executed on the host, and no dependencies or Python code were added.

Runtime [PR120](https://github.com/rodriveracom/zero-employee/pull/120) contains the exact tested commit. Final request 7bd8e01b925c903b96f1663e22565711b28cad4b9a88d0fbfe94e3f4c04f7774 PASSED at 2026-09-13T11:30:30.797397Z, plan digest bf2f25732e884aa68e6b25623732afbcf2433c82d8706ededeb81b026d719a20. The complete 362067-byte log has SHA256 d1a6cb65250104f41c66879b8064d289c76b638587043f9559f8a67069e1b8de. The controller verified and published the signed result to ci/zeo/runtime on that exact commit.

The flat revision 7 packet preserves the entire prior packet and includes current source/tests/diff, both qualification records and logs, archival/retirement evidence, signed receipts, publication records and source-grounded ownership findings. Prior SOWs and packets are unchanged.

Ownership integration is not delivered by this parser correction. EvidenceAuthority is rechecked before historical receipt lookup; capabilities.Store.Authorize mutates UsedEffects and persists independently. Blind composition could double-charge retries and is not an atomic admission path. Existing endpoint incarnations are not inference attempt/engine birth identity or physical reclamation evidence. The next integration must bind job/attempt/engine identity within the canonical lifecycle owner and transact allowance consumption together with admission. The packet records exact source and required behavioral cases; this inspection does not qualify them.

No actor-facing route or coordinator invokes the adapter. Durable ownership, authenticated delegation/source authority, shared accounting, physical recovery, durable scheduling and actual actor consumption remain open. Darwin/Metal, maximum-profile capacity, source sentinel tests, the independent quality corpus and the real observation period remain open. All 80 LI / 16 LM remain unpassed at commission level. The accepted storage correction stays closed. Continue the existing commission without another architecture-permission round.

All decisions and findings for this increment are filed in this chain and its packet. This is a reviewable implementation finding, not production admission or commission closure.
