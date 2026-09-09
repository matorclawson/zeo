---
sow: always-on-book-recon
n: 38
schema_rev: 17
project: sovereign-agent
status: FINDING
lifecycle: RECON
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: The durable direction names the current sixteen-chapter Chapter 3
  and prevents implementation against the legacy chapter numbering.
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: always-on-book-recon#37 implementation reconciliation
---

# SOW-38: Correct successor chapter identity

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

## Problem

The v3 elder direction correctly selected Chapters 1, 3 and 9, then described the legacy thirteen-chapter Chapter 3, “The actor is not the model.” The live always-on `BOOK.json` identifies Chapter 3 as “Build the model and tool loop.” Implementing the prose as written would violate the selected current-edition sequence.

## Desired invariant

Every numbered exercise reference resolves against the current sixteen-chapter edition. Chapter 3 practices the bounded model/tool loop. Actor identity remains material for its actual destination and is not silently deleted.

## Approach

`projects/sovereign-agent/reviews/exercises-companion-elders-direction-2026-09-09-v4.md` supersedes v3 and changes only the Chapter 3 identity and bundle specification. Unit A constructs and connects the call/cost admission decision. Unit B breaks failure accounting and termination, then applies a novel call-limit holdout. Chapter 1 and Chapter 9 remain unchanged.

## Done when

The v4 file and this SOW pass `zeo doctor` and `make verify`, land in org PR 645, and are delivered through a new immutable flat Markdown link in issues 603 and 639. Sovereign Agent Chapter 3 implementation follows that corrected contract.

All decisions and findings from this session are filed in the SOW chain: yes.
