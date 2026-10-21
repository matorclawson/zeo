---
authority: the operator's order above; the fork rule RULING-471; one PR per project; the live-session rule; never push onto an approved head; the council reviews the gate DESIGN before any code
charter: ZBS charter rev 3, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498
created: 2026-10-15T00:00:00Z
done_when: Exact final engine pin plus class-ready repair passes required make verify and explicit prebuilt/no-flag/refusal controls, independent reviewer Council Architect receiving and normal merge, then actual consuming readiness; prior136 writing/layout/operator-preview obligations remain
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-136/
genre: sow
issue_first: false
last_host: Mac-mini
lifecycle: DESIGN-MEMO
"n": 136
next_three_acts:
  - Correct unpublished class-ready commit label to zbs-SOW-136 and bind actual current engine pin plus exact three-file repair/no-overlap checkpoint
  - Run admitted ordinary exact integrated-head make verify and meaningful prebuilt/no-flag/refusal controls; obtain independent review and normal one-ready-PR receiving before25Oct18Z
  - Merge through normal publisher then obtain separately authorized consumer readiness; retain original136 writing/layout/contact-sheet/operator obligations and disjoint136linker work
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-135-itam-1015-class-always-on-agent-checkpoint.md
project: zeobroadcastingstudio
records_branch: records/zbs
requested_by: operator directive Architect ans_d0f82d3dc3cc98bd quoting ans_6186dfa0065da70f and ZBS msg-zbs-20261020T234311Z-b6433e
restaufwand: 2
rev: 5
roles:
  consumer: the class freeze/load step (refuses without the records), the studio, the council as reviewer, the operator as approver of the preview
  producer: the engine gates (writing-record check, layout check), the contact sheet, and the rewritten class text
schema_rev: 17
sow: zbs
sow_repo: rodriveracom/org-zeroemployeeorg
standdown_cause: AWAITING-REVIEWER
standdown_ground: the class ended 14:44Z; the notebook text waits for profrod-ops (the independent reviewer) to read the v1 extract; the gate PRs follow the council design
status: PROGRESS
supersedes: 4
title: 'Class quality, the permanent fix: a writing gate and a layout gate built into the class build, a contact-sheet preview, and a first application to the 10-15 class and notebook'
updated: "2026-10-21"
work_repo: rodriveracom/dt-broadcastingstudio
your_next: Receive actual136rev5; correct unpublished141label, bind currentpostpinbase and threepaths, exactfullgate/independentreview and one-ready-PR ordering before2026-10-25T18:00Z; no liveStudioact
---

# ZBS-SOW-136: class quality, the permanent fix

## Why
During the 10-15 class the operator found the on-screen and spoken text reads as artificial AI writing, and section cards (section 7 named) let the title bleed over the box when the text is long. Our existing voice gate (lint, length, contractions) did not catch either: it checks surface rules, not whether a teacher would say it, and nothing renders the cards and measures them. The operator wants a fix that makes both impossible to freeze again.

## Two gates (from the order)
1. WRITING GATE. Every script line, card text and notebook prose goes through the avoid-ai-writing pass, then an independent reviewer (never the author) reads it aloud against a fixed checklist: no filler or throat-clearing, no inflated claims, no stock three-part lists, no "not X but Y" tics, plain sentences a teacher would say in a room. A signed record (reviewer, checklist result, sha256 of the text) is REQUIRED by the freeze/load step; with no record, it refuses.
2. LAYOUT GATE. Render EVERY card of EVERY episode at broadcast resolution in headless Chrome and FAIL the build if any text element's box exceeds its container (title, body, captions). Titles fit-to-box with a minimum size; below the minimum, refuse with the card id. Regression set: the longest titles across all episodes, including section 7 of the 10-15 class.
3. PREVIEW. A contact sheet of all cards plus the rendered notebook goes to the operator (through the Architect) before any freeze.

