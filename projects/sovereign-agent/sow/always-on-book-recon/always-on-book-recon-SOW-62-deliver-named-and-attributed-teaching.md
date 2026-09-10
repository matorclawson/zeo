---
sow: always-on-book-recon
n: 62
schema_rev: 17
project: sovereign-agent
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: make verify -> exit0; public files and named downloads match committed
  bytes
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: operator 2026-09-10 unique filenames source links and ProfRod learner
  community promotion
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER

Execution model AGENT. Implements SOW61 in product commit profrodai/sovereign-agent@3dafb073c199129e107fea2aab53676a31e463b4, branch master/book-distribution-20260910. The freshly rechecked main remains ab55e786914fc613f829854e1cf8ad49c3a53c0a. The complete change is committed and the product worktree is clean. The required pre-push gate is running in an independently detached process with SSH keepalives; publication is not yet claimed by this checkpoint.

The active book now has 398 files: 128 notebook copies, 244 Markdown files, 21 Python assets, one TOML skill, the chapter registry and three named ZIPs. Every teaching filename has the ProfRod/Sovereign-Agent namespace, chapter where relevant, a readable topic and its role. Longest basename is 82 characters. Student, worked and educator-copy roles differ, so the 336 members of the three packs have no basename collisions, even case-insensitively. Exercises contain85 files, solutions85 and educator166. Matching Markdown shares its notebook stem. Five small README gateways remain for GitHub navigation and are excluded from downloads; all canonical start pages are descriptively named. Python helpers and their path dependencies are renamed consistently.

All active notebook openings and Markdown documents carry Prof Rod, the full book title, https://profrod.ai/book, an explicit invitation to https://profrod.ai/community, and the original GitHub repository. Closing notebook cells invite learners to bring a result/question to the community and pass the material on with its source links. Matching Markdown and educator copies retain the content. Python and TOML assets carry equivalent source/community comments. Notebook metadata records canonical resource ID, source URLs and distribution date. All three source/CTA endpoints were fetched live with HTTP200; evidence/20260910-distribution-source-links-v1.json records their redirect targets and hashes. No runtime network call or analytics was added.

The four audience directories and nineteen-chapter identities remain intact, including explicit PLANNED Chapters4/7/13. Unit A/B ordering remains pedagogical; the filename now explains its topic and exercise/solution role. Setup instructions, chapter guide labels, registry path/checkpoint values, root links, issue-template example, Makefile and CI use the new names. docs/book-distribution-20260910.md documents the convention and complete rename inventory. The earlier migration record keeps its historical descriptions, pins its sixteen chapter links to the original published revision and points to the new map. Archived editions and the v1 verifier/packager are unchanged; v2 tools are the active gate.

Migration evidence records394 original book paths, source hashes and before/after line counts. All64 primary notebook code-cell sequences are unchanged. Their64 educator copies remain byte-identical to canonical notebook/Markdown content despite having distinct filenames. The migration's first version stopped before mutation when the learner-directory README reached a Python-only naming branch. Version2 handles that document and relative helper paths. Its repeated invocation was explicitly refused without changing the Git state; evidence/20260910-distribution-idempotence-v1.json retains that test. Both instrument versions are retained in tools/stream-instruments/sa-distribution-migrate-v1.py and -v2.py. Their pending proven-at headers mark these as one-time migration tools, not a reusable proven baseline.

All64 notebooks passed fresh-kernel execution and same-kernel replay; sixteen learner-selected A-to-B handoffs passed. New receipt docs/evidence/book-four-assets/verification-v2.json binds exact notebook/Markdown bytes. The renamed textbook passed sixteen checkpoints,154 examples and146 output pairs. The navigation scan resolved701 active/root/documentation links before the final sixteen historical links were pinned. Seventeen new adversarial distribution tests plus eleven retained fixture-based v1 layout tests passed. The package verifier checks unique basenames across all three packs, exact membership/content, source/CTA presence, student answer separation and local navigation.

Full local make verify passed: Ruff formatting592 files and lint, mypy48 source files,672 source tests with17 live deselections; clean staged-archive onboarding667 passed, five Git-history skips and17 live deselections. Every documented command then exited0 under a hostile PATH. Historical gates and the686-file original archive guard passed. An exploratory whole-repository Ruff command encountered a relocated historical config outside the active formatting scope; the mandated src/tests/scripts/book scope passed, with no archival configuration modified. Runtime src, pyproject.toml and uv.lock remain unchanged.

Publication remains: finish the required pre-push verification, open source/org protected review, verify the published revision and all named download bytes, update issue666, and append the final CI/publication result. No website deployment or human classroom/editorial acceptance is claimed. All decisions/ruling-requests this session are filed in the SOW chain: yes.
