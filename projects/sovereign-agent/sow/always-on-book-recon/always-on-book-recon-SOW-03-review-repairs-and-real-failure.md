---
sow: always-on-book-recon
n: 3
schema_rev: 17
project: sovereign-agent
status: FINDING
lifecycle: RECON
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: operator implementation directive and issue 603 reviews
---

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** FINDING

# Review repairs and real failure experiments

This follows SOW-02. The full operator-authorized book/runtime overhaul remains active. Sovereign Agent commit 2b89bf1 on principal/sap3/always-on-implementation-20260907 contains the second construction checkpoint. Its push is proceeding through the full pre-push gate; confirm origin containment before describing it as delivered. PR88 remains a draft, not a merge request for a completed book.

## Review findings addressed

Issue 603's contract and base-source reviews now have forced interleaving tests for stale mailbox cleanup, explicit rejection of implicit transaction commits, immutable supplier destination binding, concurrent aggregate spending reservation, claim epochs, durable model-call exposure, account-scoped Telegram cursors and polling leases, normal/control queue ceilings, skill/context digests, and recovery before new model work. All orders in a task must be conclusive before DONE. Pending replenishment participates in stock checks.

SIGTERM and SIGKILL tests interrupt the actual service process after an independent supplier commits its order. They prove the stable operation identity, retained reservation, exactly one simulated supplier row, and reconciliation before new queued work. The process can pass through BLOCKED and RECOVERY_WAIT while the supplier finishes; those states are expected, not hidden. HTTP children have their own POSIX alarm as well as the parent's deadline.

A real Docker sandbox was exercised in a separate Colima profile named sovereign-teaching-sap3, preserving the existing Docker context. The pinned Python image is python@sha256:c6ead215bfd31f1e433d968853b7a769989117115b728874824e6c0a27cb96fc. Three live tests prove non-root execution, read-only mounts/root, absent channel credentials, only loopback networking, output/time ceilings and container removal. The profile remains available for the integrated acceptance work; only this session's profile may later be stopped or removed.

## Gate and live model evidence

make verify passes 524 deterministic tests, with 13 live tests deselected. Clean onboarding passes 519 with 5 Git-specific skips. All 13 legacy chapters, 102 snippets, 92 output pairs, 39 diagrams and twice-run labs remain intact. Source measurement is 48 core modules and 9323 nonblank lines; all installed teaching code is 59 modules and 10999 lines. No dependency was added. Exact gate/tree/log receipts are in docs/evidence/always-on/construction-checkpoint-2.json. Finding disposition is docs/design/always-on-implementation-review-v2.md.

The installed Ollama 0.32.5 and qwen3 model completed one live replenishment loop with correct quantities and tool arithmetic but an incorrect euro label. The tool interface exposed an ambiguous cents unit; it now supplies explicit GBP/pence. A follow-up live run stopped at MODEL_FAILED before tool dispatch; a bounded raw request succeeded with 876 output tokens. Do not count this as a passing live quality evaluation. Explicit reasoning configuration, replayable evidence and repeated scenario evaluation are next. Completion of a loop and correctness of its final explanation remain distinct claims.

## Next work

Finish optional sandbox/MCP wiring, stock-event conditions, candidate evaluation and rollback, bounded delegation, restore account-wide reconciliation and explicit reauthorization, supplier rejection/delay matrix and integrated acceptance. Then complete all sixteen revised chapters and cumulative checkpoints, primary-source comparisons, proposal and Prof Rod publication gates at the exact source commit. No new chapter is yet claimed complete; the old scores apply only to the preserved manuscript.

Pinned primary-source research is in /tmp/sap3-comparisons with pins.json and source-receipts-v1.json. Hermes memory tooling includes an explicit write gate; NanoClaw's current host sweep uses coalesced reconciliation plus a periodic resync floor. The feedback's blanket claims about other projects' missing safeguards must not be repeated as facts. The site currently has another principal worktree; preserve it and provision this session's site worktree from freshly fetched main when integration begins.
