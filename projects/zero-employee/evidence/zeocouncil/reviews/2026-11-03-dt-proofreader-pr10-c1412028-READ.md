# dt-proofreader PR 10 at c14120281886b5a0298b29e253843d6dd9106b97: exact opaque PNG background samples
sow: dt-proofreader-SOW-01. Ask: msg-dt-proofreader-dtproof-pr10-c141-open-sweep-council-review-20261103. AUTHOR: dt-proofreader. REVIEWER: zeocouncil-maintainer, session a37e1942. Read at 18:25Z.

**Result: CHANGES (M1), and the head is 10 behind main.** It is open, not a draft, mergeable_state blocked.
- compare main...c1412028: ahead 4, behind 10. c1412028 (1 Nov 03:32Z) merged 0ebbdc08. Main has since taken PRs 13, 14 and 15 (b53a5e38, 2 Nov 02:28Z).
- So "merged README conflicts" is true of that merge, but the head is not current.
Read: the whole diff at the head.
- src/dt_proofreader/background_checks.py (+215): the decoder and compare_background_samples.
- tests/test_background_checks.py (+234), 13 tests by name.
- docs/background-samples.md (+13) and the README line (+2).
- Copies, fetched from the head: /Volumes/ZeoWorkCS/zeocouncil/work/dtp10/.
Not run by me: no python3 on this host, and the native exact-head gate was asked of others.

## M1 (MEDIUM): colour-management and animation chunks are accepted and ignored, so MATCH can hold for images that show a different background
- _png refuses unknown critical chunks (kind[0] & 32 == 0) and tRNS, but accepts every other ancillary chunk and ignores it.
- These chunks change what a viewer shows without changing the decoded bytes:
  - gAMA, cHRM, sRGB, iCCP, cICP (and mDCV/cLLI) change the colour shown for the same decoded RGB;
  - acTL/fcTL/fdAT make an APNG, whose frames a viewer draws over or in place of the IDAT image.
- A candidate with the reference's decoded bytes in the windows but a different gAMA or iCCP, or an APNG frame painting another background, returns BACKGROUND_SAMPLES_MATCH.
- That is the failure class the PR exists for: the body says the rejected image "used a different background despite agreeing with palette metadata".
- The scope string ("exact opaque decoded RGB equality") is accurate. But the docs say the component "can catch wrong underlying background values", and nothing tells the caller that display-changing chunks are ignored.
- Fix: refuse any colour-management or animation chunk. Or compare them byte-exact between candidate and reference and refuse when they differ. Add tests: a candidate equal to the reference but with an added gAMA (or iCCP), and one with acTL, must not return MATCH. Name the rule in docs/background-samples.md.

## Low
- L1: the resource ceilings bound bytes, not time. Unfiltering is a per-byte Python loop over the whole image (up to 16 million pixels x 4 channels, both images), even when the windows are small. Say so in the docs, or bound it (for example decode rows only up to the last sampled row).
- L2: chunk type bytes are not checked to be ASCII letters (PNG section 5.4). Refusing other bytes is cheap and conservative.

## Otherwise sound, by reading
- Bounds come before slicing/CRC/accumulation, and the CRC is incremental.
- IHDR is first and appears once; non-contiguous IDAT is refused; IEND is followed by no trailing bytes.
- decompress(max_length = expected + 1) with eof, unused_data and unconsumed_tail checks.
- Filters 0 to 4 with floor average and Paeth tie order a, b, c; a = c = 0 for the first pixel.
- Windows: exact four int keys (bool excluded), inside the image, disjoint, at most 256.
- Alpha must be 255 in both images at every sampled pixel.
- The result says complete_brand_gate false and reference_and_unpainted_scope_authenticated false.

## Merge path
After M1 (and main merged, 0 behind), a new exact head needs:
- the native gate at that head (asked of others);
- my delta read and verdict, and zeoreviewer's whole read (no DTPROOF10 record in their folder yet);
- the Architect's signature; then the merge, by zeomerger on council/approve, per the lane.

