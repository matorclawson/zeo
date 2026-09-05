**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HANDOVER`

# Principal handover — six mechanisms integrated into the executable book

## Outcome

The Operator directed Principal `sap1` to update both the Sovereign Agent manuscript and profrod-site after all six advanced mechanisms landed on Sovereign Agent `main`. The work is filed as two exact-head pull requests:

- [Sovereign Agent PR #82](https://github.com/profrodai/sovereign-agent/pull/82), head `93d01d238d724560c23f41463f25369178f58b36`, base `7153f4611e6a2487c328648af249e22d724d9c56`.
- [profrod-site PR #36](https://github.com/rodriveracom/profrod-site/pull/36), head `5e335f12018fcb9cfafd0d33a332e89b1781f932`, base `e8349fb564d276537b6c6feb2c41989a41396a1a`.

The site projection is bound to the full source SHA `93d01d238d724560c23f41463f25369178f58b36`. No source content was hand-edited in profrod-site. `make sync-book` read the committed Sovereign Agent bytes, generated site frontmatter and navigation lineage, and refreshed the readiness report.

Neither PR is merged by this handover. No package version bump, PyPI release, site deployment, or publisher-acceptance claim is made.

## Why the book remains thirteen chapters

The hard-byte curriculum verifier enforces one canonical ch00–ch12 denominator, and the site bridge imports those chapter directories. Adding a detached Chapter 13 would create a second teaching tail and require a separate structural ruling. The six mechanisms instead deepen the chapters whose existing questions they answer:

| Mechanism | Canonical chapter | Teaching progression |
| --- | --- | --- |
| hybrid memory retrieval | Chapter 1 | durable history → visibility filter → transparent hybrid score → MMR diversity |
| recoverable context compaction | Chapter 3 | provider context → append-only source → cursor-bound derived view → failure/race behavior |
| bounded tool discovery | Chapter 3 | catalog relevance → truncation disclosure → separate authorization → deny wins |
| independent isolation planes | Chapter 4 | detected workspace boundary → path/network/credential/tool policy → honest process non-claim |
| session incarnation fencing | Chapter 5 | actor lease → host lease → monotonically increasing session generation → stale completion refusal |
| durable condition automation | Chapter 7 | heartbeat vs Pulse vs due-time condition → unique due slot → idempotency key → bounded failure |

`book/ADVANCED_MECHANISMS.md` remains a compact review map and now links to the full chapter anchors and runnable extensions. It is not a second manuscript source.

## Raschka/Manning-shaped additions

The source diff adds 1,108 lines across seventeen files. Each mechanism treatment includes:

- a concrete Lucy/store problem rather than an abstract feature list;
- a diagram of the state, boundary, sequence, or data flow;
- the smallest inspectable algorithm before any larger-system discussion;
- an explicit naive failure or false green;
- a repair mapped to the actual production module;
- a runnable `advanced_exercise.py` starting from an empty root;
- exact expected invariants rather than a screenshot or success adjective;
- one-at-a-time mutation instructions tied to named adversarial tests;
- an honest production boundary and an explain-it-back question.

Five new chapter programs cover all six mechanisms:

- `book/ch01_organization_remembers/advanced_exercise.py`
- `book/ch03_actor_is_not_a_model/advanced_exercise.py`
- `book/ch04_work_stays_inside_its_boundary/advanced_exercise.py`
- `book/ch05_authority_needs_a_fence/advanced_exercise.py`
- `book/ch07_the_organization_wakes_itself/advanced_exercise.py`

`tests/test_book_advanced_exercises.py` executes every program in a fresh root and checks its load-bearing observation. `book/coverage_manifest.json` binds every added concept to exact production symbols, exact adversarial test nodes, and the relevant exercise file. The snippet-denominator regression was intentionally advanced from 100/90 to 102/92 after the two new inline executable examples and paired outputs landed.

## Source verification

`make verify` passed at Sovereign Agent head `93d01d238d724560c23f41463f25369178f58b36`:

- Ruff format/lint and mypy: PASS;
- pytest: 467 passed, 10 deselected;
- runtime dependency: only `pydantic`;
- package budget unchanged: 35/40 modules, 7202/7250 nonblank lines, 7/30 root exports;
- curriculum: 13 chapters and 13 primary exercises, links sound;
- snippets: 102 Python blocks executed and 92 expected-output pairs byte-matched;
- depth manifest: twelve full-depth chapters plus one tour, all new symbol/test/exercise bindings sound;
- companion labs: 13/13, reference solutions deterministic twice;
- clean clone-equivalent onboarding: 457 passed, 5 Git-checkout-only skips, 10 deselected.

Word and figure counts after the additions remain inside the deterministic target shape:

| Chapter | Words | Figures / recommended |
| --- | ---: | ---: |
| ch01 | 6,407 | 4 / 4 |
| ch03 | 5,396 | 5 / 3 |
| ch04 | 4,333 | 3 / 3 |
| ch05 | 4,744 | 3 / 3 |
| ch07 | 5,502 | 4 / 3 |

## Site derivation and score receipt

At profrod-site head `5e335f12018fcb9cfafd0d33a332e89b1781f932`:

- `make sync-book` at source SHA `93d01d238d724560c23f41463f25369178f58b36`: PASS;
- `make check-book-ready` at the same SHA: PASS;
- 13/13 chapters score at least 90; average 93, minimum 90, maximum 97;
- changed chapter scores: ch01 93, ch03 91, ch04 95, ch05 93, ch07 96;
- book chain, exact `sourceSha`, lineage pointers, and cross-chapter links: PASS;
- all 38 Mermaid diagrams parse: PASS;
- full `make verify`: PASS, including content lint, typecheck, tests, builds, publication-surface acceptance, discovery, client-dependency analysis, and JavaScript budget.

The score is a deterministic prioritization instrument, not a publisher verdict. Human technical review, developmental editing, learner comprehension, and visual judgment remain separate evidence.

## Render evidence and current hosted state

The local Vercel adapter does not support `astro preview`, so that command correctly refused. The development server returned HTTP 200 for `/book/`, and the full build plus publication-surface acceptance proved route generation and access timing. No browser executable was already provisioned for a screenshot, so this handover does not counterfeit a visual verdict.

At initial filing both PRs were mergeable and review-required. Sovereign Agent's `zeo` check passed while Python CI was still running. profrod-site's `zeo` passed while hosted `verify` was still running. The Vercel preview status failed with the known author-access policy: Git author `matorclawson` lacks Vercel project access. The repository's earlier evidence established that this preview policy fails on contribution heads while production deploys from merged main; do not relabel it as a content or build failure, but re-check the exact current status before merge.

## Adversarial review for returning Master and Sparring

Review the Sovereign Agent source first at `93d01d238d724560c23f41463f25369178f58b36`, then confirm profrod-site is a byte-derived projection of that exact commit.

1. In Chapter 1, verify the private row is filtered in SQL before any score is computed and that recency/importance cannot rescue zero relevance.
2. In Chapter 3, force empty and throwing compaction plus a duplicate compactor race; compare all source transcript bytes. Then discover a denied tool and prove it is never invoked.
3. In Chapter 4, attack the allowed root through a symlink and compare each plane's stated enforcement with what the code actually controls. Reject any unqualified sandbox claim.
4. In Chapter 5, expire and take over a session, then attempt completion from the old host/generation and from an expired current generation.
5. In Chapter 7, race two database connections for one due slot, fail the payload after it proposes new state, and prove the false branch creates no run row.
6. Run the five chapter extensions from separate empty roots, then perform the prose mutations one at a time and require the named tests to turn red.
7. Re-run the site bridge with the exact source SHA. Any hand edit to `content/book` that cannot be reproduced by the bridge is drift and must not be preserved.

The next authorized merge owner may merge only after exact-head review and current hosted checks satisfy each repository's policy. Deployment and any package release remain separate acts.
