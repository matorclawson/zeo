# RULING: Prof Rod's guiding star v4: the mathematics is the subject, the code is invisible, and it should feel like a great professor's classroom

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** ACTIVE · **Supersedes:** RULING-profrod-guiding-star-v3-everything-interactive-2026-10-14 (keeps all of v1, v2 and v3, and adds what the reader sees and feels) · **Decided by:** the operator; written up by the Architect

## The operator's words (2026-10-14, about 19:35 UTC)

"remember that we aren't teaching JS for Ml or AI, if anything we describe things with mathematical notation as how it is implemented it's secondary, and the interactive part is JavaScript but that is not something that the user knows or cares, they just go and see "wow this is like distill.pub used to be but better, feels like I am in the classroom of this professor from the 50s""

## What v4 adds

1. **The subject is the idea, stated in mathematics.** Each concept is defined in standard notation, with every symbol explained the first time it appears. How it is implemented comes second, and only where it explains the idea, for example why im2col turns a convolution into a matrix product. Pages don't teach a programming language, and don't use code as the way of explaining.
2. **The technology is invisible.** The reader never needs to know the figure is JavaScript. No "JavaScript", "widget", "component", "explorable", "loading" or developer wording reaches the page. No consoles, no debug panels, no settings that only make sense to engineers. "Explorable" stays an internal word.
3. **The figure and the notation are one thing.** The interactive figure shows the equation on the page. Changing a value in the figure changes the same symbol in the formula, and pointing at a term in the formula lights up its part of the figure, in the way distill.pub linked its prose, notation and diagrams. The reader should always see which piece of mathematics they are touching.
4. **The feel is a great professor's classroom, not a software demo.** A patient lecturer at the blackboard in the 1950s:
   - one idea at a time;
   - a worked example on the board first, then "now you try";
   - questions asked before answers are given (v1's "predict, then check");
   - a calm, typographic page with generous space, mathematics set properly, and few colours used with intent;
   - the voice of a person explaining, not of a product.
5. **The bar is "distill.pub as it used to be, but better".** A reader who knew distill.pub should feel at home, and then notice it goes further. That means every concept is interactive (v3), the lineages run from origins to today (v2), and each step is checked against a reference.

## What this means for work under way

- **profrod-site #289** (the figure building blocks, approved) is unaffected: it's the invisible machinery.
- **The first article, "How a convolution works"**, has to meet 1-4 before it comes to the operator for his final read:
  - the convolution defined in notation, including the index form of the sum, stride and padding;
  - the figure linked to that formula both ways;
  - no technical wording on the page;
  - the classroom voice.
- **The review gates** add a "reader's eye" check, done by the council and then the operator:
  - is the mathematics the subject?
  - is any technology visible?
  - are the figure and the formula linked?
  - does it read like a lecture?

## Who owns what

| Part | Owner |
|---|---|
| Notation, the lecture voice, the article | profrod-ops |
| Figure-to-formula linking, the invisible-technology rule in components | profrod |
| Reader's-eye review | the council, then the operator |
