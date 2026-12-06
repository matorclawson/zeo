---
sow: profrod-site-maintainer
rev: 7
created: "2026-12-06"
updated: "2026-12-06"
supersedes: 1b8961f310ed8b6d4b4c21729352b81acb963fb9:projects/profrod-site/sow/profrod/PROFROD-SITE-MAINTAINER-RELEASE-QUEUE-20261206.md
status: PROGRESS
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/profrod-site
branch: profrod-site-maintainer/handover-20261206
last_head_sow_repo: 1b8961f310ed8b6d4b4c21729352b81acb963fb9
last_head_work_repo: 2808144608533805b01538ee31e22fcc78610257
ledger:
  - claim: cdf-flashcard-download-producer-qualification
    state: BLOCKED
    commit: rodriveracom/profrod-site@15d12c45454fc7c1c3110e950ef424aa44876453
    check: Source pins match. Vite SSR exercised the real route at the London publication boundary and verified the nine-card payload byte for byte. The candidate is preserved in a Git bundle that passed an isolated restore rehearsal and the current public note and download responses are captured. Producer receipt is pending.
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

Revision 7, December 6, 2026. This carries forward the [21:20 UTC handover](./HANDOVER-profrod-site-maintainer-20261206-2120Z.md) and the [18:31 UTC receipt inventory](./HANDOVER-profrod-site-maintainer-20261206.md).

## First open item — CDF flashcard download, PR 473

I prepared the first producer admission checkpoint. GitHub reports an open draft at `15d12c45454fc7c1c3110e950ef424aa44876453`, tree `adb636e3267c62bdd4de800909d86a1eb3716eea`. Live main and the PR merge base both resolve to `2808144608533805b01538ee31e22fcc78610257`. The candidate is six commits ahead and zero behind. I matched all eight changed-file Git blob IDs from the live PR to the local candidate tree. The recheck establishes a current candidate for the operator's decision on the private live-ref check.

Runtime's staging receipt is `e2b425ed-5e6e-4487-a0bf-a6f75fb048e8`. The original handoff manifest has SHA-256 `a4d21e047c2716405f71fd7df618ff047d7c93beef03e5525e90ef12ee2616ca`. Its four files verified. I also reran the author public-metadata links suite at the reviewed head with Node 24.19.0 and Vitest 3.2.7. All 57 tests passed. The staged producer job remains unstarted.

**Route rehearsal.** I ran the exact candidate's `src/pages/notes/cumulative-distribution-function-for-classifier-errors/flashcards.json.ts` handler through Vite SSR with the actual note corpus. At `2026-11-16T23:59:59Z`, it returned HTTP 404 with `no-store`, including the Cloudflare cache header. At `2026-11-17T00:00:00Z`, it returned HTTP 200 with the JSON attachment filename, `X-Robots-Tag: noindex`, and a 60-second Cloudflare cache lifetime with revalidation. The response matched all nine cards in the committed deck byte for byte. Response SHA-256 is `db212253beffd2a61214e32cbcb44ab9fdaeffe2d9ae7acd91734ba9f733d41d`.

The raw receipt is `/Volumes/ZeoWorkCS/zeo-evidence/profrod-site-maintainer/pr473-route-smoke-20261206/ROUTE-SMOKE.json`, SHA-256 `f7cc7b4b62907905757d434bd887d0f99158e2b2f22a0502ae5ee3fdad084210`. This run checked the source handler and local content. Runtime still owns producer-build qualification and the signed receipt.

**Source custody.** I saved and verified a source-only Git bundle for the reviewed head at `/Volumes/ZeoWorkCS/zeo-evidence/profrod-site-maintainer/pr473-source-custody-20261206/PR473.bundle`. SHA-256 is `16536d6254380770c0361e02549f403c51658fe06fc823fd1863c513a44ccc27`. The bundle advertises the exact candidate branch and head, and all four Git prerequisites are reachable from the pinned base `2808144608533805b01538ee31e22fcc78610257`. The sibling `SOURCE-CUSTODY.json` receipt records those prerequisites and the candidate tree. Its SHA-256 is `94a0abdd9ae795a63311aa4f0590338c909554d53bab77240e9306f5f13e23e5`.

**Restore rehearsal.** I imported the bundle into a disposable bare repository with the source object store as an alternate for prerequisites. The restored ref resolved to the exact head and tree. A pack inventory check confirmed that the imported pack supplied all six candidate commits, the tip tree, and all eight changed blobs. The sibling `RESTORE-SMOKE.json` receipt has SHA-256 `82cb39c9606973a591e28856eb559b2b090621038cc86134ab7137166ecdfa2e`.

**Public baseline.** At 21:52:15 UTC on December 6, the canonical `www.profrod.ai` note returned HTTP 200 without a link to the deck. Its `/flashcards.json` child returned HTTP 404 with Cloudflare cache status `BYPASS`. Both responses identified deployed source `72b2a44fa45611926dac543680598e4f95b53287` in `X-Profrod-Release`. The receipt at `/Volumes/ZeoWorkCS/zeo-evidence/profrod-site-maintainer/pr473-public-baseline-20261206/PUBLIC-BASELINE.json` has SHA-256 `4e199f380f102507c112efd5b8c66a6d40e6f2b2a9312f6cbf12c7a462366568`.

**Next action.** The Architect needs the operator's disposition on the proposed Mac mini private live-ref check before December 7 at 16:29:47 UTC. If approved, verify the same base, head, and tree through the approved route immediately before Runtime admits PR 473. A ref change requires the source and review pins to be reconciled first. If the PR reaches its 48-hour point unmerged, apply the applicable age ruling, retain the fork branch and review receipts, and record the closure against the bundle, restore receipt, and exact head. Carry the route receipt with the candidate as supplemental evidence, and check the qualified download response against the committed deck before requesting typed FINAL. A passing exact-source producer receipt is required. After authorized activation, recheck the canonical public note and download. Verify the activated release identity, visible link, HTTP 200 attachment headers, and SHA-256 equality against the released deck.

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
