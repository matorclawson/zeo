---
sow: always-on-book-recon
n: 4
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
requested_by: operator full implementation directive
---

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** FINDING

# Live evaluation and opening chapter checkpoint

The full operator-authorized book/runtime overhaul remains active. This follows SOW-03. Sovereign Agent construction commit 1e0198d is passing its pre-push gate on principal/sap3/always-on-implementation-20260907; confirm remote containment before claiming delivery. PR88 remains a draft. Commit 2b89bf16b056fb06f44ee8d741d43ff46f87aaac, the review repairs, is already on origin. Issue 603 has an exact-commit review request for those repairs at comment 5571753972; no new external response has arrived.

## New behavior and measured limits

The CLI exposes explicit reasoning settings, with none on the tested Ollama/Qwen teaching path and provider-default available for other integrations. The reusable HTTP adapter omits the field unless requested. A valid first tool response with none used sixteen output tokens and took 0.707 seconds in a direct local probe. This is a local observation, not a universal recommendation.

Live scenario evaluation initially passed two of six cases, exposing skipped drafts and wrong quantities. Shop tools now compute needed deterministically from physical/reserved/incoming stock and refuse a mismatched draft quantity. A local opening-check skill supplies the reusable procedure. Both code and procedure changed; do not attribute the improvement solely to skills. Used cases became development/regression cases, and two fresh cases were added after freezing the skill. All eight cases, repeated twice with live Qwen, passed the named checks: 52 model calls, 36 tool calls, 1496 output tokens, about 64 seconds. Full transcripts and explicit limits are in docs/evidence/always-on/evaluation-candidate-v1.json; failed construction cases are preserved in evaluation-development-before-v1.json. The failed baseline was not captured at a dedicated source commit and is not a fully pinned benchmark.

Operator actions now stage, evaluate and activate immutable local skills, retain reports with mode 0600, reject regressing candidates without changing the active skill, and reevaluate a previously activated version for rollback. Offline tests prove that control flow; they do not grade language-model skill quality. The CLI and helper expose model/skill/settings in the retained report. Optional MCP catalog and container report tools now run through the real agent dispatcher. An actual model-request-to-container test reads a changed SQLite stock value of 123 and confirms container removal.

## Manuscript and gates

The new edition lives under book/always_on while the old thirteen chapters remain intact. BOOK.json declares all sixteen stable lesson IDs. Chapter 1 is DRAFT, with a standalone standard-library first-call checkpoint, ten executed Python examples, eight exact output pairs, three diagrams and two exercises. An actual local model call also ran. A read-only draft-shape assessment using the unchanged Prof Rod book-score instrument at site origin/main 8511698f7f84643adef7f3973543256f5f76ca31 yields 100. This is NOT complete site synchronization, link verification, rendered review or publisher acceptance; the receipt explicitly excludes those claims.

scripts/verify_always_on_v1.py verifies constructed drafts and reports 1/16 with fifteen planned. Its --complete mode refuses planned or unready chapters. It is wired into Makefile and CI. Existing scripts remain unchanged/versioned. The new script can consume additional declared chapters without renumbering legacy lab paths.

make verify passed 534 tests with fourteen live deselected. Clean onboarding passed 529 with five Git-only skips. All legacy chapter/lab checks pass. Measured source: 48 core modules / 9386 lines; 62 installed modules / 11433 lines. Receipt: docs/evidence/always-on/construction-checkpoint-3.json. Design record: docs/design/always-on-learning-and-draft-v1.md. No runtime dependency was added.

## Next execution

Continue drafting Chapters 2 and 3, then Chapter 9, with runnable cumulative checkpoints and the same quality instrument. Do not stop at Chapter 1 or treat a draft score as manuscript acceptance. Finish all remaining chapters, stock events, bounded delegation, receiving/accounting, restore reconciliation/reauthorization, deployment and integrated acceptance, pinned primary-source comparisons, publisher proposal and exact-source Prof Rod integration.

Restore currently stays paused intentionally. The next design must account for supplier effects newer than the backup and late old requests, not merely look up restored order IDs. A bounded simulated supplier account fence plus a complete receipt export could support an explicit resume; without equivalent provider guarantees, preserve uncertainty and require operator reconciliation. This is a candidate next implementation, not a shipped property.

The real sandbox profile sovereign-teaching-sap3 remains running on Colima; do not disturb colima-coolify or another principal's site worktree. The site main/remote moved during this session; fetch and verify its latest state when provisioning the site integration worktree. The current site score module matches the earlier isolated snapshot byte-for-byte, but its newer derive-book exports were read from current remote bytes.
