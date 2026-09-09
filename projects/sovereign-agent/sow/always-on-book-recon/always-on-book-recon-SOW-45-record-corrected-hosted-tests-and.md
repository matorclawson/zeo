---
sow: always-on-book-recon
n: 45
schema_rev: 17
project: sovereign-agent
status: HELD
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Complete hosted checks and protected integration; deployment access and
  human teaching evidence resolve the remaining handover gates
restaufwand: Remaining hosted checks, protected reviews, Vercel deployment access
  and human classroom evidence
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: always-on-book-recon SOW-44 and Vercel read-only diagnosis
---

# SOW-45: Record corrected hosted tests and exact deployment access gate

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

## Corrected product delivery

Product PR https://github.com/profrodai/sovereign-agent/pull/94 is now at 4baba0a1c051d9d02af552b95a14a5b9c76f3f13, confirmed on origin/principal/wave2-20260909 after fetch. Its complete mandatory local push gate passed, including 904 tests and clean-archive onboarding. Hosted run 34346901997 passed format, lint, typecheck and the Test step, including the release receipt tests that failed in the prior shallow checkout. At this filing it is continuing through later book/runtime/onboarding checks. Inspect the final required checks before integration; no pending step is asserted passed here.

SOW-44 contains the reproduced shallow/full-history comparison and the three-line checkout correction. The canonical source and site pin remain 3ffe4350ff7330bac43d259874789c3b5bf94dea; no content rebuild or site resync is required for the CI-only change. Site PR 76 has green hosted verify, book-contract and social-card-layout checks. Org PR 662's preceding delivered head passed its hosted governance gate.

## Exact Vercel access prerequisite

Read-only Vercel API access using the operator's existing local credential was available. It returned deployment dpl_6o39yRibnFWsDkSEkSjHudneUxRL in BLOCKED state with readyStateReason stating that the commit author lacks permission to create project deployments. seatBlock.blockCode is TEAM_ACCESS_REQUIRED. GitHub resolves its gitUserId 261499607 to matorclawson. No credential or environment value was printed or filed.

This is a deployment-access block, not a failed site build. The operator must grant that author deployment access to profrod-site, or retain the preview hold through protected integration. An asynchronous text question presents those dispositions and remains unanswered at filing. This session has not changed authorship, project membership or access controls to bypass the block. The filtered API receipt and SHA256 manifest are in projects/sovereign-agent/evidence/exercise-wave2-deployment-access-20260909/.

## Resting disposition

All thirteen remaining chapter exercise bundles, all 32 notebook/Markdown pairs, the complete release gate and the sole site renderer projection are implemented and delivered. Product PR 94 must receive protected review and integrate before site PR 76. Org PR 662 retains the full execution and correction chain. The zeo-merge-ritual skill says Do not merge yourself on a protected trunk; no protected merge or independent approval is claimed.

Classroom use for Chapters 3 and 9, anonymous observations for Chapters 1, 3 and 9, measured human author release minutes and operator visual approval remain absent. The classroom-observation form and mobile/desktop captures are linked by SOW-43. ZeoTutorial adoption remains HELD on the existing evidence predicate; no results were invented and no legacy implementation was restored.

The remaining automated checks continue during this session. The review URLs carry their current machine status; this dated record preserves what was known at filing. All decisions and findings to this point are filed in this SOW chain: yes.