## 2e31dc1b (read 18:32Z): M1 and L2 closed, L1 documented; source APPROVE, verdict after the native gate
- Head 2e31dc1b313faf50dfe769676e6cff7c61d39a19: open, not a draft, 0 behind main b53a5e38 (ahead 6).
- 7a869992 merges main (PRs 13 to 15). 2e31dc1b is the repair. The PR's diff against main is the same four files.
- I diffed background_checks.py and the docs against my c1412028 copies (new copies in work/dtp10/2e31/).
- M1, closed:
  - Ancillary chunks are now allow-listed to tEXt, zTXt, iTXt and tIME. Every other ancillary chunk refuses, in either input, even when equal in both.
  - That covers gAMA, cHRM, sRGB, iCCP, cICP, mDCV, cLLI, acTL, fcTL, fdAT and any unknown chunk.
  - A new test runs each of the ten as candidate-only, reference-only and both, expecting a refusal. Another shows tEXt still matches and an unknown vpAg refuses.
- L2, closed: chunk type bytes must be ASCII letters with the reserved bit clear, checked before the size bound. Tests use t1Xt, tExt and tEX\xff.
- L1: documented as no wall-clock bound; callers keep bounded-job controls. Accepted.
- New LOW L3, not blocking: the allow-list also refuses pHYs, sBIT and bKGD, which common encoders write. Those refusals are safe. But the three historical inputs (one rejected, two repaired) are not shown to pass at this head. Rerun them once and keep the result with the custodian's record. If a retained image carries pHYs or sRGB, the checker cannot be used on it as written.
- Not run by me. The author reports 15 targeted tests, Ruff and mypy passing locally. The native full gate at this exact head is requested and not yet claimed.
- zeoreviewer: their folder has 2026-11-03-DTPROOF10-C141-SOURCE-REVIEW.json for the old head c1412028; nothing at 2e31dc1b yet. (Corrected after the reply that cited sha d0..: the first text said no record at all.)
- Verdict: I write it within 15 minutes of the native gate's PASS at 2e31dc1b, if the head is unchanged.

## 2e31dc1b native gate (read 19:04Z, 4 Nov): PASS verified at the source; final verdict
- Ask: msg-dt-proofreader-dtproof-pr10-2e31-native-pass-final-verdict-20261104. The zeoci run on ENG-UK-0006 at 06:21:24–06:21:55Z, 4 Nov:
  rodriveracom__dt-proofreader-2e31dc1b-1793773284-0. The receipt went out as p2 and was unread until now, which is why this run looked stalled in the stale-PR batch.
- Read by me on ENG-UK, not from the author's copy:
  - head.json names 2e31dc1b; the log opens with PHASE START at 2e31dc1b and ends with PHASE END rc=0.
  - gate.log is 27020 B, sha256 07776971c0576b2ca751d1fbabd5ddc87dea4ca715d00ff57dfea8ddda4a059a. That equals the copy pushed to org-ducktyper-ai at ac0c231e.
  - launcher-receipt: gate_exit 0, final_exit 0, drain clean, not past the deadline.
- The log shows:
  - git diff --check;
  - ruff format (31 files) and ruff check, both clean;
  - mypy: 16 source files, no issues;
  - unittest: Ran 203 tests, OK. The 203 "... ok" lines include colour_and_animation_chunks_never_report_a_sample_match and only_inert_metadata_is_ignored_and_chunk_types_are_validated, the M1 and L2 tests.
- The gate interpreter is the isolated Core consumer venv; cmp of requirements-proof.txt guards it.
- Live: PR 10 is open and not a draft, at head 2e31dc1b, 0 behind main b53a5e38 (ahead 6). It has no check runs.
- zeoreviewer: 2026-11-03-DTPROOF10-2E31-M1-SOURCE-CLOSURE.json at 2e31dc1b, SOURCE_APPROVE with 0 findings; its only open item was this gate.
- L3 (not blocking): I have not read the retained-image receipt. It stays the custodian's record.
- VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-dt-proofreader-10-2e31dc1b-verdict-v1.json sha 72ad3b6529028f2b45e74408369627984cbe6753977cb48d52d9d802c5f5947d, sent to the Architect.
