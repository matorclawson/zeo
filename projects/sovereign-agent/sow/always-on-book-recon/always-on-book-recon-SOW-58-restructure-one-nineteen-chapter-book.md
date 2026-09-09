---
sow: always-on-book-recon
n: 58
schema_rev: 17
project: sovereign-agent
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: make verify passes; book has exactly textbook exercises solutions educator
  directories with nineteen aligned chapter entries and explicit planned chapters;
  published links verified
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: operator 2026-09-09 restructure book into four self-contained teaching
  assets before chapter expansion
---

# SOW-58: Restructure one nineteen chapter book into four teaching assets

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** DESIGN

Execution model: AGENT. The operator resolves the organizational choice: one nineteen-chapter teaching book, an exercises companion, a solutions book and educator materials. Restructure first; document the three added chapter scopes without pretending their lessons or notebooks are written. This supersedes the proposal-only stance of SOW57 for the hierarchy and chapter map. Manning remains a teaching quality benchmark.

Source boot: product origin/main c72a580c1645042f94a56fa7e143938438a71d20, clean session branch master/book-four-assets-20260909. The root book/README.md still routes to the historical thirteen-chapter curriculum while book/always_on/README.md routes to an older exercises companion despite the complete practical course. There are 686 tracked book files. Competing paths and edition-specific folders are the observed navigation problem.

The four current assets live at book/textbook, book/exercises, book/solutions and book/educator, each with a reader entrypoint and common nineteen-chapter numbering. The entire prior book is preserved byte-for-byte at docs/archive/book-20260909 as an explicitly historical source and regression fixture. Pinned published URLs remain valid. A machine-checked migration map explains all source moves and separates supplied reference runtime from new learner construction.

New chapters 4, 7 and 13 cover durable SQLite state, a durable work inbox/report outbox and standalone MCP construction. Existing material maps 1/2/3 unchanged, 4→5, 5→6, 6→8, 7→9, 8→10, 9→11, 10→12, 11→14, 12→15, 13→16, 14→17, 15→18, 16→19. All assets show the same map; planned work carries explicit status and no fabricated completion or empty notebook.

Bounded delegation under the applicable Master boot: textbook_editor owns active textbook files; migration_checks owns scripts/tests/Makefile and active/frozen regression gates; principal owns asset assembly, navigation, integration and publication. Workers share the verified session worktree and have no commit/push authority. Existing historical versioned scripts remain immutable. Historical gates run against an explicit archive projection, while new gates grade the active assets independently; archive success must never certify current teaching files.

Verification includes complete archived-byte preservation, active notebook/Markdown parity and fresh-kernel execution, mapped identities and handoffs, download membership and separation of student/solutions, local links, explicit planned-state checks, full make verify, and remote byte verification. Human classroom learning and visual/editorial quality remain unobserved until reviewed. Product delivery is a protected review PR; publication links are added to existing org issue666.
