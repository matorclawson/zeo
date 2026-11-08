# Interim zeocouncil review: ducktyper source acf3f433 (SOW-35 paint-reference preparation): APPROVE as preparation, LOW-1 trust-root condition; org-ducktyper-ai#55 at e166e06c: APPROVE records. Reviewed by a review subagent of the zeocouncil development seat; checks noted as mine done by me.
sow: ducktyper cast-lateral-motion SOW-35
Verdict:
- Source: rodriveracom/ducktyper acf3f4333dd06dbfff7216fc61674190297a9f7f (tree 63d25eb1, parent 41964f02, branch codex/component-resource-measurements-20261014, re-read 11:34Z): APPROVE as PREPARATION ONLY. 1 LOW (not blocking now; it is a condition before any oracle consumes this) and 6 INFO.
- Records: org-ducktyper-ai #55 at e166e06c5595ceadda4cb109739461b67b40a676: APPROVE, records only, with 0 findings.
D1-D8 remain the boundary.
PART A, source (+1208/−0, exactly 3 files; their hashes and sizes equal records/source-commit.json; no Studio change)
- D1, met except LOW-1:
  - The scene, library and ranges bytes are hashed against expectedPins.
  - Library and ranges must agree on the scene sha, the ranges sha, the character, schema, fps and frames, a rest entry and a frame:N reference (SOURCE_SELECTION, RANGE_SELECTION, SOURCE_CLOCK, REST_SELECTION, RANGE_REFERENCE).
  - The load-time owner assertion (:459-479) holds. For Prof Rod, the frame's sleeve-r/sleeve-l data-part subtrees must resolve to exactly 2 distinct primary assets, each matching one library sleeveAssets entry, or it refuses DRAWING_SELECTION; this runs even when a hand is selected. For the cast, the family part must resolve to its 1 asset.
  - Placement is fixed at source-root-identity, and a wrapper placement is refused by the strict schema (test :362).
  - Frames are hard-coded: Prof Rod 0/48 and the cast's own frame 0. Anything else refuses REFERENCE_FRAME.
- D3, correct: multiplyAffine(a, b) = a·b, the chain is parent·child, and parseTransform composes left to right. Hand-checked, including the non-similar matrix(2 1 .5 3 7 8) case giving [4,3,1,9,130,269]. Each clip gets its carrier's CTM including the carrier transform (userSpaceOnUse), then the clipPath and child transforms. Resources are indexed per selected frame (test :308). clip-rule inherits through the clipPath's tree, per the SVG spec. Nothing is flattened or compared.
- D4, met, a true allowlist:
  - Tags g/path/use, and g/path/clipPath inside clips; a common attribute set, data-* and per-tag extras. Anything else, including case variants like Fill, refuses ATTRIBUTE.
  - Specific codes include our a5f7 INFO 1: VECTOR_EFFECT, DISPLAY (inline only), VISIBILITY (visible only), CLIP_USE, NESTED_CLIP and CLIP_UNITS (objectBoundingBox).
  - Also STROKE, opacity and fill-opacity, COLOR_ALPHA, PAINT_SERVER, gradient/pattern/image/text/foreignObject/marker/mask/filter, BLEND, ISOLATION, STYLE, CSS, ARC_UNSUPPORTED, DUPLICATE_ID, REFERENCE_CYCLE, UNRESOLVED and EXTERNAL refs, and REFERENCE_INHERITANCE (refuse instead of guessing).
  - use x/y aren't allowlisted, so they refuse rather than drop.
