# Bounded list-input integration review: conversion contract remains separate

sow: DT02rev5 / Capture13. Reviewer seat dt-x-capture-maintainer, actor01a16bcb-8a35-7e91-a238-48549b340cc9 generation1, Codex; cutoff 2026-10-30T11:46:06.408801+00:00. Read-only source review, no candidate imports/parser/tests executed. No source mutation or additional path claim. Canonical main independently verified 7446671f4cd86defd8c730f14c300e6027a3fed8/tree2fd7 unchanged. Current exact2 successor54caa61108f5fc995f130d276880370a006e3c04/tree3e0888 remains frozen and unqualified, bounded owner+issuer static reviews report no blocking delta.

Concrete result: a future change that merely permits the ListAdmissionInput exact type in AdmissionRunner is insufficient. The present nominal list DTO intentionally exposes metadata/body/raw_bytes/raw, not the existing converter's body_kind and decoded_body_sha256 interface. This is a later DT integration prerequisite, NOT a defect or requested amendment to the approved pure exact2 source contract. Preserve current rejection until the owning integration explicitly supplies and qualifies the list conversion contract.

| Boundary read | Observed exact source | Required later owning integration acceptance |
|---|---|---|
| Loader/namespace/type | [admission_runner.py687-727](https://github.com/rodriveracom/dt-library/blob/7446671f4cd86defd8c730f14c300e6027a3fed8/dt_library/admission_runner.py#L687) uses focal SOCIAL_NAMESPACE_SHA256/SocialLoader and exact accepted nominal types; list DTO refuses before conversion | Explicit independently adopted list namespace/loader and matching exact type/Subject/RAW/evidence. No focal namespace alias or fixture default. |
| Native conversion request | [conversion_runner.py251-260](https://github.com/rodriveracom/dt-library/blob/7446671f4cd86defd8c730f14c300e6027a3fed8/dt_library/conversion_runner.py#L251) reads body_kind and decoded_body_sha256; [293-294](https://github.com/rodriveracom/dt-library/blob/7446671f4cd86defd8c730f14c300e6027a3fed8/dt_library/conversion_runner.py#L293) sends body/body_kind | Define list-specific selected-body kind and exact digest through an owning adapter/interface. Changing only runner type admission would reach missing fields and generic worker_failed refusal; this trace is static, not an executed failure. |
| Body digest versus original RAW | [list DTO](https://github.com/matorclawson/dt-library/blob/54caa61108f5fc995f130d276880370a006e3c04/dt_library/social_list_admission_input.py) retains original raw_bytes/hash and byte-framed body; converter expected digest is SHA256(body_kind + NUL + body with CRLF normalized to LF) | Preserve original RAW hash separately from selected-body digest. Framing lengths are UTF8 original bytes; any converter normalization must be explicit and bound, never rewrite original RAW or treat selected hash as Subject.raw hash. |
| Candidate handoff | [conversion_runner.py357-369](https://github.com/rodriveracom/dt-library/blob/7446671f4cd86defd8c730f14c300e6027a3fed8/dt_library/conversion_runner.py#L357) emits PrivateCandidate raw and selected digests; [admission_runner.py740-752](https://github.com/rodriveracom/dt-library/blob/7446671f4cd86defd8c730f14c300e6027a3fed8/dt_library/admission_runner.py#L740) rechecks them against inspected fields and accepted audit binding | Exact selected-body digest must agree across request, audit, callback and staged candidate. Corrupt selected digest holds/unknowns without admitted store/journal result. |
| Source attestation manifest | [conversion_runner.py222-237](https://github.com/rodriveracom/dt-library/blob/7446671f4cd86defd8c730f14c300e6027a3fed8/dt_library/conversion_runner.py#L222) hashes a fixed source_manifest including focal input, but not list input | DT must decide and qualify inclusion of every active list interpretation module in the maintained converter manifest. No claim existing digest attests a new module merely because its file exists. |
| Native adapter enforcement | [admission_runner.py828-838](https://github.com/rodriveracom/dt-library/blob/7446671f4cd86defd8c730f14c300e6027a3fed8/dt_library/admission_runner.py#L828) requires exact NativeConversionAdapter for focal SocialAdmissionInput only | Explicit list branch must retain the required qualified native adapter, not fall through a newsletter/custom converter merely because the type differs. |
| Privacy/currentness | [stage and final recheck](https://github.com/rodriveracom/dt-library/blob/7446671f4cd86defd8c730f14c300e6027a3fed8/dt_library/admission_runner.py#L771), [is_current](https://github.com/rodriveracom/dt-library/blob/7446671f4cd86defd8c730f14c300e6027a3fed8/dt_library/admission_runner.py#L495) bind privacy evidence, original source, admission nonce, audit and returned cleanup before canonical commit/current reads | Keep the same Subject/RAW/admission/generation and fresh owning evidence through final successful commit/cleanup. Real current/withdrawal/native journal evidence remains required. |

Minimal future owning acceptance scenarios derived from these source paths:

1. Current negative test remains meaningful: exact ListAdmissionInput with synthetic valid ItemEvidence is refused before worker and converter call count stays0. Only explicit separately qualified integration changes this expectation.
2. Future real list branch requires the intended qualified native plaintext adapter and authentic adopted namespace/Subject/retained evidence. A focal alias or mismatched namespace refuses.
3. Selected projection body and exact original RAW use separate named digests. Malformed body_kind, selected-body digest mismatch, or callback digest mutation cannot yield an admitted canonical item.
4. Converter manifest/readback identifies the active list implementation at the qualified source head. No old focal source digest is represented as attesting a list module.
5. Revocation, expiry, generation/admission changes, failed custody exit, native callback/cleanup failure or changed final evidence do not leave admitted/current data. Existing privacy/withdrawal guards remain required.
6. Genuine eventual journal/store readback gives canonical item/revision IDs for accepted real records and explicit hold/refusal/unknown receipts for others; partial traversal is never promoted to complete. No source/fixture-only result substitutes.

Ownership and next input: DT owns architectural/security/compatibility decisions, shared runner/converter/store/evidence routing and its finite path/hunk amendment before edits. Capture exact2 excludes all these shared paths and remains untouched. Root+DT inventories are NONE_EVIDENCED within their custody for actual list namespace/policy/authentic Subject/custody/current/index/native journal bindings; this is not a global absence claim and does not block synthetic exact2 qualification. This review supplies concrete integration code/acceptance input; it does not request a new Council/product wait, provision live ports, or guess their values.

Execution boundary: Capture native checks remain READY_NOT_SELECTED under shared-DT exclusion held by actual sole sched-DT32F-NORMAL3-FULL-ONE7200-20261030T102453Z, T01793356094.108219/E1793363294.108219. Scheduler message msg-zeo-rt-sched-sched-capture54-dt32f-actual-exclusion-20261030 is the latest direct receiving. Terminal+positive pre-E custody/collection/release or qualified recovery, then fresh fit/exclusion and distinct literal360 selection, is the saved resume action. No parallel job, E-based release or borrowed PASS.

Exact source pins read this review:

```json
{
  "dt_library/admission_runner.py": {
    "bytes": 36837,
    "sha256": "cf9f8cd7ccfd96f2c6545dcec4bbc185c17306409b568d49941719671762f4d9"
  },
  "dt_library/conversion_runner.py": {
    "bytes": 14656,
    "sha256": "6562ec4c2d24a767cd4d3576fa23ff6911c79aa8c01ab9a7277850fc2cd37851"
  },
  "dt_library/admission_evidence.py": {
    "bytes": 29583,
    "sha256": "c9f7fe64192e47645382b03d53aa5f953dc476704c7d91c5cdbc61337793e8c5"
  },
  "dt_library/social_admission_input.py": {
    "bytes": 17090,
    "sha256": "d77c30d83eba5dcc21983add7f96e2f79325bccbbd4075a0269330671a5834ed"
  },
  "dt_library/social_list_admission_input.py": {
    "bytes": 10277,
    "sha256": "ebbbac036e59c1275fc790577ee032e9a0efda4cb9b5138e2f4d3285199492b9"
  },
  "tests/test_social_list_admission_input.py": {
    "bytes": 19446,
    "sha256": "6f887dc45cd3583a80cacde2dc4e48a0dad40c56e3fb0277c4678bbc2fcf1718"
  }
}
```