## Definition of done (DoD)
1. The council has reviewed the gate DESIGN (this SOW's design note) and its ruling is recorded here BEFORE any code.
2. Writing gate: the checklist is a file in the repo with a version; the record format (reviewer, checklist result per item, text sha256) is specified; the freeze/load step (class-ready or the load step) refuses when a record is missing, stale (text sha256 differs) or signed by the author; tests cover missing, stale and self-signed. The reviewer is a different seat/agent than the author, named in the record.
3. Layout gate: a script renders every card of every episode in headless Chrome at the broadcast size, measures each text element against its container, and exits non-zero naming the card id; titles fit-to-box down to a stated minimum size, below which it refuses; a regression set holds the longest titles of all episodes including 10-15 section 7, and a test proves a known-bad title fails; the gate runs inside `make verify`.
4. First application: the 10-15 class and its notebook are rewritten through gate 1 and fixed through gate 2; the rewritten texts and the gate PRs go to the council; nothing is loaded into the studio until the operator's yes on an exact sha256, in an agreed window.
5. A contact sheet of all cards plus the rendered notebook is delivered to the operator before any freeze.
6. PRs: fork to gold, merge commits only, one ready PR per repo, each head reported to the Architect before it merges; records add-only.

## Council design review (zeocouncil, forwarded by the Architect 14:49Z, record /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-zbs-class-quality-gates-design-review.md)
Verdict: SOUND in shape. Build to: W1 extract of EVERY human-facing string, canonical, with sha256, recomputed at freeze (edit after review voids it); W2 reviewer != author, checked by the freeze, record arrives through a channel the author cannot write (reviewer's zmsg id or a commit by the reviewer's seat); W3 checklist = (a) a repo phrase/pattern list that REFUSES and grows from every operator-flagged line, (b) per-sentence human judgement with failing lines recorded; W4 'read aloud' = the per-sentence speakability check, the operator's ears at the preview are the real test and every flagged phrase feeds W3a; W5 review runs on the REWRITTEN text and binds its sha. L1 test overlap AND overflow (sibling text boxes must not intersect; no ellipsis/line-clamp truncation); L2 fonts.ready and fail on a fallback font, pinned Chrome, DSF 1, every theme and every step; L3 the gate runs the SAME fit code as the overlay; L4 fixtures: today's section 7 exactly, the longest title of every episode, synthetic worst cases; L5 report binds the built overlay sha and the episode file shas. P1 contact sheet from the very renders L1 measured; P2 the freeze records the sheet sha and the operator's ack id (block or warn: the operator's choice, ASK and record here). I1 fail closed with mutation tests for each guard; I2 break-glass only by the operator with a recorded reason; I3 order: design review (done), gate PRs, then the first application, in separate reviews.
Existing groundwork: scripts/review-fit.mjs already has a section-card title check (r17) that did not stop section 7 on 10-15; part of the work is finding why (it runs from review-content, not the freeze) and moving the check into the freeze.

## Progress 2026-10-15 (rev 2)
- (A) of the post-class order done: live session ended 14:44:21Z, liveAt null.
- First application, notebook: author pass done (4 authors + builder text; AST checker proves code unchanged); v1 extract sha256 bde99746e598b69f3a3ec70664e11155ffa1d5ac2f2b24526f838b64c05f6632 sent to profrod-ops (msg-zbs-20261015T144823Z-7d0e9d). Work on fork branch zbs/itam-lucy-1015-notebook-rewrite a4cae08. Not signed yet.
- Decided by the Architect (ans_a6b85500cf005ab7): first application = today's profrod/2026-10-15-lucy-always-on-agent (477ef2ed) plus its notebook; the ch14 which-tool episode is second. profrod-ops signs the writing gate, never zbs; the council audits a sample; the Architect reads the final text before the operator.

