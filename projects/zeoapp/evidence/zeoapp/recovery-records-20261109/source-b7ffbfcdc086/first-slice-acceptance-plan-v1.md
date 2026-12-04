# Article and class deck: first-slice acceptance plan

SOW: zeoapp#226. Status: DESIGN PREPARATION ONLY. This translates the joint proposal into review scenarios; it is not an implemented fixture, a new endpoint contract or build authorization.

Baseline: Newsroom joint v3, `matorclawson/org-zeroemployeeorg@73717f77135fdfb744f36182d1129ddfbf957803`, `projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-21/human-final-touch-design-note-v3.md`, SHA256 `9e18e7590f750f2c63ba69b54a47be0ff550a0fae9beb664da3de2e1ae2e0eb9`. V3 remains proposed. Council recommendations are owner-reported; Architect's decision of record and producer capabilities are pending. This plan changes none of those decisions.

## The walkthrough to prepare

Start in Ready for review, choose the article, inspect the audience page, edit a supported paragraph in place, save, inspect the acknowledged rebuilt preview and mark that exact version ready. Return to the queue with position preserved. Choose the class deck, inspect its ordered cards and script, edit a supported line, save, inspect the acknowledged updated card/deck and mark that exact version ready. Confirm the actual publisher/go-live owner refuses an unmarked or changed artifact and consumes the frozen marked artifact without rebuilding it.

Each transition must distinguish navigation, audience content, editable fields, preparation status and actions. A local edit is not saved; an acknowledged commit is not a completed build; PREPARED is not MACHINE_PASSED; a displayed preview is not a Ready receipt; Ready is not a publication receipt. The operator must not need Git, Markdown source, a second render pane or a terminal.

## Inputs the first two producers must supply

| Input | Article | Deck | Owner/proof still needed |
|---|---|---|---|
| Work identity | Company, project, stream, masthead, SOW, due slot | Same, plus class identity | Producer-owned stable IDs and admitted feed scope |
| Editable source | Integrated repository head and stable prose fields | Integrated repository head and stable card/script fields | Producer field mapping, allowed edits and source CAS |
| Audience output | Built page with publication shell, assets and route coverage | Complete ordered on-air deck and associated script preview | Immutable manifest/digest, renderer/configuration/dependencies and resources |
| Preparation | Current required pass receipts and artifact acknowledgement | Same under the selected deck pass policy | Newsroom policy/receipt contracts and producer preparation result |
| Operator act | Authenticated edit and readiness operation | Same | Runtime principal, attribution, reconciliation and admitted review interval |
| Effect | Deploy the marked artifact by digest | Air the marked deck by digest | Actual effect owner, exact target coverage and atomic authorization/refusal receipts |

Owner descriptions are not claims that endpoints or fixtures exist. Do not use a raw author string, shared UID, mutable preview URL, homepage HTTP200 or a declaration of ownership as a substitute.

## Scenario matrix

Run each applicable scenario against both producer adaptations after the approved contracts exist. Input/output examples must bind the exact contract version and fixture digest rather than use guessed wire fields.

