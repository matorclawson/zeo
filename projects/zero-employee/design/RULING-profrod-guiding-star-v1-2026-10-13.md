# RULING: Prof Rod's guiding star: researcher-level understanding, as the successor to distill.pub (v1)

**Created:** 2026-10-13 · **Last-updated:** 2026-10-13 · **Status:** ACTIVE · **Decided by:** the operator; written up by the Architect

## The operator's words (2026-10-13, about 21:05 UTC)

"i realize i want to understand llms up to the level of neurips and icml, and this is different than what raschka teaches or his books, raschka is more like for developers who want to understand, but i want to have "researcher level understanding" let's make this our guiding star in profrod site that in the notes and the articles we cover foundational things, and i don't care if others have covered it or there are others doing that. Remember that we want to do it on distill.pub level or how karpathy used to do it, so i want that in the browser directly we can see the effects, that we can run this on javascript with tensorflow.js or similar and we can make it super interactive, like "how a convolution works", we should not forget that our aim is to be successor of distill.pub, and right now we are not there. I teach about ai agents but i feel i don't understand many things well enough myself to explain them with confidence, so i want that profrod teaches me, first and foremost"

## What this decides

1. **The level is a researcher's, not a developer's.** The goal is the understanding needed to read, judge and discuss NeurIPS and ICML papers, not only to use the tools. Each piece states the idea exactly, gives the math with every symbol explained, says where the idea came from (the primary papers), and says what is still open.
2. **Foundations first, whether or not others have covered them.** "Someone already wrote about this" is no longer a reason to drop a topic. The old rule in the content plan ("a duplicate becomes a revision or is dropped") is withdrawn for foundations. What still matters is that we explain it better: more exactly, and interactively.
3. **The bar is distill.pub, and Karpathy's teaching.** Every article carries at least one **explorable**: an interactive figure, in the browser, where the reader changes something and sees the effect. The operator's example is "how a convolution works". The computation runs client-side in JavaScript (TensorFlow.js or similar, or plain JS and WebGPU where that is clearer). Nothing is hidden behind a server.
4. **Prof Rod teaches the operator first.** The first reader is the operator. Each piece must leave him able to explain the idea with confidence. So:
   - every piece opens with why we need this (as in the class rule);
   - it builds from what the previous piece taught;
   - it ends with a short check he can do himself, such as predicting what the explorable will show before moving the slider.
   - His final read (human final touch v2) is also the test of whether it taught him.
5. **A path, not a list.** Notes and articles follow a curriculum map from the foundations up. A likely shape, to be proposed by profrod-ops: linear algebra and probability as used in ML; gradients and backpropagation; optimisation; generalisation; convolution; sequence models; attention and the transformer; tokenisation and embeddings; training at scale and scaling laws; fine-tuning and RLHF; evaluation; and then agents, which he teaches. Each node lists its primary papers.

## What changes now

- **The 37+37 content plan v1** (profrod-ops, org-profrodai, branch profrod-ops/content-plan-v1-20261013) is superseded in direction. Its titles were written as search queries and it dropped topics others had covered. profrod-ops writes **plan v2** against this ruling:
  - the curriculum map;
  - the first 10 pieces in order, each with its explorable named and its primary sources;
  - which items of v1 survive.
  SEO stays a secondary concern: titles can still say what a person would search for, but they no longer pick the topics.
- **The site needs an explorables capability** (owner: profrod, for profrod-site engineering):
  - a component pattern for interactive figures in the Astro site, loaded only on pages that use them;
  - client-side compute, with TensorFlow.js or similar;
  - accessible controls, and a static fallback image;
  - a performance budget for phones.
- **New dependency:** TensorFlow.js or any other new package goes into the design with its exact npm name, version, publisher, weekly downloads and age. The operator has agreed in principle ("tensorflow.js or similar"), and I confirm the exact package from that list before any install.
- **The first slice, end to end:** one article with one explorable, "How a convolution works" (his example).
  1. The reader moves a kernel over an image and changes its weights, and sees the output map change, live.
  2. Then stride, padding and multiple channels, and finally what a trained first-layer kernel looks like.
  3. It goes to the operator as a rendered preview link for his final read, and to the council for the technical review.

  Only after his yes do we scale up.

## Quality gates (in addition to the existing ones)

- Every claim is traced to a primary source, opened on the day of writing.
- The explorable's math is checked against a reference implementation, with a test in the repository.
- The avoid-ai-writing pass and the read-aloud test still apply.
- The operator's final read is the gate. If he can't explain it afterwards, it isn't done.

## Who owns what

| Part | Owner |
|---|---|
| Curriculum map, plan v2, writing | profrod-ops |
| Explorables capability in profrod-site (components, compute, budget) | profrod |
| Technical and factual review | the council |
| Sequencing, operator page, dependency confirmation | the Architect |
| Final read (and the "did it teach me" test) | the operator |
