---
sow: book-exercise-wave2-projection
n: 1
schema_rev: 17
project: profrod-site
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: make verify and make check-book-sync pass against the committed Sovereign
  Agent source and the existing exercise route exposes all 32 notebooks
restaufwand: Project source commit, run site gates, inspect rendered resource and
  preserve review branch
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/profrod-site
requested_by: always-on-book-recon#40
---

# SOW-01: Project the complete book exercise companion

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** DESIGN

## Problem and scope

The Sovereign Agent successor instruction includes maintaining the existing book publication surface. The old exercise resource lists only the pilot; the thirteen remaining bundles need one source-pinned projection. This stream changes only generated book projection files and their derived report. It uses the existing sync-book-v3 instrument and existing always-on-exercises route.

## Ground and execution

Fresh origin/main is a8a528ad1bbde915589a49ec782b7602a27bcdf9. The worktree /Users/rodbot/code/profrodai/worktrees/profrod-site-sa-wave2-20260909 is isolated on principal/sa-wave2-20260909. Dependencies are restored from the existing lockfile with npm ci; no package is added. The source remains owned by profrodai/sovereign-agent.

## Acceptance

Project the verified source commit with make sync-book. Run make verify and the source-drift check against that commit. Inspect the resource output for all 32 notebook links and retain a mobile render for operator judgment. Static gates do not certify visual quality or classroom outcomes. Preserve the work in a reviewable branch and report deployment separately.

All decisions and findings in this stream are recorded here: yes.
