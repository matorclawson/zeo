---
sow: zbs
n: 11
rev: 1
created: 2026-09-24
updated: 2026-09-24
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: DESIGN-MEMO
title: "Shared deep-learning explainer components across DuckTyper, profrod-site and the broadcast studio: recon, the primitives two textbooks need, options, recommendation"
requested_by: "operator 2026-09-24 (chat, ~19:15Z): 'we will be making use of these type of animations also on profrod-site and also on ducktyper … It might make sense to have standardized components that we can freely reuse somehow and that are all in-universe and on-brand … your task is based on a hard recon and hard bytes, understand which components and animations we require to explain those topics, then how we should handle this … While for ducktyper we render mp4 and also comic slides, for profrod-site and zeobroacasting we require live animations in javascript'"
authority: "ZBS-SOW-01 §7; R-32b (profrod-site and DuckTyper are other streams' / other orgs' repos: read-only recon, no writes); R-9 (DuckTyper)"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/nn-layers-2026-09-24
records_branch: records/zbs
last_host: Mac-mini
last_head_sow_repo: 196545cf
last_head_work_repo: 1a98599
issue_first: true
done_when: "the operator (and the elders for R-9/R-32b) answer §6 decisions 1-5 on #735"
ledger:
  - claim: three-repo recon of animation and visualization capability
    state: FINDING
    commit: this commit
    check: "read-only; key claims re-read first-hand: profrod-site scripts/check-vendor.sh:1-14 (DuckTyper is the vendor origin); ducktyper brands/profrod/src/motion/ChalkWriteOn.tsx:56 ('A PURE FUNCTION OF progress; the CALLER owns the clock'); ducktyper packages/episode-visuals/src/diagrams/MatrixDiagram.tsx:35,633 (Remotion-bound); zod 3.25.76 (studio) vs 4.3.6 (DuckTyper root). Other citations come from two delegated read-only recons and are marked as such."
---

**Status:** `HELD` on the §6 decisions · **Lifecycle:** DESIGN-MEMO. Nothing has been built for this yet.

# ZBS-SOW-11: shared explainer components

## 1. What exists today (hard bytes)

