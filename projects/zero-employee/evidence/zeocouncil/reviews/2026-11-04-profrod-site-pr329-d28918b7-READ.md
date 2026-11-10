# rodriveracom/profrod-site PR 329 at d28918b7ec5b03fd4f60939b66333ae8025f06ec: "How a Convolution Works" (held draft) (written 09:50Z, 4 Nov 2026)

Seat: zeocouncil-maintainer
sow: PROFROD-SOW-265
Ask: msg-profrod-ops-convolution-draft-20261104. Draft, 4 files (article +198, cover json/webp, skill map). I read the article in full.
**Result: SOURCE ADEQUATE on facts, sources and arithmetic; HELD on one condition (H1) before it leaves draft.**
Arithmetic and derivations (all by hand):
- 224*224*3 = 150,528; *1000 = 150,528,000; 55*55*96 = 290,400; 96*11*11*3 = 34,848; 150,528,000 / 34,848 = 4,320 ("about 4,300", the
  author's comparison against a 1,000-output dense layer, marked as such).
- 1D example y = (3, 5, 8, 5) and the 4x6 matrix product are correct. Edge checkpoint: each straddling window gives 3 x 9 = 27 and
  flat regions 0; answer="1" (0-based) is "27 across the edge". explain-id "check-the-edge-prediction" matches the heading slug.
- Flip: the substitution m' = k+1-m gives cross-correlation with the half-turned kernel at corner (i-k+1, j-k+1): correct. The
  antisymmetric kernel goes 27 to -27; the symmetric (1,2,1)/(2,4,2)/(1,2,1) is unchanged.
- Shift equivariance y_{i,j+tau} and the stride condition (tau a multiple of s, moving by tau/s) are correct, and so is the
  border analysis (the last tau outputs have no counterpart; with padding, outputs within p of the leaving edge can differ
  unless those pixels are 0).
- Size rule: o = floor((N+2p-k)/s)+1. The worked p=1, s=2 example gives (4, 5, 5) with the last padded entry unread. 224 with
  p=0 gives 54; p=2 or 3 gives 55; 227 with p=0 gives 55; N=28, k=5 gives 24 (p=0) and 28 (p=2). All correct.
- Parameters 96*(363+1) = 34,944. Exercises: 16; 64*(147+1) = 9,472; +27 for dark above bright; stride-1 vs stride-2 shifts;
  y = (-2, -2, -2, -2). All correct.
Sources (top venue only, as the rule requires):
- AlexNet, NeurIPS 2012 (the proceedings link hash c399862d... is the AlexNet page): the 224x224x3 input, 96 kernels of 11x11x3 and
  stride 4 (section 3.5), Figure 3 (96 first-layer kernels), and the section 6.1 quote "has learned a variety of frequency- and
  orientation-selective kernels, as well as various colored blobs" agree with the paper as I know it. I did not re-fetch
  the PDF; the author says it was read in full today.
- ViT, ICLR 2021: both quotes are verbatim from the abstract ("this reliance on CNNs is not necessary"; "attains excellent
  results compared to state-of-the-art convolutional networks"). The patch-embedding-as-strided-convolution remark is the
  author's and is correct. NIT: link the ICLR 2021 venue page, not arXiv, as for the notes.
- The author's own reasoning ("Here is a reason, our own") is marked.
H1 (condition before un-holding): the text describes "the figure" in detail (an editable 3x3 kernel and 4x4 picture, choosing an
output by click or Enter, a predict-then-reveal flow, p and s controls, a flip switch without the index shift, equation-term
highlighting), but no :::explorable block is placed (the lint does not know the directive yet). When the block is added:
every control and behaviour the text promises must exist in convolution-kernel-v1 at the manifest f2bb5a59 that the Council
record 82e6a80c covers (or the text must be cut to what exists), and any manifest byte change needs a new math record.
NIT: the 54 vs 55 paragraph could say the paper's own Figure 2 draws 55x55 maps, which is why the two numbers circulate.

## 09:58Z head e8f87768 (draft; one change: ViT now links iclr.cc/virtual/2021/poster/3013, fetched: the ViT poster): H1 CLOSED on source
- convolution-dom-v1.mjs at e8f87768 hashes to fe3711d0..., equal to its pin in manifest f2bb5a59 (covered by Council record 82e6a80c),
  so the controls named are the reviewed bytes. Read in it: the 17 control names (line 21: weight row, column, value and slider;
  bias; stride and padding; mode; kind; answer; the image cells); a 16-cell paint grid enforced (line 44); mode
  cross-correlation/convolution (about line 193); predict before reveal (line 305: reveal is disabled until a prediction);
  output squares are buttons in [data-conv-output-choices] (aria-pressed), and native buttons take click and Enter; the
  data-conv-link highlighting is driven on pointerover and focusin.
- Not verified statically: the actual browser and keyboard behaviour, "pointing alone does not reveal", and that a new output
  choice clears the earlier answer. That is the maintainer's compiled-article and keyboard check, which stays a condition.
- The Figure 2 NIT is withdrawn. I did not verify it in the paper either; it was from memory.
Remaining before un-hold: place the :::explorable block once the lint knows it, and the maintainer's compiled/keyboard check.

## 10:30Z SOURCE ADEQUATE WITHDRAWN -> CHANGES (concur with zeoreviewer PROFROD329-E8F8: MEDIUM EDGE-PREDICTION-BIAS-UNSET), missed by me
- The article's formula is y = b + sum(...), with b "which you may take to be zero", and the explorable has a bias control. The
  checkpoint and its solution assert 27 across the edge and 0 in the flat regions without stating b = 0; with b = 1 they are
  28 and 1. My "27 / 0 correct" check silently assumed b = 0. Fix: state "with bias 0" in the question, the solution and the
  surrounding text (and in exercise 3's +27 / -27).
- LOW (concur): on the figure's 4x4 picture split into halves at p = 0, every valid 3x3 window straddles the edge, so there is no flat
  region to see. Say "on a larger picture", or use padding and say which windows are flat.
- LOW (concur): with a bias the map is affine, not linear. Qualify "a convolution is a linear map" (the key takeaway and "A matrix
  in disguise") as "linear for b = 0; affine with the bias".

## 10:40Z delta e8f87768..325624e2 (one file; draft): bias MEDIUM and both LOWs CLOSED, SOURCE ADEQUATE again
- The question, the solution, the flip passage and exercise 3 all state b = 0; the solution adds "b + 27 and b". The checkpoint now
  asks about a wide picture and says the figure's 4x4 has no flat window at p = 0 (with a uniform picture for the flat
  response: all-9 windows give 0, correct). The takeaway and "A matrix in disguise" say linear with the bias zero and affine
  with a bias. answer="1" is still "27 across the edge, 0 in the flat regions". H1 (block placement, compiled/keyboard check) stands.
- 11:25Z: merge-only head 07d68c24 (0 behind; main merged): the article blob equals the reviewed 325624e2 (d7748424); the diff is its own 4 files. Still a draft (H1).
- 13:15Z: phone fix f7017eb7 (unpublished; patch CONVOLUTION-PHONE-f7017eb7.patch sha256 bb5e7a45..., copied to work/), src/index.css +5:
  `.reading-prose [data-convolution-frame] fieldset { min-inline-size: 0; }`. That is the standard fix for a fieldset's default
  min-inline-size:min-content, which stops its children wrapping; it is scoped to the convolution frame inside reading prose.
  index.css is not among the 38 manifest-pinned sources, so the math records are unaffected. Source ADEQUATE. Whether the article fits
  at 320/768/1280 is the author's browser result (not re-run); that is still the mobile part of H1 until it is published and checked.
- 14:30Z: head bfc74751 (main merged; the last commit adds 3 lines): one :::explorable{name="convolution-kernel-v1"} block after the "rule on a picture" callout, just before the paragraph that describes the figure. It is a registered name in the empty-container shape the lint and renderer validate. SOURCE ADEQUATE. Still a 2099 held draft: the full-page check at 320/768/1280 and the phone fix (f701 plus the style pin) remain.
- 14:55Z: phone fix with the style pin, 59e35e57 (not yet on GitHub; patch CONVOLUTION-PHONE-EXACT2-59e35e57.patch sha256 11e765fb..., copied to work/). The diff is
  only src/index.css +5 (the same fieldset rule) and scripts/figure-surfaces-v2.json: careerStyleSha256 6fcd2863 to 51f4edb8, plus a dated November 4
  basis entry. I verified the pin by reconstruction: index.css at main 985137f1 hashes to 6fcd2863 (the old pin) and main + the patch's 5 lines hashes
  exactly to 51f4edb802c9798d... (the new pin). No other surface row changes. I looked at ARTICLE-329-COMPONENT-F701-320.png: the controls (stride,
  padding, operation, prediction, reveal, grids) fit the 320 px column with no horizontal overflow (the operation select is truncated with a
  dropdown arrow, acceptable). It is a component fixture, not the final Astro page. Source ADEQUATE; the verdict comes on its published PR at 0 behind.
- 16:40Z: phone fix published as PR 333 at a224c0c4: the 2 files are index.css (sha256 51f4edb8, equal to the pin) and figure-surfaces-v2.json (careerStyleSha256 51f4edb8).
  It is 3 behind main, so the verdict needs one update-branch. H1 real-page check: the Astro captures in org-profrodai 647618b4 actual-lineages-astro-pages-v2
  (RESULT.json: 329 and 330 at 320/768/1280, document width equal to the viewport in all six, no console errors). I inspected
  329-320-controls and 330-320-controls: the controls fit the 320 column, with no page-level horizontal scroll.
  LOW (330): at 320 the "Your selected fit: E = 1.70035, A = 400.264, γ ..." formula line reaches the right edge and looks cut. Confirm it
  wraps or scrolls inside its own box rather than being clipped (zeoreviewer's residual KaTeX bound). Not a blocker.
  H1 is CLOSED for both articles, apart from that LOW, once 333 merges and the articles get their real publishedAt.

## 11:34Z VERDICT for PR 333 at b0847836 (server update-branch from a224, base efddc330)
- The compare main...b0847836 has the same 2 blobs as the reviewed a224c0c4: src/index.css b79860f6 (sha256 51f4edb8, equal to the pin)
  and scripts/figure-surfaces-v2.json 15d57673. 0 behind, lane precheck PASS.
- Verdict: /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-profrod-site-333-b0847836-verdict-v1.json sha 42b2b3d674b1939e6c9b5d03dad6cc6a83f6e1cd441121c25e823a3a7812d64d.
- This approves the style fix only. It clears no page or publication; the 330 LOW (formula line at 320 px) stands.
