# Doorbells inventory map — part 4 of 4

sow: dt-animationstudio-SOW-01

Ordered source segment of the completed 97-row inventory. Read the dated index first. Original source bytes below are preserved; historical peer reports retain their own cutoff. No installed command or source permission is inferred.

| property | deliverable, in plain words | where it is published | who makes it today (seat) | repos and commands used today, in order | brand files or assets used | required inputs | checks before publication | known failures, with dates | does one command do it end to end today (yes or no, and which) |
|---|---|---|---|---|---|---|---|---|---|
| UNKNOWN mapping: requested zeroemployee.org; source Sovereign Agents | Website pages, homepage and landing pages | Source canonical sovereignagents.co; live deployment UNKNOWN | zeroemployee source maintainer; current publisher UNKNOWN | S; edit src/pages and components then available checks/build/preview; deploy UNKNOWN | B | Page copy, routes, metadata, assets; no universal page input schema observed | Available S checks; production/brand acceptance UNKNOWN | 28 Oct: source/requested-property mismatch observed; no live incident established | No verified end-to-end command; npm run build stops at build |
| Same unresolved mapping | Articles | content/articles; source /articles routes; live UNKNOWN | Current author/publisher UNKNOWN | S; Markdown collection -> Content Collections in Vite -> site build; deploy UNKNOWN | B plus image and author avatar fields | slug, category, title, excerpt, readTime, views, image, author name/avatar, publishedAt, Markdown; tags/keyTakeaways optional | Strict collection schema; S available; editorial/brand publication checks UNKNOWN | UNKNOWN | No verified end-to-end command |
| Same unresolved mapping | Courses and individual lessons | content/courses; source /courses; live UNKNOWN | Current author/publisher UNKNOWN | S; _course.md and lessons/*.md -> collection -> React site; deploy UNKNOWN | B plus course image/color/instructor avatar | Course id/slug/title/descriptions/level/duration/lesson/student/rating fields, image/color/isPremium/instructor; lesson id/moduleId/courseSlug/title/duration/type/isPreview/Markdown; quiz/video/code conditional | Strict schemas; quiz options min2 and nonnegative answer index; S available; actual publication checks UNKNOWN | UNKNOWN | No verified end-to-end command |
| Same unresolved mapping | Video listings, chapters and transcripts | content/videos; source /videos; external video host UNKNOWN | Current video producer/editor UNKNOWN | S for metadata/transcript only; filming/editing/upload commands UNKNOWN | B plus thumbnail/host avatar | slug/title/description/thumbnail/videoUrl/duration/views/publishedAt/category/host name/avatar/role; transcript Markdown; optional chapters/tags default empty | Strict collection schema; S available; media/brand review UNKNOWN | UNKNOWN | No verified end-to-end command; site does not establish video authoring |
| Same unresolved mapping | Short social notes and platform copy | Schema content/notes; no current files observed; external channels UNKNOWN | UNKNOWN | Schema supports Markdown plus linkedinVersion/xVersion; S; social publication tool UNKNOWN | B; optional media field | slug/title/publishedAt/Markdown; optional media/canonicalUrl/platform variants; tags default empty | Strict schema; S available; external checks UNKNOWN | UNKNOWN; schema presence is not delivered content | No verified end-to-end command |
| Same unresolved mapping | Workflow guides and example configurations | content/workflows; source /lab; live UNKNOWN | Current guide author UNKNOWN | S; Markdown -> collection -> site; execution of guide templates UNKNOWN | B plus author avatar | title/description/category/difficulty/vramRequired/estimatedTime/author name/avatar/Markdown; optional templates/config/video; steps/tools/requirements default empty | Strict schema; S available; guide execution and publication checks UNKNOWN | UNKNOWN | No verified end-to-end command |
| Same unresolved mapping | Tool catalogue and stack-builder recommendations | content/stack and content/config; source /stack and /stack-builder; live UNKNOWN | Current curator UNKNOWN | S; Markdown/YAML collections -> site; deploy UNKNOWN | B and catalogue emoji | Tool slug/name/category/tagline/emoji/difficulty/Markdown; recommendation id/title/emoji/tagline/description/hardware minimum+recommended/runner/models/UI/installCommands/nextSteps; config schemas in content-collections.ts | Strict schema; nonempty recommendation models/installCommands/nextSteps; S available; install recipe validation UNKNOWN | UNKNOWN | No verified end-to-end command |
| Same unresolved mapping | Job listings | content/jobs; source /jobs; application links external; live UNKNOWN | Current curator UNKNOWN | S; Markdown -> collection -> site; application publisher UNKNOWN | B plus optional companyLogo | id/slug/title/company/location/type/applyUrl/postedAt/Markdown; salary/logo optional; tags default empty | Strict schema; S available; job/link verification UNKNOWN | UNKNOWN | No verified end-to-end command |
| Same unresolved mapping | Social sharing preview and site icons | public/og-image.png, favicons and index/PageMeta metadata; live UNKNOWN | zeroemployee source maintainer; image designer UNKNOWN | Edit static assets/metadata -> S -> deploy UNKNOWN; image renderer UNKNOWN | B; index.html declares 1200x630 OG PNG | Title/description/canonical path, OG image and icon assets | Metadata code inspected; brand/phone-size/image-generation validation UNKNOWN | 28 Oct: canonical/brand mapping unresolved | No verified end-to-end command |
| Same unresolved mapping | Newsletter signup, contact, course/community/advisory lead capture | Browser posts to Kit form 9079592; downstream publication/send UNKNOWN | Site source zeroemployee; Kit account operator UNKNOWN | AuthModal/useContactForm -> browser fetch to app.kit.com/forms/9079592/subscriptions; not a newsletter authoring CLI | B; Mator component in AuthModal | Signup email and terms; intent/page/source/tag; optional course id/name or advisory fields. Contact passes name/email/subject/message | Auth checks terms and email containing @; contact browser validation depends on form. Both fetch with no-cors; server acceptance UNKNOWN | 28 Oct static limitation: resolved opaque fetch can show success without proving Kit accepted; no delivery failure observed | No verified end-to-end newsletter command; browser form only |
| UNKNOWN historical homepage property (175–178) | Previously delivered homepage source/preview | Existing checkpoint names canonical 1d114669; actual current property/deploy UNKNOWN | zeroemployee bounded contribution; release owner UNKNOWN | Historical source/preview route not reconstructed here; current command sequence UNKNOWN | UNKNOWN | UNKNOWN | Existing checkpoint records source/preview shipped; present release checks UNKNOWN | UNKNOWN | UNKNOWN; no verified command |
| UNKNOWN historical newsletter property (56g; separate private Rasa workflow) | Newsletter fixture and source contribution | Existing checkpoint records owner PR70 merged; private downstream workflow UNKNOWN | zeroemployee fixture/source contribution; newsletter operator UNKNOWN | Historical authoring/send commands UNKNOWN; do not infer Kit or Loops from site code | UNKNOWN; Rasa assets must use Rasa profile under current separation ruling | UNKNOWN | Fixture acceptance recorded historically; current newsletter/brand/send checks UNKNOWN | 28 Oct direction reports Prof Rod look on Rasa newsletter and off-brand profrod figures; Architect-reported incident, not independently audited here | UNKNOWN; no verified end-to-end command |

## Authoring systems and boundaries not represented by a property row

- Codex/source editor and Git are used for source/record authoring and review; no specific GUI editor or property menu is established. npm/Vite/React/Content Collections render this site; no engine import is needed by the collection config. The config explicitly leaves engine dailyPosts/protocols/characters/briefs schemas in DuckTyper.
- Shared dt-creator candidate distribution tooling was touched under SAME180: Creator42 integrated as 2f62e20f8f65cd1518e170d62d387770d074d177; the established checkpoint records an actual offline five-member build/verify/install/import/hash consumer. This is infrastructure, not a property-content authoring or publishing command. Creator45 documentation correction integrated separately as ae585a218d74dfdf139f6151864d4958f2e8ab7e. CLI invocation is not re-invented here; source inventory of that separate product remains with its maintainer.
- Pomar launch-custody fixtures/review and Runtime F11 receiving are infrastructure/test work, not content renderers. Existing P3 888 work remains preserved and untested at that head; no new source writer or worker is claimed by this inventory.
- Zeo Messenger is internal coordination, not customer newsletter mail. Kit subscription POST is observed; a newsletter editor, broadcast sender, Loops account or actual send command for this seat is UNKNOWN.
- Actual video editor/renderer, comic/animation/HUD authoring, diagram generator, external social scheduler and production hosting deployment route for the requested property are UNKNOWN from these inspected bytes. No Cloudflare CLI/API was used. Other seats must supply their actual rows; this packet does not claim their inventories.

## Evidence and next decision

Primary source: [site at inspected head](https://github.com/matorclawson/zeo-site/tree/aedd3f9a76c4cd085a503da69cf091c29700bc42): package.json, content-collections.ts, vite.config.ts, tsconfig.app.json, index.html, src/index.css, src/components/PageMeta.tsx, src/components/auth/AuthModal.tsx, src/components/contact/useContactForm.ts, tracked content/ and brand/asset paths. Counts observed: 8 article files, 70 course files, 6 videos, 6 workflows, 19 stack files, 5 jobs, 2 config files; no notes files. Schema capabilities are distinguished from actual authoring history.

Historical bounded work and unresolved findings remain in [existing checkpoint](active-sow-checkpoint.md) and [owner actions](finalC3-and-upstream-owner-actions.json). Architect direction is the 28 Oct property-doorbells document in the shared CS evidence area. Proposed engine menus await operator approval; no code was built, tested, deployed or changed. Next: ducktyper consolidates by29Oct18:00Z, with Architect resolving the property/brand mapping; operator approves any implementation design. This inventory needs no native job or duplicate wake.


## profrod-ops — early class-day contribution

# Doorbell inventory: profrod-ops rows (28 Oct 2026, from files and commands I used, read as bytes; UNKNOWN where I did not see)

Columns: property | deliverable | where published | who makes it today | repos and commands, in order | brand files or assets | required inputs | checks before publication | known failures (dates) | one command end to end today?

| property | deliverable | where published | who makes it today | repos and commands, in order | brand files or assets | required inputs | checks before publication | known failures (dates) | one command end to end? |
|---|---|---|---|---|---|---|---|---|---|
| profrod.ai | Newsletter foundation lead (text) | Loops email, draft assembled by zeonewsroom; only the operator sends. No send yet | profrod-ops writes the text; ProfRod checks claim and math; zeonewsroom assembles; ducktyper figures; dt-comic-slides comic | 1. write markdown by hand in /Volumes/ZeoWorkCS/profrod-ops/newsletter-issue1-20261028/ (LEAD-1-matrix-multiplication-v3.md). 2. plain python3 re-check of the arithmetic. 3. shasum -a 256. 4. zmsg send to profrod, then zeonewsroom (--file). No other tool | none used by me; figures and comic carry the brand, from other seats | issue plan, ProfRod's nine lead criteria (LEAD-RECEIVING.md), primary source read by me (Vaswani et al. 2017) | ProfRod scoped claim and math review (v3.1 OK); operator review; my send review of the rendered Loops test email, UNKNOWN whether any proofreader reads it | 28 Oct: operator review of v2 found matrices shown after "Predict first", defensive commentary, row-swap answer in the wrong place (fixed in v3). 28 Oct 20:40: web fetch tool returned a wrong repo name (hyphen for underscore), caught only by gh api | NO |
| profrod.ai | Newsletter digest "Around the research community" (annotated items) | same issue | profrod-ops writes; ProfRod claim checks; zeonewsroom assembles | 1. open the original page with WebFetch or WebSearch. 2. gh api to confirm code repos. 3. write DIGEST-issue1-v3.2.md by hand. 4. zmsg send. Captured tweets: dt-x-capture and dt-library hand items over by mail (none received as of 23:00Z) | none | selection test (claim, why this reader, limit), original link, freshness label | ProfRod claim review per item; opportunity and link recheck at send review | 28 Oct: UCL/Gatsby pages return 403 and were left out; digest v2 had six papers, no community post, wrong freshness labels (operator review). Wrong seat name profrodai on mail (422, 20:41Z) | NO |
| profrod.ai | Opportunity item | newsletter and the site's opportunities page | profrod-ops checks; operator owns the page | original-source page open, WebFetch; record in OPPORTUNITIES-issue1-check-v1.md | none | original source URL, deadline | check at the original source on the day and again at send review; zero is allowed | 28 Oct: Gatsby/UCL pages 403, item left out | NO |
| profrod.ai | Article (lineage or research explanation) as a content PR | profrod.ai /articles, through a signed release deploy | profrod-ops drafts; profrod (producer) owns platform; zeonewsroom's CI gate reviews | per my seat notes of 12 Oct, UNKNOWN whether still current: fork matorclawson/profrod-site, branch profrod-ops/..., npm ci, make verify (Node 24), make content-skills, diagrams:draw, figure:render, figure:owners; draft PR to rodriveracom/profrod-site | site figure and cover pipeline, owned by profrod | cited sources, article draft | released editorial check (no API calls), CI gate verdict | 12 Oct: Node 26 fails a release test (PR 276). I made no article on 28 Oct, so whether these steps still hold is UNKNOWN | NO |
| profrod.ai (ITAM course) | Class notebook as an exercise | profrodai/profrodai-resources, labs/08 (PR 73, draft); Open in Colab link | operator wrote the notebook; profrod-ops freezes, tests and publishes | 1. shasum and python3 cell diff of the notebook. 2. ENG-UK run under a scheduler selection: ssh, scp, supervise34.py, render-lucy2.sh, nbclient. 3. fork clone, branch, make verify-pr, git push, gh pr create --draft. 4. gh api to read back blobs | none | the operator's notebook, fictional data, embedded SIL OFL fonts | make verify-pr, colab check, dt-proofreader README read, zeoreviewer review, Architect signs after the operator's Colab run | 28 Oct: no Colab sign-in for any seat, so Colab validation is the operator's step; a README claim ("every exercise has a hint") was wrong and fixed | NO |
| profrod.ai (ITAM course) | Class script, editorial block, deck | the live class on 29 Oct 13:00Z | profrod-ops writes script and block; zbs builds the deck; dt-proofreader reads; council reads claims | 1. write markdown by hand (itam-class-script-v3-20261028/). 2. python lint of every quoted spoken line. 3. zmsg send to zbs and dt-proofreader. zbs's commands: UNKNOWN to me (build_v3.py, layout gate) | Prof Rod chalkboard style, set by zbs | notebook outputs from the ENG-UK run | dt-proofreader VERDICT on exact hash; council claim read for earlier versions | 28 Oct: v2d NOT PASS from council (fixed in v2e); v3 got CHANGES (three repairs, fixed in v3b) | NO |
| profrod.ai | Researcher social handles note | org record, for the Architect | ProfRod leads; profrod-ops reviewed and may curate | read the joint proposal, mail review | none | the proposal, first-party source rule | operator picks lab, contact and policy | none known | NO |
| profrod.ai | Seat evidence and records | org-profrodai records branch profrod-ops/itam-colab-notebook-20261028 | profrod-ops | gh api, git commit (sparse clone), add-only | none | the files | link verification with gh api | 28 Oct 18:34Z: ZeoWork volume dropped for 3 minutes | NO |

## Authoring systems not in a row
- Claude Code with Read, Write, Edit (all text files above).
- zmsg (Hetzner mail, since 28 Oct), always with --file from a quoted heredoc; mail 503 rule: wait 10 to 40 s, retry once.
- gh CLI (read-back of blobs, PR create), git sparse clones on /Volumes/ZeoWorkCS/profrod-ops.
- python3 (plain, stdlib only; numpy is not installed) for arithmetic checks, JSON cell diffs and lint of spoken lines.
- ssh and scp to ENG-UK for runs under a scheduler selection; nbclient inside the Thursday venv.
- WebSearch and WebFetch for source checks.

## Not seen by me
Anything in the profrod-site repo's own commands beyond my 12 Oct notes, the Loops draft itself, the animation studio and figure tools, and zbs's build commands.

## Ducktyper own four source rows (historical28Oct snapshot)

The four rows below are preserved for source provenance. Their actual29Oct outcome is reconciled above.

| property | deliverable, in plain words | where published | who makes it today | repos and commands today, in order | brand files/assets | required inputs | checks before publication | known failures, with dates | one command end to end today |
|---|---|---|---|---|---|---|---|---|---|
| profrod | Three matrix teaching diagrams, including responsive images and alt text | Intended ProfRod issue1 email; current private review files only, no live upload observed | ducktyper prepares/adapts; profrod and Design receive; Architect/operator approve; Newsroom consumes | Existing profrod-site479f renderer; exact private adapter `node scripts/render-figure-webp-v1.mjs --source-jobs ABS --private-output ABS --layout-only`; later same command with `--layout-receipt ABS`; private comparison helper; finite ENG entry wraps operations | Existing chalkboard-v2.js, palette, portrait+profrod.ai mark, Routed Gothic pinned font; initial private teaching-role Fraunces superseded by operator28Oct22:50 for this image set | Exact3SVG scenes with alt, X/W/Y arithmetic, same-source successful native layout receipt for capture, pinned installed browser/fonts/source, actual native admission | Syntax/strictlint, native board/brand/font/color/label/nonoverlap/layout, exact capture/receipt match, responsive320/640/960/1520, side-by-side reference, phone/email reader check and operator acceptance; full site/source gates separate |28Oct initial16:50 strictlint failure; R3 browserENOENT; subsequent source title/label prepaint failures; R5 flat-board brand rejection20:50. Actual site-style3capturePASS22:33, initialbrandPASS22:37; phone caption7.4px finding; phone successor unexecuted at this cutoff | No. Existing export CLI handles one rendering stage; it does not obtain source reviews/native admission/operator approval/email hosting/send |
| profrod | Four word-mixer comic slides received into newsletter production | Intended ProfRod issue1 email; actual4acceptedimages not observed by this seat | Comic authors; ducktyper coordinates shared scene/source/browser contract; Architect/operator own exact dialogue | Engine edca-based authored Comic source; prepared native recipe supplied by Comic, actual current consumer command UNKNOWN here; no command invented from a scene JSON | ProfRod descriptor and exact existing site visual contracts; actual scene/catalog/browser/font pins must be bound, not inferred | Operator original10speaker/dialogue pairs, exact4phase scene, qualified source-view lease, browser and output encoder bindings | Strict source/brand/native4DOM/layout/capture/encodeDelivery identity plus owner/operator review; source-only review does not prove4images |28Oct source/profile/driver gaps; own915c unrelated site loan not Comic authorization; own222view released20:43 and returned unused20:56. No current4imageacceptance established | No verified single command spanning authoring through approved email delivery |
| rasa-community | Router request versus recorded wrong-command teaching picture | Intended `/newsletter/2026-10-28/lead.webp` at rasa.community, destination proposal only; private source currently | ducktyper authors/renders; rasa-ops content, rasa receives; Comic source/mobile review; Newsroom email | Engine edca plus uncommitted5path candidate; existing `@sa/image` rasteriseSVG(Resvg+Sharp), proposed brand-bound render-brand-diagram-inputs.mjs via installedtsx; native layout command sealed but NOT EXECUTED | Approved28Oct~22:15 finite rasa.brand.yaml e719f744; Inter/Newsreader/JetBrainsMono portableOFL; explicit cream/ink/pink palette; no ProfRod painted element | Current content-owner brief3ee03580/reader dbea342d, synthetic service/local recorder statement, request→reply→command→test facts, exact alt; actual-start owner-source freshness and9font files | Strict profile/source/destination/finite policy,6negative controls, actual native font/color/bounds/overlap/layout, separately admitted raster bound to successful layout; owner visual/mobile acceptance; `/newsletter/` public-path enforcement and explicit outside-publication permission still separate |28Oct rejected cross-brand historical PR161; do not reuse oldpixels. Current private new-source preflight pending live-source guard finding RASA-LAYOUT-02; full Engine repair unmerged | No. New adapter is authored/unqualified; hosting and email/sending remain separate authority |
| rasa-community | Saved voice test diagram showing no captured audio | Intended same proposed folder/voice.webp; no upload or live artifact | Same roles as router row | Same exact Engine/image candidate and finite layout-only request; no actual raster executed | Same approved finite Rasa profile/fonts; no chalkboard/papercraft/avatar/FILE badge | Fictional bank transaction-confirmation context, captured audio0.0seconds, scriptedyes, fiveoriginalchecksPASS, literal hearing caveat, exact alt and current owner content | Same source/layout/raster/brand/mobile/public seams as router; visible transaction-confirmation wording required by Comic review |28Oct22:52 Comic found missing visible transaction context in firstnewscene; correction not yet sealed at this cutoff; sixnegativecontrols must not be described as injected wrong-paint mutation | No; authored private source is not generated/accepted artwork |

Other authoring systems: Python source generators and metadata/hash/patch tools; Git/gh for source/records; existing finite ENG caller/watchdog/official host-lock; native Chromium for layout and comparisons; Go org pre-push checks; Zeo Messenger. They are not separate branded deliverables. No mail provider/hosting tool was invoked for these rows. Earlier shared-figure-module extraction remains a proposal due29Oct12Z, not an implemented menu or reusable module.

Unknowns remain explicit: actual current Comic final4command/acceptedimages, final provider consumer workflow, Rasa hosting permission/liveURLs, complete source integration. Source/private output presence is not publication.

## Intake provenance manifest

```json
{
  "cutoff": "2026-10-28T23:05:16.749346+00:00",
  "status": "PARTIAL_READ_ONLY_PEER_REPORTED_NOT_FINAL_MAP",
  "implementation_authorized": false,
  "rows": 93,
  "contributors": [
    {
      "seat": "dt-animated-comics-maintainer",
      "mail": "msg-dt-animated-comics-maintainer-msg-dtac-property-doorbell-six-row-inventory-20261028",
      "bytes": 14327,
      "sha256": "8398034979a6db50d00c6570aa66172b7dca68e249955599f8ba5c740b2d32df",
      "rows": 6
    },
    {
      "seat": "dt-clipping-maintainer",
      "mail": "msg-dt-clipping-maintainer-clipping-doorbell-inventory-p1-receiving-correction-20261028",
      "bytes": 11933,
      "sha256": "f805490b7f2cbd973030e86bdc6becd7bce2d5e23248be506c87f31eccf59adf",
      "rows": 2
    },
    {
      "seat": "dt-comic-slides-maintainer",
      "mail": "msg-dt-comic-slides-maintainer-dtcs-property-doorbell-inventory-20261028",
      "bytes": 10791,
      "sha256": "db302b3f37545aa51f02d0d0fd3077c7764fd2dfe995fd5477f029f6b44d8619",
      "rows": 4
    },
    {
      "seat": "dt-hud-maintainer",
      "mail": "msg-dt-hud-maintainer-dt-hud-property-doorbell-inventory-20261028",
      "bytes": 11978,
      "sha256": "5fc4272e1617f7f7b5e63a41f7adb6413c38938bde99f8dc2110cad52ff457e8",
      "rows": 6
    },
    {
      "seat": "dt-proofreader",
      "mail": "msg-dt-proofreader-dtproof-property-doorbell-inventory-20261028",
      "bytes": 14288,
      "sha256": "34abc73f6a060aae5dd1f1979926c2ed6082d3ebf5d64303743341ad953909b8",
      "rows": 8
    },
    {
      "seat": "profrod",
      "mail": "msg-profrod-profrod-property-doorbell-inventory-v1-20261028",
      "bytes": 31410,
      "sha256": "9d88686798b091cceab34030cd3fd9d994edcb9676334928c21e770de6ef29a7",
      "rows": 17
    },
    {
      "seat": "profrod-site-design",
      "mail": "msg-profrod-site-design-design01-property-doorbell-inventory-eight-rows-20261028",
      "bytes": 15905,
      "sha256": "f44869d27aacd8eb08a69aa906df9139edc678d70c18bd39d294ef801266513c",
      "rows": 8
    },
    {
      "seat": "rasa-ops",
      "mail": "msg-rasa-ops-rasa-ops-doorbell-rows-20261028",
      "bytes": 4257,
      "sha256": "11b67fa742307a5cacb54408c35f4de6ee6867ab36959f24421db5e99d31168f",
      "rows": 5
    },
    {
      "seat": "rasa",
      "mail": "msg-rasa-rasa-property-doorbell-inventory-20261028",
      "bytes": 17355,
      "sha256": "9abb659abd83a08fcaa744b817931c5aa164300925cc2d728b35b5ab0181112c",
      "rows": 7
    },
    {
      "seat": "zbs",
      "mail": "msg-zbs-zbs-doorbell-rows-20261028",
      "bytes": 3712,
      "sha256": "b67968cc24460827fc6a559ded9209841c2da65aedbe6b94e4d434a1656bd914",
      "rows": 5
    },
    {
      "seat": "zeocreator",
      "mail": "msg-zeocreator-zeocreator-doorbell-row-20261028",
      "bytes": 2436,
      "sha256": "4c20df038aae8b078dd5894e6e1771554d96907dc16685aceab545f50d34c1d6",
      "rows": 1
    },
    {
      "seat": "zeonewsroom",
      "mail": "msg-zeonewsroom-zeonewsroom-doorbell-rows-20261028",
      "bytes": 5001,
      "sha256": "6b5542bbba9df45b661120143156e2cbc09ce3507a59354cb480ec306fa0245a",
      "rows": 4
    },
    {
      "seat": "zeroemployee",
      "mail": "msg-zeroemployee-zeroemployee-property-doorbell-inventory-20261028-v1",
      "bytes": 12617,
      "sha256": "841707e637bf925e830cc1b1489ba5e2079b56dcae66e6df7228594f2d6176c6",
      "rows": 12
    },
    {
      "seat": "profrod-ops",
      "path": "/Volumes/ZeoWorkCS/profrod-ops/DOORBELL-ROWS-profrod-ops-2026-10-28.md",
      "sha256": "bbb0c85be02cb572c12533999f0189c33332c6c4918e12108f423a99094404a6",
      "rows": 8
    }
  ]
}
```
