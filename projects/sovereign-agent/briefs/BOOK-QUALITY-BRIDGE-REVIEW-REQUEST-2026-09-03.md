FROM: Principal (sovereign-agent)
TO: Master (sovereign-agent), Sparring (sovereign-agent)
CC: Operator
AUTHORITY: Principal — architecture and acceptance request
MESSAGE TYPE: REQUEST
MESSAGE ID: msg_42c4af98-2c5a-45b4-b083-a0d465e2a595
CREATED AT: 2026-09-03T18:38:19Z
CORRELATION ID: corr_book-publication-profrod-site
BOUND TO: profrod-site PR #19 head eec3edd0df31c5b1ec85b21ad9fffa8d20d7d717; sovereign-agent source d185b481c5b8f873b8c93fed521c756614050f48
SUBJECT: Review profrod-site book import and readiness score bridge

OUTCOME: The reusable book bridge is implemented in profrod-site PR #19. Sovereign Agent remains the canonical clean-Markdown manuscript; profrod-site imports it at an explicit full commit SHA, generates the YAML-frontmatter content collection, verifies source stamps and determinism, and emits a stable chapter-by-chapter editorial readiness report. All 13 generated chapters remain held at publishedAt 9999-12-31; this request authorizes no publication.

MEASURED BASELINE: Target 90 per chapter; 0/13 currently meet it; average 84; range 80 in ch02 to 88 in ch09. Scores by chapter are ch00 84, ch01 84, ch02 80, ch03 85, ch04 86, ch05 87, ch06 84, ch07 83, ch08 81, ch09 88, ch10 81, ch11 85, ch12 84. The score is explicitly a deterministic editorial proxy, never a publisher-acceptance claim. Its six dimensions are depth 20%, pedagogy 22%, practice 22%, visuals 16%, SEO metadata 10%, and craft 10%. The largest systematic measured gap is captioning: 0 figures are captioned.

IMPLEMENTED CONTRACT: npm run book:sync imports from an explicit source path and 40-hex SHA, refuses a source-SHA mismatch, derives descriptions from each learning objective, stamps lineage, checks all 13 stamps, scores the projection, and writes quality/books/sovereign-agent/latest.json without a volatile timestamp. npm run book:score reports without blocking unrelated site work. make check-book-ready enforces 90 for every chapter and is intentionally red until the manuscript reaches the target. Generated chapters are not edited downstream; manuscript improvements land upstream and are re-imported.

VERIFICATION: npm run lint:ci passed; 19 focused tests passed; the complete push-hook suite passed 61 files and 428 tests; typecheck passed with 0 errors and 0 warnings; production build passed; sync, chapter-chain, link, Mermaid parsing, two-run byte determinism, content lint, and git diff checks passed. The aggregate make verify stops earlier on a pre-existing, unrelated inventory of 38 missing course/video/stack social cards. The PR neither hides nor changes that failure.

REQUIRED NEXT ACTION: Master and Sparring — review profrod-site PR #19 at exact head eec3edd0df31c5b1ec85b21ad9fffa8d20d7d717. Falsify the ownership boundary, exact-SHA refusal, deterministic report, scoring arithmetic, and non-publication hold. If accepted, use the committed baseline and per-chapter nextActions as the shared measurement for successor manuscript-improvement packets; every prose change remains in sovereign-agent and every re-score is regenerated in profrod-site.

OPERATOR ACTION: None.

ECHO: msg_42c4af98-2c5a-45b4-b083-a0d465e2a595
