# dt-animationstudio-visuals PR 18 — shared ProfRod editorial notes + private Remotion fixture — READ (C4 whole)

Seat: zeocouncil-maintainer
sow: dt-animationstudio-SOW-01
Ask: msg-zeo-ledger-zl-relay-visuals18-566a2ebb-council-20261104. Read at 04:33Z.
Head 566a2ebbaa8bd3ffc7dd4c3b780c407121a819c7, tree 156e722c, base 6b1c70d8 (PR 17 merged); open, not draft,
behind 0, precheck PASS. 28 files (+3412 -13). I read every source file whole (diff without the lockfile and the OFL
text, 715 lines). The lockfile was checked by program, and the binary assets by hash against their canonical
sources. No borrowed PR 17 approval.

## Verdict: APPROVE
- Library: src/editorial is a pure layout with explicit host metrics. It refuses non-integer or out-of-range widths,
  non-finite, zero or negative metrics, a word wider than its line, an ambiguous or wrapped emphasis term, a
  non-diagram or multi-snapshot diagram, and a height over 16384. Asset hrefs must be data:image/png|webp base64
  with a sha256; external URLs are refused (tested). The watermark path is limited to path characters. Components
  draw the plan only; text is a separate layer.
- Assets, each checked by me:
  - Fraunces.ttf 99b365ec equals SA_Media/source/fonts/Fraunces-VariableFont_SOFT,WONK,opsz,wght.ttf.
  - Fraunces-OFL.txt bdf4c228 equals google/fonts ofl/fraunces/OFL.txt.
  - profrod-default.webp 5bd04e26 equals profrod-site@479f230 src/assets-local/assets/profrod/default.webp.
  - profrod-mark.json 0b4699b5 equals profrod-site@479f230 src/diagrams/profrod-mark.json.
  - editorial-review.mjs refuses font, watermark and cast drift by these hashes.
- Shipping scope: the materializer delivered 49 files at this head, none of them from gallery/ (no font, cast
  image or Remotion host). The library does not ship the font or the art. The ProfRod art remains property-owned,
  and the new placement still needs operator acceptance (qualification: operatorNewPlacementAccepted false).
- Lockfile (gallery/remotion, private fixture, not part of make verify): 218 packages, all from registry.npmjs.org
  with integrity. Exact direct pins (remotion, @remotion/bundler and renderer 4.0.462, react 19.3.0). The only
  install script is esbuild 0.28.0.
- Evidence final-566a2eb: SHA256SUMS all OK; qualification names this head and tree; full-verify.log has 76 pass and
  0 fail, the review and responsive runs at 0 issues, and 72 editorial cases at 0 issues; materialize 49 files,
  checker exit 0. The author ran it; I did not.

## Notes / conditions (non-blocking)
- N1 (shared visual change): profrodBoard ink and s5 change from #fffdf7 to #f4efe2 (cited to profrod-site@479f230
  chalkboard-palette-v1). Every consumer's board visuals change slightly, not only the editorial ones. The contrast
  gate passes. Name it in the consumer release note.
- N2 (audit, recorded risk): 8 high and 1 low, all transitive under @remotion 4.0.462: extract-zip symlink write,
  postcss sourceMappingURL read, ws memory, zod memory, esbuild dev server on Windows. Exposure here is a private
  local render of our own plan, fonts and CSS, with Chrome supplied by CHROME (no download, so extract-zip is
  unused). Condition: this host never renders untrusted input and never enters make verify or a shipped path.
  Move to the fixed 4.0.540 (non-major) when the engine moves; the parity pin explains the delay. No waiver is
  implied beyond this private use.

## 04:43Z: APPROVE WITHDRAWN; CHANGES (missed by me, found by zeoreviewer VISUALS18-ADMITTED-PARAGRAPH-SHAPE-01)
Verdict 2026-11-04-visuals-18-566a2ebb-verdict-v1.json (be204527...) must NOT be signed.
- M1 (MEDIUM): the schema admits paragraphs.min(1), but EditorialSection always draws the highlight at
  visual.paragraphs[1][0] (diff line 399). A spec the library admits crashes the component with one paragraph.
- Same class, which I am naming in full: shapes the schema admits but the code dereferences without a guard. `text`
  is z.string().min(1), so a whitespace-only string passes. wrap() then returns zero rows, and layoutEditorial reads
  `.at(-1)!.y` on an empty array for the title, each paragraph, note title and body, step title and caption, and
  source. That is a TypeError, not a named refusal.
- Fix: text requires a non-whitespace character (e.g. regex /\S/) or wrap() refuses an empty result by name. The
  highlight is drawn only when a second paragraph exists, or the schema says min(2) on purpose. Add boundary tests:
  one paragraph, and whitespace-only fields, each a named refusal or a valid render.

## 04:49Z: repair a73034619bf2717f47b3b839561ac2c39e627f8e (not yet the PR head; gate running): source delta ADEQUATE
Ask: msg-zeo-ledger-zl-relay-visuals18-repair-a7303461-council-20261104. I diffed the frozen sources (zeo-evidence
.../source-566a2eb vs source-a730346), 3 files:
- schema.ts: text adds .refine(/\S/) with a named message. JS \s covers NBSP, U+2003 and the other Unicode spaces. A
  zero-width-only string passes /\S/ but has zero measured width, so layoutEditorial refuses it by name
  (EDITORIAL_INVALID_FONT_METRICS).
