---
design: workspace-triple
project: zeocore
genre: design
created: 2026-08-31
status: DECIDED
decided_into: projects/zeocore/ruling/RULING-408-workspace-designs-decided.md
---

QUESTION: RULING-406 decision 6 ruled a CURATED surface plus escape hatch, and bound SOW authors to verify the method list against live discovery documents before any estimate lands. Verification is now DONE — so which methods are in the curated set?

APPROACHES:
- name: A — full method surface per API
  evidence: "MEASURED, not inferred. Discovery documents fetched live 2026-08-31, all three at revision 20260828. Sheets v4: 17 methods, 69 Request kinds. Docs v1: 3 methods (get/create/batchUpdate), 40 Request kinds. Slides v1: 5 methods, 44 Request kinds. Total 25 methods, 153 request kinds. NOTE THIS CORRECTS THE RECON: RULING-406 s5 recorded that live discovery was unreachable from that session and that no SOW may inherit the recon's estimates as fact. The SSL failure was a missing CA bundle, not a network wall — `certifi` resolves it."
  tradeoff: "153 request kinds is the unbounded surface RULING-406 declined to rule. The method count is small; the REQUEST-KIND count is the real size, and it is where the work actually lives."
- name: B — lifecycle + values + text, escape hatch for the rest
  evidence: "Delivers the operator's stated requirement — read/write/manipulate/create-from-scratch — at the smallest verified surface. Sheets: `create`, `get`, `values.get/update/append/clear`, `batchUpdate` (7 of 17). Docs: all 3, since there are only 3. Slides: `create`, `get`, `batchUpdate` (3 of 5, omitting the two thumbnail methods). Sheets' `values.*` is a separate, plainly-typed, non-batchUpdate surface, so this route delivers full read/write WITHOUT touching the 69-kind union."
  tradeoff: "Charts, pivot tables, conditional formatting and Slides' Sheets-chart embedding fall to the escape hatch — already ruled OUT by RULING-406 decision 6, so this is consistent rather than a new exclusion."
- name: C — B plus a named subset of high-value request kinds
  evidence: "Adds first-class helpers for the few kinds a junior actually needs — e.g. Docs `insertText`/`replaceAllText`, Slides `createSlide`/`insertText`, Sheets `addSheet`/`updateCells` — while leaving the other ~140 to the escape hatch."
  tradeoff: "Requires a defensible selection rule, or the list is taste. Every promoted kind is a permanent API-surface commitment against documents that revise (all three moved to revision 20260828)."

NOT DECIDING HERE: the escape hatch's exact signature; per-method pagination and error-shape conventions; whether `getByDataFilter`/`developerMetadata` (Sheets) are ever exposed; and the estimates themselves — RULING-406 binds that no SOW inherits the recon's ~3000/3800/4700 figures as fact, and the measured request-kind counts above supersede the basis those rested on.
