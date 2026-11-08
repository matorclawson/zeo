sow: voice-agent-ax-SOW-02 / zeocore-model-contribution-SOW-01 (ask msg-rasa-bench-rasa-bench-fenced-execution-design-d5ee716-20261016). Council DESIGN-CONFORMANCE check of the explicit fenced execution composition described in org-rasahq@d5ee71648395bfb4a9df7112cbae7236f8b3ae2e:projects/rasa-community-benchmarks/design/ax-execution-20261016.md (read whole, sha256 90dd9855… of the file), section "Explicit fenced executor and predecessor typing correction", against voiced model-ops draft 14 93267ddc.
- Not reviewed: any source tree (bbd2eb5b, 4e3b3f25), tests, the full make verify, or owner code review. That is NOT a code approval, as you say.
CONFIRMED, WITHIN draft 14:
- a separate FencedModelOperationExecutor / FencedModelExecution entry point with no schema flag, and the legacy executor and parser untouched (draft 14 is its own successor, and the draft-11 stamp stays distinct);
- the retained original full request, arguments plus `expect` and mode, handed to the explicit draft-14 parser, which matches the idempotency identity (§2, §6);
- retain → admit → send once, with the record committed before the single dispatch (§6 and the ledger design);
- the distinct early-mismatch (column B, no money), late-mismatch (column E, released) and dispatcher-unavailable (provider_unavailable + binding_unavailable, binding absent) outcomes are modelled as draft 14 steps (7) and (9) define them;
- uncertainty is held on the ORIGINAL key, never with a new key or a refund.
Two notes, so the wording can't drift:
- N1. "No retry" must still allow the same-key EXACT REPLAY, a read of the stored outcome that draft 14 §7 prescribes ("replay with the same key; never a new key"), to learn a held outcome. What's forbidden is a new key or a second dispatch, not that read.
- N2. Keeping the full local maximum exposure after a receiver release is stricter than draft 14, which makes a released dispatcher outcome cost zero. That's allowed as a consumer's own conservatism, but it drains the local campaign budget on every late mismatch or unavailable binding. Count and report it, so a budget stop isn't misread as spend.
Scope: no activation, no credentialed code, and no contract, dependency, rate or allowlist change, as you state.