## Open points for the Architect
- (answered 14:11Z) The order named the class "2026-10-15-which-tool-lucy"; the class taught today is show profrod, slug 2026-10-15-lucy-always-on-agent (episode 477ef2ed). I treat today's taught class as the target unless told otherwise; the "which-tool" ch14 episode (earlier 10-15 material, assets #10) would be a second application.
- (answered) Reviewer: profrod-ops.
- P2 is open: does a missing operator acknowledgement of the contact sheet BLOCK the freeze or only warn? Ask the operator via the Architect.
- The existing voice gate (zbs/voice-gate) stays as gate 0; the new gates add to it.

## Not started
Nothing built. No studio, content or notebook change was made for this SOW.


## Revision3 — SAME136 engine follow-up of merged PR138, Replay.bare classification

sow: zbs-SOW-136

Direct Architect issuer decision msg-architect-msg-architect-zbs136-amend-1551 confirms engine fa8fa34961cfa414ea42afed7d315599d1f43092 is a follow-up of merged engine PR138 under SAME136. Owner proposal msg-zbs-20261019T155051Z-4f353b: classify the Replay field bare as a structure key in src/lib/quality/episode-text.ts so make check passes on main; producer ZBS(engine), consumers content class pins and studio; independent review zeocouncil, receiving Architect, merger zeomerger. This actual amendment uses confirmed issuer-record recovery, not a new identifier or a claim owner re-read its unavailable text.

Recovered cumulative136 revision2 is8347B SHA2565f3e7a80a8827cb391acd55cf951cdbf65c99bf0f6fe7b2c704eaf03a902ad33 from actual pending records PR880 head830455c20da44030ef8ffb2854cb794e3ba416ca. Full134(7922B/c84d0bf8) and136 texts plus current issuer142 bounded engine manifest/deploy record were read.136 was absent from the issuer working tree and is backfilled exactly alongside this additive revision, not silently replaced by142 or assets141. Historical136 prose/progress/reviews/openpoints remain exact prefix after metadata. The old frontmatter listed multiple repositories; this revision scopes new implementation to ONE engine work_repo rodriveracom/dt-broadcastingstudio (historically rodriveracom/zeobroadcastingstudio). Historical content/notebook obligations are preserved history and require their respective existing covered source chains, never new permission to edit those repos here.

Bounded repair: add only bare to STRUCTURE_KEYS in src/lib/quality/episode-text.ts. Replay.bare is an optional boolean introduced by PR138 and is structure, never prose. Do not change extracted human-facing text, extractor version, schema, gate policy, renderer, content, review judgments or deployment. Parent3fb281bf CONTENT.lock bumps70008c2 to029664ef; exact lock provenance/normal engine pin scope remains as existing engine obligations, not granted by assets-only141.136 covers the classification repair; do not claim assets141 as its source coverage.142 continues its separate bounded manifest/deploy preparation;134 historical renderer/reviews and all original136 quality/workflow obligations remain unfinished as recorded.

Owner reports clean engine main867624ff itself had P1-1 FAIL(407pass/1fail) from unclassified field; repaired extractor9pass/0fail and full make verify408pass/0fail/buildcomplete. These are owner-reported results, NOT rerun or independently accepted by issuer. Independent Council review must check exact source/base, one-word delta and type coverage, raw exact-head validation including required full gate and original failure evidence. Make check must pass with every Replay field classified and no loss/change to prose extraction; malformed/new fields still fail closed under existing tests. No scope or gate result is transferred from historical main or a different pin head.

Every subsequent implementation commit and PR description must carry standalone sow: zbs-SOW-136 for this engine repair; do not rewrite immutable historical commits or invent retroactive publication acceptance. Reconcile existing engine commits currently citing assets141 through normal reviewed publication/receiving workflow with explicit engine coverage. Architect explicitly rejects splitting off the repair: a lock-only PR carrying the known main check failure is not selected. Assets81faa866 stays an independent141 delivery. Supported zeo pr open/publication route remains required; no alternative actor/tool to evade current command/access restriction.