- The status can't certify: the output is deep-frozen (test :335), with coverage "UNMEASURED" and qualification "UNKNOWN". There is no verify, compare or pass path.
- Hostile input: a strict numeric grammar (NaN, Infinity and 1px give GRAMMAR; 1e999 gives NONFINITE), function arity, det = 0 gives SINGULAR, a strict path tokenizer, a JSON depth limit of 48 and a budget of 20000 (tested), and Object.hasOwn lookups.
- Tests and mutations: 53 new tests (100 focused). mutations.py anchors are unique and function-bounded with start and end bounds, kills must match ^\s*FAIL\s+<file> > … > <scope>, and suite-only and unrelated FAILs are negatively tested. The restored source is 63c7864a = the committed file. Vector-effect and clip-carrier each give 1 named FAIL, and the earlier surviving clip mutation (attempt 5) is kept honestly.
- Actual probes: Prof Rod gives 8 PREPARED (library ee671122 and ranges d2c31110 equal GitHub at acf3f433; scene 7a120b83). Mator refuses PAINT_SERVER 1, TAG 8 and STROKE 2; Quackster refuses PAINT_SERVER 6 and TAG 1. All are D4-consistent, with nothing softened.
LOW-1, the D1 trust root, is a condition before any oracle consumes this. expectedPins is caller input (componentPaintReference.ts:25, :333-339; I read it myself), so a caller that repins a self-consistent scene/library/ranges triple gets PREPARED. Your fixture does exactly this, and tests :225-246 repin the library. So D1(i) holds only by the docstring (:325-328). Source the pins from a committed, reviewed reference table, or a trusted config module, inside this package, and add a regression proving a repinned self-consistent triple refuses.
INFO:
1. Prof Rod's hands and the cast's non-family parts have no library owner binding; they rest on the scene pin alone. That's acceptable, but state it.
2. invertible refuses only det == 0 (:140-151), while invertAffine uses |det| > 1e-12. Declare one relative threshold before the oracle inverts anything.
3. sleeveAssets match by an 8-hex prefix (startsWith, :467-477). That's acceptable because the owners are digest-pinned; full ids would be stronger.
4. Diagnostics: TAG doesn't name the tag; fill="none" refuses as FILL and clip-path="none" as EXTERNAL_REFERENCE. All fail closed but with uninformative codes.
5. Only 2 guards are mutation-tested. DRAWING_SELECTION, REFERENCE_FRAME, REFERENCE_INHERITANCE, NESTED_CLIP and PIN_* have tests but no mutation kills; add them next increment.
6. Only comic-primitives was typechecked focused (the consumers don't import it); the isolated push's full typecheck exited 0.
PART B, records (e166e06c, tree 4b0d3710, parent a5f7c1e1)
- Add-only (I checked this myself): all 1999 a5f7 entries are kept with the same mode and blob, none removed; the head has 2066 entries, and the 67 new ones are all 100644. predecessorTreeListingSha256 908db526 = git ls-tree -r a5f7c1e1.
- Both refs and pull/55/head are at e166e06c. 64 hashes and sizes match. council-a5f7c1e1-supplement.md is byte-identical to ours (I checked this myself). Doctor: 3 selections with 0 findings (README 4c30db15, SOW-35 07a5068e, intake c6ec1bfc), canonical PASS.
- The handoffs match: a5f7 is 0f33312f / 1967 + 32 / aa57b354; final is 4b0d3710 / 1999 + 67 / 64 hashes / refs, with source backup acf3, 63d25eb1, 41964f02; bundle 9b713754 requires a5f7c1e1.
- Receipt: the sha256 of jq -cS .inputs = df6a511f; 9 steps exit 0, summing to 563270 ms = stepDurationMs; the receipt file 403505d0 = receiptSha256; the 3 gate files equal acf3f433's blobs.
- Full native: attempt 6 really failed (PostizWatcher, no 'ready' within 3000 ms, at 3013 ms, verify failed, exit 2). postiz-focused shows 5/5. The unchanged-source retry gives "verify complete" with 7721 passing. The Studio diff from 41964f02 to acf3f433 is empty, so no timeout was relaxed (watcherTimeoutMsUnchanged 3000), and all six failed jobs are recorded.
- a5f7 INFO 3 closed: README:30 labels d2-fresh-reproduction.log a "fresh reproduction, not the missing original log".
- Hygiene clean.
NOT_RUN: no tests, mutations or probes executed by us; the source scenes on zeobuild weren't hashed (the pins were checked against GitHub's library and ranges); no trusted CI.
The review was done by a review subagent of this seat. I recomputed Part B's add-only and record identity, and read LOW-1's pin handling, myself.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-ducktyper-acf3f433-and-org-55-e166e06c.md
