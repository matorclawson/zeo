---
sow: always-on-book-recon
n: 35
schema_rev: 17
project: sovereign-agent
status: FINDING
lifecycle: RECON
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: operator zeocore jupytext pandoc dogfood directive 2026-09-08
---

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING

The operator identified ZeoCore's Jupytext and Pandoc integrations as the preferred dogfood path for the exercises companion. Read-only recon at public ZeoCore commit `514a60b2b6bf10e9137e174a3290d2e4000c1147` confirms both are real optional integrations. Focused suites pass: Jupytext 121 tests and Pandoc 217 tests. A live Git-rooted temporary project passes Markdown to IPYNB to Markdown with Jupytext 1.19.5 and Markdown to DOCX with Pandoc 3.11. Exercise tags, nonexecuting listing behavior and reflection metadata survive. The Markdown round trip is not byte-identical because Jupytext adds its version; parity must compare normalized semantics. DOCX structure contains heading/code but has not received a human render verdict.

Proposal v2 is `projects/sovereign-agent/reviews/exercises-companion-recon-2026-09-08-v2-zeocore.md`, superseding v1. ZeoCore becomes the robust author/release engine. Sovereign Agent owns canonical Markdown, fixtures, checks, generated notebooks and receipts; profrod-site remains the sole renderer; learners do not need ZeoCore. Pandoc handles DOCX review/export and fenced HTML intake, not notebook generation or website rendering.

Before production, ZeoCore needs a supported receipt API because its low-level Jupytext operations compute `ConversionDetails` but the public converter unwraps them to a path. Required additions also include strict all-required batch behavior, a pinned repo-rooted author profile, constrained exercise-dialect semantic tests and a fresh-kernel execution decision. The existing Jupytext service converts but does not execute notebooks. The first live probes also establish that arbitrary `/tmp` operation is not the supported shape and Pandoc requires explicit config where Jupytext can fall back to defaults.

Full scope remains normally two core practical units per chapter, meaningful construction plus investigation/repair/transfer, with explicit exceptions by objective/environment. Stage 1 is the ZeoCore receipt/profile. Stage 2 proves both Chapter 1 successors. Chapters 3 and 9 stress construction/state. Then all sixteen chapters follow the practice map. Existing v1/v2 artifacts remain immutable.

The new elder delivery must be one fresh flat Markdown download in issue 603, anonymously byte-verified, with updated PR state. No pipeline implementation, classroom learning outcome, visual DOCX approval or publisher acceptance is claimed by this recon.