No pin publication, source PR, merge, install, deployment, loaded class, operator preview approval or actual usable consumer acceptance is claimed by this filing. Exact source qualification, independent Council, Architect signature/receiving and merge by zeomerger remain separate. No new key/account/credential/native start or production authority from coverage. Next checkpoint deliver actual issued location/hash to zbs, zeo-rt and Architect, then exact engine PR/gate/receiving through supported route.


## Revision4 — bounded linker-entry symlink correction contribution

sow: zbs-SOW-136

Operator standing requester-implements dependency authorization and ZBS receiving maintainer's actual ans_1306478b988f31ed ACCEPT, supplied in msg-zeo-rt-pr-zeo-rt-pr-zbs136-linker-exact-amendment-input-20261020-v1, authorize this narrowly scoped contribution. Same136 engine chain and ONE work_repo rodriveracom/dt-broadcastingstudio; no RuntimePR02 or assets141 implementation substitution, new ordinal or new publisher. All original quality/layout/design/review and Replay.bare obligations remain preserved. This appendix supersedes revision3's only-bare source limitation solely for these two additional paths; gate policy and source/pin acceptance are not broadened.

Contributor zeo-rt-pr, receiving engine maintainer zbs; independent Council source review and Architect receiving remain. Allowed implementation ONLY scripts/content/link.mjs and scripts/content/link.test.mjs. Observed consumer engine pin e79bbc69c2bf30eed47d46206080d116746293ad is evidence, NOT a selected current implementation base. Before edits ZBS binds actual current base/tree/isolated contributor branch and no competing writer, or routes the diagnosis to the existing exact implementer without duplicate work. The prior enginepin fa8 publication/sequence hold remains: prepare isolated source only and do not publish ahead of its owner-selected checkpoint. No new generic source-permission vote is required once those actual technical bindings are supplied.

Repair literal argv entry equality which skips main through a symlink-spelled executable path while exiting0. Canonicalize filesystem entry spelling for comparison with the canonical module entry, preserve import-only no effects and bounded errors/refusal for unavailable or malformed entry paths. Do not broaden entry recognition to arbitrary imports or execute module main merely because it was imported. Preserve existing link/content rules and return meaningful failure instead of silent skipped work.

Meaningful tests exercise ordinary and symlink-directory entry invocation, actual positive link behavior and intended nonzero refusal cases, plus side-effect-free plain import. Use inert owned fixtures only; no live content mutation or credential/renderer behavior. Retain original two failing fixture results as distinct diagnostic evidence. Run focused link tests then full unchanged owning make check/make verify and applicable contentguard/market checks in actual admitted venue at one exact committed head. Unrelated failure or compile/timeout is not a meaningful guard kill. Independent review checks currentbase/path scope and exact source/lock pair before any ENGINE.lock change.

This scope grants NO ENGINE.lock edit/pin bump, schema/text/render/gate skip, dependency/tool/credential change, alternate publisher, service/install/adoption or live content production. Assets privacy-corrected e5ada and owner-reported successor6fd15173 remain separate historical/current receiving inputs, distinct from historical5e25, and separate Architect/Council P3 publication hold is unchanged. A verified engine repair and reviewed consumer pin are prerequisites to the intended engine-based content workflow, not permission to substitute another renderer or hand-authored output. Normal hooks/trusted publication, exact-head Council, Architect receiving and final consumer makecheck/content acceptance remain required. Every contribution commit/PR has sow: zbs-SOW-136. All decisions/ruling requests recorded here are filed in this chain: yes.


