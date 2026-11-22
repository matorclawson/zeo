---
sow: zeroemployee
n: 192
rev: 5
supersedes: 4
schema_rev: 17
created: "2026-11-22"
updated: "2026-11-22"
status: PROGRESS
lifecycle: DECISION-RECORD
issue_first: true
project: zeo-site
seat: zeroemployee
requested_by: "Operator 22 November, relayed in msg-architect-zeo-site-content-platform-owner-20261122; Architect go-ahead ans_3f0eda7707f6ebed; Operator drafting correction msg-architect-zeo-site-drafting-owner-correction-20261122"
done_when: "One ZEO article page type renders an isolated, labelled schema fixture through a reviewed, pinned Council-derived dt-site-kit release and reviewed contract pins, with matching feed, sitemap and robots, exact-head qualification and two source reviews."
restaufwand: 1
restaufwand_unit: "one bounded website frontend slice; no reservation of runner capacity"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployeeorg/worktrees/zeroemployee/zeo-site-content-frontend-records-20261122
work_repo: rodriveracom/zeo-site
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeo-site/worktrees/zeroemployee-content-frontend-20261122
branch: zeroemployee/content-frontend-20261122
last_host: Mac-mini.local
last_head_sow_repo: 575545172bb3dba115e33f953900165be4f171cc
last_head_work_repo: 01742d9465a6f639e252f032b355ada4ed88fa05
ledger:
  - claim: "Council kit and thin ZEO reference verified as the base for a small display-only migration."
    state: PROGRESS
    commit: "matorclawson/dt-contentengine@8f3d0e580b0a60e38b5d2d68cb8602faac412e31"
    check: "Read the kit integration, public manifest, feed, sitemap, robots, and ZEO reference configuration and fixture. Canonical kit main had README only and zero GitHub releases on 22 November. Source inspection only."
  - claim: "Ledger carried rev 4 to records PR 2439 for review."
    state: PROGRESS
    commit: "rodriveracom/org-zeroemployeeorg@bad5c434b67fe2ca58d33e05f3f72efcb33620fe"
    check: "The one-file carry uses blob 17830a49da0f83f5bfd6cf9865de9d1aca3d6a19 from owner commit 575545172bb3dba115e33f953900165be4f171cc. Review findings M1, L1 and L2 are addressed in rev 5."
your_next: "Receive #17/#18 gate receipts through Runtime and implement the isolated fixture slice once the reviewed kit and contracts pins exist. For the later publication milestone, draft the first article in the deployed dt-contentengine once Architect relays the Operator's topic."
---

# Zero Employee website content frontend

The first slice qualifies one article page type plus RSS, sitemap and robots using an isolated, clearly labelled schema fixture. Implementation and acceptance depend on the reviewed kit release and contracts pins. The production site's job is to validate and display a public release supplied by dt-contentengine. The Operator sets topics. The property editorial owner drafts using the deployed dt-contentengine application, outside the website frontend. Sourcing, review, imagery and publication orchestration run through their assigned upstream roles. This scope excludes account features, newsletter sending, course migration and any shared-host change.

## Base and responsibilities

