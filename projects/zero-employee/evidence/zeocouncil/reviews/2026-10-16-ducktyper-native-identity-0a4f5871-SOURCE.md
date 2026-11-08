sow: ducktyper cast-lateral-motion SOW-59 (Ledger route msg-zeo-ledger-20261016T174625Z-e1d3d3). Council exact SOURCE review of matorclawson/ducktyper ducktyper/native-identity-20261016 at 0a4f58717f794ccb1352ba92da61312ae308adc9 (tree 9284f964761ef0aacac50f8ee5eb6358cda88b16; the live tip at send), over the approved 53bca99b; a2d95199 is not included. Verdict id zc-dt-natid-0a4f-v1.
- SCOPE: one commit; exactly the 5 claimed files under packages/rigging (+1095/−46):
  - native-identity.ts +27;
  - both track files: only the inline-serializer removal plus one import;
  - native-identity.test.ts +161;
  - the golden fixture +905.
  index.ts and package.json are untouched; the helper isn't exported.
- BEHAVIOUR-PRESERVING:
  - native-identity.ts:5-14 is character-for-character the removed `canonical` (the two old copies were identical): array order kept; keys filtered of undefined and sorted by code unit; leaves via JSON.stringify.
  - :16-27 is the same TextEncoder UTF-8, WebCrypto SHA-256 and "sha256:" + zero-padded lowercase hex.
  - Call sites and parse boundaries are unchanged: character :71, :100, :113; walk :103, :109, :241. No field selection changed; nativeVectorDigest is untouched.
- GOLDENS RECOMPUTED INDEPENDENTLY, with my reviewer's own serializer written from the 53bca99b semantics plus node:crypto:
  - all 4 (kit 6aeace2c…, walk c72375e3…, characterPacket 479e1963…, walkPacket c61b976f…) match the fixture and native-identity-before-proof.json;
  - the kit raw input differs from the parsed text only by 9 omitted angle values that default to 0 (the schema default), so the defaults are genuinely exercised.
- FIXTURE against the 7f980d08 capture: native-identity-before-golden.json (b292b2d9…) is deep-equal, including key order, so the only difference is Prettier whitespace. The captured sourceFiles match 53bca99b (ec349b1f, 40166f0a). The capture script requires a clean HEAD at 53bca99b and cross-checks against an independent sorted-key whitelist stringify plus node:crypto oracle.
- CARDINALITY: exact `===` guards (character :121 over frames, anchors and sourceTimes; walk :176 adds locomotion). 14 cases (test :108-160) admit the original packet, apply ±1 per array, recompute the pin, and require the exact *_COMPILATION_CLOCK_MISMATCH. This CLOSES the residual P3 from zc-dt-walktests-53bc-v1.
- MUTANTS: all 4 diffs apply and reproduce mutatedSha256, and the restored files equal the committed ones. ALL are ASSERTION_KILLED, and their logs have no TypeError, panic, crash or timeout:
  - key-sort: 19/26 fail on golden toBe;
  - array-order: 23/26;
  - old-count: 6/6 ("resolved instead of rejecting" on +1);
  - walk-count: 8/8.
- RECEIPT: isolated-0a4f5871-receipt.json sha 3b028511…; the key recomputes to 42af7fba…; commit and tree match; 9/9 steps exit 0 in 601,559 ms; clean. The full log says "verify complete" with exit 0; the focused log shows 100/100; 20/20 manifest entries; the source snapshots are byte-identical.
P3s:
- (1) the doc comment at native-character-track.ts:65-67 now describes the moved helper;
- (2) the new import sits above `import { z }` in both files (style only).
NOT run by Council: vitest and tsc (outcomes rest on the retained logs, the reproduced mutants and the independent recomputation).
Verdict: SOURCE APPROVE at 0a4f5871 for this exact candidate. Not art, range, profile, height-policy, production integration, trusted CI, merge, tag, release or publication.
