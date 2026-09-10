---
sow: always-on-book-recon
n: 61
schema_rev: 17
project: sovereign-agent
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: make verify and make exercises -> exit0; public named files and ZIPs return200
  and match committed hashes
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: operator 2026-09-10 unique discoverable filenames and ProfRod book and
  community calls to action throughout material
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** DESIGN

Execution model AGENT. Continues SOW60 under the latest operator instruction: uniquely name the teaching files so downloaded/shared artifacts are discoverable, preserve their origin and promote profrod.ai/book and the learner community throughout. Prior product PR99 and org PR670 are verified merged. Product session master/book-distribution-20260910 starts at freshly fetched main ab55e786914fc613f829854e1cf8ad49c3a53c0a in the existing clean product worktree. The existing org filing branch fast-forwarded to freshly fetched main7981335c; no foreign edits are present.

Live inventory: 128 notebook copies and 128 matching Markdown files use unit-a/unit-b basenames, 82 files are README.md, sixteen teaching guides share a name, and three setup files and three download.zip files collide. The canonical active content comprises 64 primary exercise/worked notebooks plus educator copies; 19 chapters still include three explicitly planned additions. User correction is accepted across all active teaching material, not just the notebook extension.

Naming decision: profrod-sovereign-agent plus zero-padded chapter, readable topic, practice letter when relevant and audience/role; Python helpers use the equivalent underscore form. Distinct educator-copy roles avoid basename collisions when all packs are combined. Each asset has a descriptively named start-here document; tiny fixed README gateways remain for GitHub automatic navigation and are excluded from downloads. ZIPs themselves carry book, audience and distribution version. The four directory hierarchy and nineteen-chapter status remain intact. The old archive and pinned published revision remain immutable provenance.

Every active teaching notebook and matching Markdown gets a prominent origin block, full-book/source links, and an explicit ProfRod learner-community invitation; the closing block invites sharing findings and continuing with the book. Other active documents and code assets carry equivalent provenance and calls to action. The public book and home endpoints returned HTTP200 and link to /community; the community endpoint is verified live and leads to Zero Employee Organizations. Use https://profrod.ai/book and https://profrod.ai/community, with the canonical GitHub repository for source, without adding runtime network calls or analytics.

Update all active relative links, registry paths, Python path dependencies, CI and Makefile invocation, packaging and verification together. New successor versions of the versioned verifier/packager preserve the old script bytes. Validate unique basenames in the distributed union, standalone material credit/CTA, answer separation, matching educator content, Markdown notebook parity, local links and deterministic ZIP membership. Execute all primary notebooks fresh and in replay plus handoffs; run textbook examples/checkpoints and the full product gate. Verify public download bytes before updating org issue666. No new runtime dependency, website deployment or claim of human teaching-quality acceptance is included. All decisions/ruling-requests this session are filed in the SOW chain: yes.
