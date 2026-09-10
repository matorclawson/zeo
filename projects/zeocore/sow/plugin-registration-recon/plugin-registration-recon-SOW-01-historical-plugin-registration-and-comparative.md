---
sow: plugin-registration-recon
n: 1
schema_rev: 17
project: zeocore
status: FINDING
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Pinned historical and peer comparison with reproducible Core counterexamples
  and concrete Runtime recommendations is filed
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator directive 2026-09-09
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

# Historical registration and comparative Runtime recon

The operator requested source-level examination of QuackCore at quackverse commit 3e34f8e3e711163303b6ee010e67f0f2bbd1430f and current Hermes Agent, OpenClaw and n8n. This recon is complete. It extends the issue668 architectural feedback and does not claim implementation or cross-project ratification.

Report: projects/zeocore/recon/plugin-registration-20260909-v1.md. It contains the pinned comparison, source citations, vocabulary, onboarding flow, ownership, delivery sequence and adversarial acceptance cases.

**Finding:** the supplied historical path uses separate plugin, integration and operation registries. Explicit, metadata-only discovery and stable IDs are useful precedents and still exist in current Core. Existing typed CapabilityRegistry and invocation contracts should be the managed host foundation. Registration reports contributions; Runtime decides admission and authority. ZEOconnect supplies account connections under the agreed authority handoff.

**Behavioral evidence:** tools/stream-instruments/zeocore-plugin-registration-probe-v1.py ran against Core57df48b8 and reproduced six expected observations. Four are legacy failures: partial registration persists, shadow cleanup loses the predecessor command, strict rollback reports empty while retaining the failed plugin, and duplicate entry-point names silently select the last source. Metadata discovery correctly avoids loading, and module registration does not automatically expose an operation. The tested legacy registry/discovery files have identical git blobs at released baseline75c02703. Historical behavior was source-inspected, not run end to end.

**Verification:** the selected existing Core suite passed 76 tests. Source inventory and receipts live in projects/zeocore/evidence/plugin-registration-recon-20260909/. Peer source is pinned and inspected; foreign runtimes were not executed. The report states the exact evidence limits.

**Recommended decisions:** adopt manifest-first inventory, host-owned transactional activation and cleanup, separate connection types/instances, and exact capability/package/environment bindings. Present one install-connect-grant-verify-run flow. Preserve issue668's authority verification, one-budget, artifact and effect reconciliation requirements. Use Creator's real planner then Newsroom's durable service to prove both execution shapes. These recommendations are Zeocore's position for joint contract agreement.

**Owned follow-through:** Zeocore owns the four legacy registry findings and the provider/host conformance work. Repair those defects before relying on the legacy loader for managed activation, or explicitly keep that loader outside the managed path with a tested compatibility boundary. Runtime owns admission, durable operation lifecycle and fencing. Connection and application owners retain their scoped delivery obligations. No registry deletion, dependency install, generic-host implementation, production migration or live external effect was undertaken here.

This FINDING closes the research request. Implementation remains governed by the runtime-app-interoperability SOW chain and the shared contract decision in issue668.
