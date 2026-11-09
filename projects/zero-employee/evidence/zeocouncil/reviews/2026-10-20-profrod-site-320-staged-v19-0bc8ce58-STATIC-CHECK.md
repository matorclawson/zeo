# PROFROD-SOW-343 PR320: static check of the staged corrective tree 0bc8ce58 (v19). NOT an approval.

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: PROFROD-SOW-343
Issued: 2026-10-20T15:52Z

## Subject
- The submitted commit stays dae79cb1. The staged, uncommitted tree is 0bc8ce589d12bdb70e91c01f8371d9b3715d734a.
- full-1b-through-corrective-staged-v19.patch: 117139 B, sha256 47d8fee9...f36d, matches. Applied to 1b522697, git write-tree gives 0bc8ce58.
- The 9 files match corrective-source-staged-v19.json. The diff from dae79cb1 is exactly those 9 files.
- This is a bounded static check. No math records are issued. There is no merge verdict.

## Results by item
- P1-3 / LIVE343-1: FIXED in the checker.
  - check-figure-brand-v2.mjs:67 sets LIVE_ONLY_FIGURES = new Set(["attention-weighted-values"]). The predicate needs list membership (:68-70). figureRecordProblems (:73-80) refuses a listed name with any raster record, and keeps the full record requirement for every other consent figure. The loop refuses before the waiver (:145-147). Count and capture checks are at :137-138 and :152.
  - Council's verbatim replay over the real provenance-v1.json (443 rows), research-images-v1.json and diagram-images-v1.json:
    - S1, judge-error-score with 2 provenance rows and 2 image entries deleted: REFUSED x2 with "missing WebP provenance/manifest". It PASSES at dae79cb1.
    - S2, tinygpt-curves added to consent with its records deleted: REFUSED x4. It passes at dae.
    - S3 and S3b, attention gaining a raster row or image: REFUSED.
    - S4, attention removed from consent: REFUSED.
    - S5, partial deletion: REFUSED.
    - S6, a corrupt manifest: REFUSED.
    - S7, an unknown consent scene: REFUSED.
    - S8, the listed scene not captured: REFUSED.
  - Tests: PARTLY MET. webpGate.test.ts:6 and :36 cover legacy deletion, unknown, non-consent, partial and the consent flip, but they call the exported functions, never main().
  - Predicate mutants C1-C5, C7 and C10 are KILLED. C6, C8 and C9 survive (gaps A and B below).
- rev3 condition (a): MET. The renderer blob is e46e7ed2 and unchanged. docs/attention-live-scene-v1.md:7-11 and :15-18 say it still enumerates all FIGURES, and that the checker refuses a raster record for the listed name.
- NEW-1, content-skills: MET, by node emulation of build() plus json.dumps(indent=2, ensure_ascii=False). It reproduces the staged file byte for byte (187 pieces): the authored entry at :1438, the piece at :2448 in filename order, and :3441's raw middle dot restored. python content_skills_v1.py --check was NOT RUN.
- P2-1 (DS343-V1): MET statically. :100-118 split the four values into cells at 14px. "-2.000" is 46.4 px against 51.5 px cells at 254 px; the gap is 1.6 px at the 240 px floor. Tight but not clipped. The designer's capture is still owed.
- P2-2 (DS343-V2): MET. The filter groups (:85-88, :106-108) hold rects only. All text and ProfrodMark are in an unfiltered g with LETTERING and LETTER_GLOW (:89-96, :109-117). The test at .test.tsx:21 was not run.
- P2-3, tie wording: MET (:61). The zero-query test at .test.tsx:48 was not run.
- M13: MET. model.test.ts:61. M13 and M13b are KILLED, and 12 of 12 pass.
- NEW-2: MET. figure-surfaces-v2.json:2 now has spaces.
- Manifests: still bound. All 187 bindings recompute with 0 mismatches. registry.ts (6229015e) and widget-modules.ts (bcd6d0b5) are unchanged since dae. The manifest shas are unchanged: b55af7ef, 53fae317, 1bda7af6. figure-surfaces has 0 mismatches.
- Security: 0 hits in the 500 lines added since base. No package, lock or config change.

## Still open
- P3 wording (NOT MET): the note is unchanged (e93b1519). Line 14 still has "hands over if it is chosen" and "read from every token"; line 16 still has "square root of the vector length". AttentionWeightedValues.tsx:32 "only the output moves" is unchanged. consent.ts:2 is still JUDGE_FIGURE_PROMPTS, and the serverFigures.tsx:10 comment and the :79/:82 ternaries remain.
- A (test gap): main() is never exercised. Mutant C8, which drops the :146 refusal, survives the tests, and in the replay it crashes with a TypeError (fail-closed only by accident). test :36 looks rows up by row.key while the checker keys by kind:key.
- B (test gap): the list is not pinned. Mutant C6, which adds judge-results to LIVE_ONLY_FIGURES, survives. Assert the exact list, or loop the legacy-deletion test over every consent figure that has provenance.
- C (P2, latent): searchMetadata-v1.json:1344's sourceDescription is the first sentence only. metaDescription(note.body) (headText.mjs:46, used by notes/[slug].astro:26) returns two sentences, so searchHead-v1.mjs:8 will throw "Stale search summary disposition" the moment the note is published. It is hidden while the note is draft:true, and no test covers it. Fix it before publishing.
- D (P3): figure-surfaces-v2.json:2 changes the base's escaped right single quote into a raw one. The value is the same but the bytes change; it is outside the allocation.

## NOT RUN
npm, build, Astro, any browser, vitest, the jsdom and RTL component tests, the full figure gates, the reader-HTML and browser checker branches, python3 (content-skills --check), make, typecheck, GitHub state.

## For the qualified successor
Commit this tree plus A, B, C and the P3 wording as one head, with the full 1b..head delta. Council then reviews it as a delta from this check and reissues the three math records at the final manifest shas. They are unchanged so far: b55af7ef, 53fae317, 1bda7af6.
