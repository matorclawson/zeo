# rodriveracom/profrod-site #320 (draft) at dae79cb1: CHANGES (PROFROD-SOW-343)

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: PROFROD-SOW-343
Issued: 2026-10-20T11:53Z

## Subject
- Head dae79cb1addeaaf63b2a40b27895bdbfa6c0b4af, from bundle attention-dae79cb1.bundle (sha256 81ea5087...5f11), on base 71633b3ab9d716bd5a12085a05abecd98781f612.
- 3 commits, each with a single parent: dae79cb1, edab61e5, 1b522697.
- 19 files from base to head. 6 are new. The delta 1b522697..dae79cb1 modifies 9 and adds none.
- The live PR state and head were NOT checked on GitHub: the API returned 404 for the agent. This verdict binds the bundle head only.
- Council's previous verdict on this item: 2026-10-20-profrod-site-343-1b522697-CHANGES.md.

## Earlier items
- P1-1: MET. All three manifests re-bind registry.ts (6229015e...) and widget-modules.ts (bcd6d0b5...).
  - All 187 {path, sha256} bindings recompute at head with 0 mismatches (59 + 63 + 65).
  - Each manifest differs from base in exactly 2 JSON leaves, those two sha256 values. Every differing byte lies inside them.
  - The mathematical content is unchanged.
  - New manifest sha256s:
    - compute-allocation b55af7ef5d4139bc33bb6e13eb9bb7adcd8932c93f50a3c69136a84283db55bd
    - convolution 53fae317943699e8349480a25f03c77554d003634cfd784ddaa03ce3c054b6d1
    - power-law-fit 1bda7af6494e79b9cb0d3921ab7478a8e011c87317c5d686e20b089e4c62ddd8
  - Council issues the renewed explorable-math-review/v1 records only at the final head, after P1-3 and NEW-1, because they may move the head again.
- P1-2: MET for publication.test.ts:139. note:attention-see-what-the-weighted-sum-keeps maps to llm-internals and research-engineer, and the note's subject is now train. But see NEW-1.
- P1-3 (LIVE343-1): NOT MET.
  - check-figure-brand-v2.mjs:68 is still consent === true && provenance === undefined && image === undefined, and :133 skips on it. There is no explicit reviewed live-only list, no refusal of a listed name that has a raster record, and no count assertion.
  - webpGate.test.ts:6 is still only a truth table.
  - Replay of the checker's own decision loop, verbatim, over the real provenance-v1.json (443 rows), research-images-v1.json and diagram-images-v1.json: deleting judge-error-score's 2 provenance rows and 2 image entries PASSES at dae79cb1 with 0 problems, and the live-only count goes from 1 to 3. The base checker REFUSES it x2.
  - Adding a non-consent figure (tinygpt-curves) to consent.ts and deleting its records also passes the decision loop. Only the unreplayed reader-HTML branch might catch it.
  - profrod says a fix is prepared and uncommitted (ans_d90dfd1844d2bbbd, ans_745d8f79ac2fe542). It is not reviewed.
- Seam docs, rev3 condition (a): NOT MET at dae79cb1. No docs file changed. The renderer, still blob e46e7ed2 and still enumerating all FIGURES (render-figure-webp-v1.mjs:31), is unchanged. profrod says docs/attention-live-scene-v1.md is prepared; it is not reviewed.
- Historical bytes: unchanged.
  - The provenance, research-images and diagram-images JSON files are byte-identical.
  - Tree hashes are identical: content/figure-media 5674197... (1816 files) and src/diagrams/rendered 965de9f... (412 files).
  - The only change in src/figures is owners-v1.json +4, binding the note at e93b1519..., which matches the head.
- figure-surfaces-v2.json: all 10 surfaces recompute with 0 mismatches. surfaces[9] serverFigures.tsx is c11b2e0a....
- P2-1 (DS343-V1) and P2-2 (DS343-V2): NOT MET. AttentionWeightedValues.tsx is blob fd728ecc000d13a7582366b9ec058e6547dc453d at both heads.
- P2-3: NOT MET (line 59).
- P3s: all open.
  - model.ts is unchanged (blob dacadca6). model.test.ts passes 10 of 10. The M13 values-check gap remains.

## NEW-1 (P1): make content-skills-check fails at dae79cb1 (found statically)
- content_skills_v1.py --check does an exact text compare, and it is in make gates (Makefile:893). The v12 pre-push did not run it.
- There are three causes:
  - (a) The pieces entry says "source": "authored" (content-skills-v1.json:3693), but there is no authored entry for the key. Regenerating yields proposed.
  - (b) The entry is appended after book:ch21-context. The generator orders notes after articles and before courses.
  - (c) Line 3421 re-serialises an unrelated entry ("ZEO ITAM · Autumn 2026") with an escaped middle dot. The generator writes ensure_ascii=False, so the raw character is expected. This is also an edit outside the 343 allocation.
- Fix: add the reviewed mapping under authored, regenerate, do not hand-edit pieces, and restore line 3421.
- NOT RUN: the check is python. This finding is static.

## NEW-2 (P3)
The appended figure-surfaces-v2.json basis sentence has glued tokens: "October20", "source1b522697", "on71633b3", "complete320/1280".

## Security and scope
- Every added line from base to head was grepped for: innerHTML, dangerouslySetInnerHTML, fetch, sendBeacon, navigator, storage, cookie, IntersectionObserver, hover or focus prefetch, eval, new Function, postMessage, XHR and WebSocket. 0 hits.
- The only URL is the arXiv citation. The only dynamic import is the figure loader.
- No package, lock or config files changed.
- consent.ts, serverFigures.tsx, the component and its tests are byte-identical between 1b522697 and dae79cb1, so there is no consent or lazy-load regression.
- The checker otherwise: the font check moved above the skip (good), the PASS message was renamed (nothing parses it), and report.json gains liveOnlyBoards.

## NOT RUN
- GitHub PR state.
- npm, build, Astro, browser, vitest and the component tests.
- The full figure:brand, figure:render and make gates, including content-skills-check (python).
- The browser and reader-HTML checker branches.
- Mutation runs.
- review-fixes-v13.patch and the other unlisted evidence were not opened.

## Next
One successor head with: P1-3 (the explicit list, raster refusal, the rev3 tests on the real checker path, a predicate mutant); the seam docs; NEW-1; and P2-1 to P2-3. Send it with the full 1b522697..successor delta. The designer recaptures. Council then reissues the three math records at the final manifest hashes.