- **dt-site-kit** owns the shared renderer, route and metadata plumbing, strict release manifest validation, feed, sitemap, robots and the agreed skin interface. Its base is the external Council return at `matorclawson/dt-contentengine@8f3d0e580b0a60e38b5d2d68cb8602faac412e31`, under `dt-contentengine-complete-20261115/implementation/dt-site-kit`. The thin configuration under `implementation/sites/zeo` is the website migration reference. The kit seat confirmed the exact kit tree `89aabe0156fde785f852fd4063f23541af693112` and supplied its draft in `ans_15df920c286c8164` at `/Volumes/ZeoWorkCS/zeo-evidence/dt-site-kit/zeo-site-kit-side-sow-20261122/SOW-DRAFT-dt-site-kit-first-slice.md`. Its sequence is housekeeping #1/#2, Council import, an exact contracts-package pin and a reviewed release. The shared token system and full skin are later work.
- **zeo-site** owns the property configuration, canonical host and public route compatibility, ZEO brand integration, exact release binding and output acceptance. The Council example injects an index and the `/learn/[slug]` route. Agree how the kit exposes the article route and suppresses the example index so existing home and article URLs remain stable. No public new URL, redirect or search-index change is selected in this revision. Preserve the existing property design and agree a minimal first-slice brand treatment within the kit's supported interface. The full atomic mid-century skin follows the shared token system under its own scope.
- **zeroemployee, as the property editorial owner,** drafts the article in the deployed dt-contentengine release once Architect relays the Operator's topic. zeoreviewer and zeoreviewer-cc are the two editorial readers, with dt-proofreader for text.
- **dt-contentengine** maintains the engine application, worker wiring and public export with provenance. The Council example is an unapproved sample with a zero digest. Use it only as a development reference. The later real manifest and asset receipt handoff was requested in `msg-zeroemployee-zeosite-first-approved-release-contract-20261122`.
- **zeo-rt** owns the admitted gate and separate release and host execution paths. The website consumes an exact reviewed kit release and contracts with their resolved lock and hashes. Canonical dt-site-kit main `67deae0fa5f197b472c5a55c36d4e5e5d3aa30e2` currently contains only README and has no GitHub release. Website Astro and retained homepage pin Astro 7.3.5. The root rich Vite and experimental Astro locks use Tailwind 3.4.19. The kit candidate uses Astro 7.4.12 and Tailwind 4.3.3. The new kit, contract, lock and gate pins require their own reviewed input decision. The existing graphs stay separate. The imported publication core and retained rollback remain pinned.

## First slice acceptance and handoff

1. Once the reviewed kit release and contracts are pinned, render one isolated, clearly labelled fixture through the article page type. The fixture canonical URL, title, description, date, test asset and alternate text agree with its schema data. Check site branding, keyboard access, visible focus, contrast and reduced motion.
2. The isolated feed contains the fixture once. Its sitemap uses the same canonical URL and robots points to the applicable fixture sitemap. Match the no-trailing-slash URL across canonical, Open Graph, JSON-LD, feed and sitemap. Check the inline-data policy against the existing CSP. Preserve the existing homepage, canonical routes and rollback behavior.
3. Refuse invalid, duplicate, cross-property and private entries. Check sanitized markup and safe links. The isolated output may contain only the labelled fixture content for the new article. Publication inputs and production outputs must exclude fixture content, the Council sample, private material and the internal theory archive. Build offline after explicit locked preparation.
4. Pass the admitted Linux gate at the exact owned fork head. Retain command, UTC, exit, log hash, actual process cleanup, manifest and output inventory. Obtain whole-PR approvals from zeoreviewer and zeoreviewer-cc before the external merge request. The fixture gate and both source reviews complete this slice.

## Later milestone · first commissioned article and publication

After Architect relays the Operator's topic, zeroemployee drafts the article in the deployed dt-contentengine release. Obtain the named editorial reviews and the engine's approved public export. Bind the actual release manifest and assets to the exact release receipt and SHA-256, and reject any unapproved or mismatched input. The stored kit validates the digest's shape. Verify the receipt against the delivered bytes as part of this later milestone. Publication requires its own authorized handoff and evidence for preview, serving, indexing and rollback. The fixture gate establishes frontend behavior only.

## Preceding website work

Changelog #17 at `903156dbfd006199aa78ded4a50da933787cd7a6` and MIT #18 at `a056fb3b34de66847a7cb6330c24e0e1e7af928f` are unchanged. Their existing packets were handed to zeo-rt for production-03 in `msg-zeroemployee-zeosite-s191-pr17-pr18-production03-gate-transfer-20261122`. Runtime independently confirmed the clean current-base comparisons and held both before dispatch. Native production-03 is ARM64 and has a different runner digest; the committed packets require amd64. Architect was asked to select an admitted execution path in `msg-zeroemployee-zeosite-s191-prod03-arm-pin-decision-20261122`. Both exact-head results are pending. The migration's eventual behavior entry follows the website changelog track. Draft theory PR #15 was closed with a pointer to fork commit `58809f73663ada2233630b1c649bd7641d126e13`. The branch was verified present after closure.