| ID | Trigger | Required App behavior | Required authoritative evidence |
|---|---|---|---|
| FT01 | Complete eligible article/deck opens | Title, scope, kind and due state distinguish the item; show acknowledged audience preview and supported fields | Complete feed and exact source/artifact/resource binding |
| FT02 | Producer feed is partial, unavailable or empty | Distinguish incomplete coverage from a verified empty queue; retain selection | Typed coverage/freshness or refusal; no fabricated healthy-empty result |
| FT03 | Saved copy opens offline | Fast reading with saved-copy/last-check state; editing stays a local draft; Ready unavailable with reason | No new write/readiness effect inferred from cache |
| FT04 | Human edits a supported field | One rich editing canvas; preserve unedited content/layout/metadata; label unsaved changes | No source mutation before admitted save |
| FT05 | Human selects a noneditable element | Read-only presentation and a visible reason | Producer's field/capability mapping; no guessed DOM-to-source write |
| FT06 | Save succeeds | Distinguish acknowledged source commit from preparing preview; retain cursor/draft provenance | Same operation acknowledgement, expected source revision, verified operator attribution |
| FT07 | Save response is lost | Preserve draft and intent; reconcile the same operation before another save | Owner operation status proves applied/refused/pending; no blind duplicate write |
| FT08 | Source moves while editing but output stays identical | Conflict comparison; preserve draft; no silent merge or overwrite | Atomic source-head refusal independent of artifact digest equality |
| FT09 | Build fails or required passes remain pending | Preserve edited source/draft; show preparation reason; Ready unavailable | EDITED without fabricated PREPARED; required pass state separate from build success |
| FT10 | Preparation and required passes succeed | Replace preview only with the acknowledged saved revision; retain place | PREPARED artifact plus current policy-required rerun/inherited scoped receipts |
| FT11 | Ready succeeds | Show Ready only after receipt, without publishing | Current principal, source head, artifact, target, scope, SOW and required policy binding |
| FT12 | Ready response is lost | Show checking state; reconcile same operation | Authoritative readiness operation receipt; no optimistic mark or new duplicate operation |
| FT13 | Identity expires/revokes or mark expires | Keep draft readable; explain unavailable action | Pinned principal/mark expiry and revocation semantics; no cached authority |
| FT14 | Source, asset, renderer/configuration or output changes after Ready | Show changed-since-review reason; require acknowledged new preview and mark | Old mark invalidation and current source/dependency/artifact state |
| FT15 | Producer attempts to replace the human edit | Preserve human source/history and expose disagreement | Enforced producer revision/ownership conflict, not merely retention of an old Git commit |
| FT16 | Integration would follow a pre-integration mark | Do not accept the obsolete version as release-ready | Post-integration source/artifact mark only; no alternative mark-first fast path |
| FT17 | Publisher rebuilds or uses wrong artifact/target | Refuse effect; show refusal separate from readiness | Actual deploy/go-live refusal; successful path consumes frozen artifact by digest |
| FT18 | Revocation/source change occurs around effect admission | Keep receipt state truthful; do not infer release from an earlier check | Owner-proven atomic effect authorization/reconciliation; digest alone proves content identity, not absence of a revocation race |
| FT19 | Operator leaves, locks, idles or disconnects during review | Preserve reading position; do not accrue invented active review time | Admitted review interval/pause contract, correct SOW and Kostenart review |
| FT20 | Cache quota/cleanup occurs during draft or uncertain save | Retain dirty draft, operation intent, receipts and active preview resources | Controlled owned-cache release with leases; no per-run SQLite/WAL copies or live WAL deletion |
| FT21 | Article resources or deck order are incomplete | Explain preview unavailable; keep Ready unavailable | Complete manifest/resource/target validation; a partial first card/page is insufficient |
| FT22 | An item/preview payload is oversized, malformed or incompatible | Bounded typed refusal; preserved draft and last good reading state | Pinned size/version/decoding limits and no credential-bearing fallback |

## Evidence stages and limits

1. **Design readiness:** Architect/Council decision of record, including integration/pass policy, and pinned owner contracts. Q47's content-only review path and mark expiry/revocation remain decisions; this plan supplies neither permission nor a shortcut.
2. **Hermetic correctness:** shared producer fixtures cover the matrix and demonstrate refusal/reconciliation. Candidate/native suites run only on ENG-UK as zeobuild through normal admission. No network writes or GUI are implied by a fixture gate.
3. **Attended native usability:** an available, attended foreground session; screenshots distinguish chrome/content/actions, and the operator can finish both flows without a terminal. Record actual confusion as feedback rather than treating compilation as usability proof.
4. **Real end-to-end acceptance:** approved identity, actual attributed repository edit, producer-built audience artifact, review interval and actual effect-owner refusal/receipt. Signing/install/runtime/provider approvals stay separate. A simulated transcript or mocked screenshot cannot satisfy this stage.

No stage is marked complete here. The existing qualified mailbox18 and CLIc564 receipts do not qualify this unbuilt feature. Open no second App PR while PR88 is open; follow the Architect's mailbox18-first, CLI-second sequence. Keep the article/deck slice distinct from deferred video/newsletter preview-versus-final-render policy.
