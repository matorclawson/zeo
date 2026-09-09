---
sow: runtime-app-capability-connection
n: 1
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: Operator request 2026-09-09 hard recon of local application capability
  connection
branch: principal/zeo-runtime/recovery-20260907
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
work_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
---

# Runtime to application capability connection brief

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

Operator requested hard-byte reconnaissance of the local Python applications and a concrete strategy connecting them to the Go runtime. This SOW closes the reconnaissance scope, not implementation of the proposed connection. The earlier operator-runtime-restoration chain remains HELD at SOW16 with its original external prerequisites and permissions unchanged.

Filed brief: projects/zero-employee/briefs/PRINCIPAL-ZEO-RUNTIME-APP-CAPABILITY-CONNECTION-2026-09-09-v1.md. Evidence home: projects/zero-employee/recon/runtime-app-capability-connection-20260909-v1/. The inventory covers 13 distinct local repositories, with a separate cached service revision for ZEOconnect. Seventeen exhibits bind 52 file entries to full commit IDs, Git blobs, numbered lines and SHA-256 hashes. All excerpt hashes were checked again against the original object databases. Cached origin refs are explicitly not observations of current remote deployment.

Main finding: reuse Zeocore CapabilityManifest, BoundCapability, invocation and operation-registry adapters. The generic Go application bridge is absent from the audited source paths despite existing leases, actor supervision and meeting-scoped invocation accounting. Creator supplies 29 actual capabilities; Newsroom invokes Creator and has durable application job code. Tutorial and Video import Zeocore directly, not Creator. Legacy dependency and distribution identity conflicts prevent assuming one shared Python environment. The user premise that all apps import Creator was corrected with packaging and import bytes.

Proposed connection: one reusable Python capability host with pinned environments and structured local CLI; Runtime owns admission and durable operation observation and exposes a scoped MCP facade to agents; independently deployed services retain authenticated HTTP. One business schema and one authorization path must govern all transport projections. The brief specifies discovery, schema inspection, plan, run, status, event replay, result, cancel and reconcile behavior, result truth, exact request/digest binding, authority handoff, effect reconciliation, budgets, cancellation and artifact handles. No new package was installed and none of the proposed commands are claimed to exist.

Behavioral evidence: 47 selected existing tests passed, comprising Creator 6, Core adapters 39 and Newsroom service 2. Four bounded probes passed at their final version: a real Creator planning capability returned one assignment and rejected invalid input; Tutorial's canonical adaptation refused its Any response and its notebook wrapper returned the original notebook after an injected execution failure; Video returned ok:true for a nested synthetic error despite exit1 and exit0 for a review wait; Newsroom's versioned endpoint refused an invalid synthetic Runtime signature while the generic authenticated ops endpoint queued it. The last probe executed no worker or provider, and does not claim later collector verification was bypassed. Both Newsroom examples failed their own request schemas and omitted required service declarations. The first Video probe's invalid synthetic error-code prefix is preserved and corrected in v2 rather than labeled a product defect.

Canonical probes: tools/stream-instruments/runtime-app-capability-behavior-v1.py and -v2.py. Exact commands, source overrides, results and limitations are filed in final-behavior-probes-v1.json and REPRODUCTION-v1.md. Some tests used pinned source overrides with existing dependency environments; none constitutes a clean wheel installation gate. The Newsroom replacement-worker proof uses an in-memory SQLite database, not a real database/process restart. No live provider, application source, permissions, credentials or deployment changed during this recon.

The concrete delivery order is shared contract and compatibility vectors, real Go-to-Creator local invocation, actual authorized Newsroom service integration, managed agent discovery and consumption, domain onboarding respecting Tutorial's existing adoption gate, then one independently confirmed provider effect with lost-response reconciliation. App ownership, cross-transport parity and edge-case acceptance are specified in the brief. The Operator can use this packet to charter the connection without a second speculative reconnaissance round. It is not a cross-project ruling or independent implementation acceptance.

All decisions/ruling-requests this session are filed in the SOW chain: yes.
