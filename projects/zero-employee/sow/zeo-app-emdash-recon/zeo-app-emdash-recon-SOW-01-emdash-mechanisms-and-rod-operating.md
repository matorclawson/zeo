---
sow: zeo-app-emdash-recon
n: 1
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/emdash
requested_by: operator directive 2026-09-07
branch: principal/zeo-app/emdash-recon-20260907
issue_first: true
last_head_sow_repo: 57d2ab15fdccf74e98e8772a6da7415ce52af8fe
last_head_work_repo: a5a8379518017f5ddf5a79a7c74ca6b4f1203baa
last_host: Mac-mini.local
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-app-emdash-recon-20260907
work_worktree: /Users/rodbot/code/rodriveracom/emdash
---

# Principal zeo-app Emdash recon

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** FINDING

The source-grounded Principal brief is [PRINCIPAL-ZEO-APP-EMDASH-RECON-AND-ROD-OPERATING-SURFACE-2026-09-07.md](../../briefs/PRINCIPAL-ZEO-APP-EMDASH-RECON-AND-ROD-OPERATING-SURFACE-2026-09-07.md). It is the authoritative body for this app-side recon. The Operator requested understanding and adaptation, not implementation or a deployment.

Emdash's strongest mechanisms are verified launch-context resolution, reconciled workspace inventory, a shared preview/execution Git plan, a real PTY input/output path, and restart reconciliation against surviving tmux sessions. Its cleanup UI and provenance guards are useful; its force-removal backend and archive-as-process-stop policy are unsuitable as ZEO defaults. The current checkout also has a local project-scoped Git credential helper despite the public documentation saying account selection does not affect Git.

ZEO already contains endpoint/worktree fields, session ownership checks, safe GC and corpus authoring machinery. The inspected app root still opens local meeting capture with no traced console/runtime connection. A read-only host census counted 16 tmux sessions and 64 panes, 12 org worktrees including this filing worktree, and 2 runtime worktrees. The initial org checkout's git doctor returned no session projections or owned refs; this is a scoped coverage finding, not deletion authority.

## Decided-state reconciliation

This is a separate app finding requested by the same Operator, not a revision of the runtime Principal's chain. `zeo-operator-dogfood#6` and `#7` explicitly hold terminal work behind the native document-review/browser-authorization/live-effect proof. This brief recommends a bounded attach-only experiment alongside that proof and records the unresolved sequencing disagreement. It preserves the existing proof and all shared runtime authority boundaries. No implementation is released from this finding.

## Proposed acceptance path

1. Existing-seat console access with explicit mapping, correct input routing and attach-only recovery.
2. Runtime-owned resource reconciliation and canonical brief/SOW filing with separate written, committed, preserved and integrated states.
3. Native decisions, runtime-owned effects and lifecycle recovery demonstrated in one real accepted development workstream.
4. A real DuckTyper packet and a media/education instance with work-specific evidence surfaces.

The complete edge cases, responsibilities, departure ledger, and source references are in the brief. A first operating day, the existing three-day/80% gate, and broader continuous business use are stages toward the Operator's complete operating-platform objective. None certifies Lucy/David usability.

## Verification and preservation limits

Emdash was clean at `a5a8379518017f5ddf5a79a7c74ca6b4f1203baa`; ZEO runtime/app source was clean at `9d09f026c503bf4e2d1aeb7ab7c91ed65113d1a7`. Source and selected test bodies were inspected; no target-owned build/test or app launch ran. The cold-start appendix evaluated all ten rows, with 3–7 explicitly incomplete. The brief excludes its faulty first-commit date and inferred unknown corpus identity from the findings. Behavioral and perceptual acceptance remain unperformed.

This session's filing branch and worktree are named in the brief. The enclosing local commit preserves the record; remote delivery/integration are not claimed. The next reader should reconcile the app/runtime sequencing proposal, then commission the bounded experiment only under the released scope. Once independently incorporated, the named filing resources become retirement candidates under existing preservation and ownership checks.

All findings and the sequencing recommendation are filed in this SOW chain and its linked brief.
