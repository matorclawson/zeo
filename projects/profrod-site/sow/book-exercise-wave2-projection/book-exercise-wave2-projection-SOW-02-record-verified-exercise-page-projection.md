---
sow: book-exercise-wave2-projection
n: 2
schema_rev: 17
project: profrod-site
status: HELD
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Canonical full-book exercise projection passes make verify and browser
  checks, then receives review and deployment
restaufwand: Protected review and merge after Sovereign Agent source; operator visual
  approval and deployment verification
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/profrod-site
requested_by: book-exercise-wave2-projection SOW-01 and operator implementation directive
---

# SOW-02: Record verified exercise page projection

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

## Delivery and source

PR https://github.com/rodriveracom/profrod-site/pull/76 contains commit f1f8f03f3bbfe16dbd1ef6b818115556d60d836b on principal/sa-wave2-20260909. The remote branch resolves to that commit. The renderer projects both canonical book editions from Sovereign Agent 3ffe4350ff7330bac43d259874789c3b5bf94dea. The exercise page now carries 32 unique commit-pinned notebook links and their Markdown companions across all sixteen chapters. DRAFT and UNREVIEWED remain explicit. No renderer algorithm changed.

The inherited Chapter 9 epigraph expectation failed because the canonical opening now contains a longer exercise link. Its first clause exceeds the existing 320-character rule. The test now requires the resulting null epigraph and checks that exact cause; the renderer remains unchanged.

## Evidence

make verify completed at exit zero: 636 tests in 100 files, lint, typecheck, production build, publication, reader, discovery, budget and content-readiness gates. make check-book-sync matched both editions to the source commit. Existing lockfile dependencies were installed with npm ci; no new dependency was introduced.

Durable logs, browser observations, screenshots and SHA256 manifest are in projects/profrod-site/evidence/book-exercise-wave2-20260909/. The canonical browser instrument is tools/stream-instruments/sovereign-agent-exercise-page-browser-v2.mjs, proven against f1f8f03f3bbfe16dbd1ef6b818115556d60d836b. Run it from the site worktree against its built dist with CHROME_PATH pointing to an installed Chromium executable. Both 375px and 1280px views passed link inventory, viewport bounds and consent-dismissal checks. Screenshots are operator-review artifacts, not human visual approval.

The first temporary screenshot check ran before delayed consent hydration and captured an overlay. The corrected check waits for hydration before dismissing consent and verifies no consent banner remains. Canonical v1 subsequently failed syntax because its added provenance header displaced the shebang; v2 retains the shebang first and is the only passing canonical version. The failed version is retained as history, not accepted proof.

## Resting disposition

Implementation and local verification are complete. Merge the Sovereign Agent source branch first, then obtain site review and merge PR 76. Deployment and the live rendered page have not been verified. Operator question for the attached 375px and 1280px table captures: are the exercise rows readable and the download links discoverable?

Classroom observations and measured human author time remain outside the renderer's evidence. This SOW makes no ZeoTutorial adoption or learning-effectiveness claim. All decisions and findings to this point are filed in this SOW chain: yes.
