---
sow: always-on-book-recon
n: 44
schema_rev: 17
project: sovereign-agent
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Hosted CI has the source objects required for exact release verification
  and passes without weakening the verifier
restaufwand: Complete corrected hosted gate and protected review; deployment and classroom
  evidence remain as SOW-43
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: always-on-book-recon SOW-43 hosted verification
---

# SOW-44: Repair hosted source history and preserve falsification evidence

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

## Hosted failure and falsification

This advances SOW-43's pending hosted result. Product CI run 34345730780 failed five receipt tests while 899 tests passed. Every failure encountered commit drift on the first student notebook. The verifier checks git show of release source commit 3ffe4350ff7330bac43d259874789c3b5bf94dea; .github/workflows/ci.yml used checkout without fetch-depth, so that historical object was absent from its shallow checkout.

Hypothesis: missing history, not changed notebook bytes, causes the refusals. Direct evidence: the workflow checkout shape and all five failure traces. Falsifier: the same test bytes should still fail after history is fetched if history is not the cause. Blind spot: a local clone does not itself certify a Linux hosted workflow. Reproduction with a depth-one file-protocol clone produced exactly five failures and two passes. Fetching history in that same checkout, with no worktree or receipt changes, produced seven passes. The canonical instrument tools/stream-instruments/sovereign-agent-release-history-v1.py repeats this comparison and passed at 4baba0a1c051d9d02af552b95a14a5b9c76f3f13.

## Correction

Product commit 4baba0a1c051d9d02af552b95a14a5b9c76f3f13 adds fetch-depth: 0 to the existing checkout step. It changes only .github/workflows/ci.yml. The strict verifier, source runtime, student files, release receipt and site projection remain unchanged. The source pin remains 3ffe4350ff7330bac43d259874789c3b5bf94dea. The full mandatory pre-push gate is running for the correction at this filing; hosted CI must then pass at the new PR head.

Durable failure log and passing canonical shallow/full-history reproduction are in projects/sovereign-agent/evidence/exercise-wave2-ci-history-20260909/, with SHA256 manifest. This correction does not reclassify the original hosted failure as success. Local verification and subsequent hosted verification remain separate facts.

## Remaining gates

Site PR 76 now has green hosted verify, book-contract and social-card-layout checks. The book-contract rerun passed after source delivery, confirming the earlier missing-remote-source diagnosis. Vercel still reports Deployment was blocked. Org PR 662's hosted governance check passed at its previous delivered head; this added record and instrument require the usual changed-governance gate.

PR 94 is the product review surface; PR 76 is its dependent renderer; PR 662 is the durable record. Obtain protected reviews and integrate source before site. Actual classroom observations, measured human author release minutes, visual approval and ZeoTutorial adoption remain held exactly as SOW-43. No human evidence has arrived during the correction.

All decisions and findings to this point are filed in this SOW chain: yes.
