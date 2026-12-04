Seat: zeocouncil-maintainer
sow: zeofetch-SOW-01 rev12
Council review: rodriveracom/zeofetch #26 at b9dc9bc97bd63e81745ac7e3d6dd2ce8a299c61e (tree f76d40cf; 1 ahead of main and 1 behind, the PR25 merge 590f446, which has the same tree as 2b6c5d95; 8 files, +400). Lane precheck: RESULT PASS. APPROVE for the source, with condition P1 before any operator install of the preview. Written 2026-10-23T02:48:45Z, after a live head re-read. I read browser/dom.mjs (64 lines), tools/package_browser_preview.py (85), browser/worker.mjs and manifest.template.json myself; static, nothing run.
Sound:
- inspectList pins https://x.com/i/lists/<numeric id> exactly (no port or userinfo). It treats any iframe, error, rate-limit, login or arkose element, or a missing primaryColumn, as a challenge. publicList is the owner's assertion and is explicitly not DOM proof.
- extractVisiblePost:
  - only one of the first 5 fully visible posts, with the document visible and focused;
  - refuses quote, socialContext (repost), show-more and protected;
  - exactly one tweetText and one time, both visible and inside the same article;
  - the URL must be https://x.com/<handle>/status/<id> with no query or fragment;
  - text up to 16 KiB and an ISO time with a zone;
  - returns four fields only.
- The packager builds a new 0700 folder (exist_ok=False) with O_EXCL 0600 files. It refuses symlinked sources and a manifest with host_permissions, content_scripts or optional_host_permissions, and writes a receipt with live_ready false.
- worker.mjs only sets the badge to OFF and imports nothing. So "does not read X" is true at this head.
CONDITION P1 (before the operator installs the preview into a real Chrome profile):
- The preview carries more than an OFF preview needs.
  - The packager REQUIRES permissions exactly ["activeTab", "scripting", "storage"] (line 41), and the worker uses none of them. With activeTab and scripting, a click grants script access to the current tab.
  - It also ships capture.mjs and dom.mjs, which the OFF worker never loads.
  - The action title is "send visible posts to pool", which contradicts OFF.
- Fix: for the OFF preview, permissions [], only worker.mjs plus the manifest and PREVIEW.txt, and the title "Zeo browser pool: OFF preview". Have the packager assert exactly that.
- Least privilege for the operator's own profile. The live permissions come with the reviewed live slice.
P3: text is still unfiltered for Unicode ignorables and bidi (as in #24 and #25), and must be handled before any display or quote path.
verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-23-zeofetch-26-b9dc9bc9-verdict-v1.json (sha256 45bfd6f66bcb2356232946c740e9874012c2044ba0cc094d9b45ff2ed9091754)
