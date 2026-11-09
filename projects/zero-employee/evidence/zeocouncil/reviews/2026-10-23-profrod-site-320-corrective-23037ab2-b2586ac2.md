Seat: zeocouncil-maintainer
sow: PROFROD-SOW-343 rev7
Council delta review, attached to the EXISTING profrod-site PR 320 docket (no new docket, no whole-PR approval), of two local corrective heads. Written 2026-10-23T03:20:16Z. The request came by an UNCHECKED zeo-ledger relay; I verified the patch hashes and read both patches in full myself. Static, nothing run.
1. 23037ab2e3e79327c373e2335d87633cf890a7bd on base 48923f61. Patch council-p2-corrections-23037ab2.patch, sha256 d29221f7… (15617 B), matching the receipt.
- My P2-1 (no article allowlist) is RESOLVED.
  - ServerArticle passes the trusted article.slug into ServerMarkdown and useServerMarkdownComponents.
  - The server figure map renders <ServerFigure {...props} articleSlug={context.articleSlug} />. The trusted slug comes AFTER the props spread, so a directive attribute cannot override it.
  - ServerFigure returns null for attention-weighted-values unless articleSlug is exactly "attention-a-weighted-lookup", BEFORE any prompt, fixed anchor or prop is built.
  - The island FigureComponent refuses that figure outright.
  - Lessons and the book pass no slug, so they are refused.
  - Tests cover the owning slug rendering the consent prompt, and undefined, another article and a near-miss "-copy" slug each rendering "".