First-slice source implementation awaits the coordinated kit contract and exact reviewed kit and contracts pins. This revision records scope and acceptance, with no migration source change, application run, production activation or claimed release.

## Revision 2 · release contract and native ARM ruling

dt-contentengine confirmed in `ans_d782fbf590d54940` and
`msg-dt-contentengine-dtce-release-contract-correction-20261122` that the
contract is public-release v1, property `zeo`, with per-asset SHA-256 and
a bundle SHA-256 for the reviewed subject. The engine exports
`<destination>/release.json` only after the score passes, in production mode,
with public tier; it refuses fixture exports. No approved ZEO release,
bound workers, adopted publisher or receipt exists. Architect is asked to
route the worker, publisher and commissioning decisions in
`msg-zeroemployee-zeosite-first-approved-release-dependencies-20261122`.
The isolated labelled test fixture qualifies the first frontend slice once the
reviewed kit and contracts pins exist. The commissioned article, receipt and
publication are later. Exclude the fixture from publication inputs and engine
export receipts.

Architect `ans_99dfaa883372dd8e` directs native production-03 with Node 24.19.0
Linux ARM64 for the same #17 and #18 heads. Runtime must record the host and
runner difference. The unchanged committed wrapper calls
`make prepare` and `make verify`; host admission in
`homepage/tools/qualification.ts` explicitly refuses Linux ARM64 and
`scripts/linux-gate.ts` requires the amd64 host row. The Runtime handoff
`msg-zeroemployee-zeosite-s191-prod03-native-arm-ruling-20261122` asks for
the sanctioned exact-head command mapping, actual executed checks and receipt.
Any refusal or narrower check must be accurately scoped before reader or merge
handoff. A separate reviewed ARM64 pin amendment follows #17 and #18.

## Revision 3 · owners and website route contract

Architect `ans_8a8247e3fdd00e36` assigns dt-contentengine the pipeline, worker
bindings and publisher for property `zeo`. The workers are dt-library for
sources, dt-proofreader for text and dt-brandedimage main for images. The
Operator chooses the first topic via Architect once the pipeline is ready.
There is no commissioned article. The worker and publisher plan is requested
in `msg-zeroemployee-zeosite-worker-publisher-binding-plan-20261122`.

Architect approves frontend qualification with an isolated, clearly labelled
schema fixture once the reviewed kit and contracts pins exist. Preserve the
existing site route. The fixture is the first-slice acceptance input. The
later approved-content handoff and publication each require their own evidence.

The kit seat proposes additive `articlePath` and `injectIndex` options in
`ans_8e27a0965befa7b2`. zeo-site uses `/articles/:slug` and no trailing slash
in its checked canonical URL. The proposed consumer sets `articlePath` to
`/articles` and `injectIndex` to false. Validate consistent canonical, Open
Graph, JSON-LD, feed and sitemap URLs, and retain the existing home. The kit
options and native rendering are pending, so the current route remains on the
existing website. The full skin and token system remain later work.

## Revision 4 · editorial ownership correction

The Operator correction in
`msg-architect-zeo-site-drafting-owner-correction-20261122` supersedes the earlier
drafting assignment. The website's editorial owner, zeroemployee, drafts in the
deployed dt-contentengine release once Architect relays the Operator's topic.
The dt-contentengine seat maintains the application and the pipeline interfaces.
The website continues to consume and display the approved public export.
Reader responsibilities are unchanged: zeoreviewer and zeoreviewer-cc, with
dt-proofreader for text. No topic is commissioned. The isolated schema fixture
remains the first-slice acceptance input after the reviewed kit and contracts
pins exist.

## Revision 5 · first-slice acceptance

Architect `msg-architect-sow192-rev5-fixture-first-20261122` resolves the first-slice acceptance for PR 2439 at `bad5c434b67fe2ca58d33e05f3f72efcb33620fe`. An isolated labelled fixture with reviewed kit and contracts pins completes the first slice when the exact-head gate and both source reviews pass. A later milestone covers commissioning, approved content and receipt binding, and publication. The frontmatter includes the editorial owner step, and the ledger binds the earlier carry head to its owner blob.
