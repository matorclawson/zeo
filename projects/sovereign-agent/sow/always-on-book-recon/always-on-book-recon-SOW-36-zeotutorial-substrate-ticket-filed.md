---
sow: always-on-book-recon
n: 36
schema_rev: 17
project: sovereign-agent
status: FINDING
lifecycle: RECON
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: operator directive 2026-09-08
---

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING

The operator required ZeoCore work to be separated into a new GitHub ticket and asked whether the incomplete QuackTutorial could return as ZeoTutorial. Read-only hard-byte recon inspected `ducktyper-ai/quacktutorial@9c6e07ee510058d90f5ef26a5a0b39b10b621eb9`. Its clean `make verify` passes Ruff, strict Mypy and 14 tests under Python 3.14.3, but the locked environment resolves ZeoCore 0.1.0 while live ZeoCore is 0.9.0. The green gate does not cover its main risk paths: all pipeline tests disable notebook execution; `notebook.py` catches every execution exception and returns the unevaluated notebook; the generated companion Makefile suppresses exercise failure with `|| true`.

The resulting decision is recorded in `projects/zeocore/briefs/ZEOCORE-ZEOTUTORIAL-AUTHORING-SUBSTRATE-2026-09-08-Rev-2.md`. ZeoCore owns the generic receipt-bearing substrate: public Jupytext and Pandoc conversion receipts, normalized notebook semantic comparison, strict required-item batches and truthful fresh-kernel execution. QuackTutorial is not renamed in place. It returns later as the separate ZeoTutorial consumer, transplanting its typed tutorial bundle, evidence lineage, staged run tree, brand adapters, doctor and JSON output while replacing its heuristic objectives, SEO-led publish verdict, silent execution, permissive generated gate, mutable slug runs and direct live export.

Dedicated implementation issue `rodriveracom/org-zeroemployeeorg#639` contains the full self-contained contract. It is filed in the governance tracker because `profrodai/zeocore` has GitHub Issues disabled and the principal credential has WRITE rather than ADMIN permission. The original issue body and first comment preserve external v1. A second immutable download carries Rev 2: 22,387 bytes, SHA-256 `3049100733423ac4dca60e189ee5a0e1028c9bb0a80e83ccd8fdc32d5307d099`. Its only proposal-content change is the explicit supersession header after the commit gate caught an extra blank line at EOF. Issue 603 cross-links the new ticket for the elders.

No ZeoCore, QuackTutorial, Sovereign Agent or profrod-site source was modified in this phase. Enabling Issues on `profrodai/zeocore` was attempted and refused by GitHub with HTTP 404 under the non-admin credential; the failure was not retried. Notebook execution, pedagogical quality, website rendering and publisher acceptance remain unclaimed.

All decisions and findings from this session are filed in the SOW chain: yes.

Resume at issue 639. The ZeoCore implementation team should deliver the three-PR sequence named there. After the required ZeoCore release, open a distinct ZeoTutorial migration stream rather than folding consumer orchestration into the framework PR.
