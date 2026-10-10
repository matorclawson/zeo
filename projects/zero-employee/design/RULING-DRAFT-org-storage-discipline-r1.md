---
genre: ruling-draft
title: "Org storage discipline: documents in mem-, cited artifacts in art-, working output in the project, tooling in tools-; the legacy org repositories take nothing new"
authority: operator
status: SUPERSEDED-BY RULING-DRAFT-org-storage-discipline-r2.md
revision: 1
drafted_by: zeo-ledger
created: '2026-10-10'
updated: '2026-10-10'
amends: "CLAUDE.md section 6, 'Proven instruments have ONE home', whose home becomes tools-<org>; and ZEO-LEDGER SOW-101 decision 2, the private bucket, replaced by art-<org>"
requested_by: "the operator, 2026-10-10: mem- holds only documents; a separate place for what is not organisational memory, under a ruling and discipline; his answers to artifacts DESIGN-01 (artifacts DESIGN-02)"
in_force: "when the operator signs this exact text: his written 'signed' with this file's sha256, recorded as a receipt"
---

**Created:** 2026-10-10 · **Status:** `SUPERSEDED-BY r2`, never in force · **Design:** artifacts DESIGN-02

# Ruling draft: org storage discipline

## 1. Four homes

1. **`mem-<org>` holds documents only,** of the closed kinds, written only by the Recorder.
2. **`art-<org>` holds artifacts that documents cite,** written only by the Recorder, through its blob routes.
3. **Working output stays where the work happens:** the project's work repository and its CI, its worktree, its
   scratch. It is never pushed to an org repository as a batch.
4. **`tools-<org>` holds tooling and configuration,** changed by PRs that the Architect reviews and the operator merges.

## 2. Kept only while cited

1. **An artifact is uncited until an accepted document names it.**
2. **An uncited artifact is removed from `art-<org>`'s tree after 30 days,** and each removal is logged.
3. **A cited artifact is never removed.**
4. **An artifact is at most 50 MiB.** The operator sets each org's uncited quota. `art-<org>` is sharded by year.

## 3. The legacy org repositories

1. **From this ruling, `org-*` takes nothing new** but records flowing through integrations: no tooling and no
   working output.
   - **Transition:** a record's own evidence folder still goes with it, until `art-<org>` accepts uploads.
   - **From that day,** evidence goes to `art-<org>` only.
2. **At the switch, `org-*` freezes read-only.**
3. **Legacy evidence stays there,** and is copied into `art-<org>` only when a new document cites it.
4. **Legacy tooling moves to `tools-<org>`** by reviewed PR.

## 4. Amendments

- **CLAUDE.md section 6:** proven stream instruments live in `tools-<org>`, and are copied from there, never rebuilt
  from memory.
- **SOW-101 decision 2:** artifacts' off-site copy is `art-<org>` on GitHub, not a private bucket.

## 5. Enforcement

- **The Recorder refuses** an artifact over 50 MiB, an upload past the quota, and an upload without a submit grant on
  the org.
- **The integration's D2 lanes refuse** tooling and working output in records branches into `org-*` from this
  ruling, and evidence too once `art-<org>` accepts uploads.
- **The Architect's review refuses** a PR that adds them anywhere this ruling forbids.
