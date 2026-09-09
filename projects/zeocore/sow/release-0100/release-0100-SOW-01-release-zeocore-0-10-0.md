---
sow: release-0100
n: 1
schema_rev: 17
project: zeocore
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Versioned release passes full gates, TestPyPI and PyPI exact-version smoke
  checks, tag and GitHub release exist, and maintained resources migrate and pass
  their full gate
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator new PyPI release and full sovereign-agent-resources update
  2026-09-09
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** DESIGN

Operator explicitly authorizes a new PyPI release, updated changelog/release notes/tag/docs/examples, and a full sovereign-agent-resources update. The previous consolidated PR61 is now merged at 807b5adb458cac4e7c6eefcd35587bf2dbd31685. Last tagged/published Zeocore release is 0.9.0. Select 0.10.0 for the accumulated additive and pre-1.0 API work. Verify both index availability before consuming a version.

Release scope since v0.9.0 includes native ZEOconnect profiles, HubSpot and Kit marketing, explicit managed environments and complete account guides, Gemini image operations, conversion/staging receipts, fresh-kernel execution and the reference consumer, plus identity/credential/SDK/result-publication repairs. Audit docs and examples against live exports rather than copying prior summaries. Repair the publish workflow's missing Pandoc setup needed by the newly merged real authoring tests; preserve its OIDC and exact-version index smoke contract. Run make verify, build, release-check and clean installed-wheel examples before any publication. Stage TestPyPI through the existing workflow, then tag/PyPI/GitHub release and independently verify installed identity and artifact hashes. Publication is authorized; no redundant Operator permission is needed for ordinary release actions. Normal protected-trunk approval is not bypassed.

Resources repo is profrodai/sovereign-agent-resources. Its stale local main is preserved; a dedicated session worktree is based on origin/main 0aa22c1. Root pins are Zeocore 0.9.0 and Sovereign Agent 1.4.0. The Operator's full-update request authorizes a maintained-catalog migration and multiple-resource updates, superseding the ordinary one-resource contributor scope restriction. Preserve frozen community snapshots. The migration tool remains the only pin writer and refuses versions absent from PyPI. Prepare resource material independently; after the release exists, run its governed migration, re-lock every maintained project, validate exact installed pins and execute all declared smokes. Check current Sovereign Agent availability before deciding whether that pin also needs migration. Never vendor frameworks or disguise candidate-wheel tests as released-package checks.

Add runnable credential-free teaching coverage for the new integrations and authoring surfaces, with explicit test/production tracks and links to precise key/account setup instructions for optional live use. Maintain trusted-code, staged-not-published, Gemini provider qualification and marketing recipient/entitlement limits. No live send or billable image call is authorized by the release alone. No secrets in files, issues or outputs. File reviewable changes before any required protected approval checkpoint; keep one code PR per affected repository, use the existing org session branch for governance, and publish one flat Markdown review artifact where needed. All decisions this session are filed in this SOW chain: yes.