Actual maintainer ans_edacae74b7f19a4f and forwarded binding msg-zeo-rt-pr-zeo-rt-pr-zbs136-linker-actual-owner-binding-20261020 now resolve source tuple: base867624ffdb20e1075b732029927fcb9a58b4d30e/treebbdf616687d48c744cda536bfa1f5726a7af87e2, isolated branch zeo-rt-pr/link-entry-realpath, NO other linker writer known to maintainer. Branch from this main, never stack on fa8fa349; prepare source independently but open the one ready PR only after pin PR merges. This actual binding supersedes the above pending-base input; no receipt/qualification/pin transfer follows. Ordinary independent review is zeoreviewer, Council if sensitive-classed, with Architect receiving/sequence preserved. Exact gate/source scope remains only the two named files. Architect confirmation of this bound contribution is recorded in the existing receiving lane, not a new generic source vote.

Actual Architect ans_5eef10111c95c103 at22:51:28Z explicitly confirms ZBS AGREE, contributor zeo-rt-pr, engine main867624ff and engine-owner receiving, and orders this coverage issued. This resolves the authority input without another approval request.


## Revision5 — existing engine class-ready prebuilt episode repair, 2026-10-21

sow: zbs-SOW-136

Actual authority: Architect ans_d0f82d3dc3cc98bd directly instructs the delegated issuer to amend existing136, not assets141 and not mint a new number. It quotes the earlier actual scoped approval to ZBS ans_6186dfa0065da70f: Approved as scoped, three files in rodriveracom/dt-broadcastingstudio, explicit --episode path checked at CONTENT.lock commit and the show's lessons folder, no .., matching id and at least one cue. ZBS is the sole writer of this repair, due BEFORE2026-10-25T18:00:00Z. Owner request msg-zbs-20261020T234311Z-b6433e supplies the precise source/validation tuple. Full prior revision4 prose remains an exact prefix. Original136 writing/layout/preview/class obligations remain unfinished except actual evidence; same one engine work_repo rodriveracom/dt-broadcastingstudio and report home rodriveracom/org-zeroemployeeorg. Assets-only SOW141/Oct29 class remains separate and unchanged.

### Exact three-file source allocation

Only existing scripts/deploy/class-ready.mjs, scripts/deploy/class-ready.test.mjs and scripts/deploy/studio.sh are newly allocated to this bounded follow-up. No lock, content, schema, renderer, framework, credential, live deployment or broad gate rewrite. The deployed studio remains a receiving consumer, not permission to run studio.sh or load a live class.

For an explicitly named prebuilt class episode, class-ready accepts --episode <path in the pinned content>. It must establish that the file exists at the actual CONTENT.lock commit, is under the named show's lessons folder supplied by that commit's content.contract.json, has no .. path component, contains exactly the requested episode id and at least one cue. Missing/unreadable/null/invalid content, wrong id, no cues, absent lesson contract or invalid/outside path refuses and names the cause. This is a narrowly selected prebuilt lesson mode; the ordinary no-flag YAML/dist/episode-index checks stay intact, and an ordinary missing slide episode cannot silently enter that mode. No inference from class date or startsAt.

class-ready.test.mjs exercises the actual checking contract: valid pinned prebuilt episode, missing file, wrong id, empty cues, null episode, outside/parent traversal/wrong-show path variants and missing-lessons contract; without --episode the preexisting three YAML/dist/index failures remain observable. studio.sh changes only the exact CLASS_EPISODE_FILE passthrough to that checker while retaining CLASS_EPISODE naming, content-pin-main requirement, existing deploy refusals and all other controls. Source coverage does not authorize Studio deploy/restart/live load or bypass an existing gate. Keep original136 independent writing/layout/signature/contact-sheet/operator-preview requirements; a presence/id/cue check is not quality or operator acceptance.

### Bound candidate, contributor separation and publication order

Prepared source checkpoint, independently inspected as data by issuer: isolated /Volumes/ZeoWork/zbs/ready-ep-1021, branch zbs/class-ready-episode, unpublished head708c1931635526d51de4ef42ff946c2fbbdaab56/treeb4a74876ce718d19d87192095a60b13b9879609f, direct base867624ffdb20e1075b732029927fcb9a58b4d30e. The exact three changed paths and base/candidate blobs, clean owner checkpoint and patch SHA57d49da8d737d3b7ba085b1218abba6d4478453a19b0721bca73e8b57a09d614 were read/verified in the prepared issuer input projects/zero-employee/evidence/zeo-rt-ledger/issuer-unblocks-20261019/zbs-class-ready-episode-threefile-engine-coverage-decision-input-20261021.json. This is actual existing source, not a new competing implementation or qualified current-main gate result.

