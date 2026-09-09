---
sow: release-0100
n: 6
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Versioned release passes full gates, TestPyPI and PyPI exact-version smoke
  checks, tag and GitHub release exist, and maintained resources migrate and pass
  their full gate
restaufwand: 1
sow_repo: example-org/org
work_repo: example-org/zeocore
requested_by: operator new PyPI release and full sovereign-agent-resources update
  2026-09-09
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

Advances SOW05 with completed implementation and actual external gates. Annotated v0.10.0 is pushed at c5b0de9753512bb422334ffc685c4e67a56b0f0a. Production Actions34302583929 has successful verify/build jobs but pypi publication is waiting. GitHub pending_deployments names rodriveracom as required reviewer and current_user_can_approve=false. No self-approval or environment bypass attempted. Operator must approve that existing deployment; after it publishes, require smoke and GitHub release and independently verify real index artifacts before the guarded resources migration.

MkDocs Material implementation is committed and pushed at1d7a9670496bf2e4e0e74b84a0eb55be298e9930 in source PR64. Existing guides remain canonical, with the entire prior learning hub preserved at docs/learning-path.md. Virtual root guides retain edit links and route links to site pages or actual source. The docs group is isolated from the Google Docs extra. Main-only Actions uses non-forced gh-pages publication and explicitly requests a Pages build, then waits for the matching commit; official GitHub docs say workflow-token pushes do not trigger Pages builds themselves. Publication settings must be legacy gh-pages root, matching the inspected live Zeocreator configuration.

Full make verify passed4026 tests,4 skips,17 warnings,90.26% coverage and strict MkDocs build. Six routing tests execute in the docs-only workflow and full gate. First gate failed on a duplicate test module basename, then the file was renamed and full gate passed. A separate fresh docs-only venv proves no provider SDK is needed for site generation. Independent HTML traversal checked50 pages and8535 internal links/anchors, zero failures. Chromium screenshot/DOM checks cover desktop,390px mobile with no horizontal overflow, actual search returning14 HubSpot documents and dark-mode toggle. Initial browser search instrument omitted keyup, the actual trigger used by Material; corrected with a real keyboard event, after which results rendered. First mobile screenshot raced a site rebuild and captured a directory listing; the corrected rendered screenshot is zcp3-mkdocs-mobile-v2.png. No operator aesthetic acceptance claimed.

Initial mkdocs gh-deploy passed strict build and normal full pre-push gate and created remote gh-pages. Tool success alone is not publication: API creation of Pages returned404; current repository permissions say push=true,admin=false,maintain=false. Existing Pages GET also returns404. Operator needs Settings → Pages → Deploy from a branch → gh-pages → root. Do not claim the public site live until Pages deployment and public HTTP/browser checks pass. Source PR64's Documentation and zeo checks pass; full source CI is still running at the time of filing.

Complete flat Markdown review packet is at projects/zeocore/reviews/mkdocs-pages-review-1d7a9670-v1-20260909.md, org commit6562a35d9847ae7f843dfffc5c696ae61558fa61.65 records,1605132 bytes,SHA256cc579f442e438907a2ec946e4d096754ac139d464510918cac006e58cfc64c3b. Uploaded Git blob downloaded and compared byte-for-byte. Issue651 has download link, PR64, exact environment approval and Pages setup instructions. Earlier release/resources packet remains canonical for that scope; no ZIP.

Resources remain on1190216 with prepared edits restored after Supabase PR14 integration. Stashbdfb58432a54ee52e094ef54c5f75d7992d6ef22 remains a backup. Notion PR16 is still open and preserved. Do not migrate before real PyPI0.10 exists or falsely label the new lab as0.9-compatible. After publication use make migrate PACKAGE=zeocore VERSION=0.10.0; update candidate wording and actual verification metadata; run all10 resources via make verify STRICT=1 KEEP_GOING=1; retain immutable Creator0.9 contract; submit one full resources PR and then close superseded Notion PR16. Protected source PR64 acceptance remains independent of initial authorized gh-pages publication. All decisions are in this chain; the remaining gates are GitHub permissions and Operator acceptance, not missing implementation.