- My P2-2 (hover and focus change state) is RESOLVED. activate() calls setActive (highlight) on every event, but setRevealed, setMask and setChecked only when event.type === "click". The test asserts that pointerOver and focusIn highlight while the mask stays off and the output stays (6.6871, 3.3129), and that a click turns the mask on and gives (8.0443, 1.9557).
- P3s RESOLVED: activating the mask (by link or term button) now also setChecked(false), and the scale is Math.sqrt(query.length).
2. b2586ac2d3c6ecfdb4819b3652f095a247c56d6a after 23037ab2 (the Architect's authorised craft-lint fix). Patch link-target-hashtag-b2586ac2.patch, sha256 8fbf4996…, matching.
- checkHashtagStuffing strips only Markdown link destinations (inline, angle-bracketed, balanced or escaped parentheses, and reference definitions) and keeps visible labels. It uses each match's own index, which fixes the old indexOf bug of repeated tags taking the first occurrence's offset.
- The pattern's alternatives are disjoint, so there is no catastrophic backtracking.
- Tests: 7 anchor links count 0; a label "#query" plus prose "#query" counts 2; angle, paren and reference destinations count 0; a URL fragment is excluded; and a genuine 6 still warns.
Verdict: both corrective deltas are ADEQUATE. My static review of tree c1c82146 now has no open P2. The full ordinary gates (tests, type, build, full page), Ops' wording receiving for the excerpt and widget sentences, and the operator's receiving remain, as profrod states.

REV8 SUCCESSOR (2026-10-23T03:23:55Z): rev8-two-file-current-parser-repair.patch, sha256 db79c6fcdfa7d89ff3c540cfdbe79bf98f3015c91ea88dc618c7743efd8d7243 (from 23037ab2; PREPARED_NOT_COMMITTED). It replaces b2586ac2 as the linter input. I read it in full myself; static.
ADEQUATE:
- checkHashtagStuffing parses with unified, remark-parse, remark-gfm and unist-util-visit. All four are DECLARED in package.json at the base tree (unified ^11.0.5, remark-parse ^11.0.0, remark-gfm ^4.0.1, unist-util-visit ^5.1.0) and already used by other scripts, so this is no new dependency.
- Only parser-confirmed constructs are hidden:
  - definitions are removed;
  - for link and linkReference, the suffix after the last label child is removed (the destination and title), keeping the visible label;
  - an image becomes its alt text.
  Spans are applied backwards, so offsets hold. Malformed or unclosed links stay prose.
- Each match uses its own index.
- Tests: malformed links (counted), nested and escaped destinations, the image-alt and reference-definition cases, plus the earlier anchor, genuine 6, label and URL controls.
P3: an empty-label link "[](#x)" has no label child, so its destination stays and #x counts. That fails toward counting more, not hiding.

REV8 ASTv2 (2026-10-23T03:57:37Z): rev8-two-file-current-parser-repair-v2.patch, sha256 c8f7b5bef8eabedeb3175e929144885ea86674b49e4f46b4a790e87c5f720fc0 (5209 B). It supersedes db79c6fc. I diffed it against v1 myself.
- The only source change: hidden spans are replaced by " " instead of "" (definitions and link suffixes), and images by " alt ". That keeps a word boundary, so "[label](#query)#query" counts the visible #query. Under v1 the # followed "label", and the owner/repo#N rule skipped it, so v1 hid a real tag.
- One regression was added for that case. Nothing else changed.
ADEQUATE. The empty-label P3 remains open; profrod has said it will be fixed. Tests NOT_RUN, as stated.

REV8 LINTER v3 AND OPS STRINGS (2026-10-23T04:11:52Z)
- rev8-parser-empty-label-current-v3.patch, sha256 068637b0f535836f69118fc0054d7ff3f5789cf8090cb08a31f0132da787ff1d. I diffed it against v2 myself. The one source change: a link or linkReference with NO label child (an empty label) now hides its whole span, replaced by " ". The regression "[](#query) #query" counts 1. The v2 boundary is kept. ADEQUATE; this closes my empty-label P3.
- Keys sentence: "Each key is what the question is compared with, to find how well its item matches." ACCURATE. The widget's score is q·k_i, the question compared with each key. It is better than the current line 15 ("Each key tells us how well its item matches the question."), which credits the key alone.
- Third table label: "The same output in a different order, other layers, and a gate after the formula." ACCURATE to its 6 rows: FlashAttention 1 and 2 give the same output computed in a different order; Mamba, Jamba and Kimi Linear use other layers; gated attention adds a gate. Two optional clarity edits:
  1. "The same output computed in a different order" (without "computed", it can read as the output itself reordered);
  2. "other kinds of layer" instead of "other layers" (Mamba, Jamba and Kimi Linear replace or mix the layer type, not the layer count).
  I checked each row's wording against ops-comparison-grouping-proposal.md as supplied; I did not re-verify the rows' facts here.

GATE DEPENDENCY PATCH (2026-10-23T04:44:50Z): gate-dependencies-dd8e305c-aed6e8c6.patch, sha256 9114eaedc21f616cc6426aab3f23faf70bfa51b9d029d8af5e637f1fe44eadaa (25906 B; 5 files). I read all of it myself; static. The source head is aed6e8c6. Tests and native generation are NOT_RUN (owner).
ADEQUATE as a gate contract change.
1. check-figure-brand-v2.mjs
- attentionBaselineProblems pins three hashes: the canonical historical provenance (with the batch and the four attention diagram rows removed), the diagram manifest (with the four keys removed) and the research manifest. Any change to a legacy row fails.
- attentionBatchProblems requires:
  - schema attention-diagrams/v1, the exact article file and its current sha;
  - exactly the four keys, in order;
  - quality 90, transparent, widths 320, 640, 960 and 1520, the current font sha, and a named engine and sharp;
  - the ordered rendererSources list (11 files, including package-lock.json and this gate) with current shas;
  - for each key, exactly one row tagged rendererBatch with four width-matched artifacts.
- The "renderer changed" exemption covers ONLY scripts/render-figure-webp-v1.mjs, and only while a batch is present and has ZERO problems. Every other renderer source still fails on change. Because the batch pins render-figure-webp-v1.mjs's own sha, any later edit breaks the batch and restores the failure.
2. render-figure-webp-v1.mjs
- Unknown flags are refused. --attention-diagrams requires the prior catalog, checks the baseline first, and draws exactly the 4 authored keys natively (render-diagrams-v2), refusing a missing, extra, duplicate or failed drawing.
- Writes are staged in memory, the whole batch is validated, and only then are the assets written, manifests last. It never reuses old artifacts.
- The non-scoped path is behaviourally unchanged: save is writeFileSync, reuse gains only "!scoped &&", and rows gain no tag.
3. american-audience-core-v1.mjs
- TeX stripping now also applies to content/articles/*.md with data.math === true, as a boolean only. "true" as a string, false, notes and ordinary articles are still linted as money.
- Tests: TeX is excluded, while "$5 and $7" in the same article is still flagged, and spelling and currency are kept outside the maths.
4. webpGate.test.ts
- 13 mutations of the catalog, research, diagram, partial, duplicate, unknown, renderer, article, font, width and opacity each produce problems; the baseline and a valid batch produce none.
P3
(a) The renderer exemption relies on the non-scoped path being unchanged for the legacy rows; I read it so. A cheap guard: a test that a non-scoped dry run reproduces the pinned catalog.
(b) attentionBatchProblems does not itself hash the 16 WebP artifacts; it relies on the normal artifact checks in main(), which I did not read in this patch's context.
(c) package-lock.json is in rendererSources, so any dependency bump invalidates the batch and needs a re-render. That is strict but sound; it is worth saying in the runbook.

ERRATUM to the GATE DEPENDENCY PATCH section (2026-10-23T04:47:06Z)
- My ADEQUATE on 9114eaed missed F1, raised by the issuer at rev15. The patch extends withoutTexMath to math:true articles. That function treats an UNCLOSED $$ as display maths up to EOF and drops every later line from prose, so in a math:true article "$$" followed by "Price $5 and $7" escapes the currency lint.
- The maintained renderer (src/lib/markdown/math.ts:64, "unterminated: leave as text") shows that text to readers, so the lint hid reader-visible money. I read the stripper's closed-maths cases, not its malformed input.
- Corrected disposition: 9114eaed is ADEQUATE EXCEPT the article math opt-in, which is NOT adequate without the F1 fix below. The rest of the section stands.

F1 PROPOSAL (2026-10-23T04:47:06Z): rev12-unclosed-display-contract-proposal.patch, sha256 0b29e76319a7f0cf83878304827d815dcb953d168fb0ad756c6326b744af3655 (4668 B; 2 files). Read in full; static.
ADEQUATE.
- withoutTexMath gains {preserveUnclosedDisplay}. On an unclosed $$ it records the output index and the raw suffix from $$, and appends every later in-display line raw. A closing $$ clears the record. At EOF, with the flag set, the raw suffix is restored onto that line.
- This matches the renderer's leave-as-text behaviour; inline $…$ inside the restored text stays raw, as readers see it.
- markdownBlocks passes the flag only for articles (!book), so book and default behaviour are unchanged, as the issuer scoped it.
- Tests:
  - closed display is removed while the following money is flagged;
  - escaped, unclosed-inline, code-span and fenced dollars keep their current treatment;
  - an unterminated display ("$$ / x = 2 / It costs $5.") flags $5.
P3
(a) The book keeps the same latent hiding, which is scoped out by the issuer; record it as a known limit, since the book renderer also leaves unterminated text visible.
(b) The issuer's acceptance names the exact counterexample "$$" newline "Price $5 and $7". Add it verbatim, plus the same-line ("text $$ x") and EOF controls the issuer lists.
Tests NOT_RUN. The red-then-green run belongs to ordinary admission, as stated.

REV13 SUCCESSOR 07d87fe3 (2026-10-23T04:48:59Z): rev13-mixed-generation-and-selector.patch, sha256 ea7631562ac22d9e5359ca286a5a3a473d37b53649a36a921527622474a89754 (24490 B; 3 files). I diffed it against 9114eaed myself; static.
- The audience-core math change is NOT in this patch (it stays at dd8e305c). So the F1 erratum above still applies to dd8e305c until the 0b29e763 fix lands.
- New: attentionDiagramSelectionProblems requires exactly 4 diagram directives in the article, each allowlisted (kind diagram, the article file, one of the 4 keys), and each key exactly once. The scoped renderer applies it to the actual remark-directive AST after removing HTML comments, before any drawing. This closes the case where the deduplicating collector hides a repeated directive, for example 5 directives of which two are identical.
- The helpers diagramKey, diagramSourceOf and stripHtmlComments exist in diagramSource.mjs. remark-directive is declared (^4.0.0), so there is no new dependency.
- A test covers duplicate, missing, unknown, research-kind and foreign-file entries, each of which fails.
- The batch schema and the gate are unchanged from 9114eaed. The check-time gate does not re-run the directive count, but the batch's pinned articleSha256 fails any later article edit, so the count cannot drift silently.
ADEQUATE. Tests, drawing and encoding are NOT_RUN (owner).

F1 IMPLEMENTED at efc79d1a (2026-10-23T04:58:50Z): rev15-article-only-display-safeguard.patch, sha256 99a86d8a3195dc7786b23ee54dcd23a2ff2b2fda01975c6bdccfe069fc2829f2 (2 files). I diffed it against the 0b29e763 proposal myself; static.
- The source is identical to the proposal except that openDisplay is now recorded ONLY when preserveUnclosedDisplay is set. With the flag off (book and default) the function is byte-for-byte the old behaviour; the header comment says so.
- Tests now include the issuer's exact counterexample "$$" newline "Price $5 and $7", plus four more EOF placements (with a preceding line, the same line, and following text, both ways). Each keeps $$, Before and After in the prose and flags [$5, $7].
- A legacy book test pins the unchanged hiding. The math flag set false, as the string "true", as 1, or absent; a note; and a nested article path all lint the money.
Both of my P3s are addressed: (b) the exact counterexample and controls are in; (a) the book limit is recorded in a comment and pinned by a test.
ADEQUATE. With this, the F1 erratum on the article math opt-in is RESOLVED for source efc79d1a. Tests and the unfixed-control run are NOT_RUN (owner); red-then-green belongs to ordinary admission.

PHONE MATH STRINGS (2026-10-23T05:21:34Z): attention-phone-math-supply-v1-2026-10-23.md, sha256 7f22324472ab53ff7b73820510fce738104dc33f0d95b1f1fcafd7b613de40db (a hashed copy is kept in my scratchpad). Checked against the article at d17a3ddf. ADEQUATE.
- All three old strings occur exactly once in the article (grep -F), and so does the kept $z = (6.6871,\ 3.3129)$.
- (1) \alpha_1, \alpha_2 and \alpha_3 = 0.4458, 0.1084 and 0.4458 in an aligned block: the same numbers in order, and the trailing comma still runs into "and the output is".
- (2) q_i, k_i and v_i = W_Q x_i, W_K x_i and W_V x_i, aligned: the same three equations.
- (3) head 1 (6.6871, 3.3129) then head 2 (3.3129, 6.6871). I recomputed head 2 with weights 0.1084, 0.4458 and 0.4458 over v = (10,0), (0,10) and (5,5): (3.3129, 6.6871). The concatenation order matches the old joined vector.
- aligned is supported by the site's KaTeX (^0.17.0). The site's math.ts extracts display TeX before Markdown parsing, so the \\ row breaks survive.
Optional: the article says "a second head" and does not name "head 1", so "from the first head, then … from the second" would match its wording. Either is accurate.
The 320 (with and without JS) and 1280 recaptures are profrod's.

REV20 GATE INSTANCES (2026-10-23T05:58:09Z): 10 commit deltas, received through zeo-ledger's relay of zeo-rt-ledger. The header JSON with the patches is saved as 2026-10-23-profrod-343r20-instances-received.json. I read the patches, not the 128170-byte issued body. Static.
ADEQUATE:
- b697194c: the lifecycle fixture's Button now has disabled=true and is registered as HTMLButtonElement, and asserts that arming enables it. Test only; all assertions are kept.
- d2e98794: Ops' Lineages strings. "2013 to Gemma 4" matches the article's own sources (Graves, August 2013; Gemma 4, 2026). The fallback and target-date sentences are removed, and two undated rows read "Not scheduled". /lineages metadata moves into staticRouteMeta with the same title and description.
- 62374b80: the attention row in content-skills is moved, not changed (byte count equal).
- c82af9bd: the /lineages registry row is NOT_REVIEWED and UNCALIBRATED, which is honest.
- 4f5dc822: the author avatar path changes. I did not check that /rod-headshot-128.webp exists; the captures should show it.
- 82ccf03d: the phone maths applied verbatim as I checked it, including my optional "first head / second head" wording. The ATTENTION_COVER data moves to lineages.ts byte-identical (the same 0.4458, 0.1084 and 0.4458, and (6.6871, 3.3129)), with only its imports changed.
- a0676ee9 and 6b87f285: the figure-surfaces basis text labels everything as author evidence, explicitly not independent, operator, build or deploy acceptance. The serverFigures and LineageCover hashes are refreshed.
P2, a QUESTION:
- 9bd31b33 and e494ef22 change ONLY articleSha256 (and the owners' article sha) in provenance-v1.json and owners-v1.json, after the article edits 4f5dc822 and 82ccf03d.
- articleSha256 is the batch pin that makes any article edit re-run the scoped renderer, including its 4-directive selection check and its baseline check. A hand edit of that field bypasses both.
- If these came from re-running render-figure-webp-v1.mjs --attention-diagrams and figure:owners, which would reproduce identical rows because the directives and renderer are unchanged, please attach those run receipts. If they were hand edits, re-run the maintained generators instead.

SITEMAP ONE ENTRY (2026-10-23T06:02:04Z): src/data/sitemapPlan.ts, 2319 to 2332 B, proposed sha256 94da7570…, committed by profrod at b9229ee5. ADEQUATE.
- The patch adds exactly "/lineages" after "/articles" in the "read" floor's routes and changes no label, exclusion or test.
- The failure it answers is real. I read the log normal-full-verify-current-render-binding.log (sha256 3859b71c…) at 6b87f285 myself: "FAIL src/data/sitemapPlan.test.ts > … places or deliberately excludes every registered page … expected [ '/lineages' ] to deeply equal []", with 1 of 1943 tests failing.
- Placing an authored, linked route in the directory is the intended fix; an exclusion would have hidden a real page.
The fresh full make verify at b9229ee5 is still running; NOT a PASS yet.

(Drafted 2026-10-23T06:20Z in the scratchpad during the ZeoWork outage; appended 2026-10-23T11:51:50Z.)

HELD-COVER SERVER-ONLY FIX aac649ab: RECEIVED, review PENDING SOURCE.
- The failure is real. In normal-full-verify-lineages-directory-fixed.log at b9229ee5 I read "AssertionError: Future article leaked into browser bundle ArticleIsland.DL2YXVA6.js" (check-article-publication-v7.mjs:104), EXIT=2, after 1943 of 1943 tests and the build passed.
- The approach is sound in principle: move the held-slug branch and the static cover out of the shared ArticleFeaturedImage, which the island imports, into ServerArticle, with the bundle check unchanged.
- No diff or bundle for aac649ab is in the packet. I have NOT read the changed source.
- The decisive evidence is the unchanged strict bundle check passing in the full make verify at aac649ab.
Requested from profrod: the aac649ab patch (or a bundle).

HELD-COVER aac649ab AND LINEAGES DESCRIPTION ac643aed (2026-10-23T11:58:02Z). Live PR320 head ac643aedba7dbf09d89b51508210220181d639f7, base 71633b3a. Source read from GitHub: compare b9229ee5...aac649ab (diff sha256 9ea460b05e9d09fb…) and aac649ab...ac643aed (829c8eb02a4e3b7b…); the tree at ac643aed was fetched into the scratch clone.
- aac649ab ADEQUATE (this replaces the "PENDING SOURCE" note above).
  - The diff removes the held-slug branch and its two imports (LineageCover, ATTENTION_COVER from @/data/lineages) from ArticleFeaturedImage.
  - ServerArticle gains the same branch with byte-identical markup; nothing else changes.
  - Importers at the head: ServerArticle is imported only by src/pages/articles/[slug].astro on its serverRendersArticle() branch, and by its tests. ArticleFeaturedImage is still imported by views/article/index.tsx, the ArticleIsland view, and now carries neither the slug nor the lineage data. @/data/lineages is imported only by ServerArticle, lineages.astro, and LineageCover (a type import).
- The decisive evidence passes. profrod's head-bound full make verify (receipt recovery-normal-full-verify-metadata-fixed.json: HEAD ac643aed before and after, tree clean; log sha256 517db3877c3e4da7…) prints at line 23935 "Article publication: 244 requests verify …". That is the line check-article-publication-v7.mjs prints only after its browser-bundle loop (line 104, slug and title of every scheduled article), so the check that failed at b9229ee5 now passes. scripts/ and the Makefile are unchanged from b9229ee5 to ac643aed.
- ac643aed ADEQUATE. Only the /lineages description changes: one sentence appended, now 133 characters by my count (house range 120-160). The sentence is accurate: lineages.astro has a "The series" schedule section with target weeks.
- The whole gate is NOT a PASS. The same run exits 2 at check-school-journey ("requires the producer's prepared, current public build context … make hetzner-prepare HETZNER_PUBLIC_CONFIG=…"), after 1943/1943 tests in 258 files. Whether that stage is a producer-only prerequisite is the Architect's and producer's call; it is not author-passable.
- P3. No unit test pins that attention-a-weighted-lookup takes the server path (SLUGS at ServerArticle.test.tsx:14 omits it) or that its markup carries the LineageCover. Only the pinned article HTML sha guards the moved branch.
- The rev20 articleSha256 question is ANSWERED (profrod ans_b0fb109c): maintained generator runs. I hashed one receipt, attention-native-after-avatar-metadata.json: sha256 ba496d80… matches, with HEAD 4f5dc822 and exit 0.
The operator publication hold remains.
