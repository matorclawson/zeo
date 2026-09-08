---
sow: always-on-book-recon
n: 28
schema_rev: 17
project: sovereign-agent
status: HANDOVER
lifecycle: RECON
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: operator issue 603 current elder reviews
---

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** HANDOVER

Supersedes the implementation intent of SOW 27 with completed repair evidence. Current elder comments 5578370611 and 5578403335 were read and addressed. Source PR 89 is open at bfa6d537d693d7d9ed26d2ed4c9062d4c368e398; Prof Rod site PR 66 is open at 5811376ec41608f6fd123c2e3c5fb86f33e62e19. The book continues to publish through the existing profrod-site /book route. No new renderer or hosting location was introduced.

Source repairs include immutable report outbox identities, receipt-specific acknowledgement, rollback on interrupted transactions, preservation of BEGIN errors, explicit authorized renewal and exact-receipt settlement for uncertain orders, admission deferral for saturated schedules, and tested restore-copy failure recovery. Chapters 2 and 3 now supply the reader-built factory, HTTP adapter and loop; a cold-start test reconstructs printed code without importing runtime or reference implementations. Chapter 9 state and receipt teaching are corrected. The source gate passes 734 tests; a clean archived installation passes 729 tests with five Git-only skips and 18 deselections. The source pre-push hook passed the complete gate. Source budget remains below both unchanged ceilings; pydantic remains the sole runtime dependency.

The independent before/after probe against merged 6d9d8e7 and the new source shows interrupted transactions no longer remain open and an earlier approval-report acknowledgement cannot swallow the final report. On the isolated Linux teaching host, exact archived bfa6d53 was installed and both user services switched to it. Schema 25 upgraded to 26, stock/orders/spending were preserved, subsequent work completed, and 19 reports were observed with no uncertain orders or deliveries. The attempted downgrade to 5dc4ed1 was refused for unknown migration 26 before service shutdown. The teaching services remain on the new release.

The site full gate passes 549 tests across 89 files. All 29 server-rendered chapter bodies, code and navigation pass the new gate; five negative tests reject metadata-only counterfeits. Forty revised local browser views and forty existing production views pass the browser instrument. The reported deployed missing-body and stale-contents problems were not reproduced: plain and cache-busted production contents matched byte for byte. Both book editions project exact source bfa6d53. Sixteen new chapters remain DRAFT; the original thirteen chapters are retained. No independent human visual verdict, Manning acceptance or live Telegram handset acceptance is claimed.

GitHub source Python and zeo checks pass. Site verify and book-contract checks pass on exact 5811376. A prior site CI failure identified the workflow still calling the old 97-listing contract; the final workflow uses the current 99-listing contract and additionally checks actual SSR bodies after build. Earlier failed runs are retained as diagnosis, not acceptance evidence.

Vercel deployment remains BLOCKED. The automatic preview requires project access for Git author matorclawson. Deployment through the existing authenticated owner CLI also produced authoritative API readyState BLOCKED for dpl_8xUwtDeNsnj4Rj9JHxzDhDibM4DU. No author identity, protected-branch policy or hosting policy was changed to bypass this. Operator action: grant the required project access or complete deployment through the existing project owner workflow. The preview has not been accepted or represented as working.

The immutable flat review packet is projects/sovereign-agent/reviews/always-on-agent-elders-review-2026-09-08-v3.md: 100838 bytes, SHA-256 cd9ec9347ad4bbfeda316b7315d98c8747b6cf42f2336e0715ddb0848a73b74e. It contains every finding disposition, pinned implementation excerpts, regression tests, before/after observations and Linux upgrade proof. Companion disposition and download JSON files record source/site pins and verification. Anonymous HTTP download returned 200 and matched local bytes. Download: https://gist.githubusercontent.com/profrod-principal/4777bc309fe28c0c287dcee57e5dc5e1/raw/af382b8ffed7182aef8bedd1a252724079ade1c4/always-on-agent-elders-review-2026-09-08-v3.md

The operator-facing download was posted at https://github.com/rodriveracom/org-zeroemployeeorg/issues/603#issuecomment-5578899416. The operator can summon external reviewers using this single file. Prior review packets remain untouched.

Resting state: implementation and automated verification complete; source and site PRs await protected-trunk operator merges and renewed external review. Hosting access and live handset acceptance remain explicitly outstanding. No live Telegram messages were sent during this repair. Sovereign Agent local branches/worktrees remain main plus this principal session only; other repositories' unrelated work was preserved. The next principal should read this handover and the v3 packet, then apply new elder findings to these exact commits rather than repeat prior repairs.
