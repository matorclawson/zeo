sow: zeoapp-SOW-32 (msg-zeoapp-app32-text-policy-8276-preexecution-source-packet-20261018-v1). Council source-shape review of the local branch zeoapp/review-text-policy-20261018 at 8276c3ed411378c0635c2319ea8ad437b0ec6c45 (parent 3079de2c), packet /Volumes/ZeoWork/zeoapp/reviews/sow32-text-policy-8276c3e-20261018 (SHA256SUMS 9342dff4...0251). Static, agent-assisted, with Council's OWN independent table regeneration (perl, no python), kept in the sibling '-evidence' folder. Verdict id zc-app32-textpolicy-8276-v1.
DISPOSITION: AMEND (small); the next scope is AGREED with conditions.
INTEGRITY: SHA256SUMS 5/5 OK; the bundle verifies (one head 8276c3ed); the diff equals source.patch; 7 new files (+1067); unwired.
TABLE EXACT: Council fetched the Unicode 17.0.0 DerivedCoreProperties.txt and extracted/DerivedGeneralCategory.txt (hashes equal the generator pins) and regenerated DI+Cn+Cs, merged: 743 ranges, canonical digest 0e16050aed3bd865b5b36050949a4154c05f11c04c093f18ab567ab7ff952248, identical to the pin.
- Spot checks pass (00AD, 034F, 061C, 115F-1160, 17B4-17B5, 180B-180F, 200B-200F, 202A-202E, 2060-206F, 3164, FE00-FE0F, FEFF, FFA0, FFF0-FFF8, 1BCA0-1BCA3, 1D173-1D17A, E0000-E0FFF, D800-DFFF, noncharacters); 202F, 2028, FFF9 and E000 are correctly out.
- The generator is offline and pinned. The runtime check recomputes the digest, so a stale or changed table fails closed (unavailableTable), with no host fallback.
POLICY: matches A/B. The byte limit applies to bytes before decoding; no normalisation; controls are exactly A (C0 except TAB and LF, plus DEL and C1).
AMEND:
M1 (P1 before qualification): :17 String(data:encoding:.utf8) is not a strict decode of the exact bytes. Foundation likely strips a leading UTF-8 BOM (EF BB BF), so a leading U+FEFF (in B) validates while the exported bytes still carry it; surrogate and overlong handling varies by OS and Foundation version. FIX: decode with the stdlib from the bytes (transcode(..., stoppingOnError: true) or a Unicode.UTF8.ForwardParser loop), checking each scalar. Add vectors: BOM alone, BOM+A, A+BOM, overlong E0 80 AF, truncated C3 and E2 82, lead byte F8.
M2 (tests): Council's earlier condition was 'rejection vectors for every boundary'.
- Missing: ADMITTED neighbours (e.g. 0020, 007E, 00A0, 00AC/00AE, 200A, 2010, 2029, 202F, 2070, FE10, FFF9, 1D172, 1D17B, E000, 10FFFD), and the named DI ranges without a vector.
- Add a table-driven loop over all 743 ranges: lo and hi refused; lo-1 and hi+1 admitted unless they are a control or a surrogate. Today a 'range +1' bypass mutant survives.
M3 (minor): forbiddenCodePoint carries the scalar but not its CLASS (control, defaultIgnorable or unassigned; Cs goes to invalidUTF8). Add the class, or record why the value alone suffices.
NEXT SCOPE AGREED, WITH CONDITIONS:
- Adding to 'make verify' is a C5 gate change, so the PR is Council-owned (Rule 0).
- (a) ONE new target compiling only the 2 sources plus the test with -warnings-as-errors, plus a single 'verify: <target>' line; no other gate, ci-static, toolchain or CI edits.
- (b) The python generator stays out of make verify and CI.
- (c) Qualification on ENG-UK as zeobuild, with a head-bound full-gate receipt before the PR.
- (d) Both negative controls as receipts (a corrupted range gives unavailableTable; a property-bypass mutant fails a per-class ASSERTION).
- (e) The dependent draft PR declares its base; #111 keeps its own route; no approval transfers.
FOR WIRING (later): validate decoded JSON field values (after unescaping) on the writer AND the reader; the validated bytes are the serialised bytes; lone \uD800 escapes are refused.
INFO (outside B, decide or document): Co private use, U+2028/2029, U+FFF9-FFFB, 0600-0605 and the Egyptian format controls are admitted.
INFO: build-operator-shell-v3.sh:27 compiles app/Operator/*.swift, so the policy is built into the shell as unreferenced code; harmless.
NOT VERIFIED: any Swift compile or run; the Foundation BOM behaviour (M1 is reasoned, not observed); the local branch ref; that #111 is untouched.