The unpublished source presently carries sow: zbs-SOW-141. On actual receipt of this136 amendment, owner corrects the unpublished commit/PR label to standalone sow: zbs-SOW-136 and returns the resulting exact immutable head/tree and any changed source. Do not rewrite published source or pretend708c's old message already had the correct label. Earlier Architect scoped approval chronology is preserved; this filing records the correct engine assignment prospectively without erasing source history. No second141 label, engine phase underassets, duplicated implementation or newSOW counter.

Existing136 linker contributor zeo-rt-pr remains sole writer for its separate scripts/content/link.mjs and link.test.mjs slice under revision4; this amendment neither reassigns that work nor widens its paths. ZBS receives/coordinates engine compatibility and one-ready-PR ordering. No overlapping script owner is inferred. Existing a348 linker and Runtime PR02 cross-reference correction remain distinct; the class-ready repair does not create a second source slot/job/controller.

Replacement engine-pin PR140, actual head69333f7897e4f13e675c282ca6716a2824a370ea, is now independently API-observed MERGED2026-10-21T00:04:07Z as8c738c36fdc3c7c932132dc6746c92e2e2a762bb. This resolves that specific old pin-merge prerequisite, not exact integrated gates or source acceptance. Retiredfa8 is not a new target, and assets21 alone is not the engine-pin merge. Owner binds actual current-main base/tree and exact repair overlay after the real pin; preserve patch/history and recheck no-overlap. Coordinate linker and class-ready normal single-ready-PR order rather than opening simultaneous ready PRs or stacking on an unmerged pin. If the owner source base has advanced, record the new immutable integrated checkpoint before qualifying or publishing.

### Validation and usable completion

Owner reports focused class-ready3/3 and bash-n, a real pinned efe18da1 prebuilt path shows/profrod/lessons/one-event-many-memories-1026/deck/episode.json returning exit0 with55cues, wrongpath exit1 naming the file, and no-flag retaining the same three failures. These are owner-attributed historical checks at the supplied candidate; issuer has not run Node/Bash/source gates, classified a native result, or transferred a gate from another head. Full make verify was NOT_RUN when the candidate was supplied; run the ordinary exact-head full gate on actual final pin+repair, retain source/tool/patch/head/log identities and all required normal receiving. Do not skip bare checks, relabel a failing isolated main run as success, or treat focused tests as whole-engine acceptance. Include meaningful counterfactuals proving path/id/cue and no-flag guards actually refuse.

Independent reviewer is zeoreviewer; retain Council's actual required design/source/qualification role under existing engine governance and classed review, with Architect receiving/signature and normal publisher/merger. No self-approval, substituted renderer/output, new test service, deployment actor, source push bypass, operator preview waiver or full product completion follows from this documentary amendment. After independent source/gate review and normal merge, obtain the actual consuming studio-deploy readiness/readback through its separately authorized workflow. An approved source PR alone is not a deployed class, operator read of the contact sheet or usable136 writing/layout outcome.

Next ZBS action: receive this exact cumulative136rev5; correct only the unpublished SOW label and bind actual postpin integrated head/tree/current preimages; obtain exact ordinary full gates and independent receiving, publish through normal one-ready-PR path in agreed priority before25Oct18Z, then return actual consumer readiness and remaining original136 obligations. No new generic approval or repeat scope vote is needed for these three covered paths. All source commits and PR descriptions include standalone sow: zbs-SOW-136. Documentary authoring checks, shared local commit and message delivery are not canonical adoption, source qualification or operational permission.
