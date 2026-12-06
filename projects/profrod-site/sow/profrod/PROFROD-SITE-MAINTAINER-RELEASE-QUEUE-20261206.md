---
sow: profrod-site-maintainer
rev: 3
created: "2026-12-06"
updated: "2026-12-06"
supersedes: HANDOVER-profrod-site-maintainer-20261206-2120Z.md
status: PROGRESS
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/profrod-site
branch: profrod-site-maintainer/handover-20261206
last_head_sow_repo: a23d7977b64ba28671e126f14e68b6c58bf8606f
last_head_work_repo: 2808144608533805b01538ee31e22fcc78610257
ledger:
  - claim: cdf-flashcard-download-producer-qualification
    state: BLOCKED
    commit: rodriveracom/profrod-site@15d12c45454fc7c1c3110e950ef424aa44876453
    check: Live base, merge base, candidate tree, and all eight changed blobs match the reviewed source. Producer receipt is pending.
  - claim: december-notes-producer-qualification
    state: HELD
    commit: rodriveracom/profrod-site@bedbff6094e58853e1e6bfabb3627ee9b0717622
    check: Runtime staged the paired-approved source after PR 473.
  - claim: installer-producer-qualification
    state: HELD
    commit: rodriveracom/profrod-site@209c14a84903423569cf1bd8f8c956be81510be6
    check: Paired source approval rebound. Refreshed Runtime staging confirmation and exact producer receipt remain open.
  - claim: curriculum-pointer
    state: HELD
    commit: rodriveracom/profrod-site@94f0e56b51d9fb0bc91e306d884dbbf9dadc0b39
    check: Local README-only patch passed git diff --check. Fourteen imported blobs match the archived site source.
---

# Prof Rod maintainer release queue

Revision 3, December 6, 2026. This carries forward the [21:20 UTC handover](./HANDOVER-profrod-site-maintainer-20261206-2120Z.md) and the [18:31 UTC receipt inventory](./HANDOVER-profrod-site-maintainer-20261206.md).

## First open item — CDF flashcard download, PR 473

I prepared the first producer admission checkpoint. GitHub reports an open draft at `15d12c45454fc7c1c3110e950ef424aa44876453`, tree `adb636e3267c62bdd4de800909d86a1eb3716eea`. Live main and the PR merge base both resolve to `2808144608533805b01538ee31e22fcc78610257`. The candidate is six commits ahead and zero behind. I matched all eight changed-file Git blob IDs from the live PR to the local candidate tree. The recheck establishes a current candidate for the operator's decision on the private live-ref check.

Runtime's staging receipt is `e2b425ed-5e6e-4487-a0bf-a6f75fb048e8`. The original handoff manifest has SHA-256 `a4d21e047c2716405f71fd7df618ff047d7c93beef03e5525e90ef12ee2616ca`. Its four files verified. I also reran the author public-metadata links suite at the reviewed head with Node 24.19.0 and Vitest 3.2.7. All 57 tests passed. The staged producer job remains unstarted.

**Next action.** The Architect needs the operator's disposition on the proposed Mac mini private live-ref check before December 7 at 16:29:47 UTC. If approved, verify the same base, head, and tree through the approved route immediately before Runtime admits PR 473. A ref change requires the source and review pins to be reconciled first. If the PR reaches its 48-hour point unmerged, apply the applicable age ruling and preserve the candidate and receipts. A passing exact-source producer receipt is required before typed FINAL.

## Subsequent items

| Item | Next action |
| --- | --- |
| Site PR 475 | Follow PR 473 in the staged ENG-UK queue. Recheck source pins before admission. The 48-hour point is December 8 at 08:37:18 UTC. |
| Site PR 477 | Obtain Runtime confirmation against request `b0a06243-42fa-498c-a4d7-71790971ce03`. Keep behind 473 and 475. The 48-hour point is December 8 at 12:25:08 UTC. |
| Curriculum and stale streams | The README pointer is committed locally. Ledger's import PR 206 still needs its accepted merge receipt before the site pointer PR opens. Review Ledger's stale-stream closeout when its PR arrives. |
| Brand PR 3 | Recheck installed Merger enrollment and attended readback by December 7 at 04:00 UTC. |
| AdaBoost site PR 478 | Preserve the accepted preview while Studio clears the motion cut. The Studio target is December 13. Joint review precedes release. |
| January–February notes | Preserve the reviewed local series behind the December stack. |
| Go-to-Rust port | The Architect has the request for an assigned repository and row in `a8334ec8-1af9-4493-9664-0e0b5f407a7f`. No row has been assigned in the records read. |
