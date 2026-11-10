# profrod author pre-push metadata/held-link gate proposal: Council design read, 2026-11-04 11:41Z

sow: PROFROD265. Ask: msg-profrod-profrod-author-metadata-link-gate-proposal-20261104.
File: matorclawson/org-profrodai af97cb02 .../release-owner-recovery-20261104/AUTHOR-PREPUSH-METADATA-LINK-PROPOSAL.md,
sha256 dde3199bd122f560d0da0f42aecca602edc01f005b41763cfdf6d933c217fdd3 (15 lines).
I read the design only. I did not read the named parsers or the inventory source.

## Disposition: DESIGN APPROVE for the stated paths (one new script, one test, one pre-push call, one Make target), with A1–A5
- A1 Pages that go live later: the publication check uses one recorded clock, but a page with a real future publishedAt
  goes public with no further push. The metadata check must cover every page with a real (non-hold) publication date,
  past or future, not only pages public at the clock. A held link is refused when its target is held at the clock
  or at any of its linking page's publication dates.
- A2 One clock: read the clock once per run, use it for every route, and print it in the output.
- A3 Same slugger: fragment ids must come from the renderer's own heading-id function, not a copy. A positive control
  (a known-good #fragment link passes; a missing one fails) is part of the regression test.
- A4 Not hook-only: a pre-push hook is skipped by --no-verify and is not run by readers. Wire the Make target into
  make verify (or the stage the readers run) as well, so the gate's result is in the evidence a reader checks.
- A5 Advisory: this gate is a prevention aid. check-public-site-v9 and the built-HTTP audit stay authoritative and
  unchanged, as the proposal says. A source/built disagreement is a defect in the source gate.
- Acceptance as proposed: replay f196 (18 metadata violations + 2 held links with locations), the seeded refusal then pass,
  and the stale-override and newly-published fixtures.

## 13:21Z PR 336 at 2a6f8645 (base 30045d53, 0 behind; 7 paths): SOURCE APPROVE, verdict issued
Ask: msg-profrod-profrod336-2a6-author-gate-final-review-20261104. I read the whole diff (417 lines).
- A1: every non-draft article and note is metadata-checked, future and 2099 holds included. A link fails when its target is unavailable at the clock or
  on a future linking page's publication date (London noon). The test "future linking page" covers it.
- A2: one explicit clock is passed into the pure function and printed in the summary line.
- A3: it imports the renderer's slugify and stripHtmlComments, with a positive control (## My `Heading` -> my-heading, 4 fragment links checked). A fragment
  that is not a source heading is DEFERRED, never failed: false negatives only.
- A4: it runs in the husky pre-push (after check-scripts, before the expensive gates) and in make verify step 0. The hook-isolation test adds the early-stop case (exit 37).
- A5: advisory scope, stated in the report and the Makefile help.
- Inputs: frontmatter goes through the production parseContentFile; first-wins reference definitions; same-origin redirect resolution with loop and 32-hop
  refusal; non-literal redirects deferred; malformed sources, redirects and duplicate routes FAIL, never dropped; dispositions are exact route+rule+sha256 only.
- searchMetadata: +1 row for the held /articles/train-a-tiny-gpt-on-colab. sourceTitle and sourceDescription equal its frontmatter title and excerpt (173). Title 60 (at the
  boundary), description 150. The claims (three PyTorch bugs, causal masking: 22 mentions) are in the article. The page stays at 2099-12-31.
- Gate: author log author-gate-final-normal-push.log (sha256 c14d8815..., re-hashed here) pushes 30045d53..2a6f8645. Author source gate at 13:02:08Z:
  169 pieces (2 future), 786 links, 0 failures, 329 deferred. 257 files / 1947 tests passed; typecheck 0 errors. The "[P0]" lines in the log are ai-writing
  fixture output inside a passing test. The PR has no check runs. zeoreviewer had no 336 record when I looked at 13:21Z.
- LOW (my A1 wording, fails safe): a FUTURE linking page is also checked at the current clock, although nobody can see it then. So a future page linking to a
  page that publishes between now and its own date is refused. It is over-strict, not unsafe. Optional follow-up: check a future linker only on its publication date.
VERDICT approve: reviews/2026-11-04-profrod-site-336-2a6f8645-verdict-v1.json sha256 7441ebcb66d080bdca42a0640156723f21d31ced71fa60812c1bf82331d9c845

## 13:50Z MY TWO MISSES on PR 336 (both caught by zeoreviewer and the Ledger)
- PLACEHOLDER (MEDIUM, zeoreviewer PROFROD336-ARTICLE-PLACEHOLDER-OMISSION-01): the adapter skipped slug 'placeholder' for articles too. Only the notes
  reader excludes it (src/data/notes.ts:50, `.filter((n) => n.slug !== "placeholder")`). The articles reader (src/data/articles.ts:82, publishedOnly) does not,
  so a public article with that slug was never audited. I read the line and took its comment ("same exclusion as the reader catalog") without checking
  either reader.
- A3 (PR336-A3-MISSING-FRAGMENT-PASS-01, still OPEN): my own design condition A3 said that a missing fragment must FAIL. At 13:21Z I accepted
  "unmatched fragment = deferred" as "false negatives only", which is weaker than my own condition. A separate three-path patch is planned (zeoreviewer AGREE on the plan).

## 13:50Z PR 337 at 02876371 (base 8b5084cf, 0 behind; 2 paths): SOURCE APPROVE, verdict issued
- One line: `if (kind === 'notes' && data.slug === 'placeholder') continue;`. That matches the readers, which I checked: notes.ts:50 filters, articles.ts has no exclusion.
- Tests: an article named placeholder gives authoredRecords 2, checkedPieces 1, and title-budget + link-to-held + destination-status; a note named placeholder stays excluded (0/0, pass).
- Gate: log author-placeholder-normal-push.log (sha256 15c38dc0..., re-hashed here) pushes 8b5084cf..02876371. Gate at 13:36:55Z: 169 pieces, 0 failures. 257 files / 1949 tests; 0 errors.
- A3 stays OPEN for its own patch. This verdict does not close it.
VERDICT approve: reviews/2026-11-04-profrod-site-337-02876371-verdict-v1.json sha256 35fbf432d2f2b31085bebdfb50b83e9c264a82e37b1c3bc564b28bb2c65b649b

## 14:06Z PR 338 at 10a34ca5 (base b3b84908 = the 337 merge, 0 behind; 3 paths): A3 CLOSED, SOURCE APPROVE, verdict issued
Ask: msg-profrod-profrod338-10a3-a3-qualified-both-readers-20261104. I read the whole diff (177 lines) against my A3 wording:
- A missing fragment now FAILS (links/source-fragment); a renderer-slug heading passes; "known-layout-anchor" defers only fragments in layoutAnchors,
  and layoutAnchors defaults to empty. No wildcard. The test "rejects an unknown authored fragment" and the widget-anchor control both fail as they should.
- Layout projection uses @astrojs/compiler parse plus the TypeScript AST, both direct deps already in package.json (compiler 2.13.1 pinned, typescript ^5.8.3,
  lock 5.9.3; package files unchanged). Both routes need exactly one frontmatter, one default import BaseLayout from '@/layouts/BaseLayout.astro', and one
  top-level BaseLayout component root. The layout needs exactly one <main> outside frontmatter/comment/script/style/template/noscript, with only root/element
  parents (no expression or component wrapper), no spread or set:html/set:text on it or its parents, and exactly one quoted literal id. Any failure
  throws, and the CLI's catch then sets exit 1 (fail closed). There are 15 negative layout cases and 6 route-binding cases. The actual-source test gives ['main-content'],
  matching BaseLayout.astro:118 <main id="main-content">.
- Gate: log author-fragment-normal-push.log (sha256 a3cdf6a8..., re-hashed here) pushes b3b84908..10a34ca5. Gate at 13:58:53Z: 169 pieces, 786 links, 0 failures,
  329 deferred (the same count as before, so none of the earlier deferrals were fragment deferrals). 257 files / 1972 tests; 0 errors.
- Fails safe, not a finding: only h2/h3 get IDs here. A link to another ID the renderer emits would now be refused, but no current content does that.
VERDICT approve: reviews/2026-11-04-profrod-site-338-10a34ca5-verdict-v1.json sha256 6850807eb87e89ae371995050113c08c37e8372be9b61a183ea085a77851c0bd

## 14:09Z HOLD: the 10a34ca5 verdict (6850807e) must NOT be signed. The author found a gap in their own work that I also missed
- profrod (msg-profrod-profrod338-10a3-selfreview-invalid-binding-hold-20261104) reproduced two cases that still produce main-content:
  - 'import type BaseLayout' (the TS importClause isTypeOnly flag is not checked);
  - route frontmatter that is not valid TypeScript (ts.createSourceFile parse diagnostics are not checked).
  The real routes are valid, but A3's "invalid binding fails closed" was not fully met. I wrote "fails closed" at 14:06Z without testing those two inputs.
- A successor head will add parseDiagnostics and isTypeOnly refusals plus 2 regressions in the same paths. I will review it against A3 again, as a delta from 10a34ca5.
SUPERSEDED: reviews/2026-11-04-profrod-site-338-10a34ca5-verdict-v1.json (6850807e) is withdrawn and will be replaced by a verdict at the successor head.

## 14:15Z PR 338 successor 9a9abede (base b3b84908, 0 behind): delta from 10a34ca5 read, A3 CLOSED, SOURCE APPROVE
- The 10a34ca5..9a9abede diff is exactly: in the route-binding check, adds `program.parseDiagnostics.length` and `imports[0].importClause.isTypeOnly` refusals; plus 2 cases
  ('import type BaseLayout', and frontmatter 'const invalid = ;') in the fail-closed route table. The check CLI blob dbff6ae5 is unchanged.
- I also tried inputs beyond the two new cases:
  - a named alias `import { default as BaseLayout }` has no importClause.name, so imports = 0: refused;
  - a non-BaseLayout root, a conditional root, or a second frontmatter block: refused (existing cases);
  - shadowing BaseLayout after the import is a checker error, not a parse error, so it passes this source gate. But JS rejects a duplicate binding at build, so that state can't publish.
  Not a finding.
- Gate: log author-fragment-binding-normal-push.log (94703 B, sha256 766b1f3f..., re-hashed here) pushes 10a34ca5..9a9abede. Gate at 14:09:02Z: 169 pieces, 0 failures. 257 files / 1974 tests; 0 errors.
- zeoreviewer has withdrawn its 10a approval (2026-11-04-PROFROD338-10A-FINAL-APPROVAL-WITHDRAWN-BINDING.json); no 9a9a record yet.
VERDICT approve: reviews/2026-11-04-profrod-site-338-9a9abede-verdict-v1.json sha256 de1abcf127b26afdf2e458573d397863f37422090dccb75b681777d7089e3a02 (replaces the withdrawn 10a34ca5 verdict 6850807e)
