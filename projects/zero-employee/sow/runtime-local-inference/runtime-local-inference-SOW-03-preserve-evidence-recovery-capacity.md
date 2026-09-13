---
sow: runtime-local-inference
n: 3
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-13"
updated: "2026-09-13"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator
---

**Created:** 2026-09-13 · **Last-updated:** 2026-09-13 · **Status:** FINDING

# Preserve storage for admitted evidence job recovery

This advances SOW02 following the elders decision in [issue693 comment5649833320](https://github.com/rodriveracom/org-zeroemployeeorg/issues/693#issuecomment-5649833320). PR116 and org PR701 are now merged. This execution started from clean runtime main fb4772793b6a42149caba3a2271d65c934c67abc and org main 5eab435a5b7c8ab97cf31cb6524dcaf0615eca50.

[Runtime PR117](https://github.com/rodriveracom/zero-employee/pull/117) publishes exact head 2c08eb0592454c32b410d0bd0fed627c8f4c83df for independent review. Commits 564e746, a5928aa and 2c08eb0 preserve aggregate recovery space, bound release-addressable resource identities, and correct the recovery fixture's original-root reopen respectively. The writer reserves 260 KiB per open-job finalization, pending selection and nonzero resource balance, caps actual transaction growth, and refuses ordinary writes which consume these reserves. Closure requires zero remaining reservations/exposures and cannot be reopened. Historical receipts are retained.

The [self-contained flat review revision 2](../../briefs/ZEO-RUNTIME-LOCAL-INFERENCE-IMPLEMENTATION-2026-09-13-REV-2.md) is 727,329 bytes, SHA256 b1167db78e8ba8aa334ad2e33805c323a9118ac0c0d705245e81da6fad13a55e. Its manifest binds and verifies all 19 embedded bodies. It contains the prior complete commission/packet, elders decision, final code/tests/diff, both failed test sources and full logs, focused/full plans and signed receipts, and the model receiving observation. Earlier packets are historical and unchanged.

Focused request 63bbaffc6875f1d45a2abf6c299e358d2247123dcc89ffae68137982b90cd73d passed the evidence tests with race detection. Final full request 63899504a5795c0da6023d7793cdf80da9342085c9a3a59954aadac15c2ada1d passed at 2026-09-13T01:32:13.17095Z. Plan digest 0c814bce9a6ca9bd9b99707918fff2615031059a040db8241d25c947aedf7a8e, source bundle cef58e4553ace33311d90c15cc27d589f6f9463080372a79bf7fa3bd836b6012, full log a6dbade9c92fe2b8ec473a3c6e6c9c89f717fbc07a0aa2fcb04fe993fad85533. Trusted readback reverified receipt bindings. Full make verify, race tests, no-Python checks, release checks, CLI self-tests and Darwin cross-builds passed. Receipt-gated publication returned digest sha256:8c718c63a4cb3eb80935adfc588856609c890b87ebd9a6b12c0f54444d76b7e8. No protected merge or runtime installation is claimed.

Both prior full failures were new fixture defects: underestimated nested serialization size, then passing an already-appended lifecycle path to NewStore. The final fixture measures serialized overhead and reopens the original root. Synthetic receipt history is not a throughput benchmark; synthetic release evidence is not physical reclamation. Process-death probes remain immediately before/after atomicJSON, and the eight-process test still lacks a lock-contention rendezvous. These bounds are explicit in the packet.

Qwen3-8B-Q4_K_M.gguf was received into /Users/rodbot/.local/share/zeo/inference-candidate-20260913-v1 at 2026-09-13T01:29:13Z. Size 5,027,783,488 and SHA256 d98cdcbd03e17ce47681435b5150e34c1417f50b5c0019dd560e4882c5745785 match the pinned provider revision 7c41481f57cb95916b40956ab2f0b139b296d974. The license/model-card Git blob identities also match. Model mode is 0400 under 0700 staging custody. No model or engine execution, lineage qualification, tokenizer/template verification or activation is claimed.

Remaining work remains the commissioned real-actor outcome: authenticated CLI delegation and source access, durable requests/scheduling independent of connection lifetime, independently authorized physical recovery after actor revocation, shared-pool consumers on one authoritative history and serialization boundary, delivery and demonstrable consumption, native engine receiving/custody, evaluation and the actual observation period. All 80 LI / 16 LM remain unpassed at commission level. The conservative storage policy may refuse below queue-count limits, and does not repair an older aggregate already lacking headroom. Production admission remains closed. Swift app, ZeoConnect and separate migration/installer holds are not waived.
