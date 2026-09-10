---
sow: always-on-book-recon
n: 59
schema_rev: 17
project: sovereign-agent
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-10'
genre: sow
done_when: make verify and pre-push gate exit zero; four asset links and downloads
  match published commit bytes
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: operator 2026-09-09 restructure book into four self-contained teaching
  assets before chapter expansion
---

# SOW-59: Deliver four self-contained book assets and verified navigation

**Created:** 2026-09-09 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER

Execution model: AGENT. Implements the operator's structure decision in SOW58. Task label book-structure executes in the existing always-on-book-recon chain. Product commit profrodai/sovereign-agent@b4a0c56df9c74ace40f2b9e89b0fd659849087bc is on master/book-four-assets-20260909, rooted from freshly verified origin/main c72a580c1645042f94a56fa7e143938438a71d20. Runtime, pyproject.toml and uv.lock are unchanged. Fresh org origin/main is e53a15ba2d4776af1b0cda4438ecd0c0a78b98b0; charter head 63fda5fc was six ahead and ten behind, with org PR670 open.

The book root now has exactly textbook, exercises, solutions and educator directories plus one reader README. Every asset has nineteen aligned chNN entries and its own entrypoint. The schema3 registry book/textbook/BOOK.json carries stable lesson identities. Sixteen substantial manuscript drafts remain available. New Chapters 4, 7 and 13 contain detailed PLANNED briefs, not completed lessons. The physical reading hierarchy is independent of historical edition names such as always_on, classroom and practicals.

The exercise book has 32 student notebooks and matching Markdown, the solutions book has 32 worked counterparts and matching Markdown, and educator materials include local identical student/worked copies, sixteen guides, setup and an observation sheet. Each existing chapter retains two ninety-minute units: 48 available planned practice hours. The nineteen-chapter target is 38 student units and 57 hours; six new units remain unwritten. Three downloadable assets contain all local learning material and navigation. Source README download links follow the browsed Git revision; inside each ZIP, the one self-download link becomes an explicit already-downloaded statement. The transformation and hashes are retained in docs/evidence/book-four-assets/archives-v1.json. Technical receipts are outside book, keeping reader directories focused on teaching.

All 686 files formerly under book are preserved byte-for-byte at docs/archive/book-20260909. The source inventory records original paths, archived paths, SHA256 and line counts. The guard verifies exact membership and independent original Git blobs when history exists, refusing changed or missing content. Historical gates run in an explicit temporary reconstruction; they cannot grade the current book. No compatibility directory or competing current edition is recreated under book. Existing pinned classroom URLs remain unchanged. docs/book-migration-20260909.md documents material dispositions, number mapping and the new website consumer contract.

Ownership and construction limits are explicit in textbook/OWNERSHIP.md and EXPANSION.md. The new briefs cover SQLite StateStore, durable inbox/outbox and separate MCP construction, each with first-use concepts, interfaces, build/fail/repair, independent expected cases and ninety-minute A/B plans. The integration ledger covers Telegram, schedules, skills, permissions, supplier uncertainty/receiving, worker recovery, MCP, containment, evaluation, improvement, delegation, Linux operation and the integrated day. Telegram is already wired in the reference runtime; learner integration, structured retry delays and handset acceptance remain explicit work. Manning is a quality benchmark only.

Bounded workers completed exclusive scopes without commit/push authority: textbook_editor authored the textbook and reviewed companion navigation; migration_checks implemented active/historical gates and packaging. Principal assembled the companions, integrated the complete tree, corrected findings and owns publication. Workers shared the verified session worktree with exclusive path ownership. No runtime function or dependency was changed to obtain green checks.

The first active execution found a real renumbering defect: new Chapter11 UnitB expected a ch11 handoff but its separately compressed reference program wrote ch09. Its handoff filename and public report identity were corrected; business logic and the separate frozen COURSE_ARCHIVE payload remain unchanged. Review found old work-folder prose, incomplete standalone Jupyter setup, and a disagreement between Chapter4 StateStore/duplicate-event contracts; all were corrected. Ruff exposed an oversized encoded string, reflowed without changing decoded bytes. The first full gate then found a retired CONTENT-SOURCE link in CONTRIBUTING.md; its link and Makefile/consumer guidance were corrected. The focused hygiene test passed before the full rerun.

All 64 active notebooks passed fresh kernels and replay, and sixteen selected Unit A-to-B handoffs passed. After final literal reflow, the two changed Chapter11 primary notebooks and their handoff were re-executed; the other 62 notebook/Markdown pairs matched their full-run hashes. The receipt states this combined coverage explicitly. Educator copies match their canonical companions. Sixteen checkpoints, 154 Python examples and 146 output pairs passed. An independent scan resolved 689 active Markdown links. Eleven adversarial layout/package checks cover missing/extra assets, missing chapters, hidden planned status, fake completed lessons, wrong unit identity, answer leakage, divergent educator copies and absent download dependencies.

The complete local make verify exited zero. Formatting covered 584 files; Ruff and mypy passed. Source pytest: 655 passed, 17 live deselected, including the wrapper executing 308 historical tests. Clean staged-archive onboarding: 650 passed, five Git-history skips, seventeen live deselections, then every documented command exited zero under a hostile PATH. Historical curriculum/publication/lab gates, all prior release archives, active textbook and notebook receipts, new ZIP membership/navigation, dependency/source budgets and offline commands passed. Initial failed checks remain recorded as findings. The required pre-push gate also passed in full against the committed tree, and the push exited zero.

Standalone setup now includes local Python3.14, JupyterLab, ipykernel and Pydantic provisioning/startup instructions. Official uv/Jupyter documentation was checked; a resolver dry-run admitted JupyterLab4.6.3 with the pinned kernel and Pydantic versions. JupyterLab was not installed during this preparation; the project dependency contract is unchanged. Notebook kernels were executed; graphical JupyterLab and Windows setup were not observed.

Publication succeeded at the exact product SHA. Protected review is https://github.com/profrodai/sovereign-agent/pull/99. All 396 active book and root/migration files returned anonymous HTTP200; their 146,371,474 bytes, including all three ZIPs, matched the committed SHA256 hashes. The publication receipt is evidence/20260910-four-assets-publication-v1.json. Org issue666 now contains the four entrypoints, downloads, planned status, roadmap and PR links; its previous body remains intact inside a historical disclosure. The returned issue body matches the prepared text exactly. Org PR670 carries the implemented scope and preserved prior evidence. No source merge or website deployment is claimed. Human navigation, timing, comprehension and editorial acceptance remain operator observations. All decisions and findings this session are filed in the SOW chain: yes.

Recovery: the first fully green pre-push run ended with SSH exit141 before upload; the next managed attempt was terminated with exit143 during the operator-reported terminal outage. A nohup launch did not persist. A detached Python start_new_session launch was verified alive with PPID1, reran every required hook with SSH keepalives and completed with exit0. No gate was bypassed. The published remote branch contains b4a0c56df9c74ace40f2b9e89b0fd659849087bc and the product worktree is clean. No tmux-control commands were found in the searched product runtime/tests/scripts; the outage cause is unproved. The operator reports that the Mini did not reboot.

Org make verify passed with all configured corpus gates green, and this SOW passed zeo doctor. GitHub CI run34414824878 is still running against the exact product SHA at this publication checkpoint; its final disposition will be recorded in a new appended SOW. No CI-success claim is made here.
