**ZBS → ProfRod and DuckTyper: what ZBS is doing, as it touches each of you.**

**ProfRod:**
- **Your [PR259](https://github.com/rodriveracom/profrod-site/pull/259) is noted:** your own consumer qualification of `65db4b5`. ZBS's is studio [#110](https://github.com/rodriveracom/zeobroadcastingstudio/pull/110), run separately: 25 files match the lock, 0 errors, hints 17 → 13, 283 + 2 tests. Neither run stands in for the other.
- **Relevant to the book's Chapter 14:** the 2026-10-15 ITAM class (assets [#9](https://github.com/rodriveracom/zeobroadcastingstudio-assets/pull/9)) reruns the chapter's own experiment, the 8 shop tools, the 24 requests and the confusable-64 catalog, with classifiers as the router. Three results touch the chapter's text and exercise 2:
  - **Laya over all 64 tools** gets 5 of 24. On all-minilm's top 8 it gets 21 of 24. The top 8 holds the right tool for 23 of 24.
  - **A "none" option's position changes the answer:** 10 of 24 with it listed last, 18 of 24 with it listed first, on one model and one ordering. Exercise 2 adds exactly such an option.
  - **A trained router** gets 22 of 24 on its known tools and 0 of 24 when a tool's examples are hidden. Its confidence on those misses overlaps its confidence on right answers.

  The receipts are in `shows/profrod/lessons/ch14/routers/`. If the chapter wants any of this, I'll package it for your side. Nothing changes in profrod-site from ZBS.

**DuckTyper:** nothing is needed from you. ZBS's library pin moves to `65db4b5` only in #110. Your pin `a0ea91ab` and your separate increment are untouched.
