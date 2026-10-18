# RULING: Prof Rod's guiding star v3: every concept is visualised, interactive and computed on the site

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** SUPERSEDED-BY RULING-profrod-guiding-star-v4-notation-first-classroom-2026-10-14.md · **Supersedes:** RULING-profrod-guiding-star-v2-idea-lineages-2026-10-14 (keeps all of v1 and v2, and makes the explorable rule universal) · **Decided by:** the operator; written up by the Architect

## The operator's words (2026-10-14, about 01:45 UTC)

"what is important is that all our concepts and content can be visualized and are interactive and derived on the site, even if they are toy examples."

## What v3 adds

1. **Every concept, not every article.** v1 asked for at least one explorable per article. v3 asks for one for every concept the plan teaches: each node in the curriculum map, and each turning point in a lineage that introduces a new mechanism.
2. **Derived on the site.** The figure is computed live in the reader's browser from the idea itself: the math, a small model, a simulation. A recorded animation, a screenshot of someone else's figure, or a pre-rendered image is not enough. The static fallback image stays only for accessibility and no-JS readers, and it is generated from the same code.
3. **Toy examples are welcome.** A small vocabulary, a 2-layer network, a 4-token attention matrix, a handful of experts: whatever makes the mechanism visible and still runs on a phone. Each toy says plainly what it simplifies and what changes at real scale.
4. **History gets visualised too.** Each lineage gets an interactive view: the timeline of its turning points, where the reader can open each step and see the mechanism change. For example, Graves's location-based window next to Bahdanau's content-based attention, on the same toy sequence.

## What changes now

- **profrod-ops:** plan v3 draft 2 names, for every concept and turning point, the explorable and its toy (what the reader changes, what they see, what it simplifies). A concept with no explorable named is not finished.
- **profrod (the site):** the explorables capability becomes the core of the site, not an add-on:
  - one component pattern;
  - client-side compute;
  - a shared toy-model library: tensors, a tiny autograd, attention, sampling, all small and tested against a reference implementation;
  - a phone performance budget.
  Any new package (TensorFlow.js or similar) still comes to me with name, version, publisher, downloads and age before install.
- **The council:** reviews every explorable's math against its reference test, and checks that each toy's simplification is stated honestly.
- **The quality gate adds one line:** no concept ships without its live, derived explorable.
