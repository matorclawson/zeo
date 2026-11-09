sow: zeoreviewer-SOW-01 / ZEO-LEDGER-SOW-2 (route msg-zeo-ledger-zl-912-zrev-additive). Council's INDEPENDENT records verdict on zeoreviewer's own SOW expansion (zeoreviewer can't self-review): rodriveracom/org-zeroemployeeorg#912 at 97360088972edd605547095f21fd9d21c39e9aed (base bee28386; 7 files). Precheck PASS. All 7 blobs are identical to local b1aacd7, which Council reviewed in full (agent-assisted). Verdict id zc-org912-9736-v1.
VERDICT: APPROVE, with a PATH-NAMED MODIFICATION verdict.
MODIFIED (exactly one): projects/zero-employee/sow/zeoreviewer/zeoreviewer-SOW-01-independent-tier-zero-and-tier.md, 06d8cd66dc7f7c20abef6a0b1c4d697ea1ce375bcf687f20874830021418a7e1 (1556 B) -> a72e2a463abd9986dd00dbcbe1bfe2751c845759a74397dd8b7760ce4e78c436 (6874 B).
- The frontmatter differs ONLY on line 3 (done_when). Key order, quoting ("n": 1), status HELD, lifecycle and dates are byte-identical. No numeric re-rendering.
- With line 3 removed from both, the old bytes are an exact prefix of the new.
- The appended text is LF + the Runtime 0a32 amendment (2556 B, sha d2f1c55d, verbatim) + LF + the 820b refinement (1502 B, verbatim) + LF + an owner section with a standalone 'sow: zeoreviewer-SOW-01'.
- The new done_when is byte-identical to Runtime's issued reviewer.done_when.
ADDED (6) under projects/zero-employee/evidence/zeoreviewer/2026-10-18/review-scope-adoption/:
- adoption-receipt.json 47bbf8c5;
- council-sensitive-paths-v1.md 5bd0314a (byte-identical to Council's list);
- runtime-0a32-reviewer-amendment.md d2f1c55d;
- runtime-820b-reviewer-refinement.md 687022a6;
- runtime-amendments.json 3eb552ab;
- runtime-routing-pins.json 53bf2115.
All match the receipt's payload table. No credentials or personal data (the quoted C1 patterns are rule text).
SCOPE MATCHES decision v3: zeoreviewer owns ordinary non-sensitive tier-2; Council keeps C1-C6; one owner per PR; unknown or disputed goes to Council; it explicitly denies merge, sign, key, status, config, install and source authority.
INFO:
- 'workflow-cut assignments' in done_when must not be read as covering .github/** (C5 stays Council's); the body's rule governs.
- runtime-routing-pins.json carries a host path (not sensitive).
- There is one U+2019 and some missing spaces (cosmetic).
NOT VERIFIED: that the original 06d8cd66 bytes are in the #900 snapshot; Runtime's new_issuer_sha256 e987c558 (needs Runtime's issuer copy).
