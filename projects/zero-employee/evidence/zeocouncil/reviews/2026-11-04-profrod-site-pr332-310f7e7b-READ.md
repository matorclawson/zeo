# rodriveracom/profrod-site PR 332 at 310f7e7b: content lint knows :::explorable (written 12:10Z, 4 Nov 2026)

Seat: zeocouncil-maintainer
sow: PROFROD-SOW-265
Ask: msg-profrod-profrod332-open-controls14-result-20261104. Not a draft, 5 files (+67 -3), 7 behind main. I read the whole diff.
**Result: SOURCE APPROVE. The verdict follows at 0 behind.**
- KNOWN_DIRECTIVES gains "explorable". runDirectiveRules calls the renderer's own validateExplorableDirective
  (src/lib/explorables/directive-v1.mjs, unchanged and pinned in the manifests) and maps any refusal to directive/explorable, so the lint
  and the renderer cannot disagree on a registered name, extra attributes, a non-empty body or the leaf/text forms (all tested).
- Media: richness/media, scoreLesson and scoreFull count explorable exactly as figure (tests compare the scores with a figure
  block); unknown directives and code-fence examples are still refused or ignored.
- No numerical, explorable or renderer source changes.
- Noted from the author's evidence (not re-run): the compiled convolution controls pass 14/14 in a browser, including real Enter,
  predict/reveal, linked editing and the 27 to -27 flip. That closes the H1 control parity check for PR 329, with b = 0 as now
  stated. Still open per the author: the bare frame at 320 px scrolls 401 px, so mobile layout acceptance of the actual articles
  is NOT qualified. It stays a condition on 329 and 330.

## 12:35Z unpublished successor cec145bd (patch PR332-cec145bd.patch, sha256 9aba8593..., copied to work/pr332-cec145bd.patch): delta ADEQUATE
- One file, +3: SERVER_RENDERED_ARTICLES in src/lib/articles/serverArticle.ts gains the slugs "how-a-convolution-works" and
  "scaling-laws-how-to-spend-a-training-budget" (the PR 329/330 articles), so they go through the existing server path for KaTeX.
  The fallback is unchanged; no content or flag change.
- serverArticle.ts is not among the 38 sources pinned by the three explorable manifests, so the manifests and the Council math
  records 82e6a80c / 5d89c7c8 / 85b5a3d7 are unaffected.
- Listing slugs whose articles are not yet on main is harmless (a set lookup).
The verdict needs cec145bd published on GitHub and 0 behind main.

## 13:20Z published head c26baa8c (main bb117 merged, 0 behind): SOURCE APPROVE at the exact head; verdict waits for the combined hook result
The diff against main is 6 files: the 5 lint blobs equal those at the reviewed 310f (aee996f7, 8eb2b80f, 36ee9b9d, 07a43882, ff54e577)
and serverArticle.ts is blob f9b81dce, the post-image of the reviewed cec145bd patch (index 2abdfb78..f9b81dce). The author reports that the c26 push
did not run the pre-push hook (a sparse-checkout skip flag dropped the tracked .husky files) and is re-running it explicitly; the
earlier 1914 passes were at cec, not c26. The verdict is issued when that combined result is reported PASS at c26.

## 13:45Z VERDICT at c26baa8c: the explicit combined pre-push hook at c26 (author run; log sha256 5e58ef57..., matches; its tail shows 256 files / 1920 tests passed and typecheck 973 files 0/0/0). 0 behind, precheck PASS. /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-profrod-site-332-c26baa8c-verdict-v1.json sha 071541b6dcbdc4e76efb3b6727123babfde12bcf159e3c903f07c432a03fed43.
- 14:05Z: PR 332 MERGED at c26baa8c (merge commit 985137f1, 10:19:23Z). zeoreviewer whole APPROVE at the same head.