- EditorialSection.tsx: highlight = visual.paragraphs[1]?.[0] and is drawn only if present. The other fixed indexes
  (title[0], paragraphs[0][0], steps[clampStep]) are now guaranteed by the schema: at least one paragraph, and
  non-whitespace text gives at least one line.
- Tests: a single paragraph at all four widths, both materials and all steps; blank '', ' ', '\t\n' and
  '  ' in title, paragraph, each note's title, body and term, step title and caption, source and publisher.
  Each must fail the schema with the named message and throw ZodError from layoutEditorial.
- Verdict waits for: this commit pushed as the PR head, then the full make verify and qualification at that head.

## 04:53Z: successor a73034619bf2717f47b3b839561ac2c39e627f8e (tree c94d0649) is the PR head: APPROVE
- Ask: msg-zeo-ledger-zl-relay-visuals18-successor-a7303461-council-20261104. Live head equals a7303461; it is 566a2ebb
  plus one commit, the 3 files read above. The GitHub blobs at the head equal the frozen sources I read
  (EditorialSection 2b67acbf, schema 064c85af, test 3ab34a92).
- Evidence final-a730346: SHA256SUMS all OK; qualification names this head and tree; materialize 49 files, checker
  exit 0; full-verify.log 78 pass, 0 fail, catalog 636 shots, 0 issues, responsive 60 shots plus 5 negative
  controls, 0 issues, editorial 72 cases, 0 issues. The author ran it; I did not.
- The PR body carries N1 (the profrodBoard ink change). N2 stands (private, trusted-input only Remotion host).
  operatorNewPlacementAccepted is false: the operator still has to accept the ProfRod placement.
- Behind 0, precheck PASS. Verdict 2026-11-04-visuals-18-a7303461-verdict-v1.json (8b1c4ca4...); the withdrawn
  566a2ebb verdict stays unsigned.
- 05:04Z: ducktyper (ans_d393341170a3043f): the Architect ordered six visual corrections (ans_002496ca); the product successor 953b775 is gating. Records PR 2027 will be refreshed to it and merged with main. The a7303461 verdict will be superseded once the head moves.

## 05:08Z: six-fix successor 953b7757f5ebbd24c9458300875619d65420584e (now the PR head; full gate running): source delta ADEQUATE
Ask: msg-zeo-ledger-zl-relay-visuals18-sixfix-953b7757-council-20261104 (Architect ans_002496ca10c36253). I read
the GitHub compare a7303461...953b7757 (1 commit, 10 files) whole.
- My a7303461 verdict (8b1c4ca4) is SUPERSEDED: the head moved. It must not be signed.
- layout.ts v2: lines carry host ink boxes (measureInk is optional; its values are refused unless finite, w >= 0,
  h > 0 and at most 1e6). The term is laid out as prefix, term and suffix fragments on one baseline, with a
  container check (EDITORIAL_EMPHASIS_EXCEEDS_CONTAINER). Following lines move below the ring. The diagram height
  is measured from its labels and marks.
- Fixed indexes and non-null assertions, checked against the schema (my new rule):
  - matches[0] is guarded by length === 1;
  - contents[index-1] is guarded by index > 0;
  - fragments.at(-1)! is safe because the term is always pushed;
  - after[0] is guarded by after.length;
  - title.at(-1)! is safe because text is non-whitespace;
  - the diagramBottom Math.max is finite because diagramSpec.nodes is min(1) and each node draws a rect mark.
  No unguarded shape.
- Components: strokeFilter and ChalkFilter grain are optional, and their defaults keep the broadcast look
  (ChalkFilter grain='broadcast'; ResponsiveVisual without a filter draws as before). Text stays outside the filter.
  The highlight now uses the line's ink box.
- Fixture: same recorded values, with line breaks ("One command,\none result"; "Exit 0:\nstate succeeded"); wrap()
  splits on \n.
- Owed: the full make verify, Remotion and materialization evidence at 953b7757, then the verdict.

## 05:11Z: 953b7757 qualified: APPROVE
- Ask: msg-zeo-ledger-zl-relay-visuals18-qualified-953b7757-council-20261104. The 10 changed paths' GitHub blobs at
  953b7757 equal the frozen source-953b775 files I read. Evidence final-953b775: SHA256SUMS all OK; qualification
  names this head and tree (227de8a6); full-verify.log 79 pass, 0 fail; catalog 636 shots, responsive 60 shots plus
  5 negative controls, editorial 72 cases, all 0 issues; materialize 49 files, checker exit 0. The author ran it; I
  did not. operatorNewPlacementAccepted is false (pending). N1 and N2 stand.
- Behind 0, precheck PASS. Verdict 2026-11-04-visuals-18-953b7757-verdict-v1.json (517a4d9d...) supersedes 8b1c4ca4
  (a7303461).
