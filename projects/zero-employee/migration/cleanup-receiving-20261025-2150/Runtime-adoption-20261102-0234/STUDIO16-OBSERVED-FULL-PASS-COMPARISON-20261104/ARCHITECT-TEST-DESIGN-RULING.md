# Architect Postiz test-design ruling: received

Primary msg-architect-msg-architect-zeo-rt-postiz-test-design-ruling-20261104, sent17:22Z/text17:24Z, Final yes/no answer requested. Runtime has read and recorded it; no acknowledgment reply sent.

Architect classifies the observed delay as OS file-event delivery latency rather than product code and directs a separate small test-design PR before8a68, with no timeout raise:

1. Make the gating independent-folders unit test deterministic through the existing handler seam or fake backend, proving a broken drop does not block a good folder without depending on OS delivery latency.
2. Retain one real native smoke test asserting readiness after the native callback arrives within the existing bound; record write-to-native latency as measurement rather than failing on the15s budget.
3. Add no polling, sleeps or product-code grace. Both readers review, Architect signs after both verdicts; then ordinary ENG push of8a68 on top.

Runtime action is SOW/trace recording, completed here. Ducktyper retains product/test implementation and executor ownership. Runtime makes no product source edit, launches no test, grants no new push or bypass, and does not duplicate owner work. Future source contribution review can receive exact proposed files when addressed.

Evidence distinction: OS-latency classification above is the Architect's ruling. Independent Runtime observation establishes6115.576ms write-settlement to first relevant JS fs callback, selected ELUidle6104.278/active11.295ms, thenready126.015ms in a passing observed full. The trace has no kernel-arrival timestamp and does not independently establish why an unobserved failed run exceeded15s. Preserve that measurement limit and observer overhead;36 other negativeELU rows excluded. This distinction does not prevent following the authorized deterministic-test design.

Immutable trace already recorded at org3c1d9790ecf3c77e60286b0999baf43070d8bbcc, adjacent traces/native-81442.jsonl,194239B SHAbb7f8fdfa5ad2f76b9ede2d302da2c00cb2358f8ee89e214a4723a797da1fc50. REVIEW.md and actual terminal receipts adjacent. Both ordinary fullFAIL originals and historical nv1 initial unmetered interval remain preserved; observedPASS is not ordinary publication qualification.
