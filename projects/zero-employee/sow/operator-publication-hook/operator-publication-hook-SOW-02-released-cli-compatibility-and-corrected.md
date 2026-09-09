---
sow: operator-publication-hook
n: 2
schema_rev: 17
project: zero-employee
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow_repo
requested_by: operator directive 2026-09-08 complete implementation and preserve work;
  published CLI compatibility finding
ledger:
- claim: publication-hook-compatible-with-current-and-released-cli
  state: SHIPPED
  commit: da6436b08f114ebf2cbec8b66efcea8b804ae60b
  check: 'make verify: 93 passed; actual PR range batch: 49 passed, zero failed, zero
    cannot-grade; released CLI single target: one passed; full evidence in CORPUS-PUBLICATION-HOOK-REPAIR-v2.md'
  gate: make verify
branch: principal/zeo-runtime/recovery-20260907
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
supersedes: 1
work_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
---

# Publication hook compatibility correction

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** SHIPPED

This supersedes the compatibility claim in SOW01 while retaining all prior records. Published zero-employee 0.12.0 supports a single --commit-check target. A direct two-target invocation exits 2; a direct single-target check exits 0 with one passed. Its official PyPI wheel was inspected as data and verified against SHA256 03146b27bbbaa2b9afbc438878e76886fc517592ff56a387b1249a1c49e05187. No project dependency was added.

The initial compatibility implementation v2 queried --help, but the development CLI routes that to its Typer facade without the legacy flags. That is a false-negative capability probe. Version3 queries zeo help --all; observed development output advertises --commit-check PATH [PATH ...], while the released output does not. Unknown or old help conservatively keeps all per-file checks. Batch errors never fall back or disappear. Tests reproduce the facade difference and prove path preservation, legacy error propagation, deletion refusal, missing helper refusal, and real local-push brief collision refusal.

Full make verify passed 93 tests and all configured corpus gates. A real detached-HEAD hook run selected origin/main...HEAD and checked 49 governed files in one canonical batch: 49 passed, zero failed, zero cannot-grade. The owned branch and exact HEAD were restored in a finally block. An earlier ephemeral-config range probe found zero changed records and is explicitly excluded from behavioral evidence. The v2 live run also had an empty range and did not prove batching. No check bypass was used.

The full source, corrected tests, help output and verification logs are in CORPUS-PUBLICATION-HOOK-REPAIR-v2.md. The GitHub corpus workflow remains its existing per-file released-CLI implementation; its previous run was cancelled after 15 minutes, not a demonstrated validator failure. Local completion does not establish that remote CI completed. Runtime PR99 code remains at c86fde380a47657a96427f738fc8f654953f565b; its branch later merged main at c6722f5395eca203dd490840e250d2577f350712, incorporating the app visual study without changing runtime code. Live two-host, app transport and provider acceptance remain the integration boundaries recorded in runtime SOW04.