| | Broadcast studio (this repo) | profrod-site | DuckTyper |
|---|---|---|---|
| Output | live, in a browser overlay (Ecamm) | live website (Astro 5 static, Vercel) | MP4 via Remotion 4.0.462, and comic slides as PNG/PDF via Playwright screenshots |
| Animation stack | React 19.3 + SVG + anime.js 4.5, **step snapshots** (a card moves step by step) | React 19 + framer-motion 12 (49 imports), Tailwind, shadcn | Remotion frames on a **continuous clock** (ms → frames; build/reveal/hold/unbuild) |
| ML visuals | MATRIX LAB, EMBEDDING SPACE, ACTIVATION, pooling bars, and the `worksheet.ts` layer builders (PR #14) | **none** (Mermaid diagrams, recharts, Shiki; no KaTeX) | `MatrixDiagram` (heatmap, reveal modes, connections), `attention()` helper, `PointCloudDiagram`, `Equation` (KaTeX with `\term` bindings), `CodeBlock` |
| Clock independence | live clock plus the stalled-clock watchdog (PR #13/#14) | n/a | **partial.** Pure-progress primitives exist: chalk primitives, atmospherics, `ComicSlideCore`, and the point-cloud and code-block layout cores. `MatrixDiagram`, `Equation` and the notation family read `useCurrentFrame` directly. |
| Schema library | zod 3.25 (via astro) | — | zod 4.3 at the root (some packages still pin ^3) |
| Brand | profrod and rasa CSS on a 4K canvas; `src/brand/` **copied from the site** | `src/brand-local/` **vendored from DuckTyper**, guarded by `check-vendor.sh` (RULING-009) | brand packages as data (`profrod.brand.yaml`, `zero-employee.brand.yaml`), with a legacy `@sa/brand` |

Three facts decide the design:

1. **Sharing already exists, by vendoring.** DuckTyper is the origin of the Prof Rod brand primitives. The site vendors them with a hash-checked drift gate, and the studio copied them from the site. The chain works; it just doesn't include ML visuals yet.
2. **The portable pattern is already DuckTyper's own rule:** "a pure function of `progress`; the caller owns the clock; colour is a prop" (`ChalkWriteOn.tsx:54-58`). The Ecamm failure (ZBS-SOW-09) is exactly what this pattern prevents. A component that is a function of progress cannot be stuck invisible.
3. **Each product's clock differs, and that's fine:**
   - DuckTyper: Remotion frame → progress;
   - studio: Director step, plus a live clock → progress;
   - site: scroll, click or autoplay → progress;
   - comic slides: progress = 1.

   One component can serve all four if it takes `(spec, step, progress, theme)` and nothing else.

Delegated recon details, for the record (read-only):

- **profrod-site:**
  - a boundary gate (`Makefile:548-566`) forbids importing DuckTyper's engine packages and forbids `../..` paths;
  - islands may not be `client:only`, and content must survive failed hydration (`ISLAND_MAP.md`);
  - the chrome JS budget is 40 KB; article pages are already about 212 KB;
  - no Playwright or visual tests.
- **DuckTyper:**
  - its IR diagram union has only `matrix` and `point-cloud`;
  - sequence-flow, concept-map and probability-distribution are planned but not in the schema;
  - a PixiJS backend is named but does not exist;
  - `@sa/*` packages are source-first with no build step.

## 2. What the two books need: the primitive catalog

The operator pasted two tables of contents. From their contents they appear to be Bishop & Bishop, *Deep Learning: Foundations and Concepts* (chapters 2–20 plus Appendix A), and Jurafsky & Martin, *Speech and Language Processing* (3rd-edition draft, chapters 1–26). That identification is mine, from the chapter lists.

Grouped by visual grammar, not by chapter, the topics need about **16 primitives**:

| # | Primitive | What it must animate | Exists today |
|---|---|---|---|
| P1 | **Tensor grid** | matrices, vectors, tensors; row/column sweeps; worked cells; tones; weight bars; heatmap color ramps; broadcasting; batch dimension | studio MATRIX (step-based) · DuckTyper MatrixDiagram (heatmap, continuous) |
| P2 | **Function plot** | curves, points mapped onto them, shaded areas, basis functions, a fitted line with residuals, loss and learning curves, ROC, learning-rate schedules, double descent | studio ACTIVATION (activations only) |
| P3 | **Distribution** | PMF bars and densities (Bernoulli, binomial, Gaussian, von Mises, mixtures), histograms and KDE, prior → likelihood → posterior, entropy and KL as areas, samples falling into bins | none (DuckTyper: planned) |
| P4 | **2-D space** | classed scatter, clusters, decision boundaries and regions, Gaussian contour ellipses, PCA axes and projections, embeddings, nearest neighbors, manifolds | studio EMBEDDING SPACE · DuckTyper point cloud |
| P5 | **Surface and optimizer** | a loss contour map, gradient arrows, SGD, momentum and Adam paths, a local quadratic approximation, saddle points | none |
| P6 | **Network graph** | units in layers, weights on edges, activations flowing forward, gradients flowing back, residual connections, dropout masks, block diagrams (transformer, U-Net, autoencoder, VAE, GAN), autodiff graphs | studio `diagram` (generic, with packets) |
| P7 | **Probabilistic graph** | DAGs, factorization, d-separation shading, the Markov blanket, explaining away, the HMM/CRF trellis, graph neural network message passing, adjacency ↔ graph | none (generic diagram only) |
| P8 | **Sequence lane** | tokens and BPE merges, n-gram windows, RNN and LSTM unrolled through time, autoregressive decoding, beam search, masking, positional-encoding waves, CTC alignment | studio `tokens` (next-token distribution) plus the window card |
| P9 | **Attention** | QKᵀ scores → scale → softmax → weighted sum of V; multiple heads; causal masks; arcs between tokens; cross-attention | DuckTyper `attention()` (pattern → heatmap) · studio via P1 and pooling |
| P10 | **Image and convolution** | a pixel grid, a kernel sliding with stride and padding, feature maps, pooling, receptive fields, bounding boxes, IoU, NMS, segmentation masks, up-sampling, noising and denoising an image | none |
| P11 | **Probability area and tree** | Bayes' medical screening (icon array or area), sum and product rule trees, confusion matrix, precision and recall | none |
| P12 | **Iterative process** | k-means and EM iterations, MCMC walks with accept/reject, Gibbs sweeps, Langevin dynamics, diffusion steps, sequential estimation | partial (EMBEDDING SPACE glides) |
| P13 | **Linguistic structure** | constituency trees, dependency arcs, the CKY chart, POS/NER/SRL span tags, coreference chains, relation arcs, discourse relations | none |
| P14 | **Signal** | a waveform, spectrogram, mel filter bank, MFCC, codec tokens, a text-to-speech pipeline | studio `voice` (timeline spans only) |
| P15 | **Equation with term binding** | KaTeX with terms highlighted in sync with the visual that computes them | DuckTyper `Equation` (`\term`) · studio none · site none |
| P16 | **Worked-arithmetic builders** | exact values and step generation for every numeric primitive | studio `worksheet.ts` · DuckTyper `attention()`, `embeddings()` |

**Which primitives each chapter needs:**

- **Bishop**
  - ch2 (Probabilities): P3, P11, P15, P2
  - ch3 (Standard distributions): P3, P4, P12
  - ch4–5 (Single-layer networks): P2, P4, P1, P11
  - ch6 (Deep networks): P6, P4, P1
  - ch7 (Gradient descent): P5, P2
  - ch8 (Backpropagation): P6, P1, P15
  - ch9 (Regularization): P2, P6
  - ch10 (Convolutional networks): P10, P6
  - ch11 (Structured distributions): P7, P8
  - ch12 (Transformers): P9, P8, P6, P1
  - ch13 (Graph neural networks): P7, P1
  - ch14 (Sampling): P12, P3, P5
  - ch15–16 (Latent variables): P4, P12, P3
  - ch17–19 (GANs, flows, autoencoders): P6, P4, P3, P10
  - ch20 (Diffusion): P12, P10, P3
- **Jurafsky & Martin**
  - ch2–3 (Words, tokens, n-grams): P8, P3, P15
  - ch4 (Logistic regression): P2, P4, P11
  - ch5 (Embeddings): P4, P1, P16
  - ch6 (Neural networks): P6, P1, P4
  - ch7 and 9 (Transformers, masked language models): P9, P8, P6
  - ch10–11 (Interpretability, retrieval): P4, P9, P1
  - ch13–14 (Machine translation, RNNs): P8, P6, P9
  - ch15–17 (Speech): P14, P8
  - ch18–26 (Linguistic structure): P13, P8, P7

**Priorities by frequency:** the most-used are P1, P8, P4, P6, P2 and P3. Build those first, and the two books are largely covered.

## 3. Options

- **A. Stay separate.** Each repo builds its own. This is the least coordination, but every primitive gets built three times, with three brand interpretations and three chances to be wrong. The site would start from nothing.
- **B. Share primitives only.** One source for schemas, pure layout cores, worked-arithmetic builders and motion math. Each product writes its own components. This is what the DuckTyper recon recommended. It is cheap to start, but the rendering, where most bugs and on-brand polish live (as the Ecamm failure showed), is still triplicated.
- **C. One component, many clocks (recommended).** Shared, framework-light React/SVG components that are **pure functions of `(spec, step, progress, theme)`**, over B's shared schemas and builders. Each product supplies a thin clock adapter:
  - **Remotion** (`useCurrentFrame` → step and progress);
  - **live studio** (Director step + animation clock + the watchdog that snaps to progress 1);
  - **site** (scroll, click or autoplay; progress 1 without JavaScript, so it satisfies the site's hydration rule);
  - **static** (progress 1 for comic slides and thumbnails).

  Colors come as a theme object built from each brand's tokens, never baked in. DuckTyper's continuous IR maps onto this: each IR moment is a step, and its build/reveal/hold timing drives progress.
- **D. DuckTyper owns everything and the others consume its engine.** This is ruled out: the site's boundary gate forbids DuckTyper's engine packages, and the live studio can't run Remotion.

**Why C is the one worth investing in:**

- It is DuckTyper's own stated rule, extended to ML visuals.
- It removes, by construction, the class of bug that hid the matrices on air.
- It gives comic slides for free, at progress 1.
- It lets the site gain animations without taking on a render engine.

**The cost:**

- The studio's instruments must be ported from DOM tweens to progress-driven rendering. anime.js stays only as a clock and easing source, or is replaced by DuckTyper's `@sa/motion` easing.
- DuckTyper's `MatrixDiagram` and notation family need the core/shell split that its point cloud already has.

## 4. Where it lives and how it travels

The existing, working mechanism is **vendoring from one origin, with a hash-checked drift gate** (`check-vendor.sh`, RULING-009). It adds no npm dependency and needs no cross-org package credentials, and the site already accepts it.

The proposal:

- **One source package**, provisionally `explainers`. It holds:
  - the zod schemas, written to run under both zod 3 and 4, or pinned;
  - the pure builders (`worksheet.ts` and DuckTyper's helpers);
  - the pure components;
  - the theme contract.
- **Each product vendors a pinned copy** with a manifest and a drift gate, as the site does for brand primitives today.
- **Where the source lives is a governance decision (§6):**
  - inside DuckTyper (the current brand origin, but R-9);
  - in a new zero-employee repo;
  - or in the profrodai org next to the brand.

**Brand:** agree on semantic roles (ink, paper, accent, emphasis, good, bad, muted, grid, focus), mapped per brand: profrod, rasa, zero-employee. Name collisions stay local; today `--accent` means Sweater Red in the studio and Golden Brass on the site.

## 5. Proposed first slice (after the decisions)

Prove C with **P1 tensor grid** and **P2 function plot**. They already exist in the studio and in DuckTyper's matrix, and they matter most.

1. Extract them as pure `(spec, step, progress, theme)` components, with the `worksheet.ts` builders.
2. Run them through four clocks: the live studio card, a site `:::matrix` island (progress 1 without JavaScript), a DuckTyper Remotion shell, and a static PNG.
3. Add one shared test that renders every step at progress 0, 0.5 and 1 and at a stalled clock, and compares geometry.

Then continue in frequency order: P8, P4, P6, P3.

## 6. Decisions (operator; elders where noted)

1. **Architecture:** A, B or **C** (recommended).
2. **Home of the shared source:** DuckTyper, a new zero-employee repo, or the profrodai org. This needs the elders: R-9 covers DuckTyper, R-32b covers cross-org records and ownership, and possibly a new stream.
3. **Distribution:** vendoring with a drift gate (recommended; no new dependency), or a package dependency (the elders, per the dependency rule, plus credentials for cross-org access).
4. **Math rendering:** adopt KaTeX, as DuckTyper uses, in the studio and on the site. That is a new dependency for both, so it goes to the elders.
5. **Priority:** confirm the order P1/P2 → P8 → P4 → P6 → P3, or name the chapters you teach first.

**Not done:** no code was written for this. DuckTyper and profrod-site were only read. Their claims beyond the four re-read above come from the delegated recon reports and are cited to file:line in those reports.

**Channel audit:** the decisions are on #735: yes.
